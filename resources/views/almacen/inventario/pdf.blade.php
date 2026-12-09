@php
    $mime = fn (?string $bin) => $bin === null ? '' : 'data:' . (str_starts_with($bin, 'GIF') ? 'image/gif' : (str_starts_with($bin, "\x89PNG") ? 'image/png' : 'image/jpeg')) . ';base64,' . base64_encode($bin);
    $logoDrelmBase64 = $mime($formato['logo_drelm'] ?? null);
    $logoJctBase64   = $mime($formato['logo'] ?? null);

    $codigo     = $inventario->serie . '-' . str_pad($inventario->numero, 6, '0', STR_PAD_LEFT);
    $tituloSala = mb_strtoupper((string) $inventario->nombre_sala, 'UTF-8');
    $programa   = $inventario->programaEstudio->nombre ?? '';
    $docente    = (string) $inventario->nombre_coordinador;
@endphp
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Inventario {{ $codigo }} - {{ $tituloSala }}</title>
    <link rel="stylesheet" href="{{ asset('css/bien-pdf.css') }}">
    <style>
        .fila-grupo td {
            background-color: #D9D9D9 !important;
            font-weight: bold;
            text-align: left;
            padding: 5px 8px;
            font-size: 11px;
            -webkit-print-color-adjust: exact;
            print-color-adjust: exact;
        }
        .fila-grupo.fuera td { background-color: #F4CCCC !important; }
    </style>
</head>
<body>

    <div class="barra-acciones no-print">
        <button type="button" class="btn-pdf" onclick="window.print()">Guardar como PDF / Imprimir</button>
        <button type="button" class="btn-cerrar" onclick="window.close()">Cerrar</button>
    </div>

    <table class="cabecera-top">
        <tr>
            <td class="col-top-izq">
                @if ($logoDrelmBase64)
                    <img src="{{ $logoDrelmBase64 }}" alt="DRELM MINEDU" class="logo-drelm">
                @endif
            </td>

            <td class="col-top-centro">
                <div class="instituto-pill">
                    @if ($logoJctBase64)
                        <img src="{{ $logoJctBase64 }}" alt="{{ $formato['nombre'] ?? '' }}" class="logo-jct">
                    @endif
                    <div class="instituto-texto">
                        {!! implode('<br>', array_map('e', $formato['lineas'] ?? [])) !!}
                    </div>
                </div>
            </td>

            <td class="col-top-der">
                <div class="titulo-gris">
                    INVENTARIO DE {{ $tituloSala }}
                </div>
            </td>
        </tr>
    </table>

    <table class="meta-table">
        <tr>
            <td class="meta-col-lbl-izq">Docente responsable</td>
            <td colspan="2" class="meta-box">{{ $docente }}</td>
            <td class="meta-col-lbl-der">Cargo</td>
            <td class="meta-col-val-der meta-box">{{ $docente !== '' ? 'Coordinador de ' . $programa : '' }}</td>
        </tr>
        <tr class="meta-sep"><td colspan="5"></td></tr>
        <tr>
            <td class="meta-col-lbl-izq">Responsable de entrega</td>
            <td colspan="2" class="meta-box">{{ $responsables }}</td>
            <td class="meta-col-lbl-der">Cargo</td>
            <td class="meta-col-val-der meta-box">{{ $cargo_entrega ?? '' }}</td>
        </tr>
        <tr class="meta-sep"><td colspan="5"></td></tr>
        <tr>
            <td class="meta-col-lbl-izq">Fecha de entrega</td>
            <td class="meta-col-val-1 meta-box">{{ $inventario->fecha_entrega?->format('d/m/Y') ?? '' }}</td>
            <td class="meta-col-val-2"></td>
            <td class="meta-col-lbl-der">Sala</td>
            <td class="meta-col-val-der meta-box">{{ $tituloSala }}</td>
        </tr>
    </table>

    <table class="tabla-inventario">
        <thead>
            <tr>
                <th class="th-gris col-nro">Nº</th>
                <th class="th-gris col-inv">INV {{ $aniosInv[0] ?? (date('Y') - 1) }}</th>
                <th class="th-gris col-inv">INV {{ $aniosInv[1] ?? (date('Y') - 2) }}</th>
                <th class="th-gris col-inv">INV {{ $aniosInv[2] ?? (date('Y') - 3) }}</th>
                <th class="th-gris col-pat">CODIGO PATRIMONIAL</th>
                <th class="th-naranja col-cbi">CBI</th>
                <th class="th-crema col-desc">DESCRIPCIÓN DEL BIEN</th>
                <th class="th-verde col-marca">MARCA</th>
                <th class="th-celeste col-modelo">MODELO</th>
                <th class="th-azul col-serie">SERIE/MEDIDA</th>
                <th class="th-estado col-estado">ESTADO</th>
                <th class="th-oliva col-otras">OTRAS ESPECIFICACIONES</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($grupos as $nombreGrupo => $items)
                <tr class="fila-grupo">
                    <td colspan="12">
                        GRUPO: {{ mb_strtoupper($nombreGrupo, 'UTF-8') }} ({{ $items->count() }})
                    </td>
                </tr>
                @foreach ($items as $idx => $d)
                    @php $hist = $mapaHistorico[$d->bien_id] ?? []; @endphp
                    <tr>
                        <td class="tc">{{ $idx + 1 }}</td>
                        <td class="tc">{{ $hist[$aniosInv[0]] ?? 'S/N' }}</td>
                        <td class="tc">{{ $hist[$aniosInv[1]] ?? 'S/N' }}</td>
                        <td class="tc">{{ $hist[$aniosInv[2]] ?? 'S/N' }}</td>
                        <td class="tc">{{ $mapaPatrimonial[$d->bien_id] ?? 'S/N' }}</td>
                        <td class="tc">{{ $d->cbi }}</td>
                        <td class="tl">{{ $d->descripcion }}</td>
                        <td class="tc">{{ $d->nombre_marca ?: 'S/M' }}</td>
                        <td class="tc">{{ $d->nombre_modelo ?: 'S/M' }}</td>
                        <td class="tc">{{ $d->serie_medida ?: 'S/SERIE' }}</td>
                        <td class="tc">{{ mb_strtoupper((string) $d->nombre_estado, 'UTF-8') }}</td>
                        <td class="tl">{{ $d->otras_especificaciones ?? '' }}</td>
                    </tr>
                @endforeach
            @empty
                <tr>
                    <td colspan="12" class="tc celda-vacia">Este inventario no tiene bienes en servicio.</td>
                </tr>
            @endforelse

            @if ($fueraDeServicio->isNotEmpty())
                <tr class="fila-grupo fuera">
                    <td colspan="12">BIENES FUERA DE SERVICIO ({{ $fueraDeServicio->count() }})</td>
                </tr>
                @foreach ($fueraDeServicio as $idx => $d)
                    @php $hist = $mapaHistorico[$d->bien_id] ?? []; @endphp
                    <tr>
                        <td class="tc">{{ $idx + 1 }}</td>
                        <td class="tc">{{ $hist[$aniosInv[0]] ?? 'S/N' }}</td>
                        <td class="tc">{{ $hist[$aniosInv[1]] ?? 'S/N' }}</td>
                        <td class="tc">{{ $hist[$aniosInv[2]] ?? 'S/N' }}</td>
                        <td class="tc">{{ $mapaPatrimonial[$d->bien_id] ?? 'S/N' }}</td>
                        <td class="tc">{{ $d->cbi }}</td>
                        <td class="tl">{{ $d->descripcion }}</td>
                        <td class="tc">{{ $d->nombre_marca ?: 'S/M' }}</td>
                        <td class="tc">{{ $d->nombre_modelo ?: 'S/M' }}</td>
                        <td class="tc">{{ $d->serie_medida ?: 'S/SERIE' }}</td>
                        <td class="tc">{{ mb_strtoupper((string) $d->nombre_estado, 'UTF-8') }}</td>
                        <td class="tl">{{ trim(($d->nombre_grupo ? $d->nombre_grupo . ' - ' : '') . ($d->otras_especificaciones ?? ''), ' -') }}</td>
                    </tr>
                @endforeach
            @endif
        </tbody>
    </table>

    <div class="leyenda">
        SIN MARCA=S/M, SIN NUMERO= S/N, SIN SERIE =S/SERIE
    </div>

    @if ($inventario->observacion)
        <div class="leyenda" style="text-align:left;"><strong>Observaciones:</strong> {{ $inventario->observacion }}</div>
    @endif

    <div class="nota-legal">
        NOTA : En caso de robo, extravío o deterioro, el servidor deberá dar cuenta a su jefe adjuntando la correspondiente denuncia policial del hecho, caso contrario asumirá la responsabilidad de reparación y/o reposición del bien.
    </div>

    <script>
        window.addEventListener('load', () => {
            setTimeout(() => window.print(), 250);
        });
    </script>
</body>
</html>