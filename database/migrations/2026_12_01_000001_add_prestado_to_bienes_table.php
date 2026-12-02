<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('bienes', function (Blueprint $table) {
            // Opcional: bien que está en la sala pero pertenece a otro programa o a un docente
            $table->boolean('prestado')->default(false)->after('otras_especificaciones');
            $table->string('prestado_por', 100)->nullable()->after('prestado');
        });
    }

    public function down(): void
    {
        Schema::table('bienes', function (Blueprint $table) {
            $table->dropColumn(['prestado', 'prestado_por']);
        });
    }
};
