@extends('plantilla.plantilla')

@section('title', 'SISIN - Inventario ' . $inventario->serie . '-' . $inventario->numero)
@section('titulo', 'Inventario ' . $inventario->serie . '-' . str_pad($inventario->numero, 6, '0', STR_PAD_LEFT))

@push('styles')
    <link rel="stylesheet" href="{{ asset('css/grupo.css') }}">
    <link rel="stylesheet" href="{{ asset('css/organizacion.css') }}">
    <link rel="stylesheet" href="{{ asset('css/inventario.css') }}">
@endpush

@section('contenido')
@include('organizacion._alertas')
<meta name="csrf-token" content="{{ csrf_token() }}">

<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-3">
    <a href="{{ route('inventarios.index') }}" class="btn btn-outline-secondary btn-sm">Volver</a>

    <div class="reporte-acciones">
        @if ($puedeEditar)
            <form method="POST" action="{{ route('inventarios.estado', $inventario) }}" class="d-flex gap-2 align-items-center m-0">
                @csrf @method('PATCH')
                <select name="estado_inventario" class="form-select form-select-sm" style="width: 130px;" onchange="this.form.submit()">
                    @foreach (['ABIERTO', 'CERRADO'] as $e)
                        <option value="{{ $e }}" @selected($inventario->estado_inventario === $e)>{{ $e }}</option>
                    @endforeach
                    @if ($inventario->estado_inventario === 'ANULADO')<option selected>ANULADO</option>@endif
                </select>
            </form>
        @endif
        <a href="{{ route('inventarios.exportar.pdf', $inventario) }}" target="_blank" class="btn-exp-pdf">PDF</a>
        <a href="{{ route('inventarios.exportar.excel', $inventario) }}" class="btn-exp-xls">Excel</a>
    </div>
</div>

<div class="reporte-inv">
    @php
        $claseEstado = fn (?string $n) => match (mb_strtoupper((string) $n, 'UTF-8')) {
            'NUEVO' => 'est-nuevo', 'BUENO' => 'est-bueno', 'REGULAR' => 'est-regular', 'MALO' => 'est-malo', default => 'est-otro',
        };
    @endphp

    <div class="reporte-cab">
        <div class="info-card">
            <span class="lbl">Institución</span>
            <span class="val">{{ $inventario->programaEstudio->institucion->nombre ?? '-' }}</span>
        </div>
        <div class="info-card">
            <span class="lbl">Programa de estudio</span>
            <span class="val">{{ $inventario->programaEstudio->nombre ?? '-' }}</span>
        </div>
        <div class="info-card">
            <span class="lbl">Sala</span>
            <span class="val">{{ $inventario->nombre_sala }}</span>
        </div>
        <div class="info-card">
            <span class="lbl">Fecha de entrega</span>
            <span class="val">{{ $inventario->fecha_entrega?->format('d/m/Y') ?? '-' }}</span>
        </div>
        <div class="info-card">
            <span class="lbl">Estado</span>
            <span class="val"><span class="estado-inv estado-{{ strtolower($inventario->estado_inventario) }}">{{ $inventario->estado_inventario }}</span></span>
        </div>

        <div class="info-card persona">
            <span class="lbl">Coordinador</span>
            <span class="val">{{ $inventario->nombre_coordinador ?: 'Sin asignar' }}</span>
        </div>
        <div class="info-card persona">
            <span class="lbl">Asistente <span class="chip-turno t1">T1 · Diurno</span></span>
            <span class="val {{ empty($asistentes['T1']) ? 'vacio' : '' }}">{{ $asistentes['T1'] ?: 'Sin asignar' }}</span>
        </div>
        <div class="info-card persona">
            <span class="lbl">Asistente <span class="chip-turno t2">T2 · Nocturno</span></span>
            <span class="val {{ empty($asistentes['T2']) ? 'vacio' : '' }}">{{ $asistentes['T2'] ?: 'Sin asignar' }}</span>
        </div>
        @if (empty($asistentes['T1']) && empty($asistentes['T2']) && ! empty($asistentesSinTurno))
            <div class="info-card persona">
                <span class="lbl">Asistentes del programa <span class="chip-turno">Sin turno</span></span>
                <span class="val">{{ implode(' / ', $asistentesSinTurno) }}</span>
            </div>
        @endif
    </div>

    <div class="reporte-seccion">DETALLE DE BIENES <span class="reporte-seccion-total">{{ $totalEnServicio }} en servicio</span></div>

    @if ($grupos->isNotEmpty())
        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3 px-1" id="barraTabsInventario">
            <div class="d-flex align-items-center gap-2">
                <button type="button" class="btn btn-sm btn-primary text-nowrap" id="btnTabPC">
                    Estaciones PC <span class="badge bg-dark ms-1" id="countPC">0</span>
                </button>
                <button type="button" class="btn btn-sm btn-outline-secondary text-nowrap" id="btnTabOtros">
                    Otros Equipos <span class="badge bg-dark ms-1" id="countOtros">0</span>
                </button>
            </div>
            <small class="text-muted" id="textoResumenPag"></small>
        </div>
    @endif

    @forelse ($grupos as $nombreGrupo => $items)
        @php
            $esPC = (bool) preg_match('/^PC\s*\d+/i', trim((string) $nombreGrupo));
            $tipoGrupo = $esPC ? 'PC' : 'OTROS';
        @endphp

        <div class="reporte-grupo js-grupo-header" data-tipo="{{ $tipoGrupo }}" data-grupo-idx="{{ $loop->index }}">
            <span>GRUPO: {{ $nombreGrupo }}</span>
            <span class="chip-cant">{{ $items->count() }}</span>
        </div>
        <div class="table-responsive table-sisin-wrapper tabla-detalle js-grupo-tabla" data-tipo="{{ $tipoGrupo }}" data-grupo-idx="{{ $loop->index }}">
            <table class="table table-sisin tabla-fija-inv align-middle mb-0">
                <thead>
                    <tr>
                        <th class="col-n">N°</th><th>N° DRELM</th><th>CBI</th><th>Descripción</th><th>Marca</th><th>Modelo</th>
                        <th>Serie / Medida</th><th class="text-center">Estado</th><th>Otras especificaciones</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($items as $d)
                        <tr class="fila-bien-inv" data-grupo-idx="{{ $loop->parent->index }}">
                            <td class="col-n">{{ $loop->iteration }}</td>
                            <td>
                                @if ($puedeEditar && $inventario->estaAbierto())
                                    <input type="text" class="js-drelm" maxlength="10" value="{{ $d->nro_drelm }}"
                                           data-url="{{ route('inventarios.detalle.drelm', $d) }}" data-token="{{ csrf_token() }}">
                                @else
                                    {{ $d->nro_drelm ?: '-' }}
                                @endif
                            </td>
                            <td class="text-fecha fw-bold">{{ $d->cbi }}</td>
                            <td>{{ $d->descripcion }}</td>
                            <td>{{ $d->nombre_marca ?: 'S/M' }}</td>
                            <td>{{ $d->nombre_modelo ?: 'S/M' }}</td>
                            <td>{{ $d->serie_medida ?: 'S/SERIE' }}</td>
                            <td class="text-center"><span class="est {{ $claseEstado($d->nombre_estado) }}">{{ $d->nombre_estado ?: '-' }}</span></td>
                            <td>{{ $d->otras_especificaciones ?: '-' }}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    @empty
        <p class="text-center text-muted py-3">Este inventario no tiene bienes en servicio.</p>
    @endforelse

    <div id="paginacionInventario" class="d-flex justify-content-end align-items-center mt-3 mb-2">
        <div class="btn-group btn-group-sm" id="botonesPagInventario"></div>
    </div>

    @if ($grupos->isNotEmpty())
        <div class="reporte-total"><strong>Total de bienes en servicio: {{ $totalEnServicio }}</strong></div>
    @endif

    <div class="reporte-seccion fuera">BIENES FUERA DE SERVICIO <span class="reporte-seccion-total">{{ $fueraDeServicio->count() }}</span></div>
    @if ($fueraDeServicio->isEmpty())
        <p class="text-center text-muted py-2">No existen bienes deshabilitados en esta sala.</p>
    @else
        <div class="table-responsive table-sisin-wrapper tabla-detalle">
            <table class="table table-sisin align-middle mb-0">
                <thead>
                    <tr><th class="col-n">N°</th><th>Grupo</th><th>CBI</th><th>Descripción</th><th>Marca</th><th>Modelo</th><th>Serie / Medida</th><th>Otras especificaciones</th></tr>
                </thead>
                <tbody>
                    @foreach ($fueraDeServicio as $d)
                        <tr>
                            <td class="col-n">{{ $loop->iteration }}</td>
                            <td>{{ $d->nombre_grupo ?: '-' }}</td>
                            <td class="text-fecha fw-bold">{{ $d->cbi }}</td>
                            <td>{{ $d->descripcion }}</td>
                            <td>{{ $d->nombre_marca ?: 'S/M' }}</td>
                            <td>{{ $d->nombre_modelo ?: 'S/M' }}</td>
                            <td>{{ $d->serie_medida ?: 'S/SERIE' }}</td>
                            <td>{{ $d->otras_especificaciones ?: '-' }}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
        <div class="reporte-total">Total de bienes fuera de servicio: {{ $fueraDeServicio->count() }}</div>
    @endif

    <div class="reporte-obs"><strong>Observaciones:</strong> {{ $inventario->observacion ?: '-' }}</div>
</div>
@endsection

@push('scripts')
<script src="{{ asset('js/inventario.js') }}"></script>
@endpush