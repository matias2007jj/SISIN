<?php

namespace App\Services;

use App\Models\Bien;
use App\Models\Estado;
use App\Models\Grupo;
use App\Models\Institucion;
use App\Models\Marca;
use App\Models\Modelo;
use App\Models\Sala;
use App\Models\Tipo;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;
use PhpOffice\PhpSpreadsheet\Cell\DataType;
use PhpOffice\PhpSpreadsheet\IOFactory;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Style\Alignment;
use PhpOffice\PhpSpreadsheet\Style\Border;
use PhpOffice\PhpSpreadsheet\Style\Fill;
use PhpOffice\PhpSpreadsheet\Worksheet\Drawing;
use PhpOffice\PhpSpreadsheet\Worksheet\MemoryDrawing;
use PhpOffice\PhpSpreadsheet\Worksheet\PageSetup;
use PhpOffice\PhpSpreadsheet\Worksheet\SheetView;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use Symfony\Component\HttpFoundation\StreamedResponse;

class BienExcelService
{
    private const ESTADO_INACTIVO = 6;

    public function importar(UploadedFile $archivo, int $programaId, ?Sala $salaElegida = null): array
    {
        $registros = $this->leerArchivo($archivo);
        $lector    = new LectorExcelFlexible();
        $repetidos = [];

        if (empty($registros)) {
            throw ValidationException::withMessages([
                'archivo' => 'No se encontraron bienes. El archivo necesita una fila de encabezados con DESCRIPCIÓN y, al menos, otro campo (CBI, MARCA, MODELO, ESTADO...).',
            ]);
        }

        $creados      = 0;
        $actualizados = 0;
        $erroresFilas = [];
        $usuarioId    = Auth::id();

        DB::transaction(function () use (
            $registros, $programaId, $usuarioId,
            &$creados, &$actualizados, &$erroresFilas,
            $lector, &$repetidos, $salaElegida
        ) {
            $grupoPorDefecto = Grupo::firstOrCreate(['nombre' => 'GENERAL', 'programa_estudio_id' => $programaId]);
            $tipoPorDefecto  = Tipo::firstOrCreate(['nombre' => 'EQUIPO / MOBILIARIO', 'programa_estudio_id' => $programaId]);

            $estadoPorDefecto = Estado::where('id', '!=', self::ESTADO_INACTIVO)->orderBy('id')->first();
            $cacheSalas       = [];

            foreach ($registros as $reg) {
                $hoja        = (string) ($reg['hoja'] ?? 'INVENTARIO');
                $fila        = (int) ($reg['fila'] ?? 0);
                // La sala del archivo tiene prioridad; si no trae, se usa la elegida en la ventana
                $salaArchivo = trim((string) ($reg['sala'] ?? ''));
                $salaNombre  = mb_substr(mb_strtoupper($salaArchivo !== '' ? $salaArchivo : (string) $salaElegida?->nombre, 'UTF-8'), 0, 60);
                $cbi         = mb_strtoupper(trim((string) ($reg['cbi'] ?? '')), 'UTF-8');
                $descripcion = mb_strtoupper(trim((string) ($reg['descripcion'] ?? '')), 'UTF-8');

                $otrasArchivo = $reg['otras'];

                if ($lector->sinValor($cbi)) {
                    // Código provisional estable: reimportar el mismo archivo actualiza, no duplica.
                    $clave = implode('|', [$programaId, $salaNombre, $reg['grupo'], $descripcion, $reg['inventario'], $reg['serie']]);
                    $repetidos[$clave] = ($repetidos[$clave] ?? 0) + 1;
                    $cbi = 'SC' . strtoupper(substr(md5($clave . '|' . $repetidos[$clave]), 0, 8));

                    // Conserva el código de inventario anotado en el archivo
                    if (! $lector->sinValor($reg['inventario'])) {
                        $otrasArchivo = trim('INV: ' . $reg['inventario'] . ' ' . $otrasArchivo);
                    }
                }

                if (mb_strlen($cbi) > 10) {
                    $erroresFilas[] = "Hoja '{$hoja}', fila {$fila}: el CBI '{$cbi}' supera los 10 caracteres.";
                    continue;
                }

                if ($descripcion === '') {
                    $erroresFilas[] = "Hoja '{$hoja}', fila {$fila}: la DESCRIPCIÓN DEL BIEN es obligatoria.";
                    continue;
                }
                $descripcion = mb_substr($descripcion, 0, 100);

                $bienExistente = Bien::with('sala')
                    ->where('cbi', $cbi)
                    ->whereNull('deleted_at')
                    ->first();

                // Si el archivo no indica sala, un bien ya registrado se queda donde está
                if ($bienExistente && $salaNombre === '' && $bienExistente->sala) {
                    $salaNombre = $bienExistente->sala->nombre;
                }

                if ($salaNombre === '') {
                    throw ValidationException::withMessages([
                        'archivo' => "Hoja '{$hoja}', fila {$fila}: el archivo no indica la sala. Elija una en \"Sala de destino\".",
                    ]);
                }

                if (! isset($cacheSalas[$salaNombre])) {
                    $cacheSalas[$salaNombre] = Sala::firstOrCreate([
                        'nombre'              => $salaNombre,
                        'programa_estudio_id' => $programaId,
                    ]);
                }
                $sala = $cacheSalas[$salaNombre];

                $marca  = $this->obtenerOCrearCatalogoPrograma(Marca::class, (string) ($reg['marca'] ?? ''), $programaId);
                $modelo = $this->obtenerOCrearCatalogoPrograma(Modelo::class, (string) ($reg['modelo'] ?? ''), $programaId);

                $serieRaw = mb_strtoupper(trim((string) ($reg['serie'] ?? '')), 'UTF-8');
                $serie    = ($serieRaw === '' || in_array($serieRaw, ['S/SERIE', 'S/S', 'S/N', '-'], true))
                    ? null
                    : mb_substr($serieRaw, 0, 100);

                $otrasRaw = mb_strtoupper(trim((string) $otrasArchivo), 'UTF-8');
                $otras    = $otrasRaw !== '' ? mb_substr($otrasRaw, 0, 100) : null;

                if (! $bienExistente && mb_strtoupper(trim((string) $reg['estado']), 'UTF-8') === 'INACTIVO') {
                    $erroresFilas[] = "Hoja '{$hoja}', fila {$fila}: no se puede registrar un bien nuevo como INACTIVO.";
                    continue;
                }

                $estadoId = $this->resolverEstado($reg['estado'] ?? '', $estadoPorDefecto?->id);
                if (! $estadoId) {
                    $erroresFilas[] = "Hoja '{$hoja}', fila {$fila}: estado inválido.";
                    continue;
                }

                $grupo = $this->obtenerOCrearCatalogoPrograma(Grupo::class, (string) $reg['grupo'], $programaId);
                $tipo  = $this->obtenerOCrearCatalogoPrograma(Tipo::class, (string) $reg['tipo'], $programaId);

                if ($bienExistente) {
                    if ((int) $bienExistente->sala?->programa_estudio_id !== $programaId) {
                        $erroresFilas[] = "Hoja '{$hoja}', fila {$fila}: el CBI '{$cbi}' ya pertenece a otro programa de estudio.";
                        continue;
                    }

                    // Columnas que el archivo no trae: se mantiene lo guardado
                    $marcaId  = $reg['marca'] === null ? $bienExistente->marca_id : $marca?->id;
                    $modeloId = $reg['modelo'] === null ? $bienExistente->modelo_id : $modelo?->id;
                    if ($reg['serie'] === null) {
                        $serie = $bienExistente->serie_medida;
                    }
                    if ($otrasArchivo === null) {
                        $otras = $bienExistente->otras_especificaciones;
                    }
                    if (trim((string) $reg['estado']) === '' || (int) $bienExistente->estado_id === self::ESTADO_INACTIVO) {
                        $estadoId = $bienExistente->estado_id;
                    }

                    DB::statement('CALL sp_actualizar_bien(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
                        $bienExistente->id,
                        $sala->id,
                        $grupo?->id ?? ($bienExistente->grupo_id ?: $grupoPorDefecto->id),
                        $cbi,
                        $tipo?->id ?? ($bienExistente->tipo_id ?: $tipoPorDefecto->id),
                        $descripcion,
                        $marcaId,
                        $modeloId,
                        $serie,
                        $estadoId,
                        $otras,
                        $usuarioId,
                    ]);
                    $actualizados++;
                } else {
                    DB::statement('CALL sp_guardar_bien(?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)', [
                        $sala->id,
                        $grupo?->id ?? $grupoPorDefecto->id,
                        $cbi,
                        $tipo?->id ?? $tipoPorDefecto->id,
                        $descripcion,
                        $marca?->id,
                        $modelo?->id,
                        $serie,
                        $estadoId,
                        $otras,
                        $usuarioId,
                    ]);
                    $creados++;
                }
            }

            if (! empty($erroresFilas)) {
                throw ValidationException::withMessages(['archivo' => $erroresFilas]);
            }
        });

        return [
            'creados'      => $creados,
            'actualizados' => $actualizados,
            'total'        => $creados + $actualizados,
        ];
    }

    /**
     * Sin institución (superusuario en vista global) => diseño propio del superusuario.
     * Con institución (la elegida abajo a la izquierda, o la del usuario) => diseño de esa institución.
     */
    public function exportar(iterable $bienes, array $metadatos = [], ?Institucion $institucion = null): StreamedResponse
    {
        $listaBienes = collect($bienes);

        if ($institucion === null) {
            return $this->generarFormatoSuperusuario(
                $listaBienes,
                'INVENTARIO_GENERAL_SISIN_' . date('Y_m_d_His') . '.xlsx'
            );
        }

        $slug = preg_replace('/[^A-Z0-9]+/', '_', mb_strtoupper(\Illuminate\Support\Str::ascii($institucion->nombre)));
        $nombreArchivo = 'INVENTARIO_' . trim(mb_substr($slug, 0, 40), '_') . '_' . date('Y_m_d_His') . '.xlsx';

        return $this->generarDesdePlantillaOficial(
            $listaBienes,
            $metadatos,
            $nombreArchivo,
            $institucion->formatoExportacion()
        );
    }

    /**
     * Excel de la pantalla Bienes (diseño propio, distinto al formato oficial de la toma de inventario).
     * Agrupado por sala, con resumen, filtros y panel congelado.
     */
    public function exportarReporte(iterable $bienes, array $metadatos = [], ?Institucion $institucion = null): StreamedResponse
    {
        $lista = collect($bienes)->sortBy([['sala_nombre', 'asc'], ['grupo_nombre', 'asc'], ['cbi', 'asc']])->values();

        $azul      = '1E3A5F';
        $azulClaro = 'DBE5F1';
        $zebra     = 'F8FAFC';
        $formato   = $institucion?->formatoExportacion();

        $spreadsheet = new Spreadsheet();
        $sheet       = $spreadsheet->getActiveSheet();
        $sheet->setTitle('REPORTE DE BIENES');
        $sheet->getSheetView()->setView(SheetView::SHEETVIEW_NORMAL);
        $sheet->setShowGridLines(false);

        $anchos = ['A' => 6, 'B' => 13, 'C' => 40, 'D' => 20, 'E' => 20, 'F' => 16, 'G' => 18, 'H' => 22, 'I' => 12, 'J' => 38];
        foreach ($anchos as $col => $ancho) {
            $sheet->getColumnDimension($col)->setWidth($ancho);
        }
        $ultima = 'J';

        // Encabezado: logo + institución + título
        $nombreInst = implode(' ', $formato['lineas'] ?? ['SISIN']);
        $sheet->mergeCells('D1:G2');
        $sheet->setCellValue('D1', $nombreInst);
        $sheet->getStyle('D1:G2')->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 13, 'bold' => true, 'color' => ['rgb' => $azul]],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_LEFT, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
        ]);
        $sheet->mergeCells('H1:J1');
        $sheet->setCellValue('H1', 'REPORTE DE BIENES');
        $sheet->getStyle('H1:J1')->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 16, 'bold' => true, 'color' => ['rgb' => $azul]],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_RIGHT, 'vertical' => Alignment::VERTICAL_CENTER],
        ]);
        $sheet->mergeCells('H2:J2');
        $sheet->setCellValue('H2', 'Emitido el ' . date('d/m/Y H:i'));
        $sheet->getStyle('H2:J2')->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 9, 'color' => ['rgb' => '64748B']],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_RIGHT, 'vertical' => Alignment::VERTICAL_CENTER],
        ]);
        $sheet->getRowDimension(1)->setRowHeight(28);
        $sheet->getRowDimension(2)->setRowHeight(28);
        $sheet->getStyle("A2:{$ultima}2")->getBorders()->getBottom()->setBorderStyle(Border::BORDER_THICK)->getColor()->setRGB($azul);

        if (! empty($formato['logo']) && function_exists('imagecreatefromstring')) {
            $img = @imagecreatefromstring($formato['logo']);
            if ($img !== false) {
                $logo = new MemoryDrawing();
                $logo->setImageResource($img);
                $logo->setRenderingFunction(MemoryDrawing::RENDERING_PNG);
                $logo->setMimeType(MemoryDrawing::MIMETYPE_DEFAULT);
                $logo->setHeight(52);
                $logo->setCoordinates('A1');
                $logo->setOffsetX(6);
                $logo->setOffsetY(4);
                $logo->setWorksheet($sheet);
            }
        }

        // Resumen
        $porEstado = $lista->groupBy(fn ($b) => mb_strtoupper((string) ($b->estado_nombre ?: 'SIN ESTADO'), 'UTF-8'))->map->count();
        $resumen   = [
            'BIENES' => $lista->count(),
            'SALAS'  => $lista->pluck('sala_nombre')->filter()->unique()->count(),
            'GRUPOS' => $lista->pluck('grupo_nombre')->filter()->unique()->count(),
        ] + $porEstado->all();

        $texto = collect($resumen)->map(fn ($valor, $etiqueta) => $etiqueta . ': ' . $valor)->implode('     |     ');
        $sheet->mergeCells("A4:{$ultima}4");
        $sheet->setCellValue('A4', $texto);
        $sheet->getStyle("A4:{$ultima}4")->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 10, 'bold' => true, 'color' => ['rgb' => $azul]],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER],
            'fill'      => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => 'EEF3F9']],
            'borders'   => ['left' => ['borderStyle' => Border::BORDER_THICK, 'color' => ['rgb' => $azul]]],
        ]);
        $sheet->getRowDimension(4)->setRowHeight(26);

        // Coordinador / asistentes (solo si se exporta un único programa)
        $fila = 6;
        foreach ([['Programa', $metadatos['programa'] ?? ''], ['Coordinador', $metadatos['docente'] ?? ''], ['Asistente(s)', $metadatos['responsables'] ?? '']] as [$etiqueta, $valor]) {
            if ((string) $valor === '') {
                continue;
            }
            $sheet->setCellValue("A{$fila}", $etiqueta);
            $sheet->mergeCells("A{$fila}:B{$fila}");
            $sheet->mergeCells("C{$fila}:G{$fila}");
            $sheet->setCellValue("C{$fila}", $valor);
            $sheet->getStyle("A{$fila}")->getFont()->setName('Arial')->setBold(true)->setSize(9)->getColor()->setRGB('64748B');
            $sheet->getStyle("C{$fila}")->getFont()->setName('Arial')->setSize(9);
            $fila++;
        }
        $fila++;

        // Encabezado de tabla
        $cabeceras = ['N°', 'CBI', 'DESCRIPCIÓN', 'TIPO', 'GRUPO', 'MARCA', 'MODELO', 'SERIE / MEDIDA', 'ESTADO', 'OTRAS ESPECIFICACIONES'];
        $filaCabecera = $fila;
        foreach ($cabeceras as $i => $texto) {
            $sheet->setCellValue(chr(65 + $i) . $fila, $texto);
        }
        $sheet->getStyle("A{$fila}:{$ultima}{$fila}")->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 9, 'bold' => true, 'color' => ['rgb' => $azul]],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
            'fill'      => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => $azulClaro]],
            'borders'   => ['bottom' => ['borderStyle' => Border::BORDER_MEDIUM, 'color' => ['rgb' => $azul]]],
        ]);
        $sheet->getRowDimension($fila)->setRowHeight(24);
        $fila++;
        $primeraFilaDatos = $fila;

        $coloresEstado = ['NUEVO' => '0D9488', 'BUENO' => '16A34A', 'REGULAR' => 'D97706', 'MALO' => 'DC2626'];

        if ($lista->isEmpty()) {
            $sheet->mergeCells("A{$fila}:{$ultima}{$fila}");
            $sheet->setCellValue("A{$fila}", 'No existen bienes registrados para el filtro seleccionado.');
            $sheet->getStyle("A{$fila}")->applyFromArray([
                'font'      => ['name' => 'Arial', 'size' => 10, 'italic' => true, 'color' => ['rgb' => '64748B']],
                'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER],
            ]);
            $fila++;
        }

        foreach ($lista->groupBy(fn ($b) => (string) ($b->sala_nombre ?: 'SIN SALA')) as $sala => $items) {
            // Banda de sala
            $sheet->mergeCells("A{$fila}:{$ultima}{$fila}");
            $sheet->setCellValue("A{$fila}", 'SALA: ' . mb_strtoupper($sala, 'UTF-8') . '   (' . $items->count() . ' bienes)');
            $sheet->getStyle("A{$fila}:{$ultima}{$fila}")->applyFromArray([
                'font'      => ['name' => 'Arial', 'size' => 10, 'bold' => true, 'color' => ['rgb' => 'FFFFFF']],
                'alignment' => ['horizontal' => Alignment::HORIZONTAL_LEFT, 'vertical' => Alignment::VERTICAL_CENTER, 'indent' => 1],
                'fill'      => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => $azul]],
            ]);
            $sheet->getRowDimension($fila)->setRowHeight(22);
            $fila++;

            $n = 1;
            foreach ($items as $b) {
                $cbi = (string) ($b->cbi ?? '');
                $sheet->setCellValue("A{$fila}", $n++);
                if (ctype_digit($cbi) && ! str_starts_with($cbi, '0')) {
                    $sheet->setCellValueExplicit("B{$fila}", (int) $cbi, DataType::TYPE_NUMERIC);
                } else {
                    $sheet->setCellValueExplicit("B{$fila}", $cbi, DataType::TYPE_STRING);
                }
                $sheet->setCellValue("C{$fila}", (string) ($b->descripcion ?? ''));
                $sheet->setCellValue("D{$fila}", (string) ($b->tipo_nombre ?? ''));
                $sheet->setCellValue("E{$fila}", (string) ($b->grupo_nombre ?? ''));
                $sheet->setCellValue("F{$fila}", (string) ($b->marca_nombre ?: '—'));
                $sheet->setCellValue("G{$fila}", (string) ($b->modelo_nombre ?: '—'));
                $sheet->setCellValueExplicit("H{$fila}", (string) ($b->serie_medida ?: '—'), DataType::TYPE_STRING);
                $sheet->setCellValue("I{$fila}", mb_strtoupper((string) ($b->estado_nombre ?? ''), 'UTF-8'));
                $sheet->setCellValue("J{$fila}", (string) ($b->otras_especificaciones ?? ''));

                $sheet->getStyle("A{$fila}:{$ultima}{$fila}")->applyFromArray([
                    'font'      => ['name' => 'Arial', 'size' => 9],
                    'alignment' => ['vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
                    'borders'   => ['bottom' => ['borderStyle' => Border::BORDER_HAIR, 'color' => ['rgb' => '94A3B8']]],
                ]);
                if ($n % 2 === 1) { // filas pares con zebra
                    $sheet->getStyle("A{$fila}:{$ultima}{$fila}")->getFill()->setFillType(Fill::FILL_SOLID)->getStartColor()->setRGB($zebra);
                }
                $sheet->getStyle("A{$fila}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);
                $sheet->getStyle("B{$fila}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_LEFT);
                $sheet->getStyle("B{$fila}")->getFont()->setBold(true);
                $sheet->getStyle("I{$fila}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_CENTER);
                $sheet->getStyle("I{$fila}")->getFont()->setBold(true)->getColor()->setRGB($coloresEstado[mb_strtoupper((string) ($b->estado_nombre ?? ''), 'UTF-8')] ?? '475569');

                $lineas = max(1, (int) ceil(mb_strlen((string) ($b->descripcion ?? '')) / 42), (int) ceil(mb_strlen((string) ($b->otras_especificaciones ?? '')) / 40));
                $sheet->getRowDimension($fila)->setRowHeight(max(18, $lineas * 13));
                $fila++;
            }

            // Subtotal de la sala
            $sheet->mergeCells("A{$fila}:{$ultima}{$fila}");
            $sheet->setCellValue("A{$fila}", 'Total en ' . $sala . ': ' . $items->count());
            $sheet->getStyle("A{$fila}")->applyFromArray([
                'font'      => ['name' => 'Arial', 'size' => 9, 'bold' => true, 'color' => ['rgb' => '475569']],
                'alignment' => ['horizontal' => Alignment::HORIZONTAL_RIGHT],
            ]);
            $fila += 2;
        }

        // Total general
        $sheet->mergeCells("A{$fila}:{$ultima}{$fila}");
        $sheet->setCellValue("A{$fila}", 'TOTAL GENERAL: ' . $lista->count() . ' bienes');
        $sheet->getStyle("A{$fila}:{$ultima}{$fila}")->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 10, 'bold' => true, 'color' => ['rgb' => $azul]],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_RIGHT],
            'borders'   => ['top' => ['borderStyle' => Border::BORDER_MEDIUM, 'color' => ['rgb' => $azul]]],
        ]);

        $sheet->freezePane('A' . $primeraFilaDatos);
        $sheet->getPageSetup()
            ->setOrientation(PageSetup::ORIENTATION_LANDSCAPE)
            ->setPaperSize(PageSetup::PAPERSIZE_A4)
            ->setFitToWidth(1)
            ->setFitToHeight(0);
        $sheet->getPageSetup()->setRowsToRepeatAtTopByStartAndEnd($filaCabecera, $filaCabecera);
        $sheet->getPageMargins()->setTop(0.4)->setBottom(0.4)->setLeft(0.3)->setRight(0.3);
        $sheet->getSheetView()->setZoomScale(90);

        $slug = preg_replace('/[^A-Z0-9]+/', '_', mb_strtoupper(\Illuminate\Support\Str::ascii($institucion?->nombre ?? 'SISIN')));
        $nombreArchivo = 'REPORTE_BIENES_' . trim(mb_substr($slug, 0, 40), '_') . '_' . date('Y_m_d_His') . '.xlsx';

        return response()->streamDownload(function () use ($spreadsheet) {
            (new Xlsx($spreadsheet))->save('php://output');
        }, $nombreArchivo, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }

    public function descargarPlantilla(): StreamedResponse
    {
        return $this->generarDesdePlantillaOficial(
            collect([]),
            ['programa' => 'OFICINA DE CÓMPUTO'],
            'PLANTILLA_INVENTARIO_OFICIAL.xlsx'
        );
    }

    private function generarDesdePlantillaOficial($listaBienes, array $metadatos, string $nombreArchivo, ?array $formato = null): StreamedResponse
    {
        $rutaPlantilla = storage_path('app/plantillas/formato_inventario.xlsx');
        $spreadsheet   = null;

        if (is_file($rutaPlantilla)) {
            try {
                $spreadsheet = IOFactory::load($rutaPlantilla);
            } catch (\Throwable $e) {
                $spreadsheet = null;
            }
        }

        // Si no existe (o no se puede leer) la plantilla oficial, se construye el mismo formato desde cero.
        $spreadsheet ??= $this->crearFormatoBase();
        $sheet         = $spreadsheet->getActiveSheet();

        // Vista Normal (quita las marcas de agua grises "Página 1 / Página 2" y líneas azules)
        $sheet->getSheetView()->setView(SheetView::SHEETVIEW_NORMAL);

        $salasUnicas = $listaBienes->pluck('sala_nombre')->filter()->unique();
        $tituloSala  = $salasUnicas->count() === 1
            ? (string) $salasUnicas->first()
            : (string) ($metadatos['programa'] ?? 'OFICINA DE CÓMPUTO');

        $tituloSalaUpper = mb_strtoupper($tituloSala, 'UTF-8');
        $fechaHoy        = $metadatos['fecha'] ?? date('d/m/Y');

        if (array_key_exists('A3:L3', $sheet->getMergeCells())) {
            $sheet->unmergeCells('A3:L3');
        }

        // Anchos de columna equilibrados
        $sheet->getColumnDimension('G')->setWidth(35);
        $sheet->getColumnDimension('H')->setWidth(16);
        $sheet->getColumnDimension('J')->setWidth(25);
        $sheet->getColumnDimension('K')->setWidth(13);
        $sheet->getColumnDimension('L')->setWidth(42);

        // Construir tarjeta única con marco redondeado + escudo J.C. Tello + texto I.E.S.T.P. JULIO CÉSAR TELLO
        $textoEnImagen = $this->construirTarjetaInstituto($sheet, $formato);

        if (! $textoEnImagen) {
            $sheet->mergeCells('H2:H5');
            $sheet->setCellValue('H2', implode("\n", $formato['lineas'] ?? ['I.E.S.T.P.', 'JULIO CÉSAR', 'TELLO']));
            $sheet->getStyle('H2:H5')->applyFromArray([
                'font'      => ['name' => 'Times New Roman', 'size' => 10, 'bold' => true],
                'alignment' => [
                    'horizontal' => Alignment::HORIZONTAL_CENTER,
                    'vertical'   => Alignment::VERTICAL_CENTER,
                    'wrapText'   => true,
                ],
            ]);
        }

        // Recuadro gris superior derecho: INVENTARIO DE ...
        $sheet->mergeCells('J1:L5');
        $sheet->setCellValue('J1', 'INVENTARIO DE ' . $tituloSalaUpper);
        $sheet->getStyle('J1:L5')->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 14, 'bold' => true],
            'alignment' => [
                'horizontal' => Alignment::HORIZONTAL_CENTER,
                'vertical'   => Alignment::VERTICAL_CENTER,
                'wrapText'   => true,
            ],
            'fill'      => [
                'fillType'   => Fill::FILL_SOLID,
                'startColor' => ['rgb' => 'D9D9D9'],
            ],
            'borders'   => [
                'outline' => [
                    'borderStyle' => Border::BORDER_MEDIUM,
                    'color'       => ['rgb' => '404040'],
                ],
            ],
        ]);

        // Datos del responsable propios de la institución (sin formato = plantilla oficial tal cual)
        if ($formato !== null) {
            foreach (['G7', 'J7', 'G9', 'J9'] as $celda) {
                $sheet->setCellValue($celda, '');
            }
            // Reporte de una toma de inventario: coordinador y asistentes de esa toma
            if (! empty($metadatos['docente'])) {
                $sheet->setCellValue('G7', $metadatos['docente']);
            }
            if (! empty($metadatos['responsables'])) {
                $sheet->setCellValue('G9', $metadatos['responsables']);
            }
            $sheet->setCellValue('J7', $metadatos['cargo_docente'] ?? '');
            $sheet->setCellValue('J9', $metadatos['cargo_entrega'] ?? '');
            // Los nombres largos se ajustan dentro de la celda
            $sheet->getStyle('G7:J9')->getAlignment()->setWrapText(true);
        }

        // Fecha de entrega (G11) y Sala (J11:L11)
        $sheet->setCellValue('G11', $fechaHoy);
        $sheet->setCellValue('J11', $tituloSalaUpper);

        $nombreHoja = preg_replace('/[\\\\\\/\\?\\*\\[\\]:]/', '', $tituloSalaUpper) ?: 'INVENTARIO';
        $sheet->setTitle(mb_substr($nombreHoja, 0, 31));

        // Rellenar filas de bienes AGRUPADOS por GRUPO: una franja por grupo y numeración reiniciada.
        // El estilo de la fila 14 de la plantilla se guarda antes de usar esa fila para la primera franja.
        $estiloFilaBase = $sheet->getStyle('A14:L14')->exportArray();
        $filaActual     = 14;

        if ($listaBienes->isEmpty()) {
            $sheet->setCellValue('A14', 1);
            $sheet->getStyle('A14:L14')->getAlignment()->setWrapText(true);
            $filaActual = 15;
        } else {
            $grupos = $listaBienes->groupBy(fn ($b) => (string) ($b->grupo_nombre ?: 'SIN GRUPO'));

            foreach ($grupos as $nombreGrupo => $items) {
                // Franja del grupo
                $sheet->mergeCells("A{$filaActual}:L{$filaActual}");
                $sheet->setCellValue("A{$filaActual}", 'GRUPO: ' . mb_strtoupper((string) $nombreGrupo, 'UTF-8') . '  (' . $items->count() . ')');
                $sheet->getStyle("A{$filaActual}:L{$filaActual}")->applyFromArray([
                    'font'      => ['name' => 'Arial', 'size' => 11, 'bold' => true],
                    'alignment' => ['horizontal' => Alignment::HORIZONTAL_LEFT, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => false],
                    'fill'      => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => 'D9D9D9']],
                    'borders'   => ['allBorders' => ['borderStyle' => Border::BORDER_THIN, 'color' => ['rgb' => '000000']]],
                ]);
                $sheet->getRowDimension($filaActual)->setRowHeight(22);
                $filaActual++;

                $item = 1;
                foreach ($items as $b) {
                    $sheet->getStyle("A{$filaActual}:L{$filaActual}")->applyFromArray($estiloFilaBase);

                    $desc  = (string) ($b->descripcion ?? '');
                    $otras = (string) ($b->otras_especificaciones ?? '');
                    $cbi   = (string) ($b->cbi ?? '');

                    $lineas = max(
                        1,
                        (int) ceil(mb_strlen($desc) / 31),
                        (int) ceil(mb_strlen($otras) / 38)
                    );
                    $sheet->getRowDimension($filaActual)->setRowHeight(max(20, $lineas * 15));

                    $sheet->setCellValue("A{$filaActual}", $item++);
                    $sheet->setCellValue("B{$filaActual}", 'S/N');
                    $sheet->setCellValue("C{$filaActual}", 'S/N');
                    $sheet->setCellValue("D{$filaActual}", 'S/N');
                    $sheet->setCellValue("E{$filaActual}", 'S/N');

                    if (ctype_digit($cbi) && ! str_starts_with($cbi, '0')) {
                        $sheet->setCellValueExplicit("F{$filaActual}", (int) $cbi, DataType::TYPE_NUMERIC);
                    } else {
                        $sheet->setCellValueExplicit("F{$filaActual}", $cbi, DataType::TYPE_STRING);
                    }

                    $sheet->setCellValue("G{$filaActual}", $desc);
                    $sheet->setCellValue("H{$filaActual}", (string) ($b->marca_nombre ?: 'S/M'));
                    $sheet->setCellValue("I{$filaActual}", (string) ($b->modelo_nombre ?: 'S/M'));
                    $sheet->setCellValueExplicit("J{$filaActual}", (string) ($b->serie_medida ?: 'S/SERIE'), DataType::TYPE_STRING);
                    $sheet->setCellValue("K{$filaActual}", mb_strtoupper((string) ($b->estado_nombre ?? ([1 => 'NUEVO', 2 => 'BUENO', 3 => 'REGULAR', 4 => 'MALO'][(int) ($b->estado_id ?? 2)] ?? '')), 'UTF-8'));
                    $sheet->setCellValue("L{$filaActual}", $otras);
                    $filaActual++;
                }
            }

            $ultimaFilaDatos = $filaActual - 1;
            $sheet->getStyle("A14:L{$ultimaFilaDatos}")->getAlignment()->setWrapText(true);
        }

        // Pie: Leyenda de estados, Nota legal y bloque de 3 firmas
        $filaLeyenda = $filaActual + 1;
        $sheet->mergeCells("F{$filaLeyenda}:L{$filaLeyenda}");
        $sheet->setCellValue("F{$filaLeyenda}", 'SIN MARCA=S/M, SIN NUMERO= S/N, SIN SERIE =S/SERIE');
        $sheet->getStyle("F{$filaLeyenda}")->applyFromArray([
            'font'      => ['name' => 'Times New Roman', 'size' => 9, 'bold' => false],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER],
        ]);

        $filaNota        = $filaLeyenda + 2;
        $tieneImagenNota = false;
        foreach ($sheet->getDrawingCollection() as $drawing) {
            if ($drawing->getName() === 'Picture 2' || str_starts_with($drawing->getCoordinates(), 'F8')) {
                $drawing->setCoordinates("F{$filaNota}");
                if (method_exists($drawing, 'setCoordinates2')) {
                    $drawing->setCoordinates2('L' . ($filaNota + 2));
                }
                $tieneImagenNota = true;
            }
        }

        if (! $tieneImagenNota) {
            $sheet->mergeCells("F{$filaNota}:L" . ($filaNota + 2));
            $sheet->setCellValue("F{$filaNota}", 'NOTA : En caso de robo, extravío o deterioro, el servidor deberá dar cuenta a su jefe adjuntando la correspondiente denuncia policial del hecho, caso contrario asumirá la responsabilidad de reparación y/o reposición del bien.');
            $sheet->getStyle("F{$filaNota}:L" . ($filaNota + 2))->applyFromArray([
                'font'      => ['name' => 'Arial', 'size' => 10, 'bold' => true],
                'alignment' => ['horizontal' => Alignment::HORIZONTAL_LEFT, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
            ]);
        }

        // Solo la plantilla oficial lleva firmas; el diseño de cada institución no.
        $firmas = $formato === null ? $this->firmasPlantillaOficial() : [];

        $filaFirmasLaterales = $filaNota + 5;
        $filaFirmaCentral    = $filaFirmasLaterales + 3;
        $total               = count($firmas);

        // 3 firmas: izquierda / centro / derecha. 2: izquierda y derecha. 1: centro.
        $posiciones = $total === 0 ? [] : match (true) {
            $total >= 3 => [['B', 'F', $filaFirmasLaterales], ['G', 'I', $filaFirmaCentral], ['J', 'L', $filaFirmasLaterales]],
            $total === 2 => [['B', 'F', $filaFirmasLaterales], ['J', 'L', $filaFirmasLaterales]],
            default      => [['G', 'I', $filaFirmasLaterales]],
        };

        foreach (array_slice($firmas, 0, 3) as $i => $firma) {
            [$colIni, $colFin, $fila] = $posiciones[$i];
            $rango = "{$colIni}{$fila}:{$colFin}" . ($fila + 2);
            $sheet->mergeCells($rango);
            $sheet->setCellValue("{$colIni}{$fila}", "----------------------------------------------\n" . $firma['nombre'] . "\n" . ($firma['cargo'] ?? ''));
            $sheet->getStyle($rango)->applyFromArray([
                'font'      => ['name' => 'Times New Roman', 'size' => 10, 'bold' => true],
                'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
            ]);
        }

        $sheet->getPageSetup()
            ->setOrientation(PageSetup::ORIENTATION_LANDSCAPE)
            ->setPaperSize(PageSetup::PAPERSIZE_A4)
            ->setFitToWidth(1)
            ->setFitToHeight(0);
        $sheet->setShowGridLines(true);

        return response()->streamDownload(function () use ($spreadsheet) {
            $writer = new Xlsx($spreadsheet);
            $writer->save('php://output');
        }, $nombreArchivo, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }

    /**
     * Genera una única imagen PNG con el marco redondeado, el escudo del I.E.S.T.P. Julio César Tello
     * y el texto institucional centrado dentro del marco, evitando que se superpongan o desalineen.
     */
    private function construirTarjetaInstituto($sheet, ?array $formato = null): bool
    {
        if (! function_exists('imagecreatetruecolor')) {
            return false;
        }

        $drawings      = $sheet->getDrawingCollection();
        $logoBin       = null;
        $indicesQuitar = [];

        foreach ($drawings as $idx => $drawing) {
            if (! ($drawing instanceof Drawing)) {
                continue;
            }
            $nombre = $drawing->getName();
            $coord  = $drawing->getCoordinates();

            if ($nombre === '13 Imagen' || $coord === 'G2') {
                // Con diseño de institución se usa SU logo; sin él, no se muestra ninguno (nunca el de otra institución).
                if ($formato === null) {
                    $data = @file_get_contents($drawing->getPath());
                    if ($data !== false) {
                        $logoBin = $data;
                    }
                } else {
                    $logoBin = $formato['logo'] ?? null;
                }
                $indicesQuitar[] = $idx;
            } elseif ($nombre === '7 Imagen' || $coord === 'F1') {
                $indicesQuitar[] = $idx;
            } elseif ($formato !== null && empty($formato['logo_drelm']) && ($nombre === '3 Imagen' || $coord === 'B2')) {
                $indicesQuitar[] = $idx; // logo DRELM/MINEDU solo si la institución lo activó
            }
        }

        rsort($indicesQuitar);
        foreach ($indicesQuitar as $idx) {
            unset($drawings[$idx]);
        }

        $w   = 600;
        $h   = 172;
        $img = imagecreatetruecolor($w, $h);
        imagealphablending($img, false);
        imagesavealpha($img, true);

        $transparente = imagecolorallocatealpha($img, 255, 255, 255, 127);
        imagefill($img, 0, 0, $transparente);
        imagealphablending($img, true);

        $bordeColor = imagecolorallocate($img, 38, 38, 38);
        $blanco     = imagecolorallocate($img, 255, 255, 255);
        $negro      = imagecolorallocate($img, 0, 0, 0);

        // Marco exterior redondeado (#262626) y relleno blanco interior
        $this->dibujarRectanguloRedondeado($img, 0, 0, $w - 1, $h - 1, 28, $bordeColor);
        $this->dibujarRectanguloRedondeado($img, 4, 4, $w - 5, $h - 5, 24, $blanco);

        // Pegar escudo J.C. Tello a la izquierda dentro del recuadro
        if ($logoBin !== null) {
            $logoSrc = @imagecreatefromstring($logoBin);
            if ($logoSrc) {
                $logoSize = 132;
                imagecopyresampled(
                    $img,
                    $logoSrc,
                    26,
                    (int) (($h - $logoSize) / 2),
                    0,
                    0,
                    $logoSize,
                    $logoSize,
                    imagesx($logoSrc),
                    imagesy($logoSrc)
                );
                imagedestroy($logoSrc);
            }
        }

        // Buscar fuente TrueType en Windows o Linux para escribir el nombre dentro de la tarjeta
        $fuentesPosibles = [
            'C:\\Windows\\Fonts\\timesbd.ttf',
            'C:\\Windows\\Fonts\\arialbd.ttf',
            '/usr/share/fonts/truetype/dejavu/DejaVuSerif-Bold.ttf',
            '/usr/share/fonts/truetype/liberation/LiberationSerif-Bold.ttf',
        ];

        $fuente = null;
        foreach ($fuentesPosibles as $rutaFuente) {
            if (file_exists($rutaFuente)) {
                $fuente = $rutaFuente;
                break;
            }
        }

        $textoDibujado = false;
        if ($fuente !== null && function_exists('imagettftext')) {
            $lineas   = $formato['lineas'] ?? ['I.E.S.T.P.', 'JULIO CÉSAR', 'TELLO'];
            $lineas   = array_slice($lineas, 0, 4);
            $fontSize = count($lineas) >= 4 ? 14 : (count($lineas) === 3 ? 19 : 22);
            $gap      = 12;
            $alturas  = [];
            $anchos   = [];

            foreach ($lineas as $linea) {
                $box       = imagettfbbox($fontSize, 0, $fuente, $linea);
                $anchos[]  = abs($box[2] - $box[0]);
                $alturas[] = abs($box[7] - $box[1]);
            }

            $altoTotal = array_sum($alturas) + $gap * (count($lineas) - 1);
            $y         = (int) (($h - $altoTotal) / 2) + $alturas[0];
            $centroX   = $logoBin !== null ? 385 : (int) ($w / 2);

            foreach ($lineas as $i => $linea) {
                $x = max(8, (int) ($centroX - ($anchos[$i] / 2)));
                imagettftext($img, $fontSize, 0, $x, $y, $negro, $fuente, $linea);
                if (isset($alturas[$i + 1])) {
                    $y += $alturas[$i + 1] + $gap;
                }
            }
            $textoDibujado = true;
        }

        $mem = new MemoryDrawing();
        $mem->setName('TarjetaInstituto');
        $mem->setImageResource($img);
        $mem->setRenderingFunction(MemoryDrawing::RENDERING_PNG);
        $mem->setMimeType(MemoryDrawing::MIMETYPE_PNG);
        $mem->setCoordinates('G1');
        $mem->setOffsetX(22);
        $mem->setOffsetY(6);
        $mem->setWidth(300);
        $mem->setHeight(86);

        $drawings[] = $mem;

        return $textoDibujado;
    }

    private function dibujarRectanguloRedondeado($img, int $x1, int $y1, int $x2, int $y2, int $radio, int $color): void
    {
        imagefilledrectangle($img, $x1 + $radio, $y1, $x2 - $radio, $y2, $color);
        imagefilledrectangle($img, $x1, $y1 + $radio, $x2, $y2 - $radio, $color);

        $diametro = $radio * 2;
        imagefilledellipse($img, $x1 + $radio, $y1 + $radio, $diametro, $diametro, $color);
        imagefilledellipse($img, $x2 - $radio, $y1 + $radio, $diametro, $diametro, $color);
        imagefilledellipse($img, $x1 + $radio, $y2 - $radio, $diametro, $diametro, $color);
        imagefilledellipse($img, $x2 - $radio, $y2 - $radio, $diametro, $diametro, $color);
    }

    private function firmasPlantillaOficial(): array
    {
        return [
            ['nombre' => 'Gutierrez Chura Luis Alberto', 'cargo' => "Asistente de Computación e informática\nTurno Nocturno"],
            ['nombre' => 'Mg. Miguel Mauro Culi Janampa', 'cargo' => 'Coordinador del Area Académica Computación e Informática'],
            ['nombre' => 'Segundo Teodulo Sanchez Rodriguez', 'cargo' => "Asistente de Computación e informática\nTurno Diurno"],
        ];
    }

    /**
     * Diseño propio del SUPERUSUARIO (vista global): reporte general de SISIN, sin cabecera ni firmas
     * de ninguna institución, con las columnas Institución y Programa para poder comparar entre ellas.
     */
    private function generarFormatoSuperusuario($listaBienes, string $nombreArchivo): StreamedResponse
    {
        $spreadsheet = new Spreadsheet();
        $sheet       = $spreadsheet->getActiveSheet();
        $sheet->setTitle('INVENTARIO GENERAL');
        $sheet->getSheetView()->setView(SheetView::SHEETVIEW_NORMAL);

        $verde      = '0F5132';
        $verdeClaro = 'D1E7DD';
        $columnas   = [
            'A' => ['N°', 6], 'B' => ['INSTITUCIÓN', 30], 'C' => ['PROGRAMA DE ESTUDIOS', 30], 'D' => ['SALA', 28],
            'E' => ['GRUPO', 22], 'F' => ['CBI', 13], 'G' => ['DESCRIPCIÓN DEL BIEN', 40], 'H' => ['TIPO', 22],
            'I' => ['MARCA', 16], 'J' => ['MODELO', 18], 'K' => ['SERIE/MEDIDA', 22], 'L' => ['ESTADO', 12],
            'M' => ['OTRAS ESPECIFICACIONES', 40],
        ];
        foreach ($columnas as $col => [, $ancho]) {
            $sheet->getColumnDimension($col)->setWidth($ancho);
        }

        // Título
        $sheet->mergeCells('A1:M1');
        $sheet->setCellValue('A1', 'SISIN - INVENTARIO GENERAL DE BIENES');
        $sheet->getStyle('A1:M1')->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 16, 'bold' => true, 'color' => ['rgb' => 'FFFFFF']],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER],
            'fill'      => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => $verde]],
        ]);
        $sheet->getRowDimension(1)->setRowHeight(34);

        // Datos del reporte
        $instituciones = $listaBienes->pluck('institucion_nombre')->filter()->unique()->count();
        $resumen = [
            3 => ['Reporte emitido por', 'SUPERUSUARIO'],
            4 => ['Fecha de emisión', date('d/m/Y H:i')],
            5 => ['Instituciones incluidas', (string) $instituciones],
            6 => ['Total de bienes', (string) $listaBienes->count()],
        ];
        foreach ($resumen as $fila => [$etiqueta, $valor]) {
            $sheet->mergeCells("A{$fila}:C{$fila}");
            $sheet->setCellValue("A{$fila}", $etiqueta);
            $sheet->mergeCells("D{$fila}:F{$fila}");
            $sheet->setCellValueExplicit("D{$fila}", $valor, DataType::TYPE_STRING);
            $sheet->getStyle("A{$fila}")->applyFromArray([
                'font' => ['name' => 'Arial', 'size' => 10, 'bold' => true],
                'fill' => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => $verdeClaro]],
            ]);
            $sheet->getStyle("A{$fila}:F{$fila}")->applyFromArray([
                'borders' => ['allBorders' => ['borderStyle' => Border::BORDER_THIN, 'color' => ['rgb' => '9CA3AF']]],
            ]);
            $sheet->getStyle("D{$fila}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_LEFT);
        }

        // Encabezados de la tabla
        $filaHead = 8;
        foreach ($columnas as $col => [$texto]) {
            $sheet->setCellValue("{$col}{$filaHead}", $texto);
        }
        $sheet->getStyle("A{$filaHead}:M{$filaHead}")->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 10, 'bold' => true, 'color' => ['rgb' => 'FFFFFF']],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
            'fill'      => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => $verde]],
            'borders'   => ['allBorders' => ['borderStyle' => Border::BORDER_THIN, 'color' => ['rgb' => '000000']]],
        ]);
        $sheet->getRowDimension(8)->setRowHeight(28);

        // Filas agrupadas por institución + GRUPO (franja por grupo, numeración reiniciada)
        $franjas  = [];
        $gruposSu = $listaBienes->groupBy(fn ($b) => ($b->institucion_nombre ?? '') . '||' . ($b->grupo_nombre ?: 'SIN GRUPO'));
        $fila     = $filaHead + 1;

        foreach ($gruposSu as $items) {
            $primero = $items->first();
            $sheet->mergeCells("A{$fila}:M{$fila}");
            $sheet->setCellValue("A{$fila}", (string) ($primero->institucion_nombre ?? '') . ' — GRUPO: ' . mb_strtoupper((string) ($primero->grupo_nombre ?: 'SIN GRUPO'), 'UTF-8') . '  (' . $items->count() . ')');
            $franjas[] = $fila;
            $sheet->getRowDimension($fila)->setRowHeight(22);
            $fila++;

            $item = 1;
            foreach ($items as $b) {
                $cbi = (string) ($b->cbi ?? '');
                $sheet->setCellValue("A{$fila}", $item++);
                $sheet->setCellValue("B{$fila}", (string) ($b->institucion_nombre ?? ''));
                $sheet->setCellValue("C{$fila}", (string) ($b->programa_estudio_nombre ?? ''));
                $sheet->setCellValue("D{$fila}", (string) ($b->sala_nombre ?? ''));
                $sheet->setCellValue("E{$fila}", (string) ($b->grupo_nombre ?? ''));
                $sheet->setCellValueExplicit("F{$fila}", $cbi, DataType::TYPE_STRING);
                $sheet->setCellValue("G{$fila}", (string) ($b->descripcion ?? ''));
                $sheet->setCellValue("H{$fila}", (string) ($b->tipo_nombre ?? ''));
                $sheet->setCellValue("I{$fila}", (string) ($b->marca_nombre ?: 'S/M'));
                $sheet->setCellValue("J{$fila}", (string) ($b->modelo_nombre ?: 'S/M'));
                $sheet->setCellValueExplicit("K{$fila}", (string) ($b->serie_medida ?: 'S/SERIE'), DataType::TYPE_STRING);
                $sheet->setCellValue("L{$fila}", mb_strtoupper((string) ($b->estado_nombre ?? ''), 'UTF-8'));
                $sheet->setCellValue("M{$fila}", (string) ($b->otras_especificaciones ?? ''));
                $fila++;
            }
        }

        $ultima = max($fila - 1, $filaHead + 1);
        $sheet->getStyle("A" . ($filaHead + 1) . ":M{$ultima}")->applyFromArray([
            'font'      => ['name' => 'Arial', 'size' => 9],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
            'borders'   => ['allBorders' => ['borderStyle' => Border::BORDER_THIN, 'color' => ['rgb' => 'BFBFBF']]],
        ]);
        foreach (['B', 'C', 'D', 'E', 'G', 'H', 'M'] as $col) {
            $sheet->getStyle("{$col}" . ($filaHead + 1) . ":{$col}{$ultima}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_LEFT);
        }

        foreach ($franjas as $filaFranja) {
            $sheet->getStyle("A{$filaFranja}:M{$filaFranja}")->applyFromArray([
                'font'      => ['name' => 'Arial', 'size' => 10, 'bold' => true],
                'alignment' => ['horizontal' => Alignment::HORIZONTAL_LEFT, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => false],
                'fill'      => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => $verdeClaro]],
                'borders'   => ['allBorders' => ['borderStyle' => Border::BORDER_THIN, 'color' => ['rgb' => '000000']]],
            ]);
        }

        if ($listaBienes->isEmpty()) {
            $sheet->mergeCells("A" . ($filaHead + 1) . ":M" . ($filaHead + 1));
            $sheet->setCellValue("A" . ($filaHead + 1), 'No existen bienes registrados para el filtro seleccionado.');
        }

        // Resumen por institución al pie
        $filaPie = $ultima + 2;
        $sheet->setCellValue("B{$filaPie}", 'RESUMEN POR INSTITUCIÓN');
        $sheet->getStyle("B{$filaPie}:C{$filaPie}")->applyFromArray([
            'font' => ['name' => 'Arial', 'size' => 10, 'bold' => true],
            'fill' => ['fillType' => Fill::FILL_SOLID, 'startColor' => ['rgb' => $verdeClaro]],
        ]);
        $sheet->setCellValue("C{$filaPie}", 'CANTIDAD DE BIENES');
        foreach ($listaBienes->groupBy('institucion_nombre') as $nombre => $items) {
            $filaPie++;
            $sheet->setCellValue("B{$filaPie}", (string) $nombre);
            $sheet->setCellValue("C{$filaPie}", $items->count());
            $sheet->getStyle("C{$filaPie}")->getAlignment()->setHorizontal(Alignment::HORIZONTAL_LEFT);
        }

        $sheet->getPageSetup()
            ->setOrientation(PageSetup::ORIENTATION_LANDSCAPE)
            ->setPaperSize(PageSetup::PAPERSIZE_A4)
            ->setFitToWidth(1)
            ->setFitToHeight(0);
        $sheet->getPageSetup()->setFitToPage(true);
        $sheet->getPageSetup()->setRowsToRepeatAtTopByStartAndEnd($filaHead, $filaHead);
        $sheet->getSheetView()->setZoomScale(90);

        return response()->streamDownload(function () use ($spreadsheet) {
            (new Xlsx($spreadsheet))->save('php://output');
        }, $nombreArchivo, [
            'Content-Type' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        ]);
    }

    /**
     * Construye desde cero el formato oficial de inventario (mismas posiciones que la plantilla):
     * cabecera institucional (filas 1-5), datos del responsable (filas 7-11),
     * encabezados de tabla en la fila 13 y datos desde la fila 14.
     * Es el formato que reconoce la importación (etiqueta "Docente responsable", "Sala" y 12 columnas).
     */
    private function crearFormatoBase(): Spreadsheet
    {
        $spreadsheet = new Spreadsheet();
        $sheet       = $spreadsheet->getActiveSheet();
        $sheet->setTitle('INVENTARIO');

        $anchos = ['A' => 6, 'B' => 10, 'C' => 10, 'D' => 10, 'E' => 16, 'F' => 13,
                   'G' => 35, 'H' => 16, 'I' => 16, 'J' => 25, 'K' => 9, 'L' => 42];
        foreach ($anchos as $col => $ancho) {
            $sheet->getColumnDimension($col)->setWidth($ancho);
        }
        foreach (range(1, 5) as $f) {
            $sheet->getRowDimension($f)->setRowHeight(20);
        }

        $etiqueta = [
            'font'      => ['name' => 'Times New Roman', 'size' => 10, 'bold' => true],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_LEFT, 'vertical' => Alignment::VERTICAL_CENTER],
        ];
        $caja = [
            'font'      => ['name' => 'Times New Roman', 'size' => 10],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_LEFT, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
            'borders'   => ['allBorders' => ['borderStyle' => Border::BORDER_THIN, 'color' => ['rgb' => '808080']]],
        ];

        // Fila 7: docente responsable / cargo
        $sheet->mergeCells('A7:C7');
        $sheet->setCellValue('A7', 'Docente responsable');
        $sheet->mergeCells('D7:G7');
        $sheet->setCellValue('D7', 'Mg. Miguel Mauro Culi Janampa');
        $sheet->setCellValue('I7', 'Cargo');
        $sheet->mergeCells('J7:L7');
        $sheet->setCellValue('J7', 'Coordinador del Area Académica Computación e Informática');

        // Fila 9: responsable de entrega / cargo
        $sheet->mergeCells('A9:C9');
        $sheet->setCellValue('A9', 'Responsable de entrega');
        $sheet->mergeCells('D9:G9');
        $sheet->setCellValue('D9', 'Segundo Teodulo Sanchez Rodriguez / Luis Alberto Gutierrez Chura');
        $sheet->setCellValue('I9', 'Cargo');
        $sheet->mergeCells('J9:L9');
        $sheet->setCellValue('J9', 'Asistente del area de Computación e Informática - T1 - T2');

        // Fila 11: fecha de entrega (G11) / sala (J11:L11)
        $sheet->mergeCells('A11:F11');
        $sheet->setCellValue('A11', 'Fecha de entrega');
        $sheet->setCellValue('I11', 'Sala');
        $sheet->mergeCells('J11:L11');

        foreach (['A7', 'A9', 'A11', 'I7', 'I9', 'I11'] as $celda) {
            $sheet->getStyle($celda)->applyFromArray($etiqueta);
        }
        foreach (['D7:G7', 'D9:G9', 'G11', 'J7:L7', 'J9:L9', 'J11:L11'] as $rango) {
            $sheet->getStyle($rango)->applyFromArray($caja);
        }
        foreach ([7, 9, 11] as $f) {
            $sheet->getRowDimension($f)->setRowHeight(24);
        }

        // Fila 13: encabezados oficiales (12 columnas)
        $encabezados = [
            'A' => ['N°', 'D9D9D9'],
            'B' => ['INV 2025', 'D9D9D9'],
            'C' => ['INV 2024', 'D9D9D9'],
            'D' => ['INV 2023', 'D9D9D9'],
            'E' => ['CODIGO PATRIMONIAL', 'D9D9D9'],
            'F' => ['CBI', 'F8CBAD'],
            'G' => ['DESCRIPCIÓN DEL BIEN', 'FFF2CC'],
            'H' => ['MARCA', 'C6E0B4'],
            'I' => ['MODELO', 'DDEBF7'],
            'J' => ['SERIE/MEDIDA', '9DC3E6'],
            'K' => ['ESTADO', 'FFFFFF'],
            'L' => ['OTRAS ESPECIFICACIONES', 'E2EFDA'],
        ];
        foreach ($encabezados as $col => [$texto, $color]) {
            $sheet->setCellValue("{$col}13", $texto);
            $sheet->getStyle("{$col}13")->getFill()->setFillType(Fill::FILL_SOLID)->getStartColor()->setRGB($color);
        }
        $sheet->getStyle('A13:L13')->applyFromArray([
            'font'      => ['name' => 'Times New Roman', 'size' => 10, 'bold' => true],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
            'borders'   => ['allBorders' => ['borderStyle' => Border::BORDER_THIN, 'color' => ['rgb' => '000000']]],
        ]);
        $sheet->getRowDimension(13)->setRowHeight(32);

        // Fila 14: estilo base que se clona para cada bien
        $sheet->getStyle('A14:L14')->applyFromArray([
            'font'      => ['name' => 'Times New Roman', 'size' => 10],
            'alignment' => ['horizontal' => Alignment::HORIZONTAL_CENTER, 'vertical' => Alignment::VERTICAL_CENTER, 'wrapText' => true],
            'borders'   => ['allBorders' => ['borderStyle' => Border::BORDER_THIN, 'color' => ['rgb' => '000000']]],
        ]);
        $sheet->getStyle('G14')->getAlignment()->setHorizontal(Alignment::HORIZONTAL_LEFT);
        $sheet->getStyle('L14')->getAlignment()->setHorizontal(Alignment::HORIZONTAL_LEFT);
        $sheet->getRowDimension(14)->setRowHeight(20);

        return $spreadsheet;
    }

    /** Lee xlsx, xls, ods o csv, todas las hojas. */
    private function leerArchivo(UploadedFile $archivo): array
    {
        try {
            $ruta   = $archivo->getRealPath();
            $tipo   = IOFactory::identify($ruta);
            $reader = IOFactory::createReader($tipo);
            if ($reader instanceof \PhpOffice\PhpSpreadsheet\Reader\Csv) {
                $reader->setInputEncoding(\PhpOffice\PhpSpreadsheet\Reader\Csv::guessEncoding($ruta));
            }
            $libro = $reader->load($ruta);
        } catch (\Throwable $e) {
            throw ValidationException::withMessages([
                'archivo' => 'No se pudo leer el archivo seleccionado.',
            ]);
        }

        $lector    = new LectorExcelFlexible();
        $registros = [];

        foreach ($libro->getWorksheetIterator() as $hoja) {
            // Las hojas ocultas (inventarios antiguos, listas auxiliares) no se importan
            if ($hoja->getSheetState() !== \PhpOffice\PhpSpreadsheet\Worksheet\Worksheet::SHEETSTATE_VISIBLE) {
                continue;
            }

            // Valores con formato, para no perder ceros a la izquierda
            $filas = $hoja->toArray('', true, true, false);
            array_push($registros, ...($lector->leer($filas, trim($hoja->getTitle())) ?? []));
        }

        return $registros;
    }

    private function resolverEstado(mixed $valorCelda, ?int $defaultId): ?int
    {
        $raw = mb_strtoupper(trim((string) $valorCelda), 'UTF-8');
        if ($raw === '') {
            return $defaultId;
        }

        if (is_numeric($raw)) {
            $id = (int) $raw;
            if ($id !== self::ESTADO_INACTIVO && Estado::where('id', $id)->whereNull('deleted_at')->exists()) {
                return $id;
            }
        }

        $estado = Estado::whereRaw('UPPER(nombre) = ?', [$raw])
            ->where('id', '!=', self::ESTADO_INACTIVO)
            ->whereNull('deleted_at')
            ->first();

        return $estado?->id ?? $defaultId;
    }

    private function obtenerOCrearCatalogoPrograma(string $modeloClase, string $nombreRaw, int $programaId): mixed
    {
        $nombre = mb_substr(mb_strtoupper(trim($nombreRaw), 'UTF-8'), 0, 60);

        if ($nombre === '' || in_array($nombre, ['S/M', 'S/MARCA', 'S/MODELO', 'S/N', '-'], true)) {
            return null;
        }

        return $modeloClase::firstOrCreate([
            'nombre'              => $nombre,
            'programa_estudio_id' => $programaId,
        ]);
    }
}
