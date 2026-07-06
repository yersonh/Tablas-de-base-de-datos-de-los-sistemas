<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->foreignId('ancianato_id')
                ->nullable()
                ->after('role')
                ->constrained('ancianatos')
                ->nullOnDelete();
        });

        Schema::table('patients', function (Blueprint $table) {
            $table->foreignId('ancianato_id')
                ->nullable()
                ->after('ips_id')
                ->constrained('ancianatos')
                ->restrictOnDelete();
        });
    }

    public function down(): void
    {
        Schema::table('patients', function (Blueprint $table) {
            $table->dropForeign(['ancianato_id']);
            $table->dropColumn('ancianato_id');
        });

        Schema::table('users', function (Blueprint $table) {
            $table->dropForeign(['ancianato_id']);
            $table->dropColumn('ancianato_id');
        });
    }
};
