<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('paicp_planes', function (Blueprint $table) {
            $table->id();
            $table->foreignId('patient_id')->constrained('patients')->cascadeOnDelete();
            $table->foreignId('ancianato_id')->nullable()->constrained('ancianatos')->nullOnDelete();
            $table->string('codigo', 30)->nullable();
            $table->string('lugar', 150)->nullable();
            $table->date('fecha_diligenciamiento');
            $table->string('ficha_numero', 30)->nullable();
            $table->text('concepto_general')->nullable();
            $table->text('objetivos_especificos')->nullable();
            $table->text('plan_accion')->nullable();
            $table->text('observaciones_psicologia')->nullable();
            $table->json('historial_plan')->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('paicp_seguimientos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paicp_plan_id')->constrained('paicp_planes')->cascadeOnDelete();
            $table->date('periodo_inicio')->nullable();
            $table->date('periodo_fin')->nullable();
            $table->text('alternativas_mejora')->nullable();
            $table->text('concepto_cierre')->nullable();
            $table->enum('estado', ['abierto', 'cerrado'])->default('abierto');
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        Schema::create('paicp_actividades', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paicp_seguimiento_id')->constrained('paicp_seguimientos')->cascadeOnDelete();
            $table->date('fecha');
            $table->string('mes', 20);
            $table->text('descripcion');
            $table->unsignedSmallInteger('orden')->default(0);
            $table->timestamps();
        });

        Schema::create('paicp_responsables', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paicp_seguimiento_id')->constrained('paicp_seguimientos')->cascadeOnDelete();
            $table->string('nombre_apellido', 150);
            $table->string('numero_documento', 50)->nullable();
            $table->string('firma')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('paicp_responsables');
        Schema::dropIfExists('paicp_actividades');
        Schema::dropIfExists('paicp_seguimientos');
        Schema::dropIfExists('paicp_planes');
    }
};
