<?php

namespace Database\Seeders;

use App\Models\NivelCargo;
use Illuminate\Database\Seeder;

class NivelCargoSeeder extends Seeder
{
    public function run(): void
    {
        $niveles = ['Directivo', 'Asesor', 'Profesional', 'Técnico', 'Asistencial'];
        foreach ($niveles as $nivel) {
            NivelCargo::create(['nombre' => $nivel]);
        }
    }
}