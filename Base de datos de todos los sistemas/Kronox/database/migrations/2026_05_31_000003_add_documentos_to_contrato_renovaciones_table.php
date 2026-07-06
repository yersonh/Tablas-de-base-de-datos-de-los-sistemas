<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('contrato_renovaciones', function (Blueprint $table) {
            $table->string('ruta_minuta')->nullable()->after('motivo');
            $table->string('nombre_minuta')->nullable()->after('ruta_minuta');
            $table->string('ruta_acta_inicio')->nullable()->after('nombre_minuta');
            $table->string('nombre_acta_inicio')->nullable()->after('ruta_acta_inicio');
        });
    }

    public function down(): void
    {
        Schema::table('contrato_renovaciones', function (Blueprint $table) {
            $table->dropColumn(['ruta_minuta', 'nombre_minuta', 'ruta_acta_inicio', 'nombre_acta_inicio']);
        });
    }
};
