<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasColumn('instituciones', 'mostrar_logo_drelm')) {
            Schema::table('instituciones', function (Blueprint $table) {
                $table->boolean('mostrar_logo_drelm')->default(false)->after('logo_ruta');
            });
        }

        // Julio César Tello vuelve a mostrar el logo DRELM / MINEDU
        DB::table('instituciones')->where('nombre', 'like', '%TELLO%')->update(['mostrar_logo_drelm' => true]);
    }

    public function down(): void
    {
        if (Schema::hasColumn('instituciones', 'mostrar_logo_drelm')) {
            Schema::table('instituciones', fn (Blueprint $t) => $t->dropColumn('mostrar_logo_drelm'));
        }
    }
};
