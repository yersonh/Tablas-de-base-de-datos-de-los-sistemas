<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('vital_signs', function (Blueprint $table) {
            $table->unsignedInteger('sequence_number')->nullable()->after('patient_id');
        });

        // Populate existing records: number them per patient ordered by recorded_at ASC
        $patientIds = DB::table('vital_signs')
            ->select('patient_id')
            ->distinct()
            ->pluck('patient_id');

        foreach ($patientIds as $patientId) {
            $ids = DB::table('vital_signs')
                ->where('patient_id', $patientId)
                ->orderBy('recorded_at')
                ->orderBy('id')
                ->pluck('id');

            foreach ($ids as $seq => $id) {
                DB::table('vital_signs')
                    ->where('id', $id)
                    ->update(['sequence_number' => $seq + 1]);
            }
        }

        Schema::table('vital_signs', function (Blueprint $table) {
            $table->unsignedInteger('sequence_number')->nullable(false)->change();
        });
    }

    public function down(): void
    {
        Schema::table('vital_signs', function (Blueprint $table) {
            $table->dropColumn('sequence_number');
        });
    }
};
