<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <title>Acta de Auditoría - Inventario {{ $inventario->serie }}-{{ str_pad($inventario->numero, 6, '0', STR_PAD_LEFT) }}</title>
    <style>
        @page {
            size: A4 portrait;
            margin: 14mm;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            font-size: 10.5px;
            color: #111;
            margin: 0;
            padding: 14px;
        }

        .no-print {
            text-align: right;
            margin-bottom: 10px;
        }

        .btn-print {
            background: #198754;
            color: #fff;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            font-weight: bold;
            cursor: pointer;
            font-size: 12px;
        }

        .header {
            text-align: center;
            border-bottom: 2px solid #111;
            padding-bottom: 6px;
            margin-bottom: 12px;
        }

        .header h1 {
            font-size: 14px;
            margin: 0 0 3px 0;
            text-transform: uppercase;
        }

        .header h2 {
            font-size: 12px;
            margin: 0;
            color: #333;
        }

        .meta {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 12px;
        }

        .meta td {
            padding: 4px 7px;
            border: 1px solid #bbb;
        }

        .meta td.lbl {
            background: #f2f2f2;
            font-weight: bold;
            width: 18%;
        }

        .resumen {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 16px;
        }

        .resumen td {
            border: 1px solid #444;
            padding: 7px;
            text-align: center;
            width: 25%;
        }

        .resumen .num {
            font-size: 15px;
            font-weight: bold;
            display: block;
            margin-top: 2px;
        }

        .sec-title {
            font-size: 11.5px;
            font-weight: bold;
            text-transform: uppercase;
            padding: 5px 8px;
            margin: 14px 0 6px 0;
            border-left: 4px solid #198754;
            background: #f1f8f4;
        }

        .sec-title.faltante {
            border-left-color: #dc3545;
            background: #fdf2f2;
        }

        table.lista {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 14px;
        }

        table.lista th,
        table.lista td {
            border: 1px solid #444;
            padding: 5px;
            text-align: left;
        }

        table.lista th {
            background: #e9ecef;
            font-size: 9.5px;
            text-transform: uppercase;
        }

        .firmas {
            width: 100%;
            margin-top: 50px;
            border-collapse: collapse;
        }

        .firmas td {
            width: 50%;
            text-align: center;
            padding: 0 20px;
            vertical-align: bottom;
        }

        .linea-firma {
            border-top: 1px solid #111;
            padding-top: 5px;
            font-weight: bold;
            font-size: 10px;
        }

        @media print {
            .no-print {
                display: none !important;
            }

            body {
                padding: 0;
            }
        }
    </style>
</head>

<body>
    <div class="no-print">
        <button type="button" class="btn-print" onclick="window.print()">Imprimir / Guardar PDF</button>
    </div>

    <div class="header">
        <h1>{{ $inventario->programaEstudio->institucion->nombre ?? 'INSTITUCIÓN EDUCATIVA' }}</h1>
        <h2>ACTA DE VERIFICACIÓN FÍSICA DE INVENTARIO N° {{ $inventario->serie }}-{{ str_pad($inventario->numero, 6, '0', STR_PAD_LEFT) }}</h2>
    </div>

    <table class="meta">
        <tr>
            <td class="lbl">PROGRAMA:</td>
            <td>{{ $inventario->programaEstudio->nombre ?? '-' }}</td>
            <td class="lbl">FECHA REPORTE:</td>
            <td>{{ $fechaReporte }}</td>
        </tr>
        <tr>
            <td class="lbl">SALA AUDITADA:</td>
            <td><strong>{{ $inventario->nombre_sala }}</strong></td>
            <td class="lbl">COORDINADOR:</td>
            <td>{{ $inventario->nombre_coordinador ?: 'Sin asignar' }}</td>
        </tr>
    </table>

    @php
    $porc = $totalBienes > 0 ? round(($listaVerificados->count() / $totalBienes) * 100) : 0;
    @endphp

    <table class="resumen">
        <tr>
            <td>TOTAL EN INVENTARIO<span class="num">{{ $totalBienes }}</span></td>
            <td>VERIFICADOS EN SALA<span class="num" style="color: #198754;">{{ $listaVerificados->count() }}</span></td>
            <td>FALTANTES / PENDIENTES<span class="num" style="color: #dc3545;">{{ $listaFaltantes->count() }}</span></td>
            <td>CUMPLIMIENTO<span class="num">{{ $porc }}%</span></td>
        </tr>
    </table>

    <div class="sec-title faltante">1. BIENES FALTANTES O NO UBICADOS EN SALA ({{ $listaFaltantes->count() }})</div>
    @if ($listaFaltantes->isEmpty())
    <p style="margin: 4px 0 12px 0;">Todos los bienes registrados fueron verificados físicamente en la sala.</p>
    @else
    <table class="lista">
        <thead>
            <tr>
                <th style="width: 30px; text-align: center;">N°</th>
                <th style="width: 75px;">CBI</th>
                <th>GRUPO</th>
                <th>DESCRIPCIÓN</th>
                <th>MARCA / MODELO</th>
                <th>SERIE</th>
                <th style="width: 65px;">ESTADO</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($listaFaltantes as $idx => $d)
            <tr>
                <td style="text-align: center;">{{ $idx + 1 }}</td>
                <td><strong>{{ $d->cbi }}</strong></td>
                <td>{{ $d->nombre_grupo ?: '-' }}</td>
                <td>{{ $d->descripcion }}</td>
                <td>{{ $d->nombre_marca ?: 'S/M' }} / {{ $d->nombre_modelo ?: 'S/M' }}</td>
                <td>{{ $d->serie_medida ?: 'S/SERIE' }}</td>
                <td>{{ $d->nombre_estado ?: '-' }}</td>
            </tr>
            @endforeach
        </tbody>
    </table>
    @endif

    <div class="sec-title">2. BIENES VERIFICADOS FÍSICAMENTE ({{ $listaVerificados->count() }})</div>
    @if ($listaVerificados->isEmpty())
    <p style="margin: 4px 0 12px 0;">Aún no se ha escaneado ningún bien en este inventario.</p>
    @else
    <table class="lista">
        <thead>
            <tr>
                <th style="width: 30px; text-align: center;">N°</th>
                <th style="width: 75px;">CBI</th>
                <th>GRUPO</th>
                <th>DESCRIPCIÓN</th>
                <th>MARCA / MODELO</th>
                <th style="width: 70px;">HORA</th>
                <th>VERIFICADO POR</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($listaVerificados as $idx => $d)
            @php $v = $verificados[$d->id] ?? ['hora' => '-', 'por' => '-']; @endphp
            <tr>
                <td style="text-align: center;">{{ $idx + 1 }}</td>
                <td><strong>{{ $d->cbi }}</strong></td>
                <td>{{ $d->nombre_grupo ?: '-' }}</td>
                <td>{{ $d->descripcion }}</td>
                <td>{{ $d->nombre_marca ?: 'S/M' }} / {{ $d->nombre_modelo ?: 'S/M' }}</td>
                <td>{{ $v['hora'] }}</td>
                <td>{{ $v['por'] }}</td>
            </tr>
            @endforeach
        </tbody>
    </table>
    @endif

    <table class="firmas">
        <tr>
            <td>
                <div class="linea-firma">ASISTENTE(S) RESPONSABLE(S)<br><span style="font-weight: normal;">{{ $responsables ?? '' }}</span></div>
            </td>
            <td>
                <div class="linea-firma">COORDINADOR DE PROGRAMA<br><span style="font-weight: normal;">{{ $inventario->nombre_coordinador ?: '' }}</span></div>
            </td>
        </tr>
    </table>
</body>

</html>