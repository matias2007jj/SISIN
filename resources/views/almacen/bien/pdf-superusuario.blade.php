@php
    $gruposSu = collect($bienes)->groupBy(fn ($b) => ($b->institucion_nombre ?? '') . '||' . ($b->grupo_nombre ?: 'SIN GRUPO'));
@endphp
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>SISIN - Inventario general de bienes</title>
    <link rel="stylesheet" href="{{ asset('css/bien-pdf-superusuario.css') }}">
    <style>
        .fila-grupo-su td {
            background-color: #D1E7DD !important;
            font-weight: bold;
            text-align: left;
            padding: 5px 8px;
            border: 1px solid #000;
            -webkit-print-color-adjust: exact;
            print-color-adjust: exact;
        }
    </style>
</head>
<body>

    <div class="barra-acciones no-print">
        <button type="button" class="btn-pdf" onclick="window.print()">Guardar como PDF / Imprimir</button>
        <button type="button" class="btn-cerrar" onclick="window.close()">Cerrar</button>
    </div>

    <div class="titulo-su">SISIN - INVENTARIO GENERAL DE BIENES</div>

    <table class="resumen-su">
        <tr><td class="lbl">Reporte emitido por</td><td>SUPERUSUARIO</td></tr>
        <tr><td class="lbl">Fecha de emisión</td><td>{{ $fechaHoy }}</td></tr>
        <tr><td class="lbl">Instituciones incluidas</td><td>{{ $bienes->pluck('institucion_nombre')->filter()->unique()->count() }}</td></tr>
        <tr><td class="lbl">Total de bienes</td><td>{{ $bienes->count() }}</td></tr>
    </table>

    <table class="tabla-su">
        <thead>
            <tr>
                <th class="col-nro">Nº</th>
                <th class="col-inst">INSTITUCIÓN</th>
                <th class="col-prog">PROGRAMA</th>
                <th class="col-sala">SALA</th>
                <th class="col-cbi">CBI</th>
                <th class="col-desc">DESCRIPCIÓN DEL BIEN</th>
                <th class="col-marca">MARCA</th>
                <th class="col-modelo">MODELO</th>
                <th class="col-serie">SERIE/MEDIDA</th>
                <th class="col-estado">ESTADO</th>
                <th class="col-otras">OTRAS ESPECIFICACIONES</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($gruposSu as $items)
                @php $primero = $items->first(); @endphp
                <tr class="fila-grupo-su">
                    <td colspan="11">
                        {{ $primero->institucion_nombre ?? '' }} — GRUPO: {{ mb_strtoupper((string) ($primero->grupo_nombre ?: 'SIN GRUPO'), 'UTF-8') }} ({{ $items->count() }})
                    </td>
                </tr>
                @foreach ($items as $idx => $b)
                    <tr>
                        <td class="tc">{{ $idx + 1 }}</td>
                        <td class="tl">{{ $b->institucion_nombre }}</td>
                        <td class="tl">{{ $b->programa_estudio_nombre }}</td>
                        <td class="tl">{{ $b->sala_nombre }}</td>
                        <td class="tc">{{ $b->cbi }}</td>
                        <td class="tl">{{ $b->descripcion }}</td>
                        <td class="tc">{{ $b->marca_nombre ?: 'S/M' }}</td>
                        <td class="tc">{{ $b->modelo_nombre ?: 'S/M' }}</td>
                        <td class="tc">{{ $b->serie_medida ?: 'S/SERIE' }}</td>
                        <td class="tc">{{ mb_strtoupper((string) ($b->estado_nombre ?? ''), 'UTF-8') }}</td>
                        <td class="tl">{{ $b->otras_especificaciones ?? '' }}</td>
                    </tr>
                @endforeach
            @empty
                <tr><td colspan="11" class="tc celda-vacia">No existen bienes registrados para el filtro seleccionado.</td></tr>
            @endforelse
        </tbody>
    </table>

    <div class="pie-su">
        <table>
            <tr><th>RESUMEN POR INSTITUCIÓN</th><th>CANTIDAD DE BIENES</th></tr>
            @foreach ($bienes->groupBy('institucion_nombre') as $nombre => $items)
                <tr><td>{{ $nombre }}</td><td>{{ $items->count() }}</td></tr>
            @endforeach
        </table>
    </div>

    <script>
        window.addEventListener('load', () => setTimeout(() => window.print(), 250));
    </script>
</body>
</html>    <script>
        window.addEventListener('load', () => setTimeout(() => window.print(), 250));
    </script>
</body>
</html>
