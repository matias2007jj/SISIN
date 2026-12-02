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
    <div class="reporte-cab">
        <div><strong>Institución:</strong> <span>{{ $inventario->programaEstudio->institucion->nombre ?? '-' }}</span></div>
        <div><strong>Programa:</strong> <span>{{ $inventario->programaEstudio->nombre ?? '-' }}</span></div>
        <div><strong>Sala:</strong> <span>{{ $inventario->nombre_sala }}</span></div>
        <div><strong>Fecha de entrega:</strong> <span>{{ $inventario->fecha_entrega?->format('d/m/Y') ?? '-' }}</span></div>
        <div><strong>Coordinador:</strong> <span>{{ $inventario->nombre_coordinador ?: '-' }}</span></div>
        <div><strong>Asistente T1:</strong> <span>{{ $inventario->nombre_asistente_t1 ?: '-' }}</span></div>
        <div><strong>Asistente T2:</strong> <span>{{ $inventario->nombre_asistente_t2 ?: '-' }}</span></div>
        <div><strong>Estado:</strong> <span class="estado-inv estado-{{ strtolower($inventario->estado_inventario) }}">{{ $inventario->estado_inventario }}</span></div>
    </div>

    <div class="reporte-seccion">DETALLE DE BIENES</div>

    @forelse ($grupos as $nombreGrupo => $items)
        <div class="reporte-grupo">GRUPO: {{ $nombreGrupo }}</div>
        <div class="table-responsive table-sisin-wrapper">
            <table class="table table-sisin align-middle mb-0">
                <thead>
                    <tr>
                        <th>N° DRELM</th><th>CBI</th><th>Descripción</th><th>Marca</th><th>Modelo</th>
                        <th>Serie / Medida</th><th>Estado</th><th>Otras especificaciones</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($items as $d)
                        <tr>
                            <td>
                                @if ($puedeEditar && $inventario->estaAbierto())
                                    <input type="text" class="js-drelm" maxlength="10" value="{{ $d->nro_drelm }}"
                                           data-url="{{ route('inventarios.detalle.drelm', $d) }}" data-token="{{ csrf_token() }}">
                                @else
                                    {{ $d->nro_drelm ?: '-' }}
                                @endif
                            </td>
                            <td class="text-fecha">{{ $d->cbi }}</td>
                            <td>{{ $d->descripcion }}</td>
                            <td>{{ $d->nombre_marca ?: '-' }}</td>
                            <td>{{ $d->nombre_modelo ?: '-' }}</td>
                            <td>{{ $d->serie_medida ?: '-' }}</td>
                            <td>{{ $d->nombre_estado ?: '-' }}</td>
                            <td>{{ $d->otras_especificaciones ?: '-' }}</td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
        <div class="reporte-total">Total de bienes: {{ $items->count() }}</div>
    @empty
        <p class="text-center text-muted py-3">Este inventario no tiene bienes en servicio.</p>
    @endforelse
    @if ($grupos->isNotEmpty())
        <div class="reporte-total"><strong>Total de bienes en servicio: {{ $totalEnServicio }}</strong></div>
    @endif

    <div class="reporte-seccion fuera">BIENES FUERA DE SERVICIO</div>
    @if ($fueraDeServicio->isEmpty())
        <p class="text-center text-muted py-2">No existen bienes deshabilitados en esta sala.</p>
    @else
        <div class="table-responsive table-sisin-wrapper">
            <table class="table table-sisin align-middle mb-0">
                <thead>
                    <tr><th>Grupo</th><th>CBI</th><th>Descripción</th><th>Marca</th><th>Modelo</th><th>Serie / Medida</th><th>Otras especificaciones</th></tr>
                </thead>
                <tbody>
                    @foreach ($fueraDeServicio as $d)
                        <tr>
                            <td>{{ $d->nombre_grupo ?: '-' }}</td>
                            <td class="text-fecha">{{ $d->cbi }}</td>
                            <td>{{ $d->descripcion }}</td>
                            <td>{{ $d->nombre_marca ?: '-' }}</td>
                            <td>{{ $d->nombre_modelo ?: '-' }}</td>
                            <td>{{ $d->serie_medida ?: '-' }}</td>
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
