<?php

namespace App\Services;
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
            if (preg_match('/^(ESTADO 1|NOTA |RESUMEN POR)/', $primera . ' ')) {
                break;
            }

            $nuevas = $this->columnasDeFila($filas[$i]);
            if ($nuevas !== null && count($llenas) > 1
                && in_array($this->normalizar($celdas[$nuevas['descripcion']] ?? ''), self::ALIAS['descripcion'], true)) {
                $columnas = $nuevas;
                continue;
            }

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
                $registro[$campo] = isset($columnas[$campo]) ? ($celdas[$columnas[$campo]] ?? '') : null;
            }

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

    private function columnasDeFila(array $fila): ?array
    {
        $titulos  = array_map(fn ($v) => $this->normalizar($v), $fila);
        $columnas = [];
        foreach (self::ALIAS as $campo => $alias) {
            foreach ($alias as $nombre) { 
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

        foreach ($valoresPorFila as $valores) {
            foreach ($valores as $k => $valor) {
                if ($this->normalizar($valor) === 'SALA' && isset($valores[$k + 1])) {
                    return $valores[$k + 1];
                }
            }
        }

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

    private function normalizar(mixed $valor): string
    {
        $texto = strtr(mb_strtoupper((string) $valor, 'UTF-8'), ['Á' => 'A', 'É' => 'E', 'Í' => 'I', 'Ó' => 'O', 'Ú' => 'U', 'Ü' => 'U']);

        return trim((string) preg_replace('/[^A-Z0-9Ñ]+/u', ' ', $texto));
    }
}
