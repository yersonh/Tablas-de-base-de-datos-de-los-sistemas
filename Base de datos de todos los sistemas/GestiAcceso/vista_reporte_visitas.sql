-- public.vista_reportes_visitas source

CREATE OR REPLACE VIEW public.vista_reportes_visitas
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
    d.id_dependencia,
    c.motivo,
    c.fecha AS fecha_cita,
    c.hora_inicio,
    c.hora_fin,
    c.estado,
    c.hora_ingreso,
    c.hora_salida,
    c.ciudadano_id,
    c.cancelado_por_ciudadano,
    c.motivo_cancelacion,
    c.motivo_reprogramacion,
    c.fecha_propuesta,
    c.hora_propuesta,
    c.created_at,
    c.updated_at
   FROM citas c
     JOIN ciudadanos ci ON ci.id_ciudadano = c.ciudadano_id
     JOIN funcionarios f ON f.id_funcionario = c.funcionario_id
     JOIN dependencias d ON d.id_dependencia = c.dependencia_id
UNION ALL
 SELECT 'espontanea'::text AS tipo_registro,
    ve.id_visita AS id,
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
    d.id_dependencia,
    ve.motivo,
    ve.hora_ingreso::date AS fecha_cita,
    NULL::time without time zone AS hora_inicio,
    NULL::time without time zone AS hora_fin,
    ve.estado,
    ve.hora_ingreso,
    ve.hora_salida,
    ci.id_ciudadano AS ciudadano_id,
    false AS cancelado_por_ciudadano,
    NULL::text AS motivo_cancelacion,
    NULL::text AS motivo_reprogramacion,
    NULL::date AS fecha_propuesta,
    NULL::time without time zone AS hora_propuesta,
    ve.created_at,
    ve.updated_at
   FROM visitas_espontaneas ve
     JOIN ciudadanos ci ON ci.id_ciudadano = ve.ciudadano_id
     JOIN funcionarios f ON f.id_funcionario = ve.funcionario_id
     JOIN dependencias d ON d.id_dependencia = ve.dependencia_id;

COMMENT ON VIEW public.vista_reportes_visitas IS 'Vista extendida para reportes gerenciales con información de cancelaciones, reprogramaciones y valoraciones.';
COMMENT ON COLUMN public.vista_reportes_visitas.tipo_registro IS 'Origen del registro: programada o espontánea.';
COMMENT ON COLUMN public.vista_reportes_visitas.id IS 'Identificador único del registro.';
COMMENT ON COLUMN public.vista_reportes_visitas.nombres_ciudadano IS 'Nombres del ciudadano.';
COMMENT ON COLUMN public.vista_reportes_visitas.apellidos_ciudadano IS 'Apellidos del ciudadano.';
COMMENT ON COLUMN public.vista_reportes_visitas.tipo_identificacion IS 'Tipo de documento de identidad.';
COMMENT ON COLUMN public.vista_reportes_visitas.numero_identificacion IS 'Número de identificación del ciudadano.';
COMMENT ON COLUMN public.vista_reportes_visitas.telefono IS 'Teléfono de contacto.';
COMMENT ON COLUMN public.vista_reportes_visitas.email IS 'Correo electrónico del ciudadano.';
COMMENT ON COLUMN public.vista_reportes_visitas.id_funcionario IS 'ID del funcionario (FK).';
COMMENT ON COLUMN public.vista_reportes_visitas.nombres_funcionario IS 'Nombres del funcionario.';
COMMENT ON COLUMN public.vista_reportes_visitas.apellidos_funcionario IS 'Apellidos del funcionario.';
COMMENT ON COLUMN public.vista_reportes_visitas.dependencia IS 'Nombre de la dependencia.';
COMMENT ON COLUMN public.vista_reportes_visitas.id_dependencia IS 'ID de la dependencia (FK).';
COMMENT ON COLUMN public.vista_reportes_visitas.motivo IS 'Motivo de la cita o visita.';
COMMENT ON COLUMN public.vista_reportes_visitas.fecha_cita IS 'Fecha programada de la cita (NULL para visitas espontáneas).';
COMMENT ON COLUMN public.vista_reportes_visitas.hora_inicio IS 'Hora de inicio programada o real.';
COMMENT ON COLUMN public.vista_reportes_visitas.hora_fin IS 'Hora de finalización programada o real.';
COMMENT ON COLUMN public.vista_reportes_visitas.estado IS 'Estado actual de la cita/visita.';
COMMENT ON COLUMN public.vista_reportes_visitas.hora_ingreso IS 'Hora real de ingreso.';
COMMENT ON COLUMN public.vista_reportes_visitas.hora_salida IS 'Hora real de salida.';
COMMENT ON COLUMN public.vista_reportes_visitas.ciudadano_id IS 'ID del ciudadano (FK).';
COMMENT ON COLUMN public.vista_reportes_visitas.cancelado_por_ciudadano IS 'Indica si la cancelación fue iniciada por el ciudadano.';
COMMENT ON COLUMN public.vista_reportes_visitas.motivo_cancelacion IS 'Razón de cancelación registrada.';
COMMENT ON COLUMN public.vista_reportes_visitas.motivo_reprogramacion IS 'Razón de reprogramación registrada.';
COMMENT ON COLUMN public.vista_reportes_visitas.fecha_propuesta IS 'Fecha alternativa propuesta por el ciudadano.';
COMMENT ON COLUMN public.vista_reportes_visitas.hora_propuesta IS 'Hora alternativa propuesta por el ciudadano.';
COMMENT ON COLUMN public.vista_reportes_visitas.created_at IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN public.vista_reportes_visitas.updated_at IS 'Fecha y hora de última modificación.';

-- Permissions

ALTER TABLE public.vista_reportes_visitas OWNER TO postgres;
GRANT ALL ON TABLE public.vista_reportes_visitas TO postgres;