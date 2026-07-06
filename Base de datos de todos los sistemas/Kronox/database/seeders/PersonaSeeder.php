<?php

namespace Database\Seeders;

use App\Models\Persona;
use App\Models\Funcionario;
use App\Models\Contratista;
use App\Models\Dependencia;
use App\Models\NivelCargo;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class PersonaSeeder extends Seeder
{
    public function run(): void
    {
        $planeacion = Dependencia::where('nombre', 'Oficina Asesora de Planeación')->first();
        $gobierno   = Dependencia::where('nombre', 'Secretaría de Gobierno Seguridad Y Convivencia')->first();
        $nivel      = NivelCargo::where('nombre', 'Profesional')->first();

        // Funcionario de prueba
        $persona1 = Persona::create([
            'nombre'   => 'Carlos',
            'apellido' => 'Rodríguez',
            'cedula'   => '12345678',
            'email'    => 'carlos.rodriguez@alcaldia.gov.co',
            'telefono' => '3001234567',
            'whatsapp' => '3001234567',
        ]);
        Funcionario::create([
            'persona_id'        => $persona1->id,
            'cargo'             => 'Jefe de Planeación',
            'nivel_cargo_id'    => $nivel?->id,
            'dependencia_id'    => $planeacion->id,
            'fecha_vinculacion' => '2020-01-15',
        ]);
        User::create([
            'name'              => 'Carlos Rodríguez',
            'email'             => 'carlos.rodriguez@alcaldia.gov.co',
            'password'          => Hash::make('persona123'),
            'rol'               => 'funcionario',
            'persona_id'        => $persona1->id,
            'activo'            => true,
            'email_verified_at' => now(),
        ]);

        // Contratista de prueba
        $persona2 = Persona::create([
            'nombre'   => 'María',
            'apellido' => 'López',
            'cedula'   => '87654321',
            'email'    => 'maria.lopez@contrato.gov.co',
            'telefono' => '3109876543',
            'whatsapp' => '3109876543',
        ]);
        Contratista::create([
            'persona_id'      => $persona2->id,
            'dependencia_id'  => $gobierno->id,
            'numero_contrato' => 'CTR-2026-001',
            'objeto_contrato' => 'Prestación de servicios profesionales para apoyar la gestión de la Secretaría de Gobierno',
            'fecha_inicio'    => '2026-01-01',
            'fecha_fin'       => '2026-12-31',
        ]);
        User::create([
            'name'              => 'María López',
            'email'             => 'maria.lopez@contrato.gov.co',
            'password'          => Hash::make('persona123'),
            'rol'               => 'contratista',
            'persona_id'        => $persona2->id,
            'activo'            => true,
            'email_verified_at' => now(),
        ]);
    }
}
