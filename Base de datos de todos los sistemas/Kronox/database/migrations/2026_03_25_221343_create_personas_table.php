<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('personas', function (Blueprint $table) {
            $table->id();
            $table->enum('tipo', ['funcionario', 'contratista']);
            $table->string('nombre');
            $table->string('apellido');
            $table->string('cedula')->unique();
            $table->string('email')->unique();
            $table->string('telefono')->nullable();
            $table->string('whatsapp')->nullable();
            $table->unsignedBigInteger('dependencia_id');
            $table->unsignedBigInteger('sector_id')->nullable();
            $table->boolean('activo')->default(true);
            $table->timestamps();

            $table->foreign('dependencia_id')->references('id')->on('dependencias')->onDelete('cascade');
            $table->foreign('sector_id')->references('id')->on('sectores')->onDelete('set null');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('personas');
    }
};