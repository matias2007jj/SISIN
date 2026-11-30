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

    /**
     * Datos del diseño de exportación (Excel/PDF) de la institución.
     * Si no configuró nada, usa su nombre como encabezado y deja en blanco los demás datos.
     */
    public function formatoExportacion(): array
    {
        $lineas = array_values(array_filter(array_map('trim', explode('|', (string) $this->encabezado))));
        if (! $lineas) {
            $lineas = [mb_strtoupper((string) $this->nombre, 'UTF-8')];
        }

        return [
            'nombre'              => mb_strtoupper((string) $this->nombre, 'UTF-8'),
            'lineas'              => $lineas,
            'logo'                => $this->leerArchivoPublico($this->logo_ruta),
            'logo_drelm'          => $this->mostrar_logo_drelm ? $this->logoDrelm() : null,
        ];
    }

    /** Logo DRELM / MINEDU: se toma de la plantilla oficial de inventario. */
    private function logoDrelm(): ?string
    {
        $ruta = storage_path('app/plantillas/formato_inventario.xlsx');
        if (! is_file($ruta) || ! class_exists(\ZipArchive::class)) {
            return null;
        }
        $zip = new \ZipArchive();
        if ($zip->open($ruta) !== true) {
            return null;
        }
        $bin = $zip->getFromName('xl/media/514d07f5abc6d2200c69b30a2f1cf3f4.gif');
        $zip->close();

        return $bin === false ? null : $bin;
    }

    private function leerArchivoPublico(?string $ruta): ?string
    {
        if (! $ruta) {
            return null;
        }
        $completa = storage_path('app/public/' . ltrim($ruta, '/'));

        return is_file($completa) ? (file_get_contents($completa) ?: null) : null;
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
