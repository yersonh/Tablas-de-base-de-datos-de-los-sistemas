<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('sectores', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('dependencia_id');
            $table->string('nombre');
            $table->boolean('activo')->default(true);
            $table->timestamps();

            $table->foreign('dependencia_id')->references('id')->on('dependencias')->onDelete('cascade');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('sectores');
    }
};