<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\DeInstitucion;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class Institucion extends Model
{
    use Auditable, DeInstitucion, SoftDeletes;

    protected $table = 'instituciones';

    public const TIPOS = ['COLEGIO', 'INSTITUTO', 'UNIVERSIDAD'];

    protected $fillable = [
        'ruc', 'nombre', 'tipo', 'direccion',
        'encabezado', 'logo_ruta', 'mostrar_logo_drelm',
    ];

    protected $casts = [
        'mostrar_logo_drelm' => 'boolean',
    ];

    public function formatoExportacion(): array
    {
        $lineas = array_values(array_filter(array_map('trim', explode('|', (string) $this->encabezado))));
        if (! $lineas) {
            $lineas = [mb_strtoupper((string)$this->nombre, 'UTF-8')];
        }

        return [
            'nombre'     => mb_strtoupper((string) $this->nombre, 'UTF-8'), 'lineas'     =>$lineas,
            'logo'       => $this->leerArchivoPublico($this->logo_ruta),
            'logo_drelm' => $this->mostrar_logo_drelm ? $this->logoDrelm() : null,
        ];
    }

    private function logoDrelm(): ?string
    {
        foreach ([
            storage_path('app/plantillas/logo_drelm.png'),
            storage_path('app/plantillas/logo_drelm.jpg'),
            storage_path('app/plantillas/logo_drelm.gif'),
            public_path('img/logo_drelm.png'),
            public_path('img/logo-drelm.png'),
        ] as $archivoLocal) {
            if (is_file($archivoLocal)) {
                $contenido = @file_get_contents($archivoLocal);
                if ($contenido !== false &&$contenido !== '') {
                    return $contenido;
                }
            }
        }

        $ruta = storage_path('app/plantillas/formato_inventario.xlsx');
        if (! is_file($ruta) || ! class_exists(\ZipArchive::class)) {
            return null;
        }

        $zip = new \ZipArchive();
        if ($zip->open($ruta) !== true) {
            return null;
        }

        $bin =$zip->getFromName('xl/media/514d07f5abc6d2200c69b30a2f1cf3f4.gif');

        if ($bin === false) {
            $drawingXml  =$zip->getFromName('xl/drawings/drawing1.xml') ?: '';
            $drawingRels =$zip->getFromName('xl/drawings/_rels/drawing1.xml.rels') ?: '';

            if ($drawingXml !== '' && $drawingRels !== '') {$relsMap = [];
                if (preg_match_all('/Id="([^"]+)"[^>]*Target="([^"]+)"/', $drawingRels,$mRels, PREG_SET_ORDER)) {
                    foreach ($mRels as $rel) {$relsMap[$rel[1]] = ltrim(str_replace('../', 'xl/',$rel[2]), '/');
                    }
                }

                if (preg_match_all('/<xdr:(?:one|two)CellAnchor\b.*?<\/xdr:(?:one|two)CellAnchor>/s', $drawingXml,$anchors)) {
                    foreach ($anchors[0] as$anchor) {
                        if (str_contains($anchor, 'name="3 Imagen"') && preg_match('/r:embed="([^"]+)"/', $anchor, $mEmbed)) {$mediaPath = $relsMap[$mEmbed[1]] ?? null;
                            if ($mediaPath !== null) {$bin = $zip->getFromName($mediaPath);
                                break;
                            }
                        }
                    }
                }
            }
        }

        $zip->close();

        return $bin === false ? null : $bin;
    }

    private function leerArchivoPublico(?string $ruta): ?string
    {
        if (! $ruta) {
            return null;
        }
        $ruta = ltrim($ruta, '/');

        foreach ([storage_path('app/public/' . $ruta), public_path('storage/' . $ruta)] as $completa) {
            if (is_file($completa)) {
                $contenido = @file_get_contents($completa);
                if ($contenido !== false && $contenido !== '') {
                    return $contenido;
                }
            }
        }

        return null;
    }

    public function programas(): HasMany
    {
        return $this->hasMany(ProgramaEstudio::class);
    }

    public function usuarios(): HasMany
    {
        return $this->hasMany(Usuario::class);
    }
}