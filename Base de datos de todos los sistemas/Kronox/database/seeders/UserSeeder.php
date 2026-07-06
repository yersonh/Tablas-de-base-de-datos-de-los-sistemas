<?php

namespace Database\Seeders;

use App\Models\Dependencia;
use App\Models\Funcionario;
use App\Models\NivelCargo;
use App\Models\Persona;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    public function run(): void
    {
        $despacho  = Dependencia::where('nombre', 'Despacho del Alcalde')->first();
        $general   = Dependencia::where('nombre', 'Secretaría General')->first();
        $directivo = NivelCargo::where('nombre', 'Directivo')->first();
        $asistencial = NivelCargo::where('nombre', 'Asistencial')->first();

        // Super Admin — Despacho del Alcalde
        $personaSA = Persona::create([
            'nombre'   => 'Super',
            'apellido' => 'Admin',
            'cedula'   => '00000001',
            'email'    => 'superadmin@saa.gov.co',
        ]);
        Funcionario::create([
            'persona_id'     => $personaSA->id,
            'cargo'          => 'Administrador del Sistema',
            'nivel_cargo_id' => $directivo?->id,
            'dependencia_id' => $despacho->id,
        ]);
        User::create([
            'name'       => 'Super Admin',
            'email'      => 'superadmin@saa.gov.co',
            'password'   => Hash::make('superadmin123'),
            'rol'        => 'super_admin',
            'persona_id' => $personaSA->id,
            'activo'     => true,
            'email_verified_at' => now(),
        ]);

        // Admin — Secretaría General
        $personaAdmin = Persona::create([
            'nombre'   => 'Administrador',
            'apellido' => 'Sistema',
            'cedula'   => '00000002',
            'email'    => 'admin@saa.gov.co',
        ]);
        Funcionario::create([
            'persona_id'     => $personaAdmin->id,
            'cargo'          => 'Administrador',
            'nivel_cargo_id' => $directivo?->id,
            'dependencia_id' => $general->id,
        ]);
        User::create([
            'name'       => 'Administrador',
            'email'      => 'admin@saa.gov.co',
            'password'   => Hash::make('admin123'),
            'rol'        => 'admin',
            'persona_id' => $personaAdmin->id,
            'activo'     => true,
            'email_verified_at' => now(),
        ]);

        // Digitador — Secretaría General
        $personaDigitador = Persona::create([
            'nombre'   => 'Digitador',
            'apellido' => 'Sistema',
            'cedula'   => '00000003',
            'email'    => 'digitador@saa.gov.co',
        ]);
        Funcionario::create([
            'persona_id'     => $personaDigitador->id,
            'cargo'          => 'Digitador',
            'nivel_cargo_id' => $asistencial?->id,
            'dependencia_id' => $general->id,
        ]);
        User::create([
            'name'       => 'Digitador',
            'email'      => 'digitador@saa.gov.co',
            'password'   => Hash::make('digitador123'),
            'rol'        => 'digitador',
            'persona_id' => $personaDigitador->id,
            'activo'     => true,
            'email_verified_at' => now(),
        ]);
    }
}
