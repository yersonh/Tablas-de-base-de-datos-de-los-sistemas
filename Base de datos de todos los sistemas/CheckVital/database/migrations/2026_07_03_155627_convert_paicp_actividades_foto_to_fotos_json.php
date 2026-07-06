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
        Schema::table('paicp_actividades', function (Blueprint $table) {
            $table->json('fotos')->nullable()->after('descripcion');
        });

        DB::table('paicp_actividades')->whereNotNull('foto')->orderBy('id')->each(function ($row) {
            DB::table('paicp_actividades')->where('id', $row->id)->update([
                'fotos' => json_encode([$row->foto]),
            ]);
        });

        Schema::table('paicp_actividades', function (Blueprint $table) {
            $table->dropColumn('foto');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('paicp_actividades', function (Blueprint $table) {
            $table->string('foto')->nullable()->after('descripcion');
        });

        DB::table('paicp_actividades')->whereNotNull('fotos')->orderBy('id')->each(function ($row) {
            $fotos = json_decode($row->fotos, true) ?? [];
            DB::table('paicp_actividades')->where('id', $row->id)->update([
                'foto' => $fotos[0] ?? null,
            ]);
        });

        Schema::table('paicp_actividades', function (Blueprint $table) {
            $table->dropColumn('fotos');
        });
    }
};
