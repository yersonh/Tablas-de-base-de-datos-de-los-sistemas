<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // El orden importa: tablas sin dependencias primero
        $this->call([
            DependenciaSeeder::class,   // sin dependencias
            NivelCargoSeeder::class,    // sin dependencias
            TipoEventoSeeder::class,    // sin dependencias
            PrioridadSeeder::class,     // sin dependencias
            PersonaSeeder::class,       // depende de: dependencias, sectores
            UserSeeder::class,          // depende de: personas
        ]);
    }
}