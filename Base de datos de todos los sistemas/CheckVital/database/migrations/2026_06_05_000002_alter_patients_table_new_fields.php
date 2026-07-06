<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('patients', function (Blueprint $table) {
            // Renombrar columnas existentes
            $table->renameColumn('name', 'full_name');
            $table->renameColumn('document', 'document_number');

            // Eliminar columna que ya no se usa
            $table->dropColumn('photo');

            // Agregar nuevas columnas
            $table->string('gender')->after('birth_date');
            $table->string('blood_type')->nullable()->after('gender');
            $table->date('admission_date')->after('room');
            $table->string('emergency_contact_name')->after('admission_date');
            $table->string('emergency_contact_phone', 20)->after('emergency_contact_name');
            $table->text('allergies')->nullable()->after('emergency_contact_phone');
            $table->text('medical_conditions')->nullable()->after('allergies');
        });
    }

    public function down(): void
    {
        Schema::table('patients', function (Blueprint $table) {
            $table->renameColumn('full_name', 'name');
            $table->renameColumn('document_number', 'document');
            $table->string('photo')->nullable()->after('notes');
            $table->dropColumn(['gender', 'blood_type', 'admission_date', 'emergency_contact_name', 'emergency_contact_phone', 'allergies', 'medical_conditions']);
        });
    }
};
