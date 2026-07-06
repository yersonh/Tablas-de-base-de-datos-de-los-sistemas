<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        $driver = DB::getDriverName();

        if ($driver === 'pgsql') {
            DB::statement('ALTER TABLE users ALTER COLUMN role TYPE varchar(20)');
        } else {
            // SQLite: recreate column as string (SQLite ignores column type anyway)
            Schema::table('users', function (Blueprint $table) {
                $table->string('role', 20)->default('nurse')->change();
            });
        }
    }

    public function down(): void
    {
        // Cannot restore ENUM safely on PostgreSQL without data loss risk;
        // change back to string is acceptable for rollback purposes.
        Schema::table('users', function (Blueprint $table) {
            $table->string('role', 20)->default('nurse')->change();
        });
    }
};
