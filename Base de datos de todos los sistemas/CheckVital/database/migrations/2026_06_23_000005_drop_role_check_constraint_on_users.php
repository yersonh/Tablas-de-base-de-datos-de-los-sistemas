<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        // PostgreSQL genera automáticamente un CHECK constraint al definir una columna ENUM.
        // La migración anterior cambió el tipo a varchar pero no eliminó ese constraint,
        // lo que impide insertar el valor 'super_admin'.
        if (DB::getDriverName() === 'pgsql') {
            DB::statement('ALTER TABLE users DROP CONSTRAINT IF EXISTS users_role_check');
        }
    }

    public function down(): void
    {
        if (DB::getDriverName() === 'pgsql') {
            DB::statement("ALTER TABLE users ADD CONSTRAINT users_role_check CHECK (role IN ('admin', 'nurse', 'super_admin'))");
        }
    }
};
