@extends('plantilla.plantilla')

@section('title', 'SISIN - Toma de Inventario')
@section('titulo', 'Toma de Inventario')
@section('boton', 'Nuevo inventario')
@section('modal_id', 'modalInventario')

@push('styles')
    <link rel="stylesheet" href="{{ asset('css/grupo.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modal.css') }}">
    <link rel="stylesheet" href="{{ asset('css/organizacion.css') }}">
    <link rel="stylesheet" href="{{ asset('css/inventario.css') }}?v=5">
@endpush

@section('contenido')
@include('organizacion._alertas')
@php $global = auth()->user()->esSuperusuario() && ! auth()->user()->institucionActiva(); @endphp

<div class="row g-3 align-items-center justify-content-between mb-4">
    <div class="col-12 col-md-6 col-lg-5">
        <div class="input-group search-toolbar">
            <input type="text" id="inputBuscar" class="form-control text-uppercase" placeholder="Filtrar por programa, sala o número..." autocomplete="off">
            <button type="button" class="btn btn-link text-muted pe-1 d-none" id="btnLimpiarBuscar">&times;</button>
        </div>
    </div>
    <div class="col-12 col-md-6 text-md-end">
        <span class="badge-count">Total Registros: <span id="contadorRegistros">{{ count($inventarios) }}</span></span>
    </div>
</div>

<div class="table-responsive table-sisin-wrapper">
    <table class="table table-sisin align-middle" id="tablaRegistros">
        <thead>
            <tr>
                @if ($global)<th>Institución</th>@endif
                <th>Programa de Estudio</th>
                <th>Serie - N°</th>
                <th>Sala</th>
                <th>Fecha entrega</th>
                <th class="text-center">Bienes</th>
                <th class="text-center">Estado</th>
                <th class="text-center">Acciones</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($inventarios as $inv)
                <tr class="fila-link" data-href="{{ route('inventarios.show', $inv) }}">
                    @if ($global)<td class="text-fecha">{{ $inv->programaEstudio->institucion->nombre ?? '-' }}</td>@endif
                    <td>{{ $inv->programaEstudio->nombre ?? '-' }}</td>
                    <td class="text-fecha">{{ $inv->serie }}-{{ str_pad($inv->numero, 6, '0', STR_PAD_LEFT) }}</td>
                    <td>{{ $inv->nombre_sala }}</td>
                    <td class="text-fecha">{{ $inv->fecha_entrega?->format('d/m/Y') ?? '-' }}</td>
                    <td class="text-center"><span class="badge-programa">{{ $inv->detalles_count }}</span></td>
                    <td class="text-center"><span class="estado-inv estado-{{ strtolower($inv->estado_inventario) }}">{{ $inv->estado_inventario }}</span></td>
                    <td class="text-center">
                        <a href="{{ route('inventarios.show', $inv) }}" class="btn btn-outline-warning btn-action-icon">Ver</a>
                    </td>
                </tr>
            @empty
                <tr id="rowSinDatos">
                    <td colspan="{{ $global ? 8 : 7 }}" class="text-center py-5">
                        <h6 class="text-white fw-bold mb-1">No hay inventarios registrados</h6>
                        <p class="text-muted fs-7 mb-0">Esta institución todavía no tiene tomas de inventario.</p>
                    </td>
                </tr>
            @endforelse
        </tbody>
    </table>
</div>
@endsection

@section('modales')
@if ($puedeCrear)
@php $global = auth()->user()->esSuperusuario() && ! auth()->user()->institucionActiva(); @endphp
<div class="modal fade" id="modalInventario" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-inv-amplio">
        <div class="modal-content border-0 bg-transparent">
            <div class="mi-modal">
                <form id="formInventario" method="POST" action="{{ route('inventarios.store') }}"
                      data-url-bienes="{{ route('inventarios.sala.bienes', ['sala' => '__ID__']) }}">
                    @csrf

                    <div class="modal-header">
                        <div class="titulo">
                            <span class="punto"></span>
                            <h2>Nuevo inventario</h2>
                        </div>
                        <button type="button" class="cerrar" data-bs-dismiss="modal" aria-label="Cerrar">&times;</button>
                    </div>

                    <div class="modal-body">
                        <div class="row g-4 align-items-stretch">
                            {{-- COLUMNA IZQUIERDA: DATOS GENERALES + RESPONSABLES COMPACTOS --}}
                            <div class="col-12 col-lg-4">
                                <div class="panel-datos-inv h-100">
                                    <p class="asignaciones-titulo mb-3">Datos generales</p>

                                    <div class="row g-2">
                                        <div class="col-12">
                                            <div class="campo mb-2">
                                                <label for="inv_programa">Programa de estudio</label>
                                                <select id="inv_programa" name="programa_estudio_id" required>
                                                    @if ($programas->count() > 1)<option value="">Seleccione...</option>@endif
                                                    @foreach ($programas as $pr)
                                                        <option value="{{ $pr->id }}"
                                                                data-coordinador="{{ $pr->coordinador?->nombre_completo }}"
                                                                data-t1="{{ $pr->asistenteT1?->nombre_completo }}"
                                                                data-t2="{{ $pr->asistenteT2?->nombre_completo }}"
                                                                @selected((int) old('programa_estudio_id') === $pr->id)>
                                                            {{ $global ? ($pr->institucion->nombre ?? '') . ' - ' : '' }}{{ $pr->nombre }}
                                                        </option>
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="campo mb-2">
                                                <label for="inv_sala">Sala</label>
                                                <select id="inv_sala" name="sala_id" required>
                                                    <option value="">Seleccione una sala...</option>
                                                    @foreach ($programas as $pr)
                                                        @foreach ($pr->salas as $sala)
                                                            <option value="{{ $sala->id }}" data-programa="{{ $pr->id }}" @selected((int) old('sala_id') === $sala->id)>{{ $sala->nombre }}</option>
                                                        @endforeach
                                                    @endforeach
                                                </select>
                                            </div>
                                        </div>

                                        <div class="col-6">
                                            <div class="campo mb-2">
                                                <label for="inv_serie">Inventario (año)</label>
                                                <input type="text" id="inv_serie" name="serie" maxlength="4" inputmode="numeric" pattern="[0-9]{4}" value="{{ old('serie', date('Y')) }}" required>
                                            </div>
                                        </div>

                                        <div class="col-6">
                                            <div class="campo mb-2">
                                                <label for="inv_fecha">Fecha de entrega</label>
                                                <input type="date" id="inv_fecha" name="fecha_entrega" value="{{ old('fecha_entrega') }}">
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="campo mb-2">
                                                <label for="inv_estado">Estado</label>
                                                <select id="inv_estado" name="estado_inventario">
                                                    <option value="ABIERTO">ABIERTO</option>
                                                    <option value="CERRADO">CERRADO</option>
                                                </select>
                                            </div>
                                        </div>

                                        <div class="col-12">
                                            <div class="campo mb-2">
                                                <label for="inv_obs">Observación</label>
                                                <input type="text" id="inv_obs" name="observacion" maxlength="500" placeholder="Ingrese una observación" value="{{ old('observacion') }}">
                                            </div>
                                        </div>
                                    </div>

                                    {{-- TARJETA RESUMEN DE RESPONSABLES --}}
                                    <div class="tarjeta-responsables-inv mt-2">
                                        <span class="resp-titulo">Responsables asignados</span>
                                        <div class="resp-fila">
                                            <span class="resp-rol">Coordinador</span>
                                            <input type="text" id="inv_coordinador" class="resp-valor" placeholder="Sin asignar" readonly>
                                        </div>
                                        <div class="resp-fila">
                                            <span class="resp-rol">Asistente T1</span>
                                            <input type="text" id="inv_t1" class="resp-valor" placeholder="Sin asignar" readonly>
                                        </div>
                                        <div class="resp-fila">
                                            <span class="resp-rol">Asistente T2</span>
                                            <input type="text" id="inv_t2" class="resp-valor" placeholder="Sin asignar" readonly>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            {{-- COLUMNA DERECHA: BIENES DEL INVENTARIO A ALTURA COMPLETA --}}
                            <div class="col-12 col-lg-8 d-flex flex-column">
                                <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-2">
                                    <p class="asignaciones-titulo mb-0">
                                        Bienes del inventario <span id="invCantidad" class="badge-programa ms-1"></span>
                                    </p>
                                    <input type="text" id="buscarBienModal" class="form-control form-control-sm buscador-bienes-modal"
                                           placeholder="Buscar CBI, descripción o serie..." autocomplete="off">
                                </div>

                                <div class="table-responsive tabla-bienes-inv flex-grow-1">
                                    <table class="table table-sisin align-middle mb-0">
                                        <thead>
                                            <tr>
                                                <th>Grupo</th>
                                                <th>CBI</th>
                                                <th>Descripción</th>
                                                <th>Marca</th>
                                                <th>Modelo</th>
                                                <th>Serie / Medida</th>
                                                <th>Otras especificaciones</th>
                                            </tr>
                                        </thead>
                                        <tbody id="invBienes">
                                            <tr><td colspan="7" class="text-center text-muted py-4">Seleccione una sala para cargar automáticamente sus bienes.</td></tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-cancelar" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-guardar">Guardar</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
@endif
@endsection

@push('scripts')
<script src="{{ asset('js/organizacion.js') }}"></script>
<script src="{{ asset('js/inventario.js') }}"></script>
<script>
document.addEventListener('DOMContentLoaded', () => {
    const inputFiltro = document.getElementById('buscarBienModal');
    const tbodyBienes = document.getElementById('invBienes');
    const selectSala = document.getElementById('inv_sala');

    if (inputFiltro && tbodyBienes) {
        inputFiltro.addEventListener('input', () => {
            const q = inputFiltro.value.trim().toUpperCase();
            tbodyBienes.querySelectorAll('tr').forEach((tr) => {
                if (tr.children.length <= 1) return;
                const coincide = !q || tr.textContent.toUpperCase().includes(q);
                tr.classList.toggle('d-none', !coincide);
            });
        });
    }

    if (selectSala && inputFiltro) {
        selectSala.addEventListener('change', () => {
            inputFiltro.value = '';
        });
    }
});
</script>
@if ($errors->any() && $puedeCrear)
<script>document.addEventListener('DOMContentLoaded', () => new bootstrap.Modal(document.getElementById('modalInventario')).show());</script>
@endif
@endpush