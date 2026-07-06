<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // Columna especialidad en users
        Schema::table('users', function (Blueprint $table) {
            $table->string('especialidad', 30)->nullable()->after('role');
        });

        // Pivot profesionales ↔ pacientes
        Schema::create('profesional_patient', function (Blueprint $table) {
            $table->foreignId('user_id')->constrained('users')->cascadeOnDelete();
            $table->foreignId('patient_id')->constrained('patients')->cascadeOnDelete();
            $table->primary(['user_id', 'patient_id']);
        });

        // Aplicaciones de enfermería (medicamentos, inyecciones, etc.)
        Schema::create('aplicaciones_enfermeria', function (Blueprint $table) {
            $table->id();
            $table->foreignId('patient_id')->constrained('patients')->cascadeOnDelete();
            $table->foreignId('profesional_id')->constrained('users')->cascadeOnDelete();
            $table->enum('tipo', ['medicamento', 'inyeccion', 'curacion', 'otro'])->default('medicamento');
            $table->string('nombre', 150);
            $table->string('dosis', 100)->nullable();
            $table->string('via', 50)->nullable(); // oral, IM, IV, SC...
            $table->text('observaciones')->nullable();
            $table->timestamp('applied_at');
            $table->timestamps();
        });

        // Plan nutricional
        Schema::create('planes_nutricion', function (Blueprint $table) {
            $table->id();
            $table->foreignId('patient_id')->constrained('patients')->cascadeOnDelete();
            $table->foreignId('ancianato_id')->nullable()->constrained('ancianatos')->nullOnDelete();
            $table->foreignId('profesional_id')->nullable()->constrained('users')->nullOnDelete();
            $table->date('fecha_valoracion');
            $table->text('diagnostico_nutricional')->nullable();
            $table->text('restricciones_alimentarias')->nullable();
            $table->text('recomendaciones')->nullable();
            $table->decimal('meta_peso', 5, 1)->nullable();
            $table->json('historial_plan')->nullable();
            $table->timestamps();
        });

        // Seguimientos nutricionales
        Schema::create('seguimientos_nutricion', function (Blueprint $table) {
            $table->id();
            $table->foreignId('plan_nutricion_id')->constrained('planes_nutricion')->cascadeOnDelete();
            $table->date('fecha');
            $table->decimal('peso_actual', 5, 1)->nullable();
            $table->text('observaciones')->nullable();
            $table->enum('cumplimiento', ['alto', 'medio', 'bajo'])->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });

        // Plan de fisioterapia
        Schema::create('planes_fisioterapia', function (Blueprint $table) {
            $table->id();
            $table->foreignId('patient_id')->constrained('patients')->cascadeOnDelete();
            $table->foreignId('ancianato_id')->nullable()->constrained('ancianatos')->nullOnDelete();
            $table->foreignId('profesional_id')->nullable()->constrained('users')->nullOnDelete();
            $table->date('fecha_valoracion');
            $table->text('evaluacion_inicial')->nullable();
            $table->text('objetivos')->nullable();
            $table->text('ejercicios_recomendados')->nullable();
            $table->text('observaciones')->nullable();
            $table->json('historial_plan')->nullable();
            $table->timestamps();
        });

        // Seguimientos de fisioterapia
        Schema::create('seguimientos_fisioterapia', function (Blueprint $table) {
            $table->id();
            $table->foreignId('plan_fisioterapia_id')->constrained('planes_fisioterapia')->cascadeOnDelete();
            $table->date('fecha');
            $table->text('descripcion_sesion');
            $table->text('evolucion')->nullable();
            $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('seguimientos_fisioterapia');
        Schema::dropIfExists('planes_fisioterapia');
        Schema::dropIfExists('seguimientos_nutricion');
        Schema::dropIfExists('planes_nutricion');
        Schema::dropIfExists('aplicaciones_enfermeria');
        Schema::dropIfExists('profesional_patient');
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn('especialidad');
        });
    }
};
