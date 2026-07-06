<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('contratistas', function (Blueprint $table) {
            $table->unsignedBigInteger('dependencia_id')->nullable()->after('persona_id');
            $table->unsignedBigInteger('sector_id')->nullable()->after('dependencia_id');

            $table->foreign('dependencia_id')->references('id')->on('dependencias')->onDelete('set null');
            $table->foreign('sector_id')->references('id')->on('sectores')->onDelete('set null');
        });
    }

    public function down(): void
    {
        Schema::table('contratistas', function (Blueprint $table) {
            $table->dropForeign(['dependencia_id']);
            $table->dropForeign(['sector_id']);
            $table->dropColumn(['dependencia_id', 'sector_id']);
        });
    }
};
