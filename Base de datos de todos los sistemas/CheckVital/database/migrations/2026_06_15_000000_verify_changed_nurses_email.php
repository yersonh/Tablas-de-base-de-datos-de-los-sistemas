<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Enfermeras que ya cambiaron su contraseña temporal (must_change_password = false)
     * pero quedaron con el email sin verificar quedaban bloqueadas por el middleware
     * "verified" al intentar registrar signos vitales. Usar la contraseña temporal
     * enviada a su correo ya prueba la titularidad del email, así que las damos por
     * verificadas.
     */
    public function up(): void
    {
        DB::table('users')
            ->where('role', 'nurse')
            ->whereNull('email_verified_at')
            ->where('must_change_password', false)
            ->update(['email_verified_at' => now()]);
    }

    public function down(): void
    {
        // No se revierte: no se puede saber con certeza qué cuentas estaban sin verificar.
    }
};
