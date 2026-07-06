<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('patients', function (Blueprint $table) {
            $table->unsignedInteger('numero_ficha')->nullable()->after('document_number');
        });

        // Backfill: asigna un consecutivo por ancianato a los pacientes ya existentes,
        // en el orden en que fueron creados, para no chocar con la secuencia de los nuevos.
        $ancianatoIds = DB::table('patients')->select('ancianato_id')->distinct()->pluck('ancianato_id');

        foreach ($ancianatoIds as $ancianatoId) {
            $query = DB::table('patients')->orderBy('created_at')->orderBy('id');
            $ancianatoId === null ? $query->whereNull('ancianato_id') : $query->where('ancianato_id', $ancianatoId);

            $numero = 1;
            foreach ($query->pluck('id') as $id) {
                DB::table('patients')->where('id', $id)->update(['numero_ficha' => $numero]);
                $numero++;
            }
        }

        Schema::table('patients', function (Blueprint $table) {
            $table->unique(['ancianato_id', 'numero_ficha']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('patients', function (Blueprint $table) {
            $table->dropUnique(['ancianato_id', 'numero_ficha']);
            $table->dropColumn('numero_ficha');
        });
    }
};
