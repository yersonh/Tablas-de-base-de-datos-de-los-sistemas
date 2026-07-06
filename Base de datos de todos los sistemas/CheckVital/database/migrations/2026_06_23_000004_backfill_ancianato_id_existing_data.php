<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        // Garantiza que exista el ancianato principal antes del backfill.
        // firstOrCreate por nombre para que sea idempotente aunque el ID varíe.
        $ancianato = DB::table('ancianatos')->where('name', 'Ancianato Principal')->first();

        if (! $ancianato) {
            DB::table('ancianatos')->insert([
                'name'       => 'Ancianato Principal',
                'active'     => true,
                'created_at' => now(),
                'updated_at' => now(),
            ]);
            $ancianato = DB::table('ancianatos')->where('name', 'Ancianato Principal')->first();
        }

        $id = $ancianato->id;

        // Asigna users (admin/nurse) y pacientes sin ancianato al ancianato principal.
        DB::table('users')
            ->whereNull('ancianato_id')
            ->whereIn('role', ['admin', 'nurse'])
            ->update(['ancianato_id' => $id]);

        DB::table('patients')
            ->whereNull('ancianato_id')
            ->update(['ancianato_id' => $id]);
    }

    public function down(): void
    {
        // No revertible: no sabemos cuáles tenían NULL originalmente.
    }
};
