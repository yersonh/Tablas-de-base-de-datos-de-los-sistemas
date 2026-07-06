<?php

namespace Database\Seeders;

use App\Models\Dependencia;
use App\Models\Sector;
use Illuminate\Database\Seeder;

class DependenciaSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Despacho del Alcalde
        $despacho = Dependencia::create([
            'nombre' => 'Despacho del Alcalde',
        ]);
        Sector::create(['dependencia_id' => $despacho->id, 'nombre' => 'Sector Administrativo']);
        Sector::create(['dependencia_id' => $despacho->id, 'nombre' => 'Sector Gestión Pública']);
        Sector::create(['dependencia_id' => $despacho->id, 'nombre' => 'Sector Comunicaciones']);

        // 2. Oficina Asesora de Jurídica
        $juridica = Dependencia::create([
            'nombre' => 'Oficina Asesora de Jurídica',
        ]);
        Sector::create(['dependencia_id' => $juridica->id, 'nombre' => 'Sector Asesoría Legal']);
        Sector::create(['dependencia_id' => $juridica->id, 'nombre' => 'Sector Defensa Judicial']);
        Sector::create(['dependencia_id' => $juridica->id, 'nombre' => 'Sector Conciliación']);

        // 3. Oficina Asesora de Planeación
        $planeacion = Dependencia::create([
            'nombre' => 'Oficina Asesora de Planeación',
        ]);
        Sector::create(['dependencia_id' => $planeacion->id, 'nombre' => 'Sector Planeación Estratégica']);
        Sector::create(['dependencia_id' => $planeacion->id, 'nombre' => 'Sector Presupuesto']);
        Sector::create(['dependencia_id' => $planeacion->id, 'nombre' => 'Sector Desarrollo Territorial']);
        Sector::create(['dependencia_id' => $planeacion->id, 'nombre' => 'Sector Banco de Proyectos']);

        // 4. Oficina de Control Interno
        $controlInterno = Dependencia::create([
            'nombre' => 'Oficina de Control Interno',
        ]);
        Sector::create(['dependencia_id' => $controlInterno->id, 'nombre' => 'Sector Auditoría']);
        Sector::create(['dependencia_id' => $controlInterno->id, 'nombre' => 'Sector Control Fiscal']);
        Sector::create(['dependencia_id' => $controlInterno->id, 'nombre' => 'Sector Evaluación de Gestión']);

        // 5. Secretaría de Gobierno Seguridad Y Convivencia
        $gobierno = Dependencia::create([
            'nombre' => 'Secretaría de Gobierno Seguridad Y Convivencia',
        ]);
        Sector::create(['dependencia_id' => $gobierno->id, 'nombre' => 'Sector Seguridad Ciudadana']);
        Sector::create(['dependencia_id' => $gobierno->id, 'nombre' => 'Sector Convivencia']);
        Sector::create(['dependencia_id' => $gobierno->id, 'nombre' => 'Sector Inspecciones']);
        Sector::create(['dependencia_id' => $gobierno->id, 'nombre' => 'Sector Gestión del Riesgo']);

        // 6. Secretaría de Desarrollo Económico y Medio Ambiente
        $economico = Dependencia::create([
            'nombre' => 'Secretaría de Desarrollo Económico y Medio Ambiente',
        ]);
        Sector::create(['dependencia_id' => $economico->id, 'nombre' => 'Sector Desarrollo Económico']);
        Sector::create(['dependencia_id' => $economico->id, 'nombre' => 'Sector Medio Ambiente']);
        Sector::create(['dependencia_id' => $economico->id, 'nombre' => 'Sector Turismo']);
        Sector::create(['dependencia_id' => $economico->id, 'nombre' => 'Sector Emprendimiento']);
        Sector::create(['dependencia_id' => $economico->id, 'nombre' => 'Sector Gestión Ambiental']);

        // 7. Secretaría de Desarrollo Social
        $social = Dependencia::create([
            'nombre' => 'Secretaría de Desarrollo Social',
        ]);
        Sector::create(['dependencia_id' => $social->id, 'nombre' => 'Sector Inclusión Social']);
        Sector::create(['dependencia_id' => $social->id, 'nombre' => 'Sector Familias']);
        Sector::create(['dependencia_id' => $social->id, 'nombre' => 'Sector Juventud']);
        Sector::create(['dependencia_id' => $social->id, 'nombre' => 'Sector Adulto Mayor']);
        Sector::create(['dependencia_id' => $social->id, 'nombre' => 'Sector Discapacidad']);
        Sector::create(['dependencia_id' => $social->id, 'nombre' => 'Sector Mujer y Género']);

        // 8. Secretaría de Educación, Cultura y Turismo
        $educacion = Dependencia::create([
            'nombre' => 'Secretaría de Educación, Cultura y Turismo',
        ]);
        Sector::create(['dependencia_id' => $educacion->id, 'nombre' => 'Sector Educación']);
        Sector::create(['dependencia_id' => $educacion->id, 'nombre' => 'Sector Cultura']);
        Sector::create(['dependencia_id' => $educacion->id, 'nombre' => 'Sector Turismo']);
        Sector::create(['dependencia_id' => $educacion->id, 'nombre' => 'Sector Deporte']);
        Sector::create(['dependencia_id' => $educacion->id, 'nombre' => 'Sector Bibliotecas']);

        // 9. Secretaría de Hacienda
        $hacienda = Dependencia::create([
            'nombre' => 'Secretaría de Hacienda',
        ]);
        Sector::create(['dependencia_id' => $hacienda->id, 'nombre' => 'Sector Rentas']);
        Sector::create(['dependencia_id' => $hacienda->id, 'nombre' => 'Sector Presupuesto']);
        Sector::create(['dependencia_id' => $hacienda->id, 'nombre' => 'Sector Tesorería']);
        Sector::create(['dependencia_id' => $hacienda->id, 'nombre' => 'Sector Contabilidad']);
        Sector::create(['dependencia_id' => $hacienda->id, 'nombre' => 'Sector Catastro']);

        // 10. Secretaría de Infraestructura
        $infraestructura = Dependencia::create([
            'nombre' => 'Secretaría de Infraestructura',
        ]);
        Sector::create(['dependencia_id' => $infraestructura->id, 'nombre' => 'Sector Obras Públicas']);
        Sector::create(['dependencia_id' => $infraestructura->id, 'nombre' => 'Sector Vías']);
        Sector::create(['dependencia_id' => $infraestructura->id, 'nombre' => 'Sector Espacio Público']);
        Sector::create(['dependencia_id' => $infraestructura->id, 'nombre' => 'Sector Servicios Públicos']);
        Sector::create(['dependencia_id' => $infraestructura->id, 'nombre' => 'Sector Mantenimiento']);

        // 11. Secretaría General
        $general = Dependencia::create([
            'nombre' => 'Secretaría General',
        ]);
        Sector::create(['dependencia_id' => $general->id, 'nombre' => 'Sector Gestión Documental']);
        Sector::create(['dependencia_id' => $general->id, 'nombre' => 'Sector Talento Humano']);
        Sector::create(['dependencia_id' => $general->id, 'nombre' => 'Sector Servicios Administrativos']);
        Sector::create(['dependencia_id' => $general->id, 'nombre' => 'Sector Tecnología']);
        Sector::create(['dependencia_id' => $general->id, 'nombre' => 'Sector Atención al Ciudadano']);
    }
}