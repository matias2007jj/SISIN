@php
    $mime = fn (?string $bin) => $bin === null ? '' : 'data:' . (str_starts_with($bin, 'GIF') ? 'image/gif' : (str_starts_with($bin, "\x89PNG") ? 'image/png' : 'image/jpeg')) . ';base64,' . base64_encode($bin);
    $logoDrelm = $mime($formato['logo_drelm'] ?? null);
    $logoInst  = $mime($formato['logo'] ?? null);

    $lista = collect($bienes)->sortBy([['sala_nombre', 'asc'], ['grupo_nombre', 'asc'], ['cbi', 'asc']])->values();
    $porSala = $lista->groupBy(fn ($b) => (string) ($b->sala_nombre ?: 'SIN SALA'));

    $totalGrupos = $lista->pluck('grupo_nombre')->filter()->unique()->count();
    $porEstado   = $lista->groupBy(fn ($b) => mb_strtoupper((string) ($b->estado_nombre ?: 'SIN ESTADO'), 'UTF-8'))->map->count();
    $claseEstado = fn (?string $n) => match (mb_strtoupper((string) $n, 'UTF-8')) {
        'NUEVO' => 'nuevo', 'BUENO' => 'bueno', 'REGULAR' => 'regular', 'MALO' => 'malo', default => '',
    };
@endphp
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Reporte de Bienes - {{ $tituloSala }}</title>
    <link rel="stylesheet" href="{{ asset('css/bien-reporte.css') }}">
</head>
<body>

    <div class="barra-acciones no-print">
        <button type="button" class="btn-pdf" onclick="window.print()">Guardar como PDF / Imprimir</button>
        <button type="button" class="btn-cerrar" onclick="window.close()">Cerrar</button>
    </div>

    <table class="rep-cab">
        <tr>
            <td class="rep-logo">@if ($logoInst)<img src="{{ $logoInst }}" alt="{{ $formato['nombre'] ?? '' }}">@endif</td>
            <td class="rep-inst">
                <div class="nombre">{{ implode(' ', $formato['lineas'] ?? []) }}</div>
                <div class="sub">{{ $nombrePrograma }}</div>
            </td>
            <td class="rep-titulo">
                <div class="t1">REPORTE DE BIENES</div>
                <div class="t2">Emitido el {{ $fechaHoy }}</div>
            </td>
            <td class="rep-drelm">@if ($logoDrelm)<img src="{{ $logoDrelm }}" alt="DRELM MINEDU">@endif</td>
        </tr>
    </table>

    <table class="rep-resumen">
        <tr>
            <td class="pc"><div class="n">{{ $lista->count() }}</div><div class="l">Bienes</div></td>
            <td class="pc"><div class="n">{{ $porSala->count() }}</div><div class="l">Salas</div></td>
            <td class="pc"><div class="n">{{ $totalGrupos }}</div><div class="l">Grupos</div></td>
            @foreach ($porEstado as $estado => $cantidad)
                <td class="pc"><div class="n">{{ $cantidad }}</div><div class="l">{{ $estado }}</div></td>
            @endforeach
        </tr>
    </table>

    @if (($docente ?? '') !== '' || ($responsables ?? '') !== '')
        <table class="rep-info">
            @if (($docente ?? '') !== '')
                <tr><td class="lbl">Coordinador</td><td>{{ $docente }}</td></tr>
            @endif
            @if (($responsables ?? '') !== '')
                <tr><td class="lbl">Asistente(s)</td><td>{{ $responsables }}</td></tr>
            @endif
        </table>
    @endif

    @forelse ($porSala as $sala => $items)
        <div class="sala-banda pc">SALA: {{ mb_strtoupper($sala, 'UTF-8') }} <span>{{ $items->count() }} bien(es)</span></div>
        <table class="rep-tabla">
            <thead>
                <tr>
                    <th class="c-nro tc">N°</th><th class="c-cbi">CBI</th><th class="c-desc">Descripción</th><th class="c-tipo">Tipo</th>
                    <th class="c-grupo">Grupo</th><th class="c-marca">Marca</th><th class="c-modelo">Modelo</th>
                    <th class="c-serie">Serie / Medida</th><th class="c-estado tc">Estado</th><th class="c-otras">Otras espec.</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($items as $i => $b)
                    <tr>
                        <td class="tc">{{ $i + 1 }}</td>
                        <td><strong>{{ $b->cbi }}</strong></td>
                        <td>{{ $b->descripcion }}</td>
                        <td>{{ $b->tipo_nombre }}</td>
                        <td>{{ $b->grupo_nombre }}</td>
                        <td>{{ $b->marca_nombre ?: '—' }}</td>
                        <td>{{ $b->modelo_nombre ?: '—' }}</td>
                        <td>{{ $b->serie_medida ?: '—' }}</td>
                        <td class="tc"><span class="badge pc {{ $claseEstado($b->estado_nombre) }}">{{ $b->estado_nombre }}</span></td>
                        <td>{{ $b->otras_especificaciones ?? '' }}</td>
                    </tr>
                @endforeach
            </tbody>
        </table>
        <div class="sala-total">Total en {{ $sala }}: <strong>{{ $items->count() }}</strong></div>
    @empty
        <div class="rep-vacio">No existen bienes registrados para el filtro seleccionado.</div>
    @endforelse

    <div class="rep-pie">
        <span>SISIN · Reporte de bienes</span>
        <span>Total general: <strong>{{ $lista->count() }}</strong> bien(es)</span>
    </div>

    <script>
        window.addEventListener('load', () => setTimeout(() => window.print(), 250));
    </script>
</body>
</html>
