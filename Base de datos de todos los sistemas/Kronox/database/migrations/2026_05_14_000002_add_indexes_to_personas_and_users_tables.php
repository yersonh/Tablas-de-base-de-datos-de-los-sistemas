<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('personas', function (Blueprint $table) {
            $table->index('nombre');
            $table->index('apellido');
            $table->index('activo');
        });

        Schema::table('users', function (Blueprint $table) {
            $table->index('rol');
            $table->index('activo');
        });
    }

    public function down(): void
    {
        Schema::table('personas', function (Blueprint $table) {
            $table->dropIndex(['nombre']);
            $table->dropIndex(['apellido']);
            $table->dropIndex(['activo']);
        });

        Schema::table('users', function (Blueprint $table) {
            $table->dropIndex(['rol']);
            $table->dropIndex(['activo']);
        });
    }
};
