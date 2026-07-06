<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        // Quitar tipo, dependencia_id y sector_id de personas
        Schema::table('personas', function (Blueprint $table) {
            $table->dropForeign(['dependencia_id']);
            $table->dropForeign(['sector_id']);
            $table->dropColumn(['tipo', 'dependencia_id', 'sector_id']);
        });

        // Hacer persona_id NOT NULL en users
        Schema::table('users', function (Blueprint $table) {
            $table->unsignedBigInteger('persona_id')->nullable(false)->change();
        });
    }

    public function down(): void
    {
        Schema::table('personas', function (Blueprint $table) {
            $table->enum('tipo', ['funcionario', 'contratista'])->after('id');
            $table->unsignedBigInteger('dependencia_id')->after('whatsapp');
            $table->unsignedBigInteger('sector_id')->nullable()->after('dependencia_id');

            $table->foreign('dependencia_id')->references('id')->on('dependencias')->onDelete('cascade');
            $table->foreign('sector_id')->references('id')->on('sectores')->onDelete('set null');
        });

        Schema::table('users', function (Blueprint $table) {
            $table->unsignedBigInteger('persona_id')->nullable()->change();
        });
    }
};
