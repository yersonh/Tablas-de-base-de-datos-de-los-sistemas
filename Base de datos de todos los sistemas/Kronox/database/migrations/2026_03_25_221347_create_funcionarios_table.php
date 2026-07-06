<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('funcionarios', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('persona_id');
            $table->string('cargo');
            $table->unsignedBigInteger('nivel_cargo_id')->nullable();
            $table->date('fecha_vinculacion')->nullable();
            $table->timestamps();

            $table->foreign('persona_id')->references('id')->on('personas')->onDelete('cascade');
            $table->foreign('nivel_cargo_id')->references('id')->on('niveles_cargo')->onDelete('set null');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('funcionarios');
    }
};