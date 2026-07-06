-- public.vista_registro_visitas source

CREATE OR REPLACE VIEW public.vista_registro_visitas
AS SELECT 'cita'::text AS tipo_registro,
    c.id_cita AS id,
    ci.nombres AS nombres_ciudadano,
    ci.apellidos AS apellidos_ciudadano,
    ci.tipo_identificacion,
    ci.numero_identificacion,
    ci.telefono,
    ci.email,
    f.id_funcionario,
    f.nombres AS nombres_funcionario,
    f.apellidos AS apellidos_funcionario,
    d.nombre AS dependencia,
    c.motivo,
    c.fecha AS fecha_cita,
    c.hora_inicio,
    c.hora_fin,
    c.estado,
    c.hora_ingreso,
    c.hora_salida,
    NULL::integer AS atendido_por,
    NULL::text AS nombre_atendido_por,
    c.created_at,
    c.updated_at,
    (c.fecha::text || ' '::text) || c.hora_inicio::text AS orden
   FROM citas c
     JOIN ciudadanos ci ON ci.id_ciudadano = c.ciudadano_id
     JOIN funcionarios f ON f.id_funcionario = c.funcionario_id
     JOIN dependencias d ON d.id_dependencia = c.dependencia_id
  WHERE (c.estado::text = ANY (ARRAY['pendiente'::text, 'confirmada'::text, 'en_curso'::text, 'finalizada'::text, 'no_asistio'::text, 'propuesta_reprogramacion'::text, 'contrapropuesta_ciudadano'::text])) AND c.fecha = CURRENT_DATE
UNION ALL
 SELECT 'espontanea'::text AS tipo_registro,
    ve.id_visita AS id,
    ci.nombres AS nombres_ciudadano,
    ci.apellidos AS apellidos_ciudadano,
    ci.tipo_identificacion,
    ci.numero_identificacion,
    ci.telefono,
    ci.email,
    ve.funcionario_id AS id_funcionario,
    f.nombres AS nombres_funcionario,
    f.apellidos AS apellidos_funcionario,
    d.nombre AS dependencia,
    ve.motivo,
    NULL::date AS fecha_cita,
    NULL::time without time zone AS hora_inicio,
    NULL::time without time zone AS hora_fin,
    ve.estado,
    ve.hora_ingreso,
    ve.hora_salida,
    ve.atendido_por,
    COALESCE((p.nombres::text || ' '::text) || p.apellidos::text, u.email::text) AS nombre_atendido_por,
    ve.created_at,
    ve.updated_at,
    ve.hora_ingreso::text AS orden
   FROM visitas_espontaneas ve
     JOIN ciudadanos ci ON ci.id_ciudadano = ve.ciudadano_id
     LEFT JOIN funcionarios f ON f.id_funcionario = ve.funcionario_id
     JOIN dependencias d ON d.id_dependencia = ve.dependencia_id
     LEFT JOIN usuarios u ON u.id_usuario = ve.atendido_por
     LEFT JOIN personal p ON p.usuario_id = ve.atendido_por
  WHERE date(ve.hora_ingreso) = CURRENT_DATE
  ORDER BY 24;

COMMENT ON VIEW public.vista_registro_visitas IS 'Vista unificada de citas programadas y visitas espontáneas para consulta y reportes.';
COMMENT ON COLUMN public.vista_registro_visitas.tipo_registro IS 'Origen del registro: programada, espontánea.';
COMMENT ON COLUMN public.vista_registro_visitas.id IS 'Identificador único del registro (puede ser id_cita o id_visita según origen).';
COMMENT ON COLUMN public.vista_registro_visitas.nombres_ciudadano IS 'Nombres del ciudadano.';
COMMENT ON COLUMN public.vista_registro_visitas.apellidos_ciudadano IS 'Apellidos del ciudadano (desde tabla ciudadanos).';
COMMENT ON COLUMN public.vista_registro_visitas.tipo_identificacion IS 'Tipo de documento de identidad del ciudadano.';
COMMENT ON COLUMN public.vista_registro_visitas.numero_identificacion IS 'Número de identificación del ciudadano.';
COMMENT ON COLUMN public.vista_registro_visitas.telefono IS 'Teléfono de contacto del ciudadano.';
COMMENT ON COLUMN public.vista_registro_visitas.email IS 'Correo electrónico del ciudadano.';
COMMENT ON COLUMN public.vista_registro_visitas.id_funcionario IS 'ID del funcionario que atiende o atendió.';
COMMENT ON COLUMN public.vista_registro_visitas.nombres_funcionario IS 'Nombres del funcionario.';
COMMENT ON COLUMN public.vista_registro_visitas.apellidos_funcionario IS 'Apellidos del funcionario que atiende (desde tabla funcionarios).';
COMMENT ON COLUMN public.vista_registro_visitas.dependencia IS 'Nombre de la dependencia donde se realizó la atención.';
COMMENT ON COLUMN public.vista_registro_visitas.motivo IS 'Motivo o trámite de la atención.';
COMMENT ON COLUMN public.vista_registro_visitas.fecha_cita IS 'Fecha de la cita (NULL para visitas espontáneas).';
COMMENT ON COLUMN public.vista_registro_visitas.hora_inicio IS 'Hora de inicio programada (citas) o de ingreso (espontáneas).';
COMMENT ON COLUMN public.vista_registro_visitas.hora_fin IS 'Hora de finalización programada o real.';
COMMENT ON COLUMN public.vista_registro_visitas.estado IS 'Estado actual de la cita/visita.';
COMMENT ON COLUMN public.vista_registro_visitas.hora_ingreso IS 'Hora real de ingreso del ciudadano (aplica para citas y visitas).';
COMMENT ON COLUMN public.vista_registro_visitas.hora_salida IS 'Hora real de finalización de la atención.';
COMMENT ON COLUMN public.vista_registro_visitas.atendido_por IS 'ID del usuario que realizó la atención (puede ser funcionario o personal).';
COMMENT ON COLUMN public.vista_registro_visitas.nombre_atendido_por IS 'Nombre completo del usuario que realizó la gestión.';
COMMENT ON COLUMN public.vista_registro_visitas.created_at IS 'Fecha y hora de creación del registro (cita o visita).';
COMMENT ON COLUMN public.vista_registro_visitas.updated_at IS 'Fecha y hora de la última modificación del registro.';
COMMENT ON COLUMN public.vista_registro_visitas.orden IS 'Número de turno o posición en la cola de atención.';

-- Permissions

ALTER TABLE public.vista_registro_visitas OWNER TO postgres;
GRANT ALL ON TABLE public.vista_registro_visitas TO postgres;