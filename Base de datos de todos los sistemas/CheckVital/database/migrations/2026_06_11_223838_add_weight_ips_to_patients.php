<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('patients', function (Blueprint $table) {
            $table->decimal('weight', 5, 1)->nullable()->after('height');
            $table->foreignId('ips_id')->nullable()->constrained('ips')->nullOnDelete()->after('weight');
        });
    }

    public function down(): void
    {
        Schema::table('patients', function (Blueprint $table) {
            $table->dropForeign(['ips_id']);
            $table->dropColumn(['weight', 'ips_id']);
        });
    }
};
