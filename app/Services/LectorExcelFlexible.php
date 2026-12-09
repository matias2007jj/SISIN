<?php

namespace App\Services;

/**
 * Convierte las filas de cualquier hoja en registros de bienes, reconociendo
 * las columnas por el nombre del encabezado (en cualquier orden y posición).
 */
class LectorExcelFlexible
{
    private const ALIAS = [
        'cbi'         => ['CBI', 'CODIGO CBI', 'COD CBI', 'CODIGO', 'COD'],
        'descripcion' => ['DESCRIPCION DEL BIEN', 'DESCRIPCION', 'NOMBRE DEL BIEN', 'BIEN', 'DENOMINACION', 'ARTICULO', 'EQUIPO', 'NOMBRE'],
        'sala'        => ['SALA', 'AMBIENTE', 'LABORATORIO', 'AULA', 'UBICACION'],
        'grupo'       => ['GRUPO'],
        'tipo'        => ['TIPO', 'TIPO DE BIEN'],
        'marca'       => ['MARCA'],
        'modelo'      => ['MODELO'],
        'serie'       => ['SERIE MEDIDA', 'SERIE', 'NUMERO DE SERIE', 'N SERIE', 'MEDIDA'],
        'estado'      => ['ESTADO', 'CONDICION'],
        'otras'       => ['OTRAS ESPECIFICACIONES', 'ESPECIFICACIONES', 'OBSERVACIONES', 'OBSERVACION'],
        'inventario'  => ['INV 2025', 'CODIGO INVENTARIO', 'COD INVENTARIO'],
    ];

    /** Devuelve null si la hoja no tiene una fila de encabezados reconocible. */
    public function leer(array $filas, string $hoja): ?array
    {
        [$inicio, $columnas] = $this->buscarEncabezado($filas);
        if ($inicio === null) {
            return null;
        }

        $salaCabecera = $this->salaDeCabecera(array_slice($filas, 0, $inicio));
        $grupo        = '';
        $registros    = [];

        for ($i = $inicio + 1; $i < count($filas); $i++) {
            $celdas   = array_map(fn ($v) => trim((string) $v), $filas[$i]);
            $llenas   = array_filter($celdas, fn ($v) => $v !== '');
            if (! $llenas) {
                continue;
            }

            $primera = $this->normalizar(reset($llenas));
            // Pie del formato oficial: leyenda, nota o resumen
            if (preg_match('/^(ESTADO 1|NOTA |RESUMEN POR)/', $primera . ' ')) {
                break;
            }

            // Segunda tabla en la misma hoja (ej. "MUEBLES Y BIENES DIVERSOS") con su propio encabezado:
            // las columnas pueden estar en otras posiciones, así que se vuelven a leer desde esta fila.
            $nuevas = $this->columnasDeFila($filas[$i]);
            if ($nuevas !== null && count($llenas) > 1
                && in_array($this->normalizar($celdas[$nuevas['descripcion']] ?? ''), self::ALIAS['descripcion'], true)) {
                $columnas = $nuevas;
                continue;
            }

            // Fila de sección (ej. "MAQUINA 01"): un solo texto fuera de la columna descripción
            // También se acepta en la columna descripción si es "PC 01" / "MAQUINA 01" sin más datos.
            $esEtiquetaPc = (bool) preg_match('/^(MAQUINA|PC) (\d+)$/', $primera);
            if (count(array_unique($llenas)) === 1 && ! ctype_digit($primera)
                && (array_key_first($llenas) !== $columnas['descripcion'] || $esEtiquetaPc)) {
                $grupo = preg_match('/^(?:MAQUINA|PC) (\d+)$/', $primera, $m)
                    ? sprintf('PC%02d', $m[1])
                    : reset($llenas);
                continue;
            }

            $registro = ['hoja' => $hoja, 'fila' => $i + 1];
            foreach (array_keys(self::ALIAS) as $campo) {
                // null = el archivo no tiene esa columna (no se sobrescribe lo ya guardado)
                $registro[$campo] = isset($columnas[$campo]) ? ($celdas[$columnas[$campo]] ?? '') : null;
            }

            // Encabezado repetido o fila sin datos útiles
            if ($this->normalizar($registro['descripcion']) === '' && $this->sinValor($registro['cbi'])) {
                continue;
            }
            if (in_array($this->normalizar($registro['descripcion']), self::ALIAS['descripcion'], true)) {
                continue;
            }

            $registro['sala']  = $registro['sala'] ?: ($salaCabecera ?: null);
            $registro['grupo'] = $registro['grupo'] ?: ($grupo ?: null);
            $registros[] = $registro;
        }

        return $registros;
    }

    public function sinValor(?string $valor): bool
    {
        return in_array(mb_strtoupper(trim((string) $valor), 'UTF-8'), ['', '-', 'S/N', 'S/C', 'SN', 'SIN CODIGO'], true);
    }

    private function buscarEncabezado(array $filas): array
    {
        $mejor = [null, []];

        foreach (array_slice($filas, 0, 40) as $i => $fila) {
            $columnas = $this->columnasDeFila($fila);
            if ($columnas !== null && count($columnas) > count($mejor[1])) {
                $mejor = [$i, $columnas];
            }
        }

        return $mejor;
    }

    /** Columnas reconocidas en una fila de encabezados; null si no parece un encabezado. */
    private function columnasDeFila(array $fila): ?array
    {
        $titulos  = array_map(fn ($v) => $this->normalizar($v), $fila);
        $columnas = [];
        foreach (self::ALIAS as $campo => $alias) {
            foreach ($alias as $nombre) {   // el orden de los alias define la prioridad
                $col = array_search($nombre, $titulos, true);
                if ($col !== false) {
                    $columnas[$campo] = $col;
                    break;
                }
            }
        }

        return isset($columnas['descripcion']) && count($columnas) >= 2 ? $columnas : null;
    }

    private function salaDeCabecera(array $filas): string
    {
        $valoresPorFila = [];
        foreach ($filas as $fila) {
            $valoresPorFila[] = array_values(array_filter(array_map(fn ($v) => trim((string) $v), $fila), fn ($v) => $v !== ''));
        }

        // 1) Etiqueta "Sala" seguida de su valor
        foreach ($valoresPorFila as $valores) {
            foreach ($valores as $k => $valor) {
                if ($this->normalizar($valor) === 'SALA' && isset($valores[$k + 1])) {
                    return $valores[$k + 1];
                }
            }
        }

        // 2) Hojas sin la etiqueta "Sala": en la fila "Fecha de entrega" el último valor que no es fecha
        //    es el ambiente (ej. "Fecha de entrega | 19/11/2025 | Modulo Nro 02")
        foreach ($valoresPorFila as $valores) {
            if (($valores[0] ?? null) === null || $this->normalizar($valores[0]) !== 'FECHA DE ENTREGA') {
                continue;
            }
            for ($k = count($valores) - 1; $k >= 1; $k--) {
                if (! preg_match('/^\d{1,4}[\/\-.]\d{1,2}[\/\-.]\d{1,4}/', $valores[$k]) && $this->normalizar($valores[$k]) !== 'CARGO') {
                    return $valores[$k];
                }
            }
        }

        return '';
    }

    /** Mayúsculas, sin tildes ni signos: "Descripción:" => "DESCRIPCION". */
    private function normalizar(mixed $valor): string
    {
        $texto = strtr(mb_strtoupper((string) $valor, 'UTF-8'), ['Á' => 'A', 'É' => 'E', 'Í' => 'I', 'Ó' => 'O', 'Ú' => 'U', 'Ü' => 'U']);

        return trim((string) preg_replace('/[^A-Z0-9Ñ]+/u', ' ', $texto));
    }
}
