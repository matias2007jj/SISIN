<?php

namespace App\Support;

/**
 * Formato de los asistentes que firman la entrega en los reportes exportados.
 *   Responsable de entrega:  "Segundo Teodulo Sanchez Rodriguez/ Delgado Herrera Eduardo Andres"
 *   Cargo:                   "Asistente del área de <programa> - T1 - T2"
 */
class AsistentesTurno
{
    public const ETIQUETAS = ['T1' => 'Diurno', 'T2' => 'Nocturno'];

    public static function nombre(?string $nombre): string
    {
        return mb_convert_case(mb_strtolower(trim((string) $nombre), 'UTF-8'), MB_CASE_TITLE, 'UTF-8');
    }

    /**
     * @param array<string, ?string> $porTurno ['T1' => nombre|null, 'T2' => nombre|null]
     * @param iterable<string>       $sinTurno asistentes del programa que no tienen turno (solo si $porTurno está vacío)
     */
    public static function formatear(array $porTurno, iterable $sinTurno, ?string $programa): array
    {
        $conTurno = collect($porTurno)->filter(fn ($n) => filled($n));
        $lista    = $conTurno->isNotEmpty() ? $conTurno : collect($sinTurno)->filter()->values();
        $area     = 'Asistente del área de ' . trim((string) $programa);

        return [
            'responsables'  => $lista->map(fn ($n) => self::nombre($n))->implode('/ '),
            'cargo_entrega' => match (true) {
                $lista->isEmpty()      => '',
                $conTurno->isNotEmpty() => $area . ' - ' . $conTurno->keys()->implode(' - '),
                default                => $area,
            },
        ];
    }
}
