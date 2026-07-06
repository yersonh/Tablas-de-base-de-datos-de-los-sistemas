<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class ProfessionalSeeder extends Seeder
{
    public function run(): void
    {
        $profesionales = [
            ['email' => 'psicologa@checkvital.com',    'name' => 'Psicóloga Demo',       'especialidad' => 'psicologia'],
            ['email' => 'enfermero@checkvital.com',     'name' => 'Enfermero Demo',        'especialidad' => 'enfermeria'],
            ['email' => 'nutricionista@checkvital.com', 'name' => 'Nutricionista Demo',    'especialidad' => 'nutricion'],
            ['email' => 'fisioterapeuta@checkvital.com','name' => 'Fisioterapeuta Demo',   'especialidad' => 'fisioterapia'],
        ];

        foreach ($profesionales as $p) {
            User::updateOrCreate(
                ['email' => $p['email']],
                [
                    'name'                 => $p['name'],
                    'role'                 => 'profesional',
                    'especialidad'         => $p['especialidad'],
                    'ancianato_id'         => null,
                    'password'             => Hash::make('CheckVital2026*'),
                    'must_change_password' => false,
                    'email_verified_at'    => now(),
                ]
            );

            $this->command->info("✓ Profesional ({$p['especialidad']}): {$p['email']} / CheckVital2026*");
        }
    }
}
