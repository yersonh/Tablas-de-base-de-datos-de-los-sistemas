-- public.configuracion_sistema definition

-- Drop table

-- DROP TABLE public.configuracion_sistema;

CREATE TABLE public.configuracion_sistema (
	id serial4 NOT NULL, -- Identificador único de la configuración (solo debe existir un registro activo).
	manana_inicio time DEFAULT '07:00:00'::time without time zone NOT NULL, -- Hora de inicio del horario de atención matutina (HH24:MI:SS).
	manana_fin time DEFAULT '12:00:00'::time without time zone NOT NULL, -- Hora de finalización del horario de atención matutina.
	tarde_inicio time DEFAULT '14:00:00'::time without time zone NOT NULL, -- Hora de inicio del horario de atención vespertina.
	tarde_fin time DEFAULT '17:00:00'::time without time zone NOT NULL, -- Hora de finalización del horario de atención vespertina.
	intervalo_min int4 DEFAULT 15 NOT NULL, -- Duración estándar de cada cita en minutos (ej: 30, 60).
	lunes bool DEFAULT true NOT NULL, -- Flag que indica si hay atención los días lunes (true/false).
	martes bool DEFAULT true NOT NULL, -- Flag que indica si hay atención los días martes.
	miercoles bool DEFAULT true NOT NULL, -- Flag que indica si hay atención los días miércoles.
	jueves bool DEFAULT true NOT NULL, -- Flag que indica si hay atención los días jueves.
	viernes bool DEFAULT true NOT NULL, -- Flag que indica si hay atención los días viernes.
	sabado bool DEFAULT false NOT NULL, -- Flag que indica si hay atención los días sábado.
	domingo bool DEFAULT false NOT NULL, -- Flag que indica si hay atención los días domingo.
	updated_at timestamp DEFAULT CURRENT_TIMESTAMP NULL, -- Fecha y hora de la última modificación de la configuración.
	CONSTRAINT configuracion_sistema_pkey PRIMARY KEY (id)
);
COMMENT ON TABLE public.configuracion_sistema IS 'Configuración global del sistema de gestión de citas (horarios laborales y parámetros de agendamiento).';

-- Column comments

COMMENT ON COLUMN public.configuracion_sistema.id IS 'Identificador único de la configuración (solo debe existir un registro activo).';
COMMENT ON COLUMN public.configuracion_sistema.manana_inicio IS 'Hora de inicio del horario de atención matutina (HH24:MI:SS).';
COMMENT ON COLUMN public.configuracion_sistema.manana_fin IS 'Hora de finalización del horario de atención matutina.';
COMMENT ON COLUMN public.configuracion_sistema.tarde_inicio IS 'Hora de inicio del horario de atención vespertina.';
COMMENT ON COLUMN public.configuracion_sistema.tarde_fin IS 'Hora de finalización del horario de atención vespertina.';
COMMENT ON COLUMN public.configuracion_sistema.intervalo_min IS 'Duración estándar de cada cita en minutos (ej: 30, 60).';
COMMENT ON COLUMN public.configuracion_sistema.lunes IS 'Flag que indica si hay atención los días lunes (true/false).';
COMMENT ON COLUMN public.configuracion_sistema.martes IS 'Flag que indica si hay atención los días martes.';
COMMENT ON COLUMN public.configuracion_sistema.miercoles IS 'Flag que indica si hay atención los días miércoles.';
COMMENT ON COLUMN public.configuracion_sistema.jueves IS 'Flag que indica si hay atención los días jueves.';
COMMENT ON COLUMN public.configuracion_sistema.viernes IS 'Flag que indica si hay atención los días viernes.';
COMMENT ON COLUMN public.configuracion_sistema.sabado IS 'Flag que indica si hay atención los días sábado.';
COMMENT ON COLUMN public.configuracion_sistema.domingo IS 'Flag que indica si hay atención los días domingo.';
COMMENT ON COLUMN public.configuracion_sistema.updated_at IS 'Fecha y hora de la última modificación de la configuración.';

-- Permissions

ALTER TABLE public.configuracion_sistema OWNER TO postgres;
GRANT ALL ON TABLE public.configuracion_sistema TO postgres;