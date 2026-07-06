<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class SuperAdminSeeder extends Seeder
{
    public function run(): void
    {
        $email    = env('SUPER_ADMIN_EMAIL',    'superadmin@checkvital.com');
        $name     = env('SUPER_ADMIN_NAME',     'Super Administrador');
        $password = env('SUPER_ADMIN_PASSWORD', 'CheckVital2026*');

        User::updateOrCreate(
            ['email' => $email],
            [
                'name'                 => $name,
                'role'                 => 'super_admin',
                'ancianato_id'         => null,
                'password'             => Hash::make($password),
                'must_change_password' => false,
                'email_verified_at'    => now(),
            ]
        );

        $this->command->info("✓ Super admin creado: {$email}");
    }
}
