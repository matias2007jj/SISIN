<?php

namespace App\Http\Controllers;

use App\Models\Bien;
use App\Models\Institucion;
use App\Models\ProgramaEstudio;
use App\Models\Sala;
use App\Models\Usuario;
use App\Services\BienExcelService;
use App\Support\AsistentesTurno;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;

class BienController extends Controller
{
    private const ESTADO_INACTIVO = 6;

    public function index()
    {
        $user           = Auth::user();
        $institucionId  = $user->institucionActiva()?->id;
        $verInstitucion = $user->veTodaLaInstitucion();
        $idsPermitidos  = $user->idsProgramasPermitidos();

        $bienes = $this->baseQueryBienes($user, $institucionId, $idsPermitidos)
            ->select(
                'b.id',
                'b.cbi',
                'b.codigo_patrimonial',
                'b.descripcion',
                'b.serie_medida',
                'b.otras_especificaciones',
                'b.prestado',
                'b.prestado_por',
                'b.sala_id',
                's.nombre as sala_nombre',
                's.programa_estudio_id',
                'pe.nombre as programa_estudio_nombre',
                'i.nombre as institucion_nombre',
                'b.grupo_id',
                'g.nombre as grupo_nombre',
                'b.tipo_id',
                't.nombre as tipo_nombre',
                'b.marca_id',
                'm.nombre as marca_nombre',
                'b.modelo_id',
                'mo.nombre as modelo_nombre',
                'b.estado_id',
                'e.nombre as estado_nombre',
                'b.created_at',
                'b.updated_at'
            )
            ->orderByDesc('b.id')
            ->get();

        $codigosHistoricos = DB::table('bien_codigos_inventario')
            ->orderByDesc('anio')
            ->get(['bien_id', 'anio', 'codigo_inventario'])
            ->groupBy('bien_id');

        $salas   = $this->catalogoPermitido('salas', $idsPermitidos);
        $grupos  = $this->catalogoPermitido('grupos', $idsPermitidos);
        $tipos   = $this->catalogoPermitido('tipos', $idsPermitidos);
        $marcas  = $this->catalogoPermitido('marcas', $idsPermitidos);
        $modelos = $this->catalogoPermitido('modelos', $idsPermitidos);

        $estados = collect(DB::select('CALL sp_listar_estados()'))
            ->where('id', '!=', self::ESTADO_INACTIVO);

        $programasFiltro = DB::table('programas_estudio as pe')
            ->join('instituciones as inst', 'inst.id', '=', 'pe.institucion_id')
            ->whereIn('pe.id', $idsPermitidos)
            ->whereNull('pe.deleted_at')
            ->when($user->esSuperusuario() && $institucionId !== null, fn ($q) => $q->where('pe.institucion_id', $institucionId))
            ->orderBy('pe.nombre')
            ->get(['pe.id', 'pe.nombre', 'pe.institucion_id', 'inst.nombre as institucion_nombre']);

        $salasFiltro = DB::table('salas as s')
            ->leftJoin('programas_estudio as pe', 'pe.id', '=', 's.programa_estudio_id')
            ->whereNull('s.deleted_at')
            ->whereNull('pe.deleted_at')
            ->when(! ($user->esSuperusuario() && $institucionId === null), function ($q) use ($idsPermitidos) {
                $q->where(fn ($sub) => $sub->whereIn('s.programa_estudio_id', $idsPermitidos ?: [-1])->orWhereNull('s.programa_estudio_id'));
            })
            ->orderBy('s.nombre')
            ->get(['s.id', 's.nombre', 's.programa_estudio_id', 'pe.institucion_id']);

        $historialTraslados = DB::table('traslados as tr')
            ->leftJoin('salas as s', 's.id', '=', 'tr.sala_destino_id')
            ->when(! ($user->esSuperusuario() && $institucionId === null), function ($q) use ($idsPermitidos) {
                $q->where(fn ($sub) => $sub->whereIn('s.programa_estudio_id', $idsPermitidos ?: [-1])->orWhereNull('s.programa_estudio_id'));
            })
            ->orderByDesc('tr.id')
            ->limit(50)
            ->get(['tr.id', 'tr.numero', 'tr.sala_destino', 'tr.responsable', 'tr.items', 'tr.created_at'])
            ->map(function ($t) {
                $items = json_decode((string) $t->items, true);
                $t->cantidad = is_array($items) ? count($items) : 0;
                $t->fecha_formato = $t->created_at ? Carbon::parse($t->created_at)->format('d/m/Y h:i A') : '-';
                return $t;
            });

        $puedeRegistrar = $user->puede('bienes.registrar') && count($idsPermitidos) > 0;
        $puedeInactivar = $user->puede('bienes.inactivar');

        return view('almacen.bien.index', compact(
            'bienes', 'codigosHistoricos', 'salas', 'grupos', 'tipos', 'marcas', 'modelos', 'estados',
            'programasFiltro', 'salasFiltro', 'historialTraslados',
            'verInstitucion', 'puedeRegistrar', 'puedeInactivar'
        ));
    }

    public function buscarPorCodigo($codigo)
    {
        $user          = Auth::user();
        $institucionId = $user->institucionActiva()?->id;
        $idsPermitidos = $user->idsProgramasPermitidos();
        $codigoLimpio  = mb_strtoupper(trim(urldecode((string) $codigo)), 'UTF-8');

        $bien = $this->baseQueryBienes($user, $institucionId, $idsPermitidos)
            ->leftJoin('bien_codigos_inventario as bci', 'bci.bien_id', '=', 'b.id')
            ->where(function ($query) use ($codigoLimpio) {
                $query->whereRaw('UPPER(b.cbi) = ?', [$codigoLimpio])
                      ->orWhereRaw('UPPER(COALESCE(b.codigo_patrimonial, "")) = ?', [$codigoLimpio])
                      ->orWhereRaw('UPPER(COALESCE(bci.codigo_inventario, "")) = ?', [$codigoLimpio]);
            })
            ->select(
                'b.id',
                'b.cbi',
                'b.codigo_patrimonial',
                'b.descripcion',
                'b.serie_medida',
                'b.prestado',
                'b.prestado_por',
                'b.sala_id',
                's.nombre as sala_nombre',
                'pe.nombre as programa_estudio_nombre',
                'i.nombre as institucion_nombre',
                'g.nombre as grupo_nombre',
                't.nombre as tipo_nombre',
                'm.nombre as marca_nombre',
                'mo.nombre as modelo_nombre',
                'b.estado_id',
                'e.nombre as estado_nombre'
            )
            ->first();

        if (! $bien) {
            return response()->json([
                'ok'      => false,
                'mensaje' => "No se encontró ningún bien autorizado con el código: {$codigoLimpio}",
            ], 404);
        }

        return response()->json([
            'ok'   => true,
            'bien' => [
                'id'           => $bien->id,
                'cbi'          => $bien->cbi,
                'patrimonial'  => $bien->codigo_patrimonial ?: 'S/C',
                'descripcion'  => $bien->descripcion,
                'serie'        => $bien->serie_medida ?: 'S/N',
                'sala_id'      => $bien->sala_id,
                'sala'         => $bien->sala_nombre ?? 'Sin sala',
                'programa'     => $bien->programa_estudio_nombre ?? '-',
                'institucion'  => $bien->institucion_nombre ?? '-',
                'grupo'        => $bien->grupo_nombre ?? '-',
                'tipo'         => $bien->tipo_nombre ?? '-',
                'marca'        => $bien->marca_nombre ?? 'S/M',
                'modelo'       => $bien->modelo_nombre ?? 'S/M',
                'estado_id'    => $bien->estado_id,
                'estado'       => $bien->estado_nombre ?? '-',
                'prestado'     => (bool) $bien->prestado,
                'prestado_por' => $bien->prestado_por,
            ],
        ]);
    }

    public function enviarEscaneoRemoto(Request $request)
    {
        $codigo = trim((string) $request->input('codigo', ''));
        $canal  = preg_replace('/[^0-9]/', '', (string) $request->input('canal', ''));

        if ($codigo === '' || strlen($canal) !== 4) {
            return response()->json(['ok' => false, 'mensaje' => 'PIN de canal inválido.'], 422);
        }

        Cache::put('sisin_escaneo_canal_' . $canal, [
            'codigo' => mb_strtoupper($codigo, 'UTF-8'),
            'token'  => uniqid('', true),
        ], now()->addSeconds(45));

        return response()->json(['ok' => true]);
    }

    public function leerEscaneoRemoto(Request $request)
    {
        $canal = preg_replace('/[^0-9]/', '', (string) $request->query('canal', ''));
        if (strlen($canal) !== 4) {
            return response()->json(['ok' => false], 422);
        }

        $dato = Cache::get('sisin_escaneo_canal_' . $canal);

        return response()->json([
            'ok'     => true,
            'codigo' => $dato['codigo'] ?? null,
            'token'  => $dato['token'] ?? null,
        ]);
    }

    public function trasladoMasivo(Request $request)
    {
        $user          = Auth::user();
        $idsPermitidos = $user->idsProgramasPermitidos();

        abort_if(empty($idsPermitidos), 403, 'No tiene programas de estudio asignados.');

        $data = $request->validate([
            'sala_destino_id' => ['required', 'integer', Rule::exists('salas', 'id')->whereNull('deleted_at')],
            'bien_ids'        => ['required', 'array', 'min:1'],
            'bien_ids.*'      => ['integer', 'distinct'],
        ], [
            'sala_destino_id.required' => 'Seleccione la sala de destino.',
            'bien_ids.required'        => 'Debe escanear al menos un bien para trasladar.',
            'bien_ids.min'             => 'Debe escanear al menos un bien para trasladar.',
        ]);

        $salaDestino = Sala::with('programaEstudio.institucion')->findOrFail($data['sala_destino_id']);
        if ($salaDestino->programa_estudio_id !== null) {
            abort_unless(
                in_array((int) $salaDestino->programa_estudio_id, $idsPermitidos, true),
                403,
                'No tiene acceso a la sala de destino seleccionada.'
            );
        }

        $bienes = Bien::with(['sala.programaEstudio.institucion', 'marca', 'modelo', 'grupo', 'estado'])
            ->whereIn('id', $data['bien_ids'])
            ->whereNull('deleted_at')
            ->orderBy('cbi')
            ->get();

        foreach ($bienes as $bien) {
            if ($bien->sala?->programa_estudio_id !== null) {
                abort_unless(
                    $user->puedeUsarPrograma((int) $bien->sala->programa_estudio_id),
                    403,
                    "No tiene permisos para trasladar el bien {$bien->cbi}."
                );
            }
            if ($salaDestino->programa_estudio_id === null && ! $bien->prestado) {
                return back()->withErrors([
                    'traslado' => "El bien {$bien->cbi} no está marcado como prestado y no puede ir a una sala sin programa.",
                ]);
            }
        }

        $institucion = $user->institucionActiva()
            ?? $salaDestino->programaEstudio?->institucion
            ?? $bienes->first()?->sala?->programaEstudio?->institucion;

        $programaNombre = $salaDestino->programaEstudio?->nombre
            ?? $bienes->first()?->sala?->programaEstudio?->nombre
            ?? 'OFICINA DE CÓMPUTO';

        $itemsConstancia = $bienes->map(fn ($b) => [
            'cbi'         => $b->cbi,
            'descripcion' => $b->descripcion,
            'marca'       => $b->marca?->nombre ?? 'S/M',
            'modelo'      => $b->modelo?->nombre ?? 'S/M',
            'serie'       => $b->serie_medida ?: 'S/N',
            'estado'      => $b->estado?->nombre ?? '-',
            'sala_origen' => $b->sala?->nombre ?? 'Sin sala',
        ])->values()->all();

        $ahoraLima  = now('America/Lima');
        $numeroActa = 'TR-' . $ahoraLima->format('Ymd-His');

        DB::transaction(function () use ($bienes, $salaDestino, $numeroActa, $institucion, $programaNombre, $user, $itemsConstancia, $ahoraLima) {
            DB::table('bienes')
                ->whereIn('id', $bienes->pluck('id'))
                ->update([
                    'sala_id'    => $salaDestino->id,
                    'updated_at' => $ahoraLima->format('Y-m-d H:i:s'),
                ]);

            DB::table('traslados')->insert([
                'numero'          => $numeroActa,
                'institucion'     => $institucion?->nombre ?? 'INSTITUCIÓN EDUCATIVA',
                'programa'        => $programaNombre,
                'sala_destino_id' => $salaDestino->id,
                'sala_destino'    => $salaDestino->nombre,
                'responsable'     => $user->nombre_mostrar,
                'items'           => json_encode($itemsConstancia, JSON_UNESCAPED_UNICODE),
                'created_by'      => $user->id,
                'created_at'      => $ahoraLima->format('Y-m-d H:i:s'),
                'updated_at'      => $ahoraLima->format('Y-m-d H:i:s'),
            ]);
        });

        return redirect()->route('bienes.index')
            ->with('success', "Traslado completado: {$bienes->count()} bien(es) movidos a {$salaDestino->nombre}.")
            ->with('constancia_url', route('bienes.traslado.constancia', $numeroActa));
    }

    public function constanciaTraslado(string $token)
    {
        $registro = DB::table('traslados')->where('numero', $token)->first();

        if ($registro) {
            $fechaObj = $registro->created_at ? Carbon::parse($registro->created_at) : now('America/Lima');
            $datos = [
                'numero'       => $registro->numero,
                'fecha'        => $fechaObj->format('d/m/Y'),
                'hora'         => $fechaObj->format('h:i A'),
                'institucion'  => $registro->institucion ?? 'INSTITUCIÓN EDUCATIVA',
                'programa'     => $registro->programa ?? '-',
                'sala_destino' => $registro->sala_destino,
                'responsable'  => $registro->responsable,
                'items'        => json_decode((string) $registro->items, true) ?? [],
            ];

            return view('almacen.bien.constancia-traslado', $datos);
        }

        $datosCache = Cache::get('sisin_traslado_' . $token);
        abort_if(! $datosCache, 404, 'La constancia de traslado solicitada no existe.');

        return view('almacen.bien.constancia-traslado', $datosCache);
    }

    public function store(Request $request)
    {
        $user          = Auth::user();
        $idsPermitidos = $user->idsProgramasPermitidos();

        abort_if(empty($idsPermitidos), 403, 'No tiene programas de estudio asignados para registrar bienes.');

        $sala       = Sala::find($request->input('sala_id'));
        $programaId = $sala?->programa_estudio_id;

        if ($programaId !== null) {
            abort_unless(in_array((int) $programaId, $idsPermitidos, true), 403, 'La sala seleccionada no pertenece a sus programas permitidos.');
        }

        if ($sala && $programaId === null && ! $request->boolean('prestado')) {
            return back()->withInput()->withErrors([
                'prestado' => 'Las salas sin programa de estudio solo pueden recibir bienes prestados.',
            ]);
        }

        $data = $request->validate($this->reglas($idsPermitidos), [
            'cbi.unique' => 'El código CBI ya se encuentra registrado en otro bien.',
        ]);

        DB::statement('CALL sp_guardar_bien(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
            $data['sala_id'],
            $data['grupo_id'],
            $data['cbi'],
            $data['tipo_id'],
            $data['descripcion'],
            $data['marca_id'] ?? null,
            $data['modelo_id'] ?? null,
            $data['serie_medida'] ?? null,
            $data['estado_id'],
            $data['otras_especificaciones'] ?? null,
            Auth::id(),
        ]);

        $bienId = DB::table('bienes')->where('cbi', $data['cbi'])->whereNull('deleted_at')->value('id');
        $this->guardarPrestamo($bienId, $request);
        $this->guardarCodigosExtra($bienId, $request);

        return redirect()->route('bienes.index')->with('success', 'Bien registrado correctamente.');
    }

    public function update(Request $request, $id)
    {
        $user          = Auth::user();
        $bien          = $this->bienPermitido((int) $id);
        $salaNueva     = Sala::find($request->input('sala_id'));
        $programaId    = $salaNueva?->programa_estudio_id;
        $idsPermitidos = $user->idsProgramasPermitidos();

        if ($programaId !== null) {
            abort_unless($user->puedeUsarPrograma((int) $programaId), 403, 'No tiene acceso a ese programa de estudio.');
        }

        if ($salaNueva && $programaId === null && ! $request->boolean('prestado')) {
            return back()->withInput()->withErrors([
                'prestado' => 'Las salas sin programa de estudio solo pueden recibir bienes prestados.',
            ]);
        }

        if ((int) $bien->estado_id === self::ESTADO_INACTIVO && ! $user->puede('bienes.inactivar')) {
            abort(403, 'Solo el coordinador o el director pueden reactivar un bien inactivo.');
        }

        $data = $request->validate($this->reglas($idsPermitidos, $bien->id), [
            'cbi.unique' => 'El código CBI ya pertenece a otro bien.',
        ]);

        DB::statement('CALL sp_actualizar_bien(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
            $bien->id,
            $data['sala_id'],
            $data['grupo_id'],
            $data['cbi'],
            $data['tipo_id'],
            $data['descripcion'],
            $data['marca_id'] ?? null,
            $data['modelo_id'] ?? null,
            $data['serie_medida'] ?? null,
            $data['estado_id'],
            $data['otras_especificaciones'] ?? null,
            Auth::id(),
        ]);

        $this->guardarPrestamo($bien->id, $request);
        $this->guardarCodigosExtra($bien->id, $request);

        return redirect()->route('bienes.index')->with('success', 'Bien actualizado correctamente.');
    }

    public function destroy($id)
    {
        $bien = $this->bienPermitido((int) $id);

        DB::statement('CALL sp_desactivar_bien(?, ?)', [
            $bien->id,
            Auth::id(),
        ]);

        return redirect()->route('bienes.index')->with('success', 'El bien pasó a estado INACTIVO.');
    }

    public function exportarExcel(Request $request, BienExcelService $excelService)
    {
        [$bienes, $nombrePrograma] = $this->consultaExportacion($request);
        $institucion = $this->institucionParaExportar();
        $metadatos   = ['programa' => $nombrePrograma] + $this->responsables($bienes);

        return $institucion === null
            ? $excelService->exportar($bienes, $metadatos, null)
            : $excelService->exportarReporte($bienes, $metadatos, $institucion);
    }

    public function exportarPdf(Request $request)
    {
        [$bienes, $nombrePrograma] = $this->consultaExportacion($request);
        $institucion = $this->institucionParaExportar();

        if ($institucion === null) {
            return view('almacen.bien.pdf-superusuario', [
                'bienes'   => $bienes,
                'fechaHoy' => now('America/Lima')->format('d/m/Y H:i'),
            ]);
        }

        $salasUnicas = $bienes->pluck('sala_nombre')->filter()->unique();
        $tituloSala  = $salasUnicas->count() === 1 ? (string) $salasUnicas->first() : $nombrePrograma;

        return view('almacen.bien.pdf', [
            'bienes'         => $bienes,
            'nombrePrograma' => $nombrePrograma,
            'tituloSala'     => $tituloSala,
            'fechaHoy'       => now('America/Lima')->format('d/m/Y'),
            'formato'        => $institucion->formatoExportacion(),
        ] + $this->responsables($bienes));
    }

    public function importarExcel(Request $request, BienExcelService $excelService)
    {
        $user          = Auth::user();
        $idsPermitidos = $user->idsProgramasPermitidos();

        abort_unless(
            $user->puede('bienes.registrar') && ! empty($idsPermitidos),
            403,
            'No tiene permisos o programas de estudio asignados para importar bienes.'
        );

        $request->validate([
            'archivo' => ['required', 'file', 'mimes:xlsx,xls,ods,csv,txt', 'max:15360'],
        ], [
            'archivo.required' => 'Debe seleccionar un archivo Excel o CSV.',
            'archivo.mimes'    => 'El archivo debe ser .xlsx, .xls, .ods o .csv.',
        ]);

        $programaId = (int) $request->input('programa_estudio_id');
        if ($programaId === 0 && count($idsPermitidos) === 1) {
            $programaId = (int) $idsPermitidos[0];
        }
        $programaId = $programaId > 0 ? $programaId : null;

        if ($programaId !== null) {
            abort_unless($user->puedeUsarPrograma($programaId), 403, 'No tiene acceso al programa de estudio seleccionado.');
        }

        $salaElegida = null;
        if ($request->filled('sala_id')) {
            $salaElegida = Sala::whereIn('programa_estudio_id', $idsPermitidos)->find((int) $request->input('sala_id'));
            if (! $salaElegida || ($programaId !== null && (int) $salaElegida->programa_estudio_id !== $programaId)) {
                return back()->withErrors(['archivo' => 'La sala de destino no pertenece al programa de estudio seleccionado.']);
            }
            $programaId ??= (int) $salaElegida->programa_estudio_id;
        }

        $resultado = $excelService->importar($request->file('archivo'), $programaId, $salaElegida, $idsPermitidos);

        $programas = implode(', ', $resultado['programas']);
        $mensaje   = "Importación completada" . ($programas !== '' ? " en {$programas}" : '')
            . ": {$resultado['creados']} bienes creados y {$resultado['actualizados']} actualizados.";

        return redirect()->route('bienes.index')->with('success', $mensaje);
    }

    public function plantillaExcel(BienExcelService $excelService)
    {
        return $excelService->descargarPlantilla();
    }

    private function responsables($bienes): array
    {
        $ids = $bienes->pluck('programa_estudio_id')->filter()->unique();
        $programa = $ids->count() === 1
            ? ProgramaEstudio::with(['coordinador', 'asistenteT1', 'asistenteT2'])->find($ids->first())
            : null;

        $coordinador = (string) $programa?->coordinador?->nombre_completo;

        $porTurno = [
            'T1' => $programa?->asistenteT1?->nombre_completo,
            'T2' => $programa?->asistenteT2?->nombre_completo,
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

        return [
            'docente'       => $coordinador,
            'cargo_docente' => $coordinador !== '' ? 'Coordinador de ' . $programa->nombre : '',
        ] + AsistentesTurno::formatear($porTurno, $sinTurno, $programa?->nombre);
    }

    private function institucionParaExportar(): ?Institucion
    {
        $user = Auth::user();

        return $user->institucionActiva();
    }

    private function baseQueryBienes(Usuario $user, ?int $institucionId, array $idsPermitidos)
    {
        return DB::table('bienes as b')
            ->join('salas as s', 'b.sala_id', '=', 's.id')
            ->leftJoin('programas_estudio as pe', 's.programa_estudio_id', '=', 'pe.id')
            ->leftJoin('instituciones as i', 'pe.institucion_id', '=', 'i.id')
            ->join('grupos as g', 'b.grupo_id', '=', 'g.id')
            ->join('tipos as t', 'b.tipo_id', '=', 't.id')
            ->join('estados as e', 'b.estado_id', '=', 'e.id')
            ->leftJoin('marcas as m', 'b.marca_id', '=', 'm.id')
            ->leftJoin('modelos as mo', 'b.modelo_id', '=', 'mo.id')
            ->whereNull('b.deleted_at')
            ->when(! ($user->esSuperusuario() && $institucionId === null), function ($q) use ($idsPermitidos) {
                $q->where(fn ($sub) => $sub->whereIn('s.programa_estudio_id', $idsPermitidos ?: [-1])->orWhereNull('s.programa_estudio_id'));
            });
    }

    private function consultaExportacion(Request $request): array
    {
        $user          = Auth::user();
        $institucionId = $user->institucionActiva()?->id;
        $idsPermitidos = $user->idsProgramasPermitidos();
        $buscar        = mb_strtoupper(trim((string) $request->input('buscar', '')), 'UTF-8');

        $bienes = $this->baseQueryBienes($user, $institucionId, $idsPermitidos)
            ->when($request->filled('programa_estudio_id'), fn ($q) => $q->where('s.programa_estudio_id', (int) $request->input('programa_estudio_id')))
            ->when($request->filled('sala_id'), fn ($q) => $q->where('b.sala_id', (int) $request->input('sala_id')))
            ->when($buscar !== '', function ($q) use ($buscar) {
                $like = '%' . $buscar . '%';
                $q->where(function ($sub) use ($like) {
                    $sub->whereRaw('UPPER(b.cbi) LIKE ?', [$like])
                        ->orWhereRaw('UPPER(b.descripcion) LIKE ?', [$like])
                        ->orWhereRaw('UPPER(s.nombre) LIKE ?', [$like])
                        ->orWhereRaw('UPPER(COALESCE(m.nombre, "")) LIKE ?', [$like])
                        ->orWhereRaw('UPPER(COALESCE(mo.nombre, "")) LIKE ?', [$like]);
                });
            })
            ->select(
                'b.id',
                'b.cbi',
                'b.descripcion',
                'b.serie_medida',
                DB::raw("TRIM(CONCAT_WS(' - ', NULLIF(b.otras_especificaciones, ''), CASE WHEN b.prestado = 1 THEN CONCAT('PRESTADO', IF(b.prestado_por IS NULL OR b.prestado_por = '', '', CONCAT(' POR: ', b.prestado_por))) END)) as otras_especificaciones"),
                'b.sala_id',
                's.nombre as sala_nombre',
                's.programa_estudio_id',
                'pe.nombre as programa_estudio_nombre',
                'i.nombre as institucion_nombre',
                'g.nombre as grupo_nombre',
                't.nombre as tipo_nombre',
                'm.nombre as marca_nombre',
                'mo.nombre as modelo_nombre',
                'b.estado_id',
                'e.nombre as estado_nombre'
            )
            ->orderBy('i.nombre')
            ->orderBy('g.nombre')
            ->orderBy('s.nombre')
            ->orderBy('b.id')
            ->get();

        $nombrePrograma = (string) ($bienes->first()->programa_estudio_nombre ?? '');
        if ($nombrePrograma === '' && ! empty($idsPermitidos)) {
            $nombrePrograma = (string) DB::table('programas_estudio')
                ->where('id', $idsPermitidos[0])
                ->value('nombre');
        }

        return [$bienes, $nombrePrograma ?: 'OFICINA DE CÓMPUTO'];
    }

    private function catalogoPermitido(string $tabla, array $idsPermitidos)
    {
        if (empty($idsPermitidos)) {
            return collect();
        }

        return DB::table("$tabla as t")
            ->leftJoin('programas_estudio as pe', 'pe.id', '=', 't.programa_estudio_id')
            ->where(fn ($q) => $q->whereIn('t.programa_estudio_id', $idsPermitidos)->orWhereNull('t.programa_estudio_id'))
            ->whereNull('t.deleted_at')
            ->orderBy('t.nombre')
            ->get(['t.id', 't.nombre', 't.programa_estudio_id', 'pe.nombre as programa_nombre']);
    }

    private function guardarPrestamo($bienId, Request $request): void
    {
        if (! $bienId) {
            return;
        }

        $prestado    = $request->boolean('prestado');
        $prestadoPor = $prestado ? trim((string) $request->input('prestado_por')) : '';

        DB::table('bienes')->where('id', $bienId)->update([
            'prestado'     => $prestado,
            'prestado_por' => $prestadoPor !== '' ? mb_strtoupper(mb_substr($prestadoPor, 0, 100), 'UTF-8') : null,
        ]);
    }

    private function guardarCodigosExtra($bienId, Request $request): void
    {
        if (! $bienId) {
            return;
        }

        $patrimonial = mb_strtoupper(trim((string) $request->input('codigo_patrimonial')), 'UTF-8');
        DB::table('bienes')->where('id', $bienId)->update([
            'codigo_patrimonial' => $patrimonial !== '' ? mb_substr($patrimonial, 0, 30) : null,
        ]);

        DB::table('bien_codigos_inventario')->where('bien_id', $bienId)->delete();

        $filas = $request->input('codigos_inv', []);
        if (! is_array($filas)) {
            return;
        }

        $insertar = [];
        foreach ($filas as $fila) {
            $anio   = (int) ($fila['anio'] ?? 0);
            $codigo = mb_strtoupper(trim((string) ($fila['codigo'] ?? '')), 'UTF-8');
            if ($anio >= 2000 && $anio <= 2099 && $codigo !== '') {
                $insertar[$anio] = [
                    'bien_id'           => $bienId,
                    'anio'              => $anio,
                    'codigo_inventario' => mb_substr($codigo, 0, 30),
                    'created_at'        => now(),
                    'updated_at'        => now(),
                ];
            }
        }

        if (! empty($insertar)) {
            DB::table('bien_codigos_inventario')->insert(array_values($insertar));
        }
    }

    private function reglas(array $idsPermitidos, ?int $ignorarId = null): array
    {
        $enCatalogo = fn (string $tabla) => Rule::exists($tabla, 'id')
            ->where(fn ($q) => $q->whereIn('programa_estudio_id', $idsPermitidos)->orWhereNull('programa_estudio_id'))
            ->whereNull('deleted_at');

        return [
            'sala_id'                => ['required', 'integer', $enCatalogo('salas')],
            'grupo_id'               => ['required', 'integer', $enCatalogo('grupos')],
            'cbi'                    => ['required', 'string', 'max:10', Rule::unique('bienes', 'cbi')->ignore($ignorarId)->whereNull('deleted_at')],
            'codigo_patrimonial'     => ['nullable', 'string', 'max:30'],
            'codigos_inv'            => ['nullable', 'array'],
            'codigos_inv.*.anio'     => ['required_with:codigos_inv.*.codigo', 'nullable', 'digits:4'],
            'codigos_inv.*.codigo'   => ['nullable', 'string', 'max:30'],
            'tipo_id'                => ['required', 'integer', $enCatalogo('tipos')],
            'descripcion'            => ['required', 'string', 'max:100'],
            'marca_id'               => ['nullable', 'integer', $enCatalogo('marcas')],
            'modelo_id'              => ['nullable', 'integer', $enCatalogo('modelos')],
            'serie_medida'           => ['nullable', 'string', 'max:100'],
            'estado_id'              => ['required', 'integer', Rule::exists('estados', 'id')->whereNull('deleted_at'), Rule::notIn([self::ESTADO_INACTIVO])],
            'otras_especificaciones' => ['nullable', 'string', 'max:100'],
            'prestado'               => ['nullable', 'boolean'],
            'prestado_por'           => ['nullable', 'string', 'max:100'],
        ];
    }

    private function bienPermitido(int $id): Bien
    {
        $bien = Bien::with('sala')->findOrFail($id);

        if ($bien->sala?->programa_estudio_id !== null) {
            abort_unless(
                Auth::user()->puedeUsarPrograma((int) $bien->sala->programa_estudio_id),
                404
            );
        }

        return $bien;
    }
}