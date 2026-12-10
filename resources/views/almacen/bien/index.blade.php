@extends('plantilla.plantilla')

@section('title', 'SISIN - Bienes')
@section('titulo', 'Bienes')

@push('styles')
    <link rel="stylesheet" href="{{ asset('css/grupo.css') }}">
    <link rel="stylesheet" href="{{ asset('css/organizacion.css') }}">
    <link rel="stylesheet" href="{{ asset('css/modal.css') }}">
    <link rel="stylesheet" href="{{ asset('css/bien.css') }}">
    <style>
        #areaImpresionEtiquetas .etiqueta-card {
            overflow: hidden;
            page-break-inside: avoid;
        }
        #areaImpresionEtiquetas svg {
            max-width: 100% !important;
            height: auto !important;
            display: block;
            margin: 2px auto;
        }
        #areaImpresionEtiquetas .etiqueta-sala {
            color: #000000 !important;
            font-weight: 700;
        }
        @media print {
            body * { visibility: hidden !important; }
            #areaImpresionEtiquetas, #areaImpresionEtiquetas * { visibility: visible !important; }
            #areaImpresionEtiquetas {
                position: fixed;
                left: 0;
                top: 0;
                width: 100%;
                background: #fff !important;
                color: #000 !important;
                padding: 10px;
            }
            #areaImpresionEtiquetas .etiqueta-sala {
                color: #000000 !important;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }
        }
    </style>
@endpush

@section('contenido')
@include('organizacion._alertas')

@if (session('constancia_url'))
    <div class="alert alert-warning alert-dismissible fade show d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3" role="alert">
        <div>
            <strong>Constancia de traslado lista:</strong> Puedes imprimir o guardar el PDF de cargo con firmas.
        </div>
        <div class="d-flex align-items-center gap-2">
            <a href="{{ session('constancia_url') }}" target="_blank" class="btn btn-dark btn-sm fw-bold">
                Abrir Constancia PDF
            </a>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
        </div>
    </div>
@endif

@php
    $user   = auth()->user();
    $global = $user->esSuperusuario() && ! $user->institucionActiva();

    $columnaPrograma  = $global || $verInstitucion;
    $mostrarAcciones  = ! $global && ($puedeRegistrar || $puedeInactivar);
    $columnas         = 9 + ($global ? 1 : 0) + ($columnaPrograma ? 1 : 0) - ($mostrarAcciones ? 0 : 1);

    $puedeCrearSala   = $user->puede('catalogo.sala.crear')   || $puedeRegistrar;
    $puedeCrearGrupo  = $user->puede('catalogo.grupo.crear')  || $puedeRegistrar;
    $puedeCrearTipo   = $user->puede('catalogo.tipo.crear')   || $puedeRegistrar;
    $puedeCrearMarca  = $user->puede('catalogo.marca.crear')  || $puedeRegistrar;
    $puedeCrearModelo = $user->puede('catalogo.modelo.crear') || $puedeRegistrar;

    $mostrarFiltroPrograma = ($global || $verInstitucion) && isset($programasFiltro) && count($programasFiltro) > 0;
    $mostrarFiltroSala     = isset($salasFiltro) && count($salasFiltro) > 0;
@endphp

<div class="row g-3 align-items-center justify-content-between mb-3">
    <div class="col-12 col-md-5 col-lg-4">
        <div class="input-group search-toolbar">
            <input type="text" id="inputBuscar" class="form-control text-uppercase" placeholder="Filtrar por CBI, descripción, sala..." autocomplete="off">
            <button type="button" class="btn btn-link text-muted pe-1 d-none" id="btnLimpiarBuscar">&times;</button>
        </div>
    </div>
    <div class="col-12 col-md-7 text-md-end d-flex flex-wrap justify-content-md-end align-items-center gap-2">
        <span class="badge-count">Total Registros: <span id="contadorRegistros">{{ count($bienes) }}</span></span>

        <button type="button" class="btn btn-outline-primary btn-action-icon" data-bs-toggle="modal" data-bs-target="#modalEscanerBien">
            Escanear
        </button>

        @if (!$global && $puedeRegistrar)
            <button type="button" class="btn btn-outline-warning btn-action-icon" data-bs-toggle="modal" data-bs-target="#modalTrasladoMasivo">
                Traslado Masivo
            </button>
        @endif

        <button type="button" class="btn btn-outline-light btn-action-icon" data-bs-toggle="modal" data-bs-target="#modalHistorialTraslados">
            Historial Traslados
        </button>

        <a href="{{ route('bienes.exportar.excel') }}"
           data-base-url="{{ route('bienes.exportar.excel') }}"
           class="btn btn-outline-success btn-action-icon js-btn-exportar-bien">
            Exportar Excel
        </a>

        <a href="{{ route('bienes.exportar.pdf') }}"
           data-base-url="{{ route('bienes.exportar.pdf') }}"
           target="_blank"
           class="btn btn-outline-danger btn-action-icon js-btn-exportar-bien">
            Exportar PDF
        </a>

        @if (!$global && $puedeRegistrar)
            <button type="button" class="btn btn-outline-info btn-action-icon" data-bs-toggle="modal" data-bs-target="#modalImportarBien">
                Importar Excel
            </button>

            <button type="button" class="btn btn-success btn-action-icon btn-nuevo-bien" id="btnNuevoBien">
                + Nuevo Bien
            </button>
        @endif
    </div>
</div>

@if ($mostrarFiltroPrograma || $mostrarFiltroSala)
<div class="row g-3 align-items-end mb-4">
    @if ($mostrarFiltroPrograma)
    <div class="col-12 col-md-4 col-lg-3">
        <label for="filtroProgramaBien" class="form-label text-uppercase fw-semibold mb-1 bien-filter-label">
            Programa de Estudios:
        </label>
        <select id="filtroProgramaBien" class="form-select form-select-sm bg-dark text-white border-secondary text-uppercase bien-filter-control">
            <option value="">TODOS LOS PROGRAMAS</option>
            @foreach ($programasFiltro as $prog)
                <option value="{{ $prog->id }}">{{ $prog->nombre }}</option>
            @endforeach
        </select>
    </div>
    @endif

    @if ($mostrarFiltroSala)
    <div class="col-12 col-md-4 col-lg-3">
        <label for="filtroSalaBien" class="form-label text-uppercase fw-semibold mb-1 bien-filter-label">
            Salas:
        </label>
        <select id="filtroSalaBien" class="form-select form-select-sm bg-dark text-white border-secondary text-uppercase bien-filter-control">
            <option value="">TODAS LAS SALAS</option>
            @foreach ($salasFiltro as $s)
                <option value="{{ $s->id }}" data-programa-id="{{ $s->programa_estudio_id ?? '' }}">
                    {{ $s->nombre }}
                </option>
            @endforeach
        </select>
    </div>
    @endif

    <div class="col-12 col-md-auto">
        <button type="button" id="btnLimpiarFiltrosBien" class="btn btn-outline-secondary btn-sm px-3 d-none bien-filter-control">
            Limpiar filtros
        </button>
    </div>
</div>
@endif

<div class="table-responsive table-sisin-wrapper">
    <table class="table table-sisin align-middle" id="tablaRegistros">
        <thead>
            <tr>
                @if ($global)
                    <th>Institución</th>
                @endif
                @if ($columnaPrograma)
                    <th>Programa</th>
                @endif
                <th>CBI</th>
                <th>Descripción</th>
                <th>Sala</th>
                <th>Grupo</th>
                <th>Tipo</th>
                <th>Marca</th>
                <th>Modelo</th>
                <th>Estado</th>
                @if ($mostrarAcciones)
                    <th class="text-center">Acciones</th>
                @endif
            </tr>
        </thead>
        <tbody>
            @forelse ($bienes as $b)
                <tr class="{{ $b->estado_id == 6 ? 'opacity-50' : '' }}"
                    data-programa-id="{{ $b->programa_estudio_id ?? '' }}"
                    data-sala-id="{{ $b->sala_id ?? '' }}"
                    data-cbi="{{ $b->cbi }}"
                    data-descripcion="{{ $b->descripcion }}"
                    data-sala-nombre="{{ $b->sala_nombre ?? '' }}">
                    @if ($global)
                        <td class="text-fecha">{{ $b->institucion_nombre ?? '-' }}</td>
                    @endif
                    @if ($columnaPrograma)
                        <td><span class="badge-programa">{{ $b->programa_estudio_nombre ?? '-' }}</span></td>
                    @endif
                    <td class="text-fecha fw-bold">{{ $b->cbi }}</td>
                    <td class="fw-semibold text-white">
                        {{ $b->descripcion }}
                        @if ($b->prestado)
                            <span class="badge bg-warning text-dark ms-1" title="{{ $b->prestado_por ? 'Prestado por: ' . $b->prestado_por : 'Bien prestado' }}">PRESTADO{{ $b->prestado_por ? ': ' . $b->prestado_por : '' }}</span>
                        @endif
                    </td>
                    <td>{{ $b->sala_nombre ?? '-' }}</td>
                    <td>{{ $b->grupo_nombre ?? '-' }}</td>
                    <td>{{ $b->tipo_nombre ?? '-' }}</td>
                    <td>{{ $b->marca_nombre ?? '-' }}</td>
                    <td>{{ $b->modelo_nombre ?? '-' }}</td>
                    <td>
                        @if ($b->estado_id == 6)
                            <span class="badge bg-danger">{{ $b->estado_nombre }}</span>
                        @else
                            <span class="badge bg-success">{{ $b->estado_nombre }}</span>
                        @endif
                    </td>
                    @if ($mostrarAcciones)
                        <td class="text-center text-nowrap">
                            @if ($puedeRegistrar && ($b->estado_id != 6 || $puedeInactivar))
                                <button type="button" class="btn btn-outline-warning btn-action-icon btn-editar"
                                    data-bien='@json($b)'
                                    data-url="{{ route('bienes.update', $b->id) }}">
                                    Editar
                                </button>
                            @endif

                            @if ($puedeInactivar && $b->estado_id != 6)
                                <form action="{{ route('bienes.destroy', $b->id) }}" method="POST" class="d-inline form-desactivar">
                                    @csrf
                                    @method('DELETE')
                                    <button type="submit" class="btn btn-outline-danger btn-action-icon">
                                        Inactivar
                                    </button>
                                </form>
                            @endif

                            <button type="button" class="btn btn-outline-light btn-action-icon btn-etiqueta-bien"
                                data-cbi="{{ $b->cbi }}"
                                data-descripcion="{{ $b->descripcion }}"
                                data-sala="{{ $b->sala_nombre ?? '' }}">
                                Etiqueta
                            </button>
                        </td>
                    @endif
                </tr>
            @empty
                <tr id="rowSinDatos">
                    <td colspan="{{ $columnas }}" class="text-center py-5">
                        <h6 class="text-white fw-bold mb-1">No hay bienes registrados</h6>
                        <p class="text-muted fs-7 mb-0">Este programa de estudio todavía no tiene bienes.</p>
                    </td>
                </tr>
            @endforelse
        </tbody>
    </table>
</div>

<div class="modal fade" id="modalHistorialTraslados" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content mi-modal">
            <div class="modal-header">
                <div class="titulo">
                    <span class="punto"></span>
                    <h2>Historial de Constancias de Traslado</h2>
                </div>
                <button type="button" class="cerrar" data-bs-dismiss="modal">&times;</button>
            </div>

            <div class="modal-body">
                <div class="table-responsive border border-secondary rounded">
                    <table class="table table-dark table-sm align-middle mb-0">
                        <thead>
                            <tr>
                                <th>N° Acta</th>
                                <th>Fecha / Hora</th>
                                <th>Sala Destino</th>
                                <th class="text-center">Bienes</th>
                                <th>Responsable</th>
                                <th class="text-center">Constancia</th>
                            </tr>
                        </thead>
                        <tbody>
                            @forelse ($historialTraslados ?? [] as $tr)
                                <tr>
                                    <td class="fw-bold text-warning">{{ $tr->numero }}</td>
                                    <td class="small">{{ $tr->fecha_formato }}</td>
                                    <td><span class="badge bg-secondary">{{ $tr->sala_destino }}</span></td>
                                    <td class="text-center fw-bold">{{ $tr->cantidad }}</td>
                                    <td class="small">{{ $tr->responsable }}</td>
                                    <td class="text-center">
                                        <a href="{{ route('bienes.traslado.constancia', $tr->numero) }}" target="_blank" class="btn btn-sm btn-outline-warning py-0 px-2">
                                            Ver PDF
                                        </a>
                                    </td>
                                </tr>
                            @empty
                                <tr>
                                    <td colspan="6" class="text-center text-muted py-4">Aún no se han registrado traslados masivos.</td>
                                </tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-cancelar" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="modalEscanerBien" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content mi-modal">
            <div class="modal-header">
                <div class="titulo">
                    <span class="punto"></span>
                    <h2>Escanear Código de Bien</h2>
                </div>
                <button type="button" class="cerrar" data-bs-dismiss="modal">&times;</button>
            </div>

            <div class="modal-body">
                <div class="p-2 mb-3 rounded border border-secondary bg-dark">
                    <div class="d-flex justify-content-between align-items-center">
                        <div class="small">
                            <strong class="text-white d-block">Vincular celular como escáner</strong>
                            <span class="text-muted" id="estadoVinculoRemoto">Apagado (solo lectura local)</span>
                        </div>
                        <div class="form-check form-switch m-0">
                            <input class="form-check-input" type="checkbox" role="switch" id="switchEscaneoRemoto" style="width: 2.6em; height: 1.35em; cursor: pointer;">
                        </div>
                    </div>

                    <div id="cajaCanalRemoto" class="mt-2 pt-2 border-top border-secondary d-none">
                        <div class="d-flex align-items-center justify-content-between gap-2">
                            <label for="inputCanalRemoto" class="small text-warning mb-0 fw-semibold">
                                PIN de vinculación (4 dígitos):
                            </label>
                            <input type="text" id="inputCanalRemoto" maxlength="4" inputmode="numeric"
                                class="form-control form-control-sm text-center fw-bold text-warning bg-black border-warning"
                                style="width: 95px; letter-spacing: 3px; font-size: 1rem;">
                        </div>
                        <small class="text-muted d-block mt-1" style="font-size: 0.75rem;">
                            Ingresa este mismo PIN en tu celular para que no se cruce con otros asistentes.
                        </small>
                    </div>
                </div>

                <div class="campo mb-3">
                    <label for="inputCodigoEscaneado">CBI, Código Patrimonial o Sticker de Inventario</label>
                    <div class="d-flex gap-2">
                        <input type="text" id="inputCodigoEscaneado" class="text-uppercase" placeholder="Escanea o escribe el código y presiona Enter..." autocomplete="off">
                        <button type="button" id="btnToggleCamara" class="btn btn-outline-primary text-nowrap">
                            Cámara
                        </button>
                    </div>
                </div>

                <div id="contenedorLectorCamara" class="mb-3 d-none text-center">
                    <div id="readerBien" style="width: 100%; border-radius: 8px; overflow: hidden; border: 1px solid #495057;"></div>
                    <small class="text-muted d-block mt-1">Apunta la cámara al código de barras o QR</small>
                </div>

                <div id="resultadoEscaneoBien"></div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-cancelar" data-bs-dismiss="modal">Cerrar</button>
            </div>
        </div>
    </div>
</div>

@if (!$global && $puedeRegistrar)
<div class="modal fade" id="modalTrasladoMasivo" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <form id="formTrasladoMasivo" method="POST" action="{{ route('bienes.traslado.masivo') }}" class="modal-content mi-modal">
            @csrf
            <div class="modal-header">
                <div class="titulo">
                    <span class="punto"></span>
                    <h2>Traslado Masivo de Bienes</h2>
                </div>
                <button type="button" class="cerrar" data-bs-dismiss="modal">&times;</button>
            </div>

            <div class="modal-body">
                <div class="p-2 mb-3 rounded border border-secondary bg-dark">
                    <div class="d-flex justify-content-between align-items-center">
                        <div class="small">
                            <strong class="text-white d-block">Recibir escaneos desde el celular</strong>
                            <span class="text-muted" id="estadoRemotoTraslado">Apagado (usa pistola USB o escribe el código)</span>
                        </div>
                        <div class="form-check form-switch m-0">
                            <input class="form-check-input" type="checkbox" role="switch" id="switchRemotoTraslado" style="width: 2.6em; height: 1.35em; cursor: pointer;">
                        </div>
                    </div>
                    <div id="cajaPinTraslado" class="mt-2 pt-2 border-top border-secondary d-none d-flex align-items-center justify-content-between">
                        <span class="small text-warning fw-semibold">PIN de vinculación (ingrésalo en tu celular):</span>
                        <input type="text" id="inputPinTraslado" maxlength="4" readonly
                            class="form-control form-control-sm text-center fw-bold text-warning bg-black border-warning"
                            style="width: 95px; letter-spacing: 3px; font-size: 1rem;">
                    </div>
                </div>

                <div class="row g-3 mb-3">
                    <div class="col-md-6 campo mb-0">
                        <label for="salaDestinoTraslado">1. Sala de Destino *</label>
                        <select name="sala_destino_id" id="salaDestinoTraslado" required>
                            <option value="">Seleccione la nueva sala...</option>
                            @foreach ($salas as $s)
                                <option value="{{ $s->id }}">{{ $s->nombre }}</option>
                            @endforeach
                        </select>
                    </div>

                    <div class="col-md-6 campo mb-0">
                        <label for="inputCodigoTraslado">2. Escanear CBI / Código</label>
                        <input type="text" id="inputCodigoTraslado" class="text-uppercase" placeholder="Escanea o escribe y presiona Enter..." autocomplete="off">
                    </div>
                </div>

                <div id="alertaTrasladoMasivo" class="mb-2"></div>

                <div class="d-flex justify-content-between align-items-center mb-2">
                    <span class="small fw-bold text-uppercase text-muted">Bienes en cola de traslado: <span id="contadorCarritoTraslado" class="text-warning">0</span></span>
                    <button type="button" class="btn btn-sm btn-outline-secondary d-none" id="btnVaciarCarritoTraslado">Vaciar lista</button>
                </div>

                <div class="table-responsive border border-secondary rounded" style="max-height: 270px;">
                    <table class="table table-dark table-sm align-middle mb-0">
                        <thead>
                            <tr>
                                <th>CBI</th>
                                <th>Descripción</th>
                                <th>Sala Actual</th>
                                <th class="text-center" style="width: 55px;">Quitar</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyCarritoTraslado">
                            <tr>
                                <td colspan="4" class="text-center text-muted py-4">Aún no has escaneado ningún bien.</td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div id="inputsOcultosTraslado"></div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-cancelar" data-bs-dismiss="modal">Cancelar</button>
                <button type="submit" class="btn btn-guardar" id="btnConfirmarTraslado" disabled>Confirmar Traslado y Generar Constancia</button>
            </div>
        </form>
    </div>
</div>
@endif

<div class="modal fade" id="modalEtiquetasBien" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable" id="dialogEtiquetasBien">
        <div class="modal-content mi-modal">
            <div class="modal-header">
                <div class="titulo">
                    <span class="punto"></span>
                    <h2 id="tituloModalEtiqueta">Etiqueta de Código de Barras</h2>
                </div>
                <button type="button" class="cerrar" data-bs-dismiss="modal">&times;</button>
            </div>

            <div class="modal-body">
                <div class="d-flex justify-content-between align-items-center mb-3 gap-2">
                    <p class="text-muted small mb-0" id="subtituloModalEtiqueta">
                        Escanea este código desde tu celular o imprímelo para pegarlo en el equipo.
                    </p>
                    <button type="button" class="btn btn-outline-info btn-sm text-nowrap" id="btnVerTodasEtiquetas">
                        Ver todas las visibles
                    </button>
                </div>
                <div id="areaImpresionEtiquetas" class="row g-2 justify-content-center"></div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-cancelar" data-bs-dismiss="modal">Cerrar</button>
                <button type="button" class="btn btn-guardar" onclick="window.print()">Imprimir</button>
            </div>
        </div>
    </div>
</div>

@if (!$global && $puedeRegistrar)
<div class="modal fade" id="modalImportarBien" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <form id="formImportarBienExcel" method="POST" action="{{ route('bienes.importar.excel') }}" enctype="multipart/form-data" class="modal-content mi-modal">
            @csrf
            <div class="modal-header">
                <div class="titulo">
                    <span class="punto"></span>
                    <h2>Importar Bienes desde Excel</h2>
                </div>
                <button type="button" class="cerrar" data-bs-dismiss="modal">&times;</button>
            </div>

            <div class="modal-body">
                <p class="text-muted mb-3 bien-import-desc">
                    Acepta archivos <strong>.xlsx</strong>, <strong>.xls</strong>, <strong>.ods</strong> o <strong>.csv</strong> con una fila de encabezados (DESCRIPCIÓN, CBI, MARCA, MODELO, ESTADO...).
                </p>
                <p class="text-muted mb-3 bien-import-desc">
                    Si el archivo trae las columnas <strong>PROGRAMA</strong>, <strong>SALA</strong> y <strong>GRUPO</strong> (recomendado), cada bien se registra donde indique el archivo y no hace falta elegir nada abajo.
                </p>

                <div class="mb-3">
                    <a href="{{ route('bienes.plantilla.excel') }}" class="btn btn-outline-success btn-sm">
                        Descargar Plantilla Oficial
                    </a>
                </div>

                <div class="campo mb-3">
                    <label for="programaImportarBien">Programa de estudio (omitir si el archivo ya lo indica)</label>
                    <select name="programa_estudio_id" id="programaImportarBien">
                        <option value="">Usar el programa del archivo</option>
                        @foreach ($programasFiltro as $prog)
                            <option value="{{ $prog->id }}">{{ count($programasFiltro->pluck('institucion_id')->unique()) > 1 ? ($prog->institucion_nombre ?? '') . ' - ' : '' }}{{ $prog->nombre }}</option>
                        @endforeach
                    </select>
                </div>

                <div class="campo">
                    <label for="salaImportarBien">Sala de destino (omitir si el archivo ya la indica)</label>
                    <select name="sala_id" id="salaImportarBien">
                        <option value="">Usar la sala del archivo</option>
                        @foreach ($salasFiltro as $s)
                            @if ($s->programa_estudio_id)
                                <option value="{{ $s->id }}" data-programa-id="{{ $s->programa_estudio_id }}">{{ $s->nombre }}</option>
                            @endif
                        @endforeach
                    </select>
                </div>

                <div class="campo">
                    <label for="archivoExcelBien">Seleccionar archivo (.xlsx, .xls, .ods, .csv) *</label>
                    <input
                        type="file"
                        name="archivo"
                        id="archivoExcelBien"
                        accept=".xlsx,.xls,.ods,.csv"
                        required
                    >
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-cancelar" data-bs-dismiss="modal">Cancelar</button>
                <button type="submit" class="btn btn-guardar">Importar</button>
            </div>
        </form>
    </div>
</div>

<div class="modal fade" id="modalBien" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <form id="formBien" method="POST" action="{{ route('bienes.store') }}" data-store-url="{{ route('bienes.store') }}" class="modal-content mi-modal">
            @csrf
            <input type="hidden" name="_method" id="metodoForm" value="POST">

            <div class="modal-header">
                <div class="titulo">
                    <span class="punto"></span>
                    <h2 id="tituloModalBien">Nuevo Bien</h2>
                </div>
                <button type="button" class="cerrar" data-bs-dismiss="modal">&times;</button>
            </div>

            <div class="modal-body">
                <div class="row g-3">
                    <div class="col-md-4 campo">
                        <label for="cbi">CBI *</label>
                        <input type="text" name="cbi" id="cbi" maxlength="10" class="text-uppercase" placeholder="EJ. 000123" required>
                    </div>
                    <div class="col-md-8 campo">
                        <label for="descripcion">Descripción *</label>
                        <input type="text" name="descripcion" id="descripcion" maxlength="100" class="text-uppercase" placeholder="INGRESE LA DESCRIPCIÓN DEL BIEN" required>
                    </div>

                    <div class="col-md-6 campo">
                        <label for="sala_id">Sala *</label>
                        <div class="select-con-boton">
                            <select name="sala_id" id="sala_id" required>
                                <option value="">Seleccione una sala...</option>
                                @foreach ($salas as $s)
                                    <option value="{{ $s->id }}">{{ $s->nombre }}</option>
                                @endforeach
                            </select>
                            @if ($puedeCrearSala)
                                <button type="button"
                                    class="btn btn-outline-success btn-add-rapido js-btn-catalogo-rapido"
                                    title="Agregar nueva Sala"
                                    data-catalogo="sala"
                                    data-titulo="Nueva Sala"
                                    data-label="Nombre de la Sala"
                                    data-placeholder="EJ. LABORATORIO 1, AULA 204..."
                                    data-select="#sala_id"
                                    data-url="{{ route('catalogo.store', ['catalogo' => 'sala']) }}">
                                    +
                                </button>
                            @endif
                        </div>
                    </div>

                    <div class="col-md-6 campo">
                        <label for="grupo_id">Grupo *</label>
                        <div class="select-con-boton">
                            <select name="grupo_id" id="grupo_id" required>
                                <option value="">Seleccione un grupo...</option>
                                @foreach ($grupos as $g)
                                    <option value="{{ $g->id }}">{{ $g->nombre }}</option>
                                @endforeach
                            </select>
                            @if ($puedeCrearGrupo)
                                <button type="button"
                                    class="btn btn-outline-success btn-add-rapido js-btn-catalogo-rapido"
                                    title="Agregar nuevo Grupo"
                                    data-catalogo="grupo"
                                    data-titulo="Nuevo Grupo"
                                    data-label="Nombre del Grupo"
                                    data-placeholder="INGRESE EL NOMBRE DEL GRUPO"
                                    data-select="#grupo_id"
                                    data-url="{{ route('catalogo.store', ['catalogo' => 'grupo']) }}">
                                    +
                                </button>
                            @endif
                        </div>
                    </div>

                    <div class="col-md-4 campo">
                        <label for="tipo_id">Tipo *</label>
                        <div class="select-con-boton">
                            <select name="tipo_id" id="tipo_id" required>
                                <option value="">Seleccione un tipo...</option>
                                @foreach ($tipos as $t)
                                    <option value="{{ $t->id }}">{{ $t->nombre }}</option>
                                @endforeach
                            </select>
                            @if ($puedeCrearTipo)
                                <button type="button"
                                    class="btn btn-outline-success btn-add-rapido js-btn-catalogo-rapido"
                                    title="Agregar nuevo Tipo"
                                    data-catalogo="tipo"
                                    data-titulo="Nuevo Tipo"
                                    data-label="Nombre del Tipo"
                                    data-placeholder="INGRESE EL NOMBRE DEL TIPO"
                                    data-select="#tipo_id"
                                    data-url="{{ route('catalogo.store', ['catalogo' => 'tipo']) }}">
                                    +
                                </button>
                            @endif
                        </div>
                    </div>

                    <div class="col-md-4 campo">
                        <label for="marca_id">Marca</label>
                        <div class="select-con-boton">
                            <select name="marca_id" id="marca_id">
                                <option value="">Sin marca</option>
                                @foreach ($marcas as $m)
                                    <option value="{{ $m->id }}">{{ $m->nombre }}</option>
                                @endforeach
                            </select>
                            @if ($puedeCrearMarca)
                                <button type="button"
                                    class="btn btn-outline-success btn-add-rapido js-btn-catalogo-rapido"
                                    title="Agregar nueva Marca"
                                    data-catalogo="marca"
                                    data-titulo="Nueva Marca"
                                    data-label="Nombre de la Marca"
                                    data-placeholder="INGRESE EL NOMBRE DE LA MARCA"
                                    data-select="#marca_id"
                                    data-url="{{ route('catalogo.store', ['catalogo' => 'marca']) }}">
                                    +
                                </button>
                            @endif
                        </div>
                    </div>

                    <div class="col-md-4 campo">
                        <label for="modelo_id">Modelo</label>
                        <div class="select-con-boton">
                            <select name="modelo_id" id="modelo_id">
                                <option value="">Sin modelo</option>
                                @foreach ($modelos as $mo)
                                    <option value="{{ $mo->id }}">{{ $mo->nombre }}</option>
                                @endforeach
                            </select>
                            @if ($puedeCrearModelo)
                                <button type="button"
                                    class="btn btn-outline-success btn-add-rapido js-btn-catalogo-rapido"
                                    title="Agregar nuevo Modelo"
                                    data-catalogo="modelo"
                                    data-titulo="Nuevo Modelo"
                                    data-label="Nombre del Modelo"
                                    data-placeholder="INGRESE EL NOMBRE DEL MODELO"
                                    data-select="#modelo_id"
                                    data-url="{{ route('catalogo.store', ['catalogo' => 'modelo']) }}">
                                    +
                                </button>
                            @endif
                        </div>
                    </div>

                    <div class="col-md-4 campo">
                        <label for="estado_id">Estado *</label>
                        <select name="estado_id" id="estado_id" required>
                            @foreach ($estados as $e)
                                <option value="{{ $e->id }}">{{ $e->nombre }}</option>
                            @endforeach
                        </select>
                    </div>

                    <div class="col-md-4 campo">
                        <label for="serie_medida">Serie / Medida</label>
                        <input type="text" name="serie_medida" id="serie_medida" maxlength="100" class="text-uppercase" placeholder="NRO. DE SERIE O MEDIDAS">
                    </div>

                    <div class="col-md-4 campo">
                        <label for="codigo_patrimonial">Código Patrimonial</label>
                        <input type="text" name="codigo_patrimonial" id="codigo_patrimonial" maxlength="30" class="text-uppercase" placeholder="EJ. 740899500001">
                    </div>

                    <div class="col-12 campo">
                        <label for="otras_especificaciones">Otras Especificaciones</label>
                        <input type="text" name="otras_especificaciones" id="otras_especificaciones" maxlength="100" class="text-uppercase" placeholder="OBSERVACIONES O DETALLES ADICIONALES">
                    </div>

                    <div class="col-12 campo">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <label class="mb-0">Códigos de Inventario Anteriores (Stickers por año)</label>
                            <button type="button" class="btn btn-outline-success btn-sm" id="btnAgregarCodigoInv">+ Agregar año</button>
                        </div>
                        <div id="contenedorCodigosInv" class="d-flex flex-column gap-2"></div>
                    </div>

                    <div class="col-12 campo">
                        <label class="d-flex align-items-center gap-2 mb-0">
                            <input type="checkbox" name="prestado" id="prestado" value="1" style="width: auto;">
                            <span>Es un bien prestado (opcional)</span>
                        </label>
                    </div>
                    <div class="col-12 campo d-none" id="bloquePrestadoPor">
                        <label for="prestado_por">Prestado por (programa de estudio o docente)</label>
                        <input type="text" name="prestado_por" id="prestado_por" maxlength="100" class="text-uppercase" placeholder="EJ: PROGRAMA DE ADMINISTRACION / DOCENTE JUAN PEREZ">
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

<div class="modal fade modal-catalogo-rapido" id="modalCatalogoRapido" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm modal-catalogo-rapido-dialog">
        <form id="formCatalogoRapido" class="modal-content mi-modal modal-catalogo-rapido-content">
            <div class="modal-header">
                <div class="titulo">
                    <span class="punto"></span>
                    <h2 id="tituloCatalogoRapido">Nuevo Registro</h2>
                </div>
                <button type="button" class="cerrar" data-bs-dismiss="modal">&times;</button>
            </div>

            <div class="modal-body">
                <div id="errorCatalogoRapido" class="alert alert-danger py-2 px-3 mb-3 d-none error-catalogo-rapido"></div>

                <div class="campo mb-3">
                    <label for="nombreCatalogoRapido" id="labelCatalogoRapido">Nombre *</label>
                    <input type="text" id="nombreCatalogoRapido" name="nombre" maxlength="60" class="text-uppercase" required autocomplete="off">
                </div>

                <div class="campo d-none" id="grupoObservacionRapido">
                    <label for="observacionCatalogoRapido">Ubicación / Observación</label>
                    <input type="text" id="observacionCatalogoRapido" name="observacion" maxlength="200" placeholder="Ej. 2do piso, Pabellón B...">
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-cancelar" data-bs-dismiss="modal">Cancelar</button>
                <button type="submit" class="btn btn-guardar" id="btnGuardarCatalogoRapido">Guardar</button>
            </div>
        </form>
    </div>
</div>
@endif
@endsection

@push('scripts')
    <script src="{{ asset('js/organizacion.js') }}"></script>
    <script src="{{ asset('js/bien.js') }}"></script>
    <script src="{{ asset('js/bien-catalogo-rapido.js') }}?v=3"></script>
    <script src="https://unpkg.com/html5-qrcode@2.3.8/html5-qrcode.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jsbarcode@3.11.6/dist/JsBarcode.all.min.js"></script>
    <script>
    document.addEventListener('DOMContentLoaded', () => {
        @if (session('constancia_url'))
            window.open(@json(session('constancia_url')), '_blank');
        @endif

        const selProg = document.getElementById('filtroProgramaBien');
        const selSala = document.getElementById('filtroSalaBien');
        const txtBusq = document.getElementById('inputBuscar');
        const btnsExp = document.querySelectorAll('.js-btn-exportar-bien');

        function actualizarEnlacesExportar() {
            btnsExp.forEach((btn) => {
                const base = btn.dataset.baseUrl;
                if (!base) return;
                const url = new URL(base, window.location.origin);
                if (selProg && selProg.value) url.searchParams.set('programa_estudio_id', selProg.value);
                if (selSala && selSala.value) url.searchParams.set('sala_id', selSala.value);
                if (txtBusq && txtBusq.value.trim()) url.searchParams.set('buscar', txtBusq.value.trim());
                btn.href = url.toString();
            });
        }

        const btnLimpiarFiltros = document.getElementById('btnLimpiarFiltrosBien');
        const btnLimpiarBusq    = document.getElementById('btnLimpiarBuscar');

        if (selProg) selProg.addEventListener('change', actualizarEnlacesExportar);
        if (selSala) selSala.addEventListener('change', actualizarEnlacesExportar);
        if (txtBusq) txtBusq.addEventListener('input', actualizarEnlacesExportar);
        if (btnLimpiarFiltros) btnLimpiarFiltros.addEventListener('click', () => setTimeout(actualizarEnlacesExportar, 0));
        if (btnLimpiarBusq) btnLimpiarBusq.addEventListener('click', () => setTimeout(actualizarEnlacesExportar, 0));
        actualizarEnlacesExportar();

        const progImp = document.getElementById('programaImportarBien');
        const salaImp = document.getElementById('salaImportarBien');
        function filtrarSalasImportar() {
            if (!progImp || !salaImp) return;
            salaImp.value = '';
            Array.from(salaImp.options).forEach((op) => {
                const visible = !op.value || !progImp.value || op.dataset.programaId === progImp.value;
                op.hidden = !visible;
                op.disabled = !visible;
            });
        }
        if (progImp) progImp.addEventListener('change', filtrarSalasImportar);
        filtrarSalasImportar();

        const modalImp = document.getElementById('modalImportarBien');
        if (modalImp) {
            modalImp.addEventListener('show.bs.modal', () => {
                const filtro = document.getElementById('filtroProgramaBien');
                const destino = document.getElementById('programaImportarBien');
                if (filtro && destino && filtro.value) destino.value = filtro.value;
                filtrarSalasImportar();
            });
        }

        const codigosPorBien = @json($codigosHistoricos ?? []);
        const contCodigos    = document.getElementById('contenedorCodigosInv');
        const btnAddCodigo   = document.getElementById('btnAgregarCodigoInv');
        let idxCodigo        = 0;

        function agregarFilaCodigoInv(anio = '', codigo = '') {
            if (!contCodigos) return;
            const i = idxCodigo++;
            const div = document.createElement('div');
            div.className = 'd-flex gap-2 align-items-center';
            div.innerHTML = `
                <input type="number" name="codigos_inv[${i}][anio]" value="${anio}" min="2000" max="2099" placeholder="Año (ej. 2025)" class="form-control form-control-sm" style="max-width: 140px;">
                <input type="text" name="codigos_inv[${i}][codigo]" value="${codigo}" maxlength="30" placeholder="N° Inventario (ej. 43846)" class="form-control form-control-sm text-uppercase">
                <button type="button" class="btn btn-outline-danger btn-sm" onclick="this.parentElement.remove()">&times;</button>
            `;
            contCodigos.appendChild(div);
        }

        if (btnAddCodigo) {
            btnAddCodigo.addEventListener('click', () => agregarFilaCodigoInv());
        }

        document.getElementById('btnNuevoBien')?.addEventListener('click', () => {
            const inputPat = document.getElementById('codigo_patrimonial');
            if (inputPat) inputPat.value = '';
            if (contCodigos) contCodigos.innerHTML = '';
        });

        document.querySelectorAll('.btn-editar').forEach((btn) => {
            btn.addEventListener('click', () => {
                const bien = JSON.parse(btn.dataset.bien || '{}');
                const inputPat = document.getElementById('codigo_patrimonial');
                if (inputPat) inputPat.value = bien.codigo_patrimonial || '';
                if (contCodigos) {
                    contCodigos.innerHTML = '';
                    (codigosPorBien[bien.id] || []).forEach((item) => agregarFilaCodigoInv(item.anio, item.codigo_inventario));
                }
            });
        });

        const modalEscaner       = document.getElementById('modalEscanerBien');
        const inputEscaneo       = document.getElementById('inputCodigoEscaneado');
        const btnCamara          = document.getElementById('btnToggleCamara');
        const contLector         = document.getElementById('contenedorLectorCamara');
        const resultadoDiv       = document.getElementById('resultadoEscaneoBien');
        const switchRemoto       = document.getElementById('switchEscaneoRemoto');
        const estadoRemotoLbl    = document.getElementById('estadoVinculoRemoto');
        const cajaCanalRemoto    = document.getElementById('cajaCanalRemoto');
        const inputCanalRemoto   = document.getElementById('inputCanalRemoto');
        const csrfToken          = document.querySelector('meta[name="csrf-token"]')?.content || '';

        let html5QrCode          = null;
        let camaraActiva         = false;
        let bloqueadoLectura     = false;
        let intervaloRemoto      = null;
        let ultimoTokenRecibido  = null;

        function beepEscaneo() {
            try {
                const ctx = new (window.AudioContext || window.webkitAudioContext)();
                const osc = ctx.createOscillator();
                osc.type = 'sine';
                osc.frequency.setValueAtTime(1000, ctx.currentTime);
                osc.connect(ctx.destination);
                osc.start();
                osc.stop(ctx.currentTime + 0.12);
            } catch (e) {}
        }

        function generarPinCanal() {
            return String(Math.floor(1000 + Math.random() * 9000));
        }

        async function enviarCodigoAPc(codigo) {
            const canal = (inputCanalRemoto?.value || '').trim();
            if (!switchRemoto?.checked || canal.length !== 4) return;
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

        async function consultarCodigoBien(codigo, desdeRemoto = false) {
            const limpio = (codigo || '').trim();
            if (!limpio) return;

            if (!desdeRemoto) {
                enviarCodigoAPc(limpio);
            }

            resultadoDiv.innerHTML = `<div class="alert alert-secondary py-2 mb-0">Buscando código <strong>${limpio}</strong>...</div>`;

            try {
                const url = "{{ route('bienes.buscar.codigo', ':codigo') }}".replace(':codigo', encodeURIComponent(limpio));
                const resp = await fetch(url, { headers: { 'Accept': 'application/json' } });
                const data = await resp.json();

                if (!resp.ok || !data.ok) {
                    resultadoDiv.innerHTML = `<div class="alert alert-danger py-2 mb-0">${data.mensaje || 'Bien no encontrado.'}</div>`;
                    return;
                }

                const b = data.bien;
                const badgeEstado = b.estado_id == 6
                    ? `<span class="badge bg-danger">${b.estado}</span>`
                    : `<span class="badge bg-success">${b.estado}</span>`;
                const badgePrestado = b.prestado
                    ? `<span class="badge bg-warning text-dark">PRESTADO${b.prestado_por ? ': ' + b.prestado_por : ''}</span>`
                    : '';

                resultadoDiv.innerHTML = `
                    <div class="p-3 rounded border border-success bg-dark text-white">
                        <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
                            <div>
                                <span class="badge bg-primary me-1">CBI: ${b.cbi}</span>
                                ${badgeEstado}
                                ${badgePrestado}
                            </div>
                            <button type="button" class="btn btn-sm btn-outline-warning" onclick="filtrarPorCbiEscaneado('${b.cbi}')">
                                Ver en tabla
                            </button>
                        </div>
                        <h6 class="fw-bold mb-1">${b.descripcion}</h6>
                        <div class="small text-muted">
                            <div><strong>Sala:</strong> ${b.sala} (${b.programa})</div>
                            <div><strong>Grupo / Tipo:</strong> ${b.grupo} / ${b.tipo}</div>
                            <div><strong>Marca / Modelo:</strong> ${b.marca} / ${b.modelo}</div>
                            <div><strong>Serie:</strong> ${b.serie} &nbsp;|&nbsp; <strong>Cód. Patrimonial:</strong> ${b.patrimonial}</div>
                        </div>
                    </div>
                `;
            } catch (err) {
                resultadoDiv.innerHTML = `<div class="alert alert-danger py-2 mb-0">Error de conexión al consultar el código.</div>`;
            }
        }

        function iniciarEscuchaRemota() {
            detenerEscuchaRemota();
            cajaCanalRemoto?.classList.remove('d-none');

            if (inputCanalRemoto && inputCanalRemoto.value.trim().length !== 4) {
                inputCanalRemoto.value = generarPinCanal();
            }

            if (estadoRemotoLbl) {
                estadoRemotoLbl.textContent = 'Canal activo: usa el mismo PIN en ambos equipos';
                estadoRemotoLbl.className = 'text-success small fw-semibold';
            }

            intervaloRemoto = setInterval(async () => {
                const canal = (inputCanalRemoto?.value || '').trim();
                if (!switchRemoto?.checked || camaraActiva || canal.length !== 4) return;
                try {
                    const url = "{{ route('bienes.escaneo.remoto.leer') }}?canal=" + encodeURIComponent(canal);
                    const resp = await fetch(url, { headers: { 'Accept': 'application/json' } });
                    const data = await resp.json();
                    if (data.ok && data.codigo && data.token && data.token !== ultimoTokenRecibido) {
                        if (ultimoTokenRecibido !== null) {
                            beepEscaneo();
                            inputEscaneo.value = data.codigo;
                            consultarCodigoBien(data.codigo, true);
                        }
                        ultimoTokenRecibido = data.token;
                    }
                } catch (e) {}
            }, 1500);
        }

        function detenerEscuchaRemota() {
            if (intervaloRemoto) {
                clearInterval(intervaloRemoto);
                intervaloRemoto = null;
            }
            ultimoTokenRecibido = null;
            cajaCanalRemoto?.classList.add('d-none');
            if (estadoRemotoLbl) {
                estadoRemotoLbl.textContent = 'Apagado (solo lectura local)';
                estadoRemotoLbl.className = 'text-muted small';
            }
        }

        inputCanalRemoto?.addEventListener('input', () => {
            inputCanalRemoto.value = inputCanalRemoto.value.replace(/\D/g, '').slice(0, 4);
            ultimoTokenRecibido = null;
        });

        switchRemoto?.addEventListener('change', () => {
            if (switchRemoto.checked) {
                iniciarEscuchaRemota();
            } else {
                detenerEscuchaRemota();
            }
        });

        window.filtrarPorCbiEscaneado = function (cbi) {
            if (txtBusq) {
                txtBusq.value = cbi;
                txtBusq.dispatchEvent(new Event('input'));
            }
            const instancia = bootstrap.Modal.getInstance(modalEscaner);
            if (instancia) instancia.hide();
        };

        async function detenerCamaraBien() {
            if (html5QrCode && camaraActiva) {
                try { await html5QrCode.stop(); } catch (e) {}
                try { html5QrCode.clear(); } catch (e) {}
            }
            camaraActiva = false;
            contLector?.classList.add('d-none');
            if (btnCamara) {
                btnCamara.textContent = 'Cámara';
                btnCamara.classList.replace('btn-danger', 'btn-outline-primary');
            }
        }

        btnCamara?.addEventListener('click', async () => {
            if (camaraActiva) {
                await detenerCamaraBien();
                return;
            }

            contLector.classList.remove('d-none');
            btnCamara.textContent = 'Detener';
            btnCamara.classList.replace('btn-outline-primary', 'btn-danger');

            const esMovil = /Android|iPhone|iPad/i.test(navigator.userAgent);
            const configCamara = esMovil ? { facingMode: 'environment' } : { facingMode: 'user' };

            html5QrCode = new Html5Qrcode('readerBien');
            try {
                await html5QrCode.start(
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
                        if (bloqueadoLectura) return;
                        bloqueadoLectura = true;
                        beepEscaneo();
                        inputEscaneo.value = textoLeido;
                        consultarCodigoBien(textoLeido, false);
                        setTimeout(() => { bloqueadoLectura = false; }, 1500);
                    }
                );
                camaraActiva = true;
            } catch (err) {
                alert('No se pudo abrir la cámara. Verifica los permisos del navegador y que la web use HTTPS.');
                await detenerCamaraBien();
            }
        });

        inputEscaneo?.addEventListener('keypress', (e) => {
            if (e.key === 'Enter') {
                e.preventDefault();
                consultarCodigoBien(inputEscaneo.value, false);
            }
        });

        modalEscaner?.addEventListener('shown.bs.modal', () => {
            inputEscaneo?.focus();
            if (switchRemoto?.checked) iniciarEscuchaRemota();
        });

        modalEscaner?.addEventListener('hidden.bs.modal', () => {
            detenerCamaraBien();
            detenerEscuchaRemota();
        });

        const modalTraslado      = document.getElementById('modalTrasladoMasivo');
        const inputCodTraslado   = document.getElementById('inputCodigoTraslado');
        const alertaTraslado     = document.getElementById('alertaTrasladoMasivo');
        const tbodyTraslado      = document.getElementById('tbodyCarritoTraslado');
        const inputsTraslado     = document.getElementById('inputsOcultosTraslado');
        const contadorTraslado   = document.getElementById('contadorCarritoTraslado');
        const btnVaciarTraslado  = document.getElementById('btnVaciarCarritoTraslado');
        const btnConfirmarTras   = document.getElementById('btnConfirmarTraslado');
        const switchRemotoTras   = document.getElementById('switchRemotoTraslado');
        const estadoRemotoTras   = document.getElementById('estadoRemotoTraslado');
        const cajaPinTraslado    = document.getElementById('cajaPinTraslado');
        const inputPinTraslado   = document.getElementById('inputPinTraslado');

        const carritoTraslado    = new Map();
        let timerRemotoTraslado  = null;
        let tokenRemotoTraslado  = null;

        function renderizarCarritoTraslado() {
            if (!tbodyTraslado) return;
            tbodyTraslado.innerHTML = '';
            inputsTraslado.innerHTML = '';

            const total = carritoTraslado.size;
            contadorTraslado.textContent = total;
            btnConfirmarTras.disabled = total === 0;
            btnVaciarTraslado.classList.toggle('d-none', total === 0);

            if (total === 0) {
                tbodyTraslado.innerHTML = '<tr><td colspan="4" class="text-center text-muted py-4">Aún no has escaneado ningún bien.</td></tr>';
                return;
            }

            carritoTraslado.forEach((b) => {
                const tr = document.createElement('tr');
                tr.innerHTML = `
                    <td class="fw-bold text-info">${b.cbi}</td>
                    <td>${b.descripcion}</td>
                    <td><span class="badge bg-secondary">${b.sala}</span></td>
                    <td class="text-center">
                        <button type="button" class="btn btn-sm btn-outline-danger py-0 px-2" onclick="quitarDeTraslado(${b.id})">&times;</button>
                    </td>
                `;
                tbodyTraslado.appendChild(tr);

                const hidden = document.createElement('input');
                hidden.type = 'hidden';
                hidden.name = 'bien_ids[]';
                hidden.value = b.id;
                inputsTraslado.appendChild(hidden);
            });
        }

        window.quitarDeTraslado = function (id) {
            carritoTraslado.delete(Number(id));
            renderizarCarritoTraslado();
        };

        btnVaciarTraslado?.addEventListener('click', () => {
            carritoTraslado.clear();
            alertaTraslado.innerHTML = '';
            renderizarCarritoTraslado();
        });

        async function agregarBienATraslado(codigo) {
            const limpio = (codigo || '').trim().toUpperCase();
            if (!limpio) return;
            inputCodTraslado.value = '';

            try {
                const url = "{{ route('bienes.buscar.codigo', ':codigo') }}".replace(':codigo', encodeURIComponent(limpio));
                const resp = await fetch(url, { headers: { 'Accept': 'application/json' } });
                const data = await resp.json();

                if (!resp.ok || !data.ok) {
                    alertaTraslado.innerHTML = `<div class="alert alert-danger py-1 px-2 small mb-0">${data.mensaje || 'Bien no encontrado.'}</div>`;
                    return;
                }

                const b = data.bien;
                if (carritoTraslado.has(Number(b.id))) {
                    alertaTraslado.innerHTML = `<div class="alert alert-warning py-1 px-2 small mb-0">El bien <strong>${b.cbi}</strong> ya está en la lista.</div>`;
                    return;
                }

                carritoTraslado.set(Number(b.id), b);
                alertaTraslado.innerHTML = `<div class="alert alert-success py-1 px-2 small mb-0">Agregado: <strong>${b.cbi}</strong> - ${b.descripcion}</div>`;
                renderizarCarritoTraslado();
            } catch (e) {
                alertaTraslado.innerHTML = `<div class="alert alert-danger py-1 px-2 small mb-0">Error de red al buscar el código.</div>`;
            }
        }

        inputCodTraslado?.addEventListener('keypress', (e) => {
            if (e.key === 'Enter') {
                e.preventDefault();
                agregarBienATraslado(inputCodTraslado.value);
            }
        });

        switchRemotoTras?.addEventListener('change', () => {
            if (timerRemotoTraslado) clearInterval(timerRemotoTraslado);
            tokenRemotoTraslado = null;

            if (!switchRemotoTras.checked) {
                cajaPinTraslado?.classList.add('d-none');
                estadoRemotoTras.textContent = 'Apagado (usa pistola USB o escribe el código)';
                estadoRemotoTras.className = 'text-muted small';
                return;
            }

            const pin = generarPinCanal();
            if (inputPinTraslado) inputPinTraslado.value = pin;
            cajaPinTraslado?.classList.remove('d-none');

            estadoRemotoTras.textContent = 'Escuchando lecturas del celular...';
            estadoRemotoTras.className = 'text-success small fw-semibold';

            timerRemotoTraslado = setInterval(async () => {
                if (!switchRemotoTras.checked) return;
                try {
                    const url = "{{ route('bienes.escaneo.remoto.leer') }}?canal=" + encodeURIComponent(pin);
                    const resp = await fetch(url, { headers: { 'Accept': 'application/json' } });
                    const data = await resp.json();
                    if (data.ok && data.codigo && data.token && data.token !== tokenRemotoTraslado) {
                        if (tokenRemotoTraslado !== null) {
                            beepEscaneo();
                            agregarBienATraslado(data.codigo);
                        }
                        tokenRemotoTraslado = data.token;
                    }
                } catch (e) {}
            }, 1500);
        });

        modalTraslado?.addEventListener('shown.bs.modal', () => inputCodTraslado?.focus());
        modalTraslado?.addEventListener('hidden.bs.modal', () => {
            if (timerRemotoTraslado) clearInterval(timerRemotoTraslado);
            if (switchRemotoTras) switchRemotoTras.checked = false;
            cajaPinTraslado?.classList.add('d-none');
        });

        const modalEtiquetasEl  = document.getElementById('modalEtiquetasBien');
        const dialogEtiquetas   = document.getElementById('dialogEtiquetasBien');
        const areaEtiquetas     = document.getElementById('areaImpresionEtiquetas');
        const tituloEtiqueta    = document.getElementById('tituloModalEtiqueta');
        const subtituloEtiqueta = document.getElementById('subtituloModalEtiqueta');
        const btnVerTodas       = document.getElementById('btnVerTodasEtiquetas');

        function renderizarEtiquetas(items, esIndividual) {
            if (!areaEtiquetas) return;
            areaEtiquetas.innerHTML = '';

            if (esIndividual) {
                dialogEtiquetas?.classList.remove('modal-lg');
                tituloEtiqueta.textContent = 'Etiqueta de Código de Barras';
                subtituloEtiqueta.textContent = 'Escanea este código desde tu celular o imprímelo para pegarlo en el equipo.';
                btnVerTodas?.classList.remove('d-none');
            } else {
                dialogEtiquetas?.classList.add('modal-lg');
                tituloEtiqueta.textContent = 'Etiquetas de Bienes Visibles';
                subtituloEtiqueta.textContent = 'Se muestran las etiquetas de los bienes filtrados en la tabla (máx. 60).';
                btnVerTodas?.classList.add('d-none');
            }

            if (items.length === 0) {
                areaEtiquetas.innerHTML = '<div class="col-12 text-center text-muted py-4">No hay bienes visibles para generar etiquetas.</div>';
                return;
            }

            items.forEach((item, idx) => {
                const col = document.createElement('div');
                col.className = esIndividual ? 'col-10 col-sm-8' : 'col-6 col-md-4';
                col.innerHTML = `
                    <div class="p-3 rounded text-center bg-white text-dark border etiqueta-card">
                        <div class="fw-bold text-truncate" style="font-size: ${esIndividual ? '13px' : '11px'}; color: #000;">${item.descripcion}</div>
                        <svg id="barcode-item-${idx}"></svg>
                        <div class="text-truncate etiqueta-sala" style="font-size: ${esIndividual ? '11px' : '10px'};">${item.sala}</div>
                    </div>
                `;
                areaEtiquetas.appendChild(col);

                JsBarcode(`#barcode-item-${idx}`, item.cbi, {
                    format: 'CODE128',
                    width: esIndividual ? 2 : 1.5,
                    height: esIndividual ? 50 : 38,
                    fontSize: esIndividual ? 14 : 12,
                    margin: 2
                });
            });
        }

        document.querySelectorAll('.btn-etiqueta-bien').forEach((btn) => {
            btn.addEventListener('click', () => {
                const item = [{
                    cbi: btn.dataset.cbi,
                    descripcion: btn.dataset.descripcion || '',
                    sala: btn.dataset.sala || ''
                }];
                renderizarEtiquetas(item, true);
                bootstrap.Modal.getOrCreateInstance(modalEtiquetasEl).show();
            });
        });

        btnVerTodas?.addEventListener('click', () => {
            const filasVisibles = Array.from(document.querySelectorAll('#tablaRegistros tbody tr[data-cbi]'))
                .filter(tr => tr.style.display !== 'none')
                .slice(0, 60)
                .map(tr => ({
                    cbi: tr.dataset.cbi,
                    descripcion: tr.dataset.descripcion || '',
                    sala: tr.dataset.salaNombre || ''
                }));
            renderizarEtiquetas(filasVisibles, false);
        });
    });
    </script>
@endpush