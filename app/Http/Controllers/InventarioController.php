<?php

namespace App\Http\Controllers;

use App\Models\Inventario;
use App\Models\InventarioDetalle;
use App\Models\ProgramaEstudio;
use App\Models\Sala;
use App\Models\Usuario;
use App\Services\BienExcelService;
use App\Services\InventarioService;
use App\Support\AsistentesTurno;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class InventarioController extends Controller
{
    public function index()
    {
        $user = Auth::user();

        $inventarios = Inventario::with('programaEstudio.institucion')
            ->withCount('detalles')
            ->when(! $user->veTodaLaInstitucion(),
                fn ($q) => $q->whereIn('programa_estudio_id', $user->idsProgramasPermitidos()))
            ->orderByDesc('created_at')
            ->get();

        $programas = ProgramaEstudio::with(['institucion', 'coordinador', 'asistenteT1', 'asistenteT2', 'salas' => fn ($q) => $q->orderBy('nombre')])
            ->whereIn('id', $user->idsProgramasPermitidos() ?: [-1])
            ->orderBy('nombre')
            ->get();

        $puedeCrear = $user->puede('inventarios.registrar') && $programas->isNotEmpty();

        return view('almacen.inventario.index', compact('inventarios', 'programas', 'puedeCrear'));
    }

    public function store(Request $request, InventarioService $servicio)
    {
        $user = Auth::user();

        $datos = $request->validate([
            'programa_estudio_id' => ['required', 'integer'],
            'sala_id'             => ['required', 'integer'],
            'serie'               => ['required', 'digits:4'],
            'fecha_entrega'       => ['nullable', 'date'],
            'observacion'         => ['nullable', 'string', 'max:500'],
            'estado_inventario'   => ['nullable', Rule::in(['ABIERTO', 'CERRADO'])],
        ]);

        abort_unless($user->puedeUsarPrograma((int) $datos['programa_estudio_id']), 403);

        $programa = ProgramaEstudio::findOrFail($datos['programa_estudio_id']);
        $sala     = Sala::findOrFail($datos['sala_id']);

        $inventario = $servicio->crear(
            $programa,
            $sala,
            $datos['serie'],
            $datos['fecha_entrega'] ?? null,
            isset($datos['observacion']) ? trim($datos['observacion']) ?: null : null,
        );

        if (($datos['estado_inventario'] ?? 'ABIERTO') === 'CERRADO') {
            $servicio->cambiarEstado($inventario, 'CERRADO');
        }

        return redirect()
            ->route('inventarios.show', $inventario)
            ->with('success', 'Inventario ' . $inventario->serie . '-' . str_pad($inventario->numero, 6, '0', STR_PAD_LEFT) . ' registrado con ' . $inventario->detalles()->count() . ' bienes.');
    }

    public function show(Inventario $inventario)
    {
        $this->autorizar($inventario);

        $inventario->load(['programaEstudio.institucion', 'detalles']);

        [$enServicio, $fueraDeServicio] = $this->separarDetalles($inventario);
        [$asistentes, $asistentesSinTurno] = $this->asistentesDeEntrega($inventario);
        $verificados = $this->mapaVerificados($inventario);

        return view('almacen.inventario.show', [
            'inventario'         => $inventario,
            'asistentes'         => $asistentes,
            'asistentesSinTurno' => $asistentesSinTurno,
            'grupos'             => $enServicio->groupBy(fn ($d) => $d->nombre_grupo ?: 'SIN GRUPO')->sortKeys(),
            'fueraDeServicio'    => $fueraDeServicio,
            'totalEnServicio'    => $enServicio->count(),
            'puedeEditar'        => Auth::user()->puede('inventarios.registrar'),
            'verificados'        => $verificados,
        ]);
    }

    public function verificarCodigo(Request $request, Inventario $inventario)
    {
        $this->autorizar($inventario);

        if (! $inventario->estaAbierto()) {
            return response()->json([
                'ok'      => false,
                'tipo'    => 'cerrado',
                'mensaje' => 'Este inventario está CERRADO y no admite nuevas verificaciones.',
            ], 422);
        }

        $codigo = mb_strtoupper(trim((string) $request->input('codigo', '')), 'UTF-8');
        if ($codigo === '') {
            return response()->json([
                'ok'      => false,
                'tipo'    => 'vacio',
                'mensaje' => 'Ingrese o escanee un código válido.',
            ], 422);
        }

        $bien = DB::table('bienes as b')
            ->leftJoin('salas as s', 's.id', '=', 'b.sala_id')
            ->leftJoin('programas_estudio as pe', 'pe.id', '=', 's.programa_estudio_id')
            ->leftJoin('bien_codigos_inventario as bci', 'bci.bien_id', '=', 'b.id')
            ->whereNull('b.deleted_at')
            ->where(function ($query) use ($codigo) {
                $query->whereRaw('UPPER(b.cbi) = ?', [$codigo])
                      ->orWhereRaw('UPPER(COALESCE(b.codigo_patrimonial, "")) = ?', [$codigo])
                      ->orWhereRaw('UPPER(COALESCE(bci.codigo_inventario, "")) = ?', [$codigo]);
            })
            ->select(
                'b.id',
                'b.cbi',
                'b.descripcion',
                'b.sala_id',
                's.nombre as sala_nombre',
                'pe.nombre as programa_nombre'
            )
            ->first();

        $detalle = $inventario->detalles()
            ->where(function ($q) use ($codigo, $bien) {
                $q->whereRaw('UPPER(cbi) = ?', [$codigo]);
                if ($bien) {
                    $q->orWhere('bien_id', $bien->id);
                }
            })
            ->first();

        if (! $detalle) {
            if ($bien) {
                return response()->json([
                    'ok'      => false,
                    'tipo'    => 'desubicado',
                    'mensaje' => "EQUIPO DESUBICADO: El bien {$bien->cbi} ({$bien->descripcion}) pertenece a la sala \"{$bien->sala_nombre}\" ({$bien->programa_nombre}).",
                ], 409);
            }

            return response()->json([
                'ok'      => false,
                'tipo'    => 'no_encontrado',
                'mensaje' => "No se encontró ningún bien registrado con el código: {$codigo}",
            ], 404);
        }

        $totalVerif = $inventario->detalles()->whereNotNull('verificado_at')->count();

        if ($detalle->verificado_at !== null) {
            $horaPrevio = Carbon::parse($detalle->verificado_at)->format('h:i A');
            $porPrevio  = $detalle->verificado_por ?: 'Usuario';

            return response()->json([
                'ok'            => true,
                'ya_verificado' => true,
                'detalle_id'    => $detalle->id,
                'cbi'           => $detalle->cbi,
                'descripcion'   => $detalle->descripcion,
                'grupo'         => $detalle->nombre_grupo ?: 'SIN GRUPO',
                'verificado'    => [
                    'por'  => $porPrevio,
                    'hora' => $horaPrevio,
                ],
                'total_verif'   => $totalVerif,
                'mensaje'       => "El bien {$detalle->cbi} ya fue verificado por {$porPrevio} a las {$horaPrevio}.",
            ]);
        }

        $ahoraLima  = now('America/Lima');
        $nombreUser = Auth::user()->nombre_mostrar;

        $detalle->verificado_por = $nombreUser;
        $detalle->verificado_at  = $ahoraLima->format('Y-m-d H:i:s');
        $detalle->save();

        return response()->json([
            'ok'            => true,
            'ya_verificado' => false,
            'detalle_id'    => $detalle->id,
            'cbi'           => $detalle->cbi,
            'descripcion'   => $detalle->descripcion,
            'grupo'         => $detalle->nombre_grupo ?: 'SIN GRUPO',
            'verificado'    => [
                'por'  => $nombreUser,
                'hora' => $ahoraLima->format('h:i A'),
            ],
            'total_verif'   => $totalVerif + 1,
            'mensaje'       => "Verificado: {$detalle->cbi} - {$detalle->descripcion}",
        ]);
    }

    public function exportarAuditoriaPdf(Inventario $inventario)
    {
        $this->autorizar($inventario);

        $inventario->load(['programaEstudio.institucion', 'detalles']);
        $verificados = $this->mapaVerificados($inventario);
        $todos       = $inventario->detalles->sortBy([['nombre_grupo', 'asc'], ['cbi', 'asc']])->values();

        [$listaVerificados, $listaFaltantes] = $todos->partition(fn ($d) => $d->verificado_at !== null);

        return view('almacen.inventario.auditoria-pdf', [
            'inventario'       => $inventario,
            'verificados'      => $verificados,
            'listaVerificados' => $listaVerificados->values(),
            'listaFaltantes'   => $listaFaltantes->values(),
            'totalBienes'      => $todos->count(),
            'fechaReporte'     => now('America/Lima')->format('d/m/Y h:i A'),
        ] + $this->responsablesEntrega($inventario));
    }

    public function bienesDeSala(Sala $sala)
    {
        abort_unless(Auth::user()->puedeUsarPrograma((int) $sala->programa_estudio_id), 403);

        $bienes = $sala->bienes()
            ->with(['grupo', 'marca', 'modelo', 'estado'])
            ->orderBy('grupo_id')
            ->orderBy('cbi')
            ->get()
            ->map(fn ($b) => [
                'grupo'  => $b->grupo?->nombre ?? '',
                'cbi'    => $b->cbi,
                'desc'   => $b->descripcion,
                'marca'  => $b->marca?->nombre ?? '',
                'modelo' => $b->modelo?->nombre ?? '',
                'serie'  => $b->serie_medida ?? '',
                'otras'  => $b->otras_especificaciones ?? '',
                'estado' => $b->estado?->nombre ?? '',
            ]);

        return response()->json(['bienes' => $bienes]);
    }

    public function actualizarDrelm(Request $request, InventarioDetalle $detalle, InventarioService $servicio)
    {
        $detalle->load('inventario');
        $this->autorizar($detalle->inventario);

        $dato = $request->validate(['nro_drelm' => ['nullable', 'string', 'max:10']]);
        $servicio->actualizarNroDrelm($detalle, isset($dato['nro_drelm']) ? trim($dato['nro_drelm']) ?: null : null);

        return response()->json(['ok' => true]);
    }

    public function cambiarEstado(Request $request, Inventario $inventario, InventarioService $servicio)
    {
        $this->autorizar($inventario);

        $dato = $request->validate(['estado_inventario' => ['required', Rule::in(['ABIERTO', 'CERRADO'])]]);
        $servicio->cambiarEstado($inventario, $dato['estado_inventario']);

        return back()->with('success', 'El inventario ahora está ' . $dato['estado_inventario'] . '.');
    }

    public function exportarPdf(Inventario $inventario)
    {
        $this->autorizar($inventario);

        $inventario->load(['programaEstudio.institucion', 'detalles']);
        [$enServicio, $fueraDeServicio] = $this->separarDetalles($inventario);
        [$aniosInv, $mapaHistorico, $mapaPatrimonial] = $this->datosHistoricosInventario($inventario);

        return view('almacen.inventario.pdf', [
            'inventario'      => $inventario,
            'grupos'          => $enServicio->groupBy(fn ($d) => $d->nombre_grupo ?: 'SIN GRUPO')->sortKeys(),
            'fueraDeServicio' => $fueraDeServicio,
            'totalEnServicio' => $enServicio->count(),
            'formato'         => $inventario->programaEstudio->institucion->formatoExportacion(),
            'aniosInv'        => $aniosInv,
            'mapaHistorico'   => $mapaHistorico,
            'mapaPatrimonial' => $mapaPatrimonial,
        ] + $this->responsablesEntrega($inventario));
    }

    public function exportarExcel(Inventario $inventario, BienExcelService $excelService)
    {
        $this->autorizar($inventario);

        $inventario->load(['programaEstudio.institucion', 'detalles']);
        [$aniosInv, $mapaHistorico, $mapaPatrimonial] = $this->datosHistoricosInventario($inventario);

        $bienes = $inventario->detalles
            ->sortBy([['nombre_grupo', 'asc'], ['cbi', 'asc']])
            ->map(function ($d) use ($inventario, $aniosInv, $mapaHistorico, $mapaPatrimonial) {
                $hist = $mapaHistorico[$d->bien_id] ?? [];

                return (object) [
                    'bien_id'                => $d->bien_id,
                    'grupo_nombre'           => $d->nombre_grupo,
                    'inv_1'                  => $hist[$aniosInv[0]] ?? 'S/N',
                    'inv_2'                  => $hist[$aniosInv[1]] ?? 'S/N',
                    'inv_3'                  => $hist[$aniosInv[2]] ?? 'S/N',
                    'codigo_patrimonial'     => $mapaPatrimonial[$d->bien_id] ?? 'S/N',
                    'cbi'                    => $d->cbi,
                    'descripcion'            => $d->descripcion,
                    'marca_nombre'           => $d->nombre_marca,
                    'modelo_nombre'          => $d->nombre_modelo,
                    'serie_medida'           => $d->serie_medida,
                    'estado_id'              => $d->estado_id,
                    'estado_nombre'          => $d->nombre_estado,
                    'otras_especificaciones' => $d->otras_especificaciones,
                    'sala_nombre'            => $inventario->nombre_sala,
                ];
            })
            ->values();

        $entrega = $this->responsablesEntrega($inventario);

        return $excelService->exportar($bienes, [
            'programa'      => $inventario->nombre_sala,
            'fecha'         => $inventario->fecha_entrega?->format('d/m/Y'),
            'docente'       => $inventario->nombre_coordinador,
            'cargo_docente' => $inventario->nombre_coordinador ? 'Coordinador de ' . $inventario->programaEstudio->nombre : '',
            'responsables'  => $entrega['responsables'],
            'cargo_entrega' => $entrega['cargo_entrega'],
            'anios_inv'     => $aniosInv,
        ], $inventario->programaEstudio->institucion);
    }

    private function mapaVerificados(Inventario $inventario): array
    {
        $mapa = [];
        foreach ($inventario->detalles as $d) {
            if ($d->verificado_at !== null) {
                $mapa[$d->id] = [
                    'por'  => $d->verificado_por ?: 'Usuario',
                    'hora' => Carbon::parse($d->verificado_at)->format('h:i A'),
                ];
            }
        }

        return $mapa;
    }

    private function datosHistoricosInventario(Inventario $inventario): array
    {
        $anioActual = (int) ($inventario->serie ?: ($inventario->fecha_entrega?->format('Y') ?: date('Y')));
        $bienIds    = $inventario->detalles->pluck('bien_id')->filter()->unique()->values();

        if ($bienIds->isEmpty()) {
            return [[$anioActual, $anioActual - 1, $anioActual - 2], [], []];
        }

        $aniosManuales = DB::table('bien_codigos_inventario')
            ->whereIn('bien_id', $bienIds)
            ->distinct()
            ->pluck('anio')
            ->map(fn ($a) => (int) $a);

        $aniosTomas = DB::table('inventario_detalles as idet')
            ->join('inventarios as inv', 'inv.id', '=', 'idet.inventario_id')
            ->whereIn('idet.bien_id', $bienIds)
            ->where('inv.estado_inventario', '!=', 'ANULADO')
            ->whereNotNull('idet.nro_drelm')
            ->where('idet.nro_drelm', '!=', '')
            ->distinct()
            ->pluck('inv.serie')
            ->filter(fn ($s) => ctype_digit((string) $s))
            ->map(fn ($s) => (int) $s);

        $aniosInv = $aniosManuales
            ->merge($aniosTomas)
            ->merge([$anioActual, $anioActual - 1, $anioActual - 2])
            ->unique()
            ->sortDesc()
            ->take(3)
            ->values()
            ->all();

        $mapaHistorico = [];

        $manuales = DB::table('bien_codigos_inventario')
            ->whereIn('bien_id', $bienIds)
            ->whereIn('anio', $aniosInv)
            ->get(['bien_id', 'anio', 'codigo_inventario']);

        foreach ($manuales as $m) {
            $mapaHistorico[$m->bien_id][(int) $m->anio] = $m->codigo_inventario;
        }

        $deTomas = DB::table('inventario_detalles as idet')
            ->join('inventarios as inv', 'inv.id', '=', 'idet.inventario_id')
            ->whereIn('idet.bien_id', $bienIds)
            ->whereIn('inv.serie', array_map('strval', $aniosInv))
            ->where('inv.estado_inventario', '!=', 'ANULADO')
            ->whereNotNull('idet.nro_drelm')
            ->where('idet.nro_drelm', '!=', '')
            ->get(['idet.bien_id', 'inv.serie', 'idet.nro_drelm']);

        foreach ($deTomas as $t) {
            $mapaHistorico[$t->bien_id][(int) $t->serie] = $t->nro_drelm;
        }

        $mapaPatrimonial = DB::table('bienes')
            ->whereIn('id', $bienIds)
            ->whereNotNull('codigo_patrimonial')
            ->where('codigo_patrimonial', '!=', '')
            ->pluck('codigo_patrimonial', 'id')
            ->all();

        return [$aniosInv, $mapaHistorico, $mapaPatrimonial];
    }

    private function asistentesDeEntrega(Inventario $inventario): array
    {
        $programa = $inventario->programaEstudio;
        $programa?->loadMissing(['asistenteT1', 'asistenteT2']);

        $porTurno = [
            'T1' => $inventario->nombre_asistente_t1 ?: $programa?->asistenteT1?->nombre_completo,
            'T2' => $inventario->nombre_asistente_t2 ?: $programa?->asistenteT2?->nombre_completo,
        ];

        $sinTurno = [];
        if ($programa && collect($porTurno)->filter()->isEmpty()) {
            $sinTurno = $programa->asignaciones()
                ->where('cargo', Usuario::ASISTENTE)
                ->with('personal')
                ->orderBy('id')
                ->get()
                ->map(fn ($a) => $a->personal?->nombre_completo)
                ->filter()
                ->values()
                ->all();
        }

        return [$porTurno, $sinTurno];
    }

    private function responsablesEntrega(Inventario $inventario): array
    {
        [$porTurno, $sinTurno] = $this->asistentesDeEntrega($inventario);

        return AsistentesTurno::formatear($porTurno, $sinTurno, $inventario->programaEstudio->nombre ?? null);
    }

    private function separarDetalles(Inventario $inventario): array
    {
        return $inventario->detalles
            ->sortBy('cbi')
            ->partition(fn ($d) => mb_strtoupper((string) $d->nombre_estado, 'UTF-8') !== 'INACTIVO')
            ->values()
            ->all();
    }

    private function autorizar(Inventario $inventario): void
    {
        $user = Auth::user();

        abort_unless(
            $user->veTodaLaInstitucion() || $user->puedeUsarPrograma((int) $inventario->programa_estudio_id),
            404
        );
    }
}