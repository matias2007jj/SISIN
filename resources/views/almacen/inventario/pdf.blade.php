<!DOCTYPE html>
@php
    $mime = fn (?string $bin) => $bin === null ? '' : 'data:' . (str_starts_with($bin, 'GIF') ? 'image/gif' : (str_starts_with($bin, "\x89PNG") ? 'image/png' : 'image/jpeg')) . ';base64,' . base64_encode($bin);
    $logoDrelm = $mime($formato['logo_drelm'] ?? null);
    $logoInst  = $mime($formato['logo'] ?? null);
    $codigo    = $inventario->serie . '-' . str_pad($inventario->numero, 6, '0', STR_PAD_LEFT);
@endphp
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Inventario {{ $codigo }}</title>
    <style>
        @page { size: A4 landscape; margin: 8mm; }
        * { box-sizing: border-box; }
        body { font-family: Arial, Helvetica, sans-serif; font-size: 8.5pt; color: #111; margin: 0; padding: 12px; }
        .barra { display: flex; justify-content: flex-end; gap: 8px; margin-bottom: 10px; padding-bottom: 8px; border-bottom: 1px solid #cbd5e1; }
        .barra button { border: none; padding: 8px 16px; border-radius: 6px; font-weight: bold; cursor: pointer; font-size: 13px; color: #fff; background: #0f5132; }
        .barra button.sec { background: #475569; }
        @media print { body { padding: 0; } .no-print { display: none !important; } }

        table { width: 100%; border-collapse: collapse; }
        .cab td { vertical-align: middle; }
        .cab .izq { width: 20%; } .cab .der { width: 20%; }
        .cab .centro { text-align: center; }
        .cab img { max-height: 70px; max-width: 100%; }
        .inst { font-weight: bold; font-size: 13pt; line-height: 1.25; }
        .titulo { text-align: center; font-size: 13pt; font-weight: bold; background: #e5e7eb; border: 1px solid #000; padding: 6px; margin: 8px 0; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        .meta td { border: 1px solid #000; padding: 3px 6px; }
        .meta td.l { background: #e5e7eb; font-weight: bold; width: 14%; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        .seccion { background: #1f3a5f; color: #fff; font-weight: bold; padding: 4px 8px; margin: 12px 0 4px; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        .seccion.fuera { background: #7f1d1d; }
        .grupo { font-weight: bold; margin: 8px 0 3px; }
        .det th { background: #d9d9d9; border: 1px solid #000; padding: 3px; font-size: 8pt; -webkit-print-color-adjust: exact; print-color-adjust: exact; }
        .det td { border: 1px solid #555; padding: 3px; font-size: 8pt; vertical-align: middle; }
        .det tr { page-break-inside: avoid; }
        .det thead { display: table-header-group; }
        .tc { text-align: center; }
        .total { text-align: right; font-size: 8pt; margin-top: 3px; }
        .obs { margin-top: 12px; }
    </style>
</head>
<body>
    <div class="barra no-print">
        <button type="button" onclick="window.print()">Guardar como PDF / Imprimir</button>
        <button type="button" class="sec" onclick="window.close()">Cerrar</button>
    </div>

    <table class="cab">
        <tr>
            <td class="izq">@if ($logoDrelm)<img src="{{ $logoDrelm }}" alt="DRELM MINEDU">@endif</td>
            <td class="centro">
                @if ($logoInst)<img src="{{ $logoInst }}" alt="{{ $formato['nombre'] }}" style="margin-right:10px;vertical-align:middle;">@endif
                <span class="inst" style="vertical-align:middle;">{!! implode('<br>', array_map('e', $formato['lineas'])) !!}</span>
            </td>
            <td class="der"></td>
        </tr>
    </table>

    <div class="titulo">INVENTARIO DE {{ mb_strtoupper($inventario->nombre_sala, 'UTF-8') }} &nbsp;·&nbsp; N° {{ $codigo }}</div>

    <table class="meta">
        <tr>
            <td class="l">Institución</td><td>{{ $inventario->programaEstudio->institucion->nombre ?? '-' }}</td>
            <td class="l">Programa</td><td>{{ $inventario->programaEstudio->nombre ?? '-' }}</td>
        </tr>
        <tr>
            <td class="l">Sala</td><td>{{ $inventario->nombre_sala }}</td>
            <td class="l">Fecha de entrega</td><td>{{ $inventario->fecha_entrega?->format('d/m/Y') ?? '-' }}</td>
        </tr>
        <tr>
            <td class="l">Coordinador</td><td>{{ $inventario->nombre_coordinador ?: '-' }}</td>
            <td class="l">Estado</td><td>{{ $inventario->estado_inventario }}</td>
        </tr>
        <tr>
            <td class="l">Asistente T1</td><td>{{ $inventario->nombre_asistente_t1 ?: '-' }}</td>
            <td class="l">Asistente T2</td><td>{{ $inventario->nombre_asistente_t2 ?: '-' }}</td>
        </tr>
    </table>

    <div class="seccion">DETALLE DE BIENES</div>
    @forelse ($grupos as $nombreGrupo => $items)
        <div class="grupo">GRUPO: {{ $nombreGrupo }}</div>
        <table class="det">
            <thead>
                <tr><th style="width:8%">N° DRELM</th><th style="width:9%">CBI</th><th>DESCRIPCIÓN</th><th style="width:10%">MARCA</th><th style="width:11%">MODELO</th><th style="width:12%">SERIE/MEDIDA</th><th style="width:8%">ESTADO</th><th style="width:16%">OTRAS ESPECIFICACIONES</th></tr>
            </thead>
            <tbody>
                @foreach ($items as $d)
                    <tr>
                        <td class="tc">{{ $d->nro_drelm }}</td>
                        <td class="tc">{{ $d->cbi }}</td>
                        <td>{{ $d->descripcion }}</td>
                        <td class="tc">{{ $d->nombre_marca ?: 'S/M' }}</td>
                        <td class="tc">{{ $d->nombre_modelo ?: 'S/M' }}</td>
                        <td class="tc">{{ $d->serie_medida ?: 'S/SERIE' }}</td>
                        <td class="tc">{{ $d->nombre_estado }}</td>
                        <td>{{ $d->otras_especificaciones }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>
        <div class="total">Total de bienes: {{ $items->count() }}</div>
    @empty
        <p class="tc">Este inventario no tiene bienes en servicio.</p>
    @endforelse
    @if ($grupos->isNotEmpty())
        <div class="total"><strong>Total de bienes en servicio: {{ $totalEnServicio }}</strong></div>
    @endif

    <div class="seccion fuera">BIENES FUERA DE SERVICIO</div>
    @if ($fueraDeServicio->isEmpty())
        <p class="tc">No existen bienes deshabilitados en esta sala.</p>
    @else
        <table class="det">
            <thead>
                <tr><th>GRUPO</th><th>CBI</th><th>DESCRIPCIÓN</th><th>MARCA</th><th>MODELO</th><th>SERIE/MEDIDA</th><th>OTRAS ESPECIFICACIONES</th></tr>
            </thead>
            <tbody>
                @foreach ($fueraDeServicio as $d)
                    <tr>
                        <td>{{ $d->nombre_grupo }}</td>
                        <td class="tc">{{ $d->cbi }}</td>
                        <td>{{ $d->descripcion }}</td>
                        <td class="tc">{{ $d->nombre_marca ?: 'S/M' }}</td>
                        <td class="tc">{{ $d->nombre_modelo ?: 'S/M' }}</td>
                        <td class="tc">{{ $d->serie_medida ?: 'S/SERIE' }}</td>
                        <td>{{ $d->otras_especificaciones }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>
        <div class="total">Total de bienes fuera de servicio: {{ $fueraDeServicio->count() }}</div>
    @endif

    <div class="obs"><strong>Observaciones:</strong> {{ $inventario->observacion ?: '-' }}</div>

    <script>window.addEventListener('load', () => setTimeout(() => window.print(), 250));</script>
</body>
</html>
