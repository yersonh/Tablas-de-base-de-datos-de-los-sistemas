<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class AdminSeeder extends Seeder
{
    public function run(): void
    {
        User::updateOrCreate(
            ['email' => 'admin@checkvital.com'],
            [
                'name'     => 'Administrador',
                'role'     => 'admin',
                'password' => Hash::make('CheckVital2026*'),
            ]
        );

        $this->command->info('✓ Admin creado: admin@checkvital.com / CheckVital2026*');
    }
}
