<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('instituciones', function (Blueprint $table) {
            // Datos del diseño de exportación (Excel / PDF) propio de cada institución
            $table->string('encabezado', 120)->nullable()->after('direccion');          // "I.E.S.T.P.|JULIO CÉSAR|TELLO"
            $table->string('logo_ruta', 200)->nullable()->after('encabezado');          // ruta dentro de storage/app/public
        });

        // El Instituto Julio César Tello conserva el diseño que ya tenía el sistema.
        $jct = DB::table('instituciones')->where('nombre', 'like', '%TELLO%')->first();
        if (! $jct) {
            return;
        }

        $logo = null;
        $rutaXlsx = storage_path('app/plantillas/formato_inventario.xlsx');
        if (is_file($rutaXlsx) && class_exists(\ZipArchive::class)) {
            $zip = new \ZipArchive();
            if ($zip->open($rutaXlsx) === true) {
                $dir = storage_path('app/public/logos');
                if (! is_dir($dir)) {
                    @mkdir($dir, 0775, true);
                }
                $jctBin   = $zip->getFromName('xl/media/f885cfaae31043b10884d768bb20ea8c.jpeg');
                if ($jctBin !== false) {
                    file_put_contents($dir . '/jct.jpeg', $jctBin);
                    $logo = 'logos/jct.jpeg';
                }
                $zip->close();
            }
        }

        DB::table('instituciones')->where('id', $jct->id)->update([
            'encabezado'          => 'I.E.S.T.P.|JULIO CÉSAR|TELLO',
            'logo_ruta'           => $logo,
        ]);
    }

    public function down(): void
    {
        Schema::table('instituciones', function (Blueprint $table) {
            $table->dropColumn([
                'encabezado', 'logo_ruta',
            ]);
        });
    }
};
