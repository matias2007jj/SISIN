<?php

namespace App\Http\Controllers;

use App\Models\Inventario;
use App\Models\InventarioDetalle;
use App\Models\ProgramaEstudio;
use App\Models\Sala;
use App\Services\BienExcelService;
use App\Services\InventarioService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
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

        // Datos para el formulario "Nuevo inventario" (programas y salas a los que el usuario tiene acceso)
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

        return view('almacen.inventario.show', [
            'inventario'      => $inventario,
            'grupos'          => $enServicio->groupBy(fn ($d) => $d->nombre_grupo ?: 'SIN GRUPO')->sortKeys(),
            'fueraDeServicio' => $fueraDeServicio,
            'totalEnServicio' => $enServicio->count(),
            'puedeEditar'     => Auth::user()->puede('inventarios.registrar'),
        ]);
    }

    /** Bienes de una sala (vista previa del formulario "Nuevo inventario"). */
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

        return view('almacen.inventario.pdf', [
            'inventario'      => $inventario,
            'grupos'          => $enServicio->groupBy(fn ($d) => $d->nombre_grupo ?: 'SIN GRUPO')->sortKeys(),
            'fueraDeServicio' => $fueraDeServicio,
            'totalEnServicio' => $enServicio->count(),
            'formato'         => $inventario->programaEstudio->institucion->formatoExportacion(),
        ]);
    }

    public function exportarExcel(Inventario $inventario, BienExcelService $excelService)
    {
        $this->autorizar($inventario);

        $inventario->load(['programaEstudio.institucion', 'detalles']);

        $bienes = $inventario->detalles
            ->sortBy([['nombre_grupo', 'asc'], ['cbi', 'asc']])
            ->map(fn ($d) => (object) [
                'cbi'                    => $d->cbi,
                'descripcion'            => $d->descripcion,
                'marca_nombre'           => $d->nombre_marca,
                'modelo_nombre'          => $d->nombre_modelo,
                'serie_medida'           => $d->serie_medida,
                'estado_id'              => $d->estado_id,
                'otras_especificaciones' => $d->otras_especificaciones,
                'sala_nombre'            => $inventario->nombre_sala,
            ])
            ->values();

        $responsables = collect([$inventario->nombre_asistente_t1, $inventario->nombre_asistente_t2])
            ->filter()->implode(' / ');

        return $excelService->exportar($bienes, [
            'programa'     => $inventario->nombre_sala,
            'fecha'        => $inventario->fecha_entrega?->format('d/m/Y'),
            'docente'      => $inventario->nombre_coordinador,
            'responsables' => $responsables,
        ], $inventario->programaEstudio->institucion);
    }

    /** [en servicio, fuera de servicio]: los bienes con estado INACTIVO se listan aparte. */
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
