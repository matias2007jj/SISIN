@extends('plantilla.plantilla')

@section('title', 'SISIN - Inventario ' . $inventario->serie . '-' . $inventario->numero)
@section('titulo', 'Inventario ' . $inventario->serie . '-' . str_pad($inventario->numero, 6, '0', STR_PAD_LEFT))

@push('styles')
    <link rel="stylesheet" href="{{ asset('css/grupo.css') }}">
    <link rel="stylesheet" href="{{ asset('css/organizacion.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modal.css') }}">
    <link rel="stylesheet" href="{{ asset('css/inventario.css') }}">
    <style>
        .fila-verificada {
            background-color: rgba(25, 135, 84, 0.16) !important;
        }
        .fila-resaltada-auditoria {
            outline: 2px solid #20c997;
            transition: background-color 0.4s ease;
        }
        .badge-auditoria {
            font-size: 0.85rem !important;
            padding: 0.42em 0.78em !important;
            font-weight: 600;
            letter-spacing: 0.3px;
            white-space: nowrap;
        }
    </style>
@endpush

@section('contenido')
@include('organizacion._alertas')
<meta name="csrf-token" content="{{ csrf_token() }}">

@php
    $totalInventario = $inventario->detalles->count();
    $cantidadVerificados = count($verificados);
    $cantidadFaltantes = max(0, $totalInventario - $cantidadVerificados);
    $porcentajeVerif = $totalInventario > 0 ? round(($cantidadVerificados / $totalInventario) * 100) : 0;
@endphp

<div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-3">
    <a href="{{ route('inventarios.index') }}" class="btn btn-outline-secondary btn-sm">Volver</a>

    <div class="reporte-acciones">
        @if ($puedeEditar && $inventario->estaAbierto())
            <button type="button" class="btn btn-primary btn-sm px-3" data-bs-toggle="modal" data-bs-target="#modalAuditoriaInventario">
                Modo Auditoría (Escanear)
            </button>
        @endif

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
        <a href="{{ route('inventarios.exportar.auditoria', $inventario) }}" target="_blank" class="btn btn-outline-warning btn-sm">Acta Auditoría</a>
        <a href="{{ route('inventarios.exportar.pdf', $inventario) }}" target="_blank" class="btn-exp-pdf">PDF</a>
        <a href="{{ route('inventarios.exportar.excel', $inventario) }}" class="btn-exp-xls">Excel</a>
    </div>
</div>

<div class="p-3 mb-3 rounded border border-secondary bg-dark">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-2">
        <span class="small fw-bold text-uppercase text-white">Avance de verificación física</span>
        <div class="d-flex flex-wrap align-items-center gap-2">
            <div class="btn-group btn-group-sm" role="group" id="filtroEstadoAuditoria">
                <button type="button" class="btn btn-light active" data-filtro="TODOS">
                    Todos ({{ $totalInventario }})
                </button>
                <button type="button" class="btn btn-outline-success" data-filtro="VERIFICADOS">
                    Verificados (<span id="btnCountVerificados">{{ $cantidadVerificados }}</span>)
                </button>
                <button type="button" class="btn btn-outline-danger" data-filtro="FALTANTES">
                    Faltantes (<span id="btnCountFaltantes">{{ $cantidadFaltantes }}</span>)
                </button>
            </div>
            <span class="small fw-bold text-success ms-2">
                <span id="contadorVerificadosInv">{{ $cantidadVerificados }}</span> / {{ $totalInventario }} (<span id="porcentajeVerificadosInv">{{ $porcentajeVerif }}</span>%)
            </span>
        </div>
    </div>
    <div class="progress" style="height: 8px; background-color: #212529;">
        <div id="barraProgresoAuditoria" class="progress-bar bg-success" role="progressbar" style="width: {{ $porcentajeVerif }}%;"></div>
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
                        <th>Serie / Medida</th><th class="text-center">Estado</th><th>Otras especificaciones</th><th class="text-center" style="min-width: 115px;">Auditoría</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($items as $d)
                        @php $verif = $verificados[$d->id] ?? null; @endphp
                        <tr class="fila-bien-inv {{ $verif ? 'fila-verificada' : '' }}"
                            data-grupo-idx="{{ $loop->parent->index }}"
                            data-tipo="{{ $tipoGrupo }}"
                            data-detalle-id="{{ $d->id }}"
                            data-verificado="{{ $verif ? '1' : '0' }}"
                            data-cbi="{{ $d->cbi }}">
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
                            <td class="text-center celda-auditoria">
                                @if ($verif)
                                    <span class="badge bg-success badge-auditoria" title="Verificado por {{ $verif['por'] }}">{{ $verif['hora'] }}</span>
                                @else
                                    <span class="badge bg-secondary badge-auditoria">Pendiente</span>
                                @endif
                            </td>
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
        <div class="table-responsive table-sisin-wrapper tabla-detalle" id="tablaFueraServicioInv">
            <table class="table table-sisin align-middle mb-0">
                <thead>
                    <tr><th class="col-n">N°</th><th>Grupo</th><th>CBI</th><th>Descripción</th><th>Marca</th><th>Modelo</th><th>Serie / Medida</th><th>Otras especificaciones</th><th class="text-center" style="min-width: 115px;">Auditoría</th></tr>
                </thead>
                <tbody>
                    @foreach ($fueraDeServicio as $d)
                        @php $verif = $verificados[$d->id] ?? null; @endphp
                        <tr class="{{ $verif ? 'fila-verificada' : '' }}" data-detalle-id="{{ $d->id }}" data-verificado="{{ $verif ? '1' : '0' }}" data-cbi="{{ $d->cbi }}">
                            <td class="col-n">{{ $loop->iteration }}</td>
                            <td>{{ $d->nombre_grupo ?: '-' }}</td>
                            <td class="text-fecha fw-bold">{{ $d->cbi }}</td>
                            <td>{{ $d->descripcion }}</td>
                            <td>{{ $d->nombre_marca ?: 'S/M' }}</td>
                            <td>{{ $d->nombre_modelo ?: 'S/M' }}</td>
                            <td>{{ $d->serie_medida ?: 'S/SERIE' }}</td>
                            <td>{{ $d->otras_especificaciones ?: '-' }}</td>
                            <td class="text-center celda-auditoria">
                                @if ($verif)
                                    <span class="badge bg-success badge-auditoria" title="Verificado por {{ $verif['por'] }}">{{ $verif['hora'] }}</span>
                                @else
                                    <span class="badge bg-secondary badge-auditoria">Pendiente</span>
                                @endif
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
        <div class="reporte-total">Total de bienes fuera de servicio: {{ $fueraDeServicio->count() }}</div>
    @endif

    <div class="reporte-obs"><strong>Observaciones:</strong> {{ $inventario->observacion ?: '-' }}</div>
</div>

@if ($puedeEditar && $inventario->estaAbierto())
<div class="modal fade" id="modalAuditoriaInventario" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content mi-modal">
            <div class="modal-header">
                <div class="titulo">
                    <span class="punto"></span>
                    <h2>Auditoría en Vivo - {{ $inventario->nombre_sala }}</h2>
                </div>
                <button type="button" class="cerrar" data-bs-dismiss="modal">&times;</button>
            </div>

            <div class="modal-body">
                <div class="p-2 mb-3 rounded border border-secondary bg-dark">
                    <div class="d-flex justify-content-between align-items-center">
                        <div class="small">
                            <strong class="text-white d-block">Vincular celular como escáner</strong>
                            <span class="text-muted" id="estadoRemotoAuditoria">Apagado (pistola USB o cámara local)</span>
                        </div>
                        <div class="form-check form-switch m-0">
                            <input class="form-check-input" type="checkbox" role="switch" id="switchRemotoAuditoria" style="width: 2.6em; height: 1.35em; cursor: pointer;">
                        </div>
                    </div>

                    <div id="cajaPinAuditoria" class="mt-2 pt-2 border-top border-secondary d-none">
                        <div class="d-flex align-items-center justify-content-between gap-2">
                            <label for="inputPinAuditoria" class="small text-warning mb-0 fw-semibold">
                                PIN de vinculación (4 dígitos):
                            </label>
                            <input type="text" id="inputPinAuditoria" maxlength="4" inputmode="numeric"
                                class="form-control form-control-sm text-center fw-bold text-warning bg-black border-warning"
                                style="width: 95px; letter-spacing: 3px; font-size: 1rem;">
                        </div>
                        <small class="text-muted d-block mt-1" style="font-size: 0.75rem;">
                            Usa este mismo PIN en tu celular para auditar sin cruzarte con otros asistentes.
                        </small>
                    </div>
                </div>

                <div class="campo mb-3">
                    <label for="inputCodigoAuditoria">Escanear CBI, Código Patrimonial o Sticker</label>
                    <div class="d-flex gap-2">
                        <input type="text" id="inputCodigoAuditoria" class="text-uppercase" placeholder="Escanea o escribe y presiona Enter..." autocomplete="off">
                        <button type="button" id="btnCamaraAuditoria" class="btn btn-outline-primary text-nowrap">
                            Cámara
                        </button>
                    </div>
                </div>

                <div id="contenedorCamaraAuditoria" class="mb-3 d-none text-center">
                    <div id="readerAuditoria" style="width: 100%; border-radius: 8px; overflow: hidden; border: 1px solid #495057;"></div>
                    <small class="text-muted d-block mt-1">Apunta la cámara al código de barras o QR</small>
                </div>

                <div id="feedbackAuditoria"></div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-cancelar" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>
@endif
@endsection

@push('scripts')
<script src="{{ asset('js/inventario.js') }}"></script>
<script src="https://unpkg.com/html5-qrcode@2.3.8/html5-qrcode.min.js"></script>
<script>
document.addEventListener('DOMContentLoaded', () => {
    const modalAuditoria      = document.getElementById('modalAuditoriaInventario');
    const inputCodAuditoria   = document.getElementById('inputCodigoAuditoria');
    const btnCamaraAuditoria  = document.getElementById('btnCamaraAuditoria');
    const contCamaraAuditoria = document.getElementById('contenedorCamaraAuditoria');
    const feedbackAuditoria   = document.getElementById('feedbackAuditoria');
    const switchRemotoAud     = document.getElementById('switchRemotoAuditoria');
    const estadoRemotoAud     = document.getElementById('estadoRemotoAuditoria');
    const cajaPinAuditoria    = document.getElementById('cajaPinAuditoria');
    const inputPinAuditoria   = document.getElementById('inputPinAuditoria');
    const csrfToken           = document.querySelector('meta[name="csrf-token"]')?.content || '';
    const totalInventario     = {{ $totalInventario }};

    let html5QrAuditoria      = null;
    let camaraAudActiva       = false;
    let bloqueoAuditoria      = false;
    let timerRemotoAuditoria  = null;
    let tokenRemotoAuditoria  = null;
    let filtroAuditoriaActual = 'TODOS';

    function aplicarFiltroAuditoria(modo) {
        filtroAuditoriaActual = modo;
        const filas = document.querySelectorAll('tr[data-detalle-id]');

        filas.forEach((tr) => {
            const esVerif = tr.dataset.verificado === '1';
            if (modo === 'TODOS') {
                tr.style.display = '';
            } else if (modo === 'VERIFICADOS') {
                tr.style.display = esVerif ? '' : 'none';
            } else if (modo === 'FALTANTES') {
                tr.style.display = !esVerif ? '' : 'none';
            }
        });

        const headers = document.querySelectorAll('.js-grupo-header');
        const tablas  = document.querySelectorAll('.js-grupo-tabla');

        if (modo === 'TODOS') {
            document.getElementById('btnTabPC')?.click();
        } else {
            headers.forEach((h) => {
                const idx = h.dataset.grupoIdx;
                const tabla = document.querySelector(`.js-grupo-tabla[data-grupo-idx="${idx}"]`);
                if (!tabla) return;
                const visibles = Array.from(tabla.querySelectorAll('tbody tr[data-detalle-id]'))
                    .filter((r) => r.style.display !== 'none').length;
                h.style.display = visibles > 0 ? '' : 'none';
                tabla.style.display = visibles > 0 ? '' : 'none';
            });
        }
    }

    document.querySelectorAll('#filtroEstadoAuditoria button[data-filtro]').forEach((btn) => {
        btn.addEventListener('click', () => {
            document.querySelectorAll('#filtroEstadoAuditoria button').forEach((b) => {
                b.classList.remove('active', 'btn-light', 'btn-success', 'btn-danger');
                if (b.dataset.filtro === 'TODOS') b.classList.add('btn-outline-light');
                if (b.dataset.filtro === 'VERIFICADOS') b.classList.add('btn-outline-success');
                if (b.dataset.filtro === 'FALTANTES') b.classList.add('btn-outline-danger');
            });

            btn.classList.add('active');
            btn.classList.remove('btn-outline-light', 'btn-outline-success', 'btn-outline-danger');
            if (btn.dataset.filtro === 'TODOS') btn.classList.add('btn-light');
            if (btn.dataset.filtro === 'VERIFICADOS') btn.classList.add('btn-success');
            if (btn.dataset.filtro === 'FALTANTES') btn.classList.add('btn-danger');

            aplicarFiltroAuditoria(btn.dataset.filtro);
        });
    });

    function beepAuditoria(ok = true) {
        try {
            const ctx = new (window.AudioContext || window.webkitAudioContext)();
            const osc = ctx.createOscillator();
            osc.type = ok ? 'sine' : 'sawtooth';
            osc.frequency.setValueAtTime(ok ? 1050 : 280, ctx.currentTime);
            osc.connect(ctx.destination);
            osc.start();
            osc.stop(ctx.currentTime + (ok ? 0.12 : 0.25));
        } catch (e) {}
    }

    function generarPinAuditoria() {
        return String(Math.floor(1000 + Math.random() * 9000));
    }

    async function enviarCodigoRemotoAuditoria(codigo) {
        const canal = (inputPinAuditoria?.value || '').trim();
        if (!switchRemotoAud?.checked || canal.length !== 4) return;
        try {
            await fetch("{{ route('bienes.escaneo.remoto.enviar') }}", {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Accept': 'application/json',
                    'X-CSRF-TOKEN': csrfToken
                },
                body: JSON.stringify({ codigo, canal })
            });
        } catch (e) {}
    }

    function actualizarProgresoAuditoria(totalVerif) {
        const spanCont  = document.getElementById('contadorVerificadosInv');
        const spanPorc  = document.getElementById('porcentajeVerificadosInv');
        const btnVerif  = document.getElementById('btnCountVerificados');
        const btnFalt   = document.getElementById('btnCountFaltantes');
        const barra     = document.getElementById('barraProgresoAuditoria');
        const porc      = totalInventario > 0 ? Math.round((totalVerif / totalInventario) * 100) : 0;
        const faltantes = Math.max(0, totalInventario - totalVerif);

        if (spanCont) spanCont.textContent = totalVerif;
        if (spanPorc) spanPorc.textContent = porc;
        if (btnVerif) btnVerif.textContent = totalVerif;
        if (btnFalt) btnFalt.textContent = faltantes;
        if (barra) barra.style.width = porc + '%';
    }

    function marcarFilaEnTabla(detalleId, verificado) {
        const fila = document.querySelector(`tr[data-detalle-id="${detalleId}"]`);
        if (!fila) return;

        fila.dataset.verificado = '1';
        fila.classList.add('fila-verificada', 'fila-resaltada-auditoria');
        const celda = fila.querySelector('.celda-auditoria');
        if (celda && verificado) {
            celda.innerHTML = `<span class="badge bg-success badge-auditoria" title="Verificado por ${verificado.por}">${verificado.hora}</span>`;
        }

        if (filtroAuditoriaActual !== 'TODOS') {
            aplicarFiltroAuditoria(filtroAuditoriaActual);
            return;
        }

        const tipo = fila.dataset.tipo;
        if (tipo === 'PC') document.getElementById('btnTabPC')?.click();
        if (tipo === 'OTROS') document.getElementById('btnTabOtros')?.click();

        setTimeout(() => {
            fila.scrollIntoView({ behavior: 'smooth', block: 'center' });
        }, 120);
        setTimeout(() => fila.classList.remove('fila-resaltada-auditoria'), 2500);
    }

    async function procesarCodigoAuditoria(codigo, desdeRemoto = false) {
        const limpio = (codigo || '').trim().toUpperCase();
        if (!limpio) return;
        if (inputCodAuditoria) inputCodAuditoria.value = '';

        if (!desdeRemoto) {
            enviarCodigoRemotoAuditoria(limpio);
        }

        feedbackAuditoria.innerHTML = `<div class="alert alert-secondary py-2 mb-0">Verificando <strong>${limpio}</strong>...</div>`;

        try {
            const resp = await fetch("{{ route('inventarios.verificar.codigo', $inventario) }}", {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    'Accept': 'application/json',
                    'X-CSRF-TOKEN': csrfToken
                },
                body: JSON.stringify({ codigo: limpio })
            });
            const data = await resp.json();

            if (!resp.ok || !data.ok) {
                beepAuditoria(false);
                feedbackAuditoria.innerHTML = `<div class="alert alert-danger py-2 mb-0 fw-semibold">${data.mensaje || 'Error al verificar.'}</div>`;
                return;
            }

            beepAuditoria(true);
            actualizarProgresoAuditoria(data.total_verif);
            marcarFilaEnTabla(data.detalle_id, data.verificado);

            if (data.ya_verificado) {
                feedbackAuditoria.innerHTML = `<div class="alert alert-warning py-2 mb-0">${data.mensaje}</div>`;
            } else {
                feedbackAuditoria.innerHTML = `
                    <div class="alert alert-success py-2 mb-0">
                        <div class="fw-bold">${data.mensaje}</div>
                        <small>Grupo: ${data.grupo}</small>
                    </div>
                `;
            }
        } catch (e) {
            beepAuditoria(false);
            feedbackAuditoria.innerHTML = `<div class="alert alert-danger py-2 mb-0">Error de conexión con el servidor.</div>`;
        }
    }

    function iniciarEscuchaRemotaAuditoria() {
        detenerEscuchaRemotaAuditoria();
        cajaPinAuditoria?.classList.remove('d-none');

        if (inputPinAuditoria && inputPinAuditoria.value.trim().length !== 4) {
            inputPinAuditoria.value = generarPinAuditoria();
        }

        if (estadoRemotoAud) {
            estadoRemotoAud.textContent = 'Canal activo: usa el mismo PIN en ambos equipos';
            estadoRemotoAud.className = 'text-success small fw-semibold';
        }

        timerRemotoAuditoria = setInterval(async () => {
            const canal = (inputPinAuditoria?.value || '').trim();
            if (!switchRemotoAud?.checked || camaraAudActiva || canal.length !== 4) return;
            try {
                const url = "{{ route('bienes.escaneo.remoto.leer') }}?canal=" + encodeURIComponent(canal);
                const resp = await fetch(url, { headers: { 'Accept': 'application/json' } });
                const data = await resp.json();
                if (data.ok && data.codigo && data.token && data.token !== tokenRemotoAuditoria) {
                    if (tokenRemotoAuditoria !== null) {
                        procesarCodigoAuditoria(data.codigo, true);
                    }
                    tokenRemotoAuditoria = data.token;
                }
            } catch (e) {}
        }, 1500);
    }

    function detenerEscuchaRemotaAuditoria() {
        if (timerRemotoAuditoria) {
            clearInterval(timerRemotoAuditoria);
            timerRemotoAuditoria = null;
        }
        tokenRemotoAuditoria = null;
        cajaPinAuditoria?.classList.add('d-none');
        if (estadoRemotoAud) {
            estadoRemotoAud.textContent = 'Apagado (pistola USB o cámara local)';
            estadoRemotoAud.className = 'text-muted small';
        }
    }

    inputPinAuditoria?.addEventListener('input', () => {
        inputPinAuditoria.value = inputPinAuditoria.value.replace(/\D/g, '').slice(0, 4);
        tokenRemotoAuditoria = null;
    });

    switchRemotoAud?.addEventListener('change', () => {
        if (switchRemotoAud.checked) {
            iniciarEscuchaRemotaAuditoria();
        } else {
            detenerEscuchaRemotaAuditoria();
        }
    });

    async function detenerCamaraAuditoria() {
        if (html5QrAuditoria && camaraAudActiva) {
            try { await html5QrAuditoria.stop(); } catch (e) {}
            try { html5QrAuditoria.clear(); } catch (e) {}
        }
        camaraAudActiva = false;
        contCamaraAuditoria?.classList.add('d-none');
        if (btnCamaraAuditoria) {
            btnCamaraAuditoria.textContent = 'Cámara';
            btnCamaraAuditoria.classList.replace('btn-danger', 'btn-outline-primary');
        }
    }

    btnCamaraAuditoria?.addEventListener('click', async () => {
        if (camaraAudActiva) {
            await detenerCamaraAuditoria();
            return;
        }

        contCamaraAuditoria.classList.remove('d-none');
        btnCamaraAuditoria.textContent = 'Detener';
        btnCamaraAuditoria.classList.replace('btn-outline-primary', 'btn-danger');

        const esMovil = /Android|iPhone|iPad/i.test(navigator.userAgent);
        const configCamara = esMovil ? { facingMode: 'environment' } : { facingMode: 'user' };

        html5QrAuditoria = new Html5Qrcode('readerAuditoria');
        try {
            await html5QrAuditoria.start(
                configCamara,
                {
                    fps: 10,
                    qrbox: { width: 260, height: 140 },
                    formatsToSupport: [
                        Html5QrcodeSupportedFormats.CODE_128,
                        Html5QrcodeSupportedFormats.CODE_39,
                        Html5QrcodeSupportedFormats.EAN_13,
                        Html5QrcodeSupportedFormats.QR_CODE
                    ]
                },
                (textoLeido) => {
                    if (bloqueoAuditoria) return;
                    bloqueoAuditoria = true;
                    procesarCodigoAuditoria(textoLeido, false);
                    setTimeout(() => { bloqueoAuditoria = false; }, 1500);
                }
            );
            camaraAudActiva = true;
        } catch (err) {
            alert('No se pudo abrir la cámara. Verifica los permisos del navegador y que la web use HTTPS.');
            await detenerCamaraAuditoria();
        }
    });

    inputCodAuditoria?.addEventListener('keypress', (e) => {
        if (e.key === 'Enter') {
            e.preventDefault();
            procesarCodigoAuditoria(inputCodAuditoria.value, false);
        }
    });

    modalAuditoria?.addEventListener('shown.bs.modal', () => {
        inputCodAuditoria?.focus();
        if (switchRemotoAud?.checked) iniciarEscuchaRemotaAuditoria();
    });

    modalAuditoria?.addEventListener('hidden.bs.modal', () => {
        detenerCamaraAuditoria();
        detenerEscuchaRemotaAuditoria();
    });
});
</script>
@endpush