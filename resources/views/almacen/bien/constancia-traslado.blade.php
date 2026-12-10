<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <title>Constancia de Traslado {{ $numero }}</title>
    <style>
        @page {
            size: A4 portrait;
            margin: 15mm;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            font-size: 11px;
            color: #111;
            margin: 0;
            padding: 15px;
        }

        .no-print {
            text-align: right;
            margin-bottom: 12px;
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
            padding-bottom: 8px;
            margin-bottom: 14px;
        }

        .header h1 {
            font-size: 15px;
            margin: 0 0 4px 0;
            text-transform: uppercase;
        }

        .header h2 {
            font-size: 13px;
            margin: 0;
            color: #333;
        }

        .meta {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 14px;
        }

        .meta td {
            padding: 5px 8px;
            border: 1px solid #bbb;
        }

        .meta td.lbl {
            background: #f2f2f2;
            font-weight: bold;
            width: 20%;
        }

        table.items {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 24px;
        }

        table.items th,
        table.items td {
            border: 1px solid #444;
            padding: 6px;
            text-align: left;
        }

        table.items th {
            background: #e9ecef;
            text-transform: uppercase;
            font-size: 10px;
        }

        .firmas {
            width: 100%;
            margin-top: 55px;
            border-collapse: collapse;
        }

        .firmas td {
            width: 33.3%;
            text-align: center;
            padding: 0 12px;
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
        <h1>{{ $institucion }}</h1>
        <h2>CONSTANCIA DE TRASLADO INTERNO DE BIENES N° {{ $numero }}</h2>
    </div>

    <table class="meta">
        <tr>
            <td class="lbl">PROGRAMA:</td>
            <td>{{ $programa }}</td>
            <td class="lbl">FECHA / HORA:</td>
            <td>{{ $fecha }} - {{ $hora }}</td>
        </tr>
        <tr>
            <td class="lbl">SALA DESTINO:</td>
            <td><strong>{{ $sala_destino }}</strong></td>
            <td class="lbl">REGISTRADO POR:</td>
            <td>{{ $responsable }}</td>
        </tr>
    </table>

    <table class="items">
        <thead>
            <tr>
                <th style="width: 35px; text-align: center;">N°</th>
                <th style="width: 85px;">CBI</th>
                <th>DESCRIPCIÓN DEL BIEN</th>
                <th>MARCA / MODELO</th>
                <th>SERIE</th>
                <th>SALA ORIGEN</th>
                <th style="width: 75px;">ESTADO</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($items as $idx => $item)
            <tr>
                <td style="text-align: center;">{{ $idx + 1 }}</td>
                <td><strong>{{ $item['cbi'] }}</strong></td>
                <td>{{ $item['descripcion'] }}</td>
                <td>{{ $item['marca'] }} / {{ $item['modelo'] }}</td>
                <td>{{ $item['serie'] }}</td>
                <td>{{ $item['sala_origen'] }}</td>
                <td>{{ $item['estado'] }}</td>
            </tr>
            @endforeach
        </tbody>
    </table>

    <p style="font-size: 10px; color: #333;">
        Total de bienes trasladados: <strong>{{ count($items) }}</strong>. Los equipos detallados quedan bajo custodia y responsabilidad de la sala de destino indicada.
    </p>

    <table class="firmas">
        <tr>
            <td>
                <div class="linea-firma">ENTREGADO POR<br><span style="font-weight: normal;">{{ $responsable }}</span></div>
            </td>
            <td>
                <div class="linea-firma">RECIBIDO POR<br><span style="font-weight: normal;">Responsable de {{ $sala_destino }}</span></div>
            </td>
            <td>
                <div class="linea-firma">V° B° COORDINACIÓN<br><span style="font-weight: normal;">{{ $programa }}</span></div>
            </td>
        </tr>
    </table>
</body>

</html>