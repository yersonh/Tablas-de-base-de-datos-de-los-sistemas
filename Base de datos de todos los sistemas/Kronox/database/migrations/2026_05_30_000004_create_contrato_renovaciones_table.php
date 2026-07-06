<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('contrato_renovaciones', function (Blueprint $table) {
            $table->id();
            $table->foreignId('contratista_id')->constrained('contratistas')->cascadeOnDelete();
            $table->enum('tipo', ['prorroga', 'adicion', 'nuevo_contrato']);

            // Período anterior (snapshot)
            $table->string('numero_anterior')->nullable();
            $table->date('fecha_inicio_anterior')->nullable();
            $table->date('fecha_fin_anterior')->nullable();

            // Período nuevo resultante
            $table->string('numero_nuevo')->nullable();
            $table->date('fecha_inicio_nueva');
            $table->date('fecha_fin_nueva');

            $table->decimal('valor_adicion', 15, 2)->nullable(); // Solo para tipo 'adicion'
            $table->text('motivo');
            $table->foreignId('renovado_por')->constrained('users');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('contrato_renovaciones');
    }
};
