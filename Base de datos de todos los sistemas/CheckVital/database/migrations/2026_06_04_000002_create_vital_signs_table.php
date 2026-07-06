<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('vital_signs', function (Blueprint $table) {
            $table->id();
            $table->foreignId('patient_id')->constrained()->cascadeOnDelete();
            $table->foreignId('recorded_by')->constrained('users');

            // Cardiovascular
            $table->unsignedSmallInteger('heart_rate')->nullable();
            $table->unsignedSmallInteger('bp_systolic')->nullable();
            $table->unsignedSmallInteger('bp_diastolic')->nullable();

            // Respiratorio
            $table->unsignedSmallInteger('respiratory_rate')->nullable();
            $table->decimal('temperature', 4, 1)->nullable();
            $table->unsignedTinyInteger('spo2')->nullable();

            // Antropometría
            $table->decimal('weight', 5, 1)->nullable();
            $table->unsignedSmallInteger('height')->nullable();
            $table->decimal('bmi', 4, 1)->nullable();
            $table->string('bmi_classification')->nullable();

            // Glicemia
            $table->unsignedSmallInteger('glucose_fasting')->nullable();
            $table->unsignedSmallInteger('glucose_postprandial')->nullable();

            // Resultado del análisis clínico
            $table->enum('status', ['stable', 'observation', 'critical'])->default('stable');
            $table->json('alerts')->nullable();

            $table->timestamp('recorded_at');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('vital_signs');
    }
};
