<?php

namespace Database\Seeders;

use App\Models\Ips;
use Illuminate\Database\Seeder;

class IpsSeeder extends Seeder
{
    public function run(): void
    {
        $ips = [
            // Régimen Contributivo
            ['name' => 'EPS Sanitas',                   'regime' => 'Contributivo'],
            ['name' => 'Nueva EPS',                     'regime' => 'Contributivo'],
            ['name' => 'EPS Sura',                      'regime' => 'Contributivo'],
            ['name' => 'Compensar EPS',                 'regime' => 'Contributivo'],
            ['name' => 'Colsanitas',                    'regime' => 'Contributivo'],
            ['name' => 'Famisanar',                     'regime' => 'Contributivo'],
            ['name' => 'Salud Total EPS',               'regime' => 'Contributivo'],
            ['name' => 'SOS - Servicio Occidental',     'regime' => 'Contributivo'],
            ['name' => 'Comfenalco Valle EPS',          'regime' => 'Contributivo'],
            ['name' => 'Aliansalud EPS',                'regime' => 'Contributivo'],
            // Régimen Subsidiado
            ['name' => 'Coosalud EPS',                  'regime' => 'Subsidiado'],
            ['name' => 'Mutual Ser EPS',                'regime' => 'Subsidiado'],
            ['name' => 'Medimás EPS',                   'regime' => 'Subsidiado'],
            ['name' => 'Asmet Salud',                   'regime' => 'Subsidiado'],
            ['name' => 'Emssanar EPS',                  'regime' => 'Subsidiado'],
            ['name' => 'Capital Salud EPS',             'regime' => 'Subsidiado'],
            ['name' => 'Comfacor EPS',                  'regime' => 'Subsidiado'],
            ['name' => 'Comfaboy EPS',                  'regime' => 'Subsidiado'],
            ['name' => 'Barrios Unidos de Quibdó',      'regime' => 'Subsidiado'],
            // Régimen Especial / EPSI
            ['name' => 'Dusakawi EPSI',                 'regime' => 'Especial'],
            ['name' => 'Anas Wayuu EPSI',               'regime' => 'Especial'],
            ['name' => 'Mallamas EPSI',                 'regime' => 'Especial'],
            ['name' => 'Pijaos Salud EPSI',             'regime' => 'Especial'],
            ['name' => 'FOMAG (Magisterio)',             'regime' => 'Especial'],
            ['name' => 'Fuerzas Militares (EMCFF)',      'regime' => 'Especial'],
            ['name' => 'Ecopetrol (SMES)',               'regime' => 'Especial'],
            // Medicina prepagada
            ['name' => 'Colmédica Medicina Prepagada',  'regime' => 'Prepagada'],
            ['name' => 'Coomeva Medicina Prepagada',    'regime' => 'Prepagada'],
            // Sin aseguradora
            ['name' => 'No asegurado / Particular',     'regime' => null],
        ];

        foreach ($ips as $item) {
            Ips::firstOrCreate(['name' => $item['name']], $item + ['active' => true]);
        }
    }
}
