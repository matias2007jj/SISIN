<?php

namespace App\Models;

use App\Models\Concerns\Auditable;
use App\Models\Concerns\DeInstitucion;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\SoftDeletes;

class Bien extends Model
{
    use Auditable, DeInstitucion, SoftDeletes;

    protected $table = 'bienes';   

    protected $fillable = [
        'sala_id', 'grupo_id', 'cbi', 'tipo_id', 'descripcion',
        'marca_id', 'modelo_id', 'serie_medida', 'estado_id', 'otras_especificaciones',
        'prestado', 'prestado_por',
    ];

    protected $casts = ['prestado' => 'boolean'];

    /** Texto para reportes: "PRESTADO" o "PRESTADO POR: ..." (vacío si no es prestado). */
    public function textoPrestamo(): string
    {
        if (! $this->prestado) {
            return '';
        }

        return $this->prestado_por ? 'PRESTADO POR: ' . $this->prestado_por : 'PRESTADO';
    }

    public function sala(): BelongsTo   { return $this->belongsTo(Sala::class); }
    public function grupo(): BelongsTo  { return $this->belongsTo(Grupo::class); }
    public function tipo(): BelongsTo   { return $this->belongsTo(Tipo::class); }
    public function marca(): BelongsTo  { return $this->belongsTo(Marca::class); }
    public function modelo(): BelongsTo { return $this->belongsTo(Modelo::class); }
    public function estado(): BelongsTo { return $this->belongsTo(Estado::class); }

    public function rutaInstitucion(): string
    {
        return 'sala.programaEstudio';
    }
}
