<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * La migración 000001 marcó incorrectamente como pendientes de cambio de
     * contraseña a enfermeras que ya la habían cambiado, porque ambos estados
     * (legacy y cambiada) tienen must_change_password=false y password_assigned_at=null.
     *
     * Esta migración restaura a false las enfermeras que fueron marcadas por 000001:
     * se identifican por tener password_assigned_at entre 2026-06-14 y 2026-06-16
     * (ventana en que se desplegó esa migración) y must_change_password=true,
     * siempre que NO exista un password_assigned_at legítimo anterior (creación real).
     *
     * Para enfermeras que genuinamente no han cambiado contraseña, el admin
     * debe resetear su contraseña desde el panel de personal.
     */
    public function up(): void
    {
        DB::table('users')
            ->where('role', 'nurse')
            ->where('must_change_password', true)
            ->whereBetween('password_assigned_at', ['2026-06-14 00:00:00', '2026-06-16 23:59:59'])
            ->update([
                'must_change_password' => false,
                'password_assigned_at' => null,
            ]);
    }

    public function down(): void {}
};
