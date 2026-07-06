-- public.auditoria_logs definition

-- Drop table

-- DROP TABLE public.auditoria_logs;

CREATE TABLE public.auditoria_logs (
	id serial4 NOT NULL, -- Identificador único del registro de auditoría.
	usuario_id int4 NULL, -- ID del usuario que ejecutó la acción (FK hacia usuarios).
	usuario_nombre varchar(200) NULL, -- Nombre del usuario en el momento de la acción (denormalizado para preservar contexto).
	usuario_rol varchar(50) NULL, -- Rol del usuario al momento de la acción (admin, funcionario, ciudadano).
	accion varchar(100) NOT NULL, -- Tipo de operación realizada: INSERT, UPDATE, DELETE, LOGIN, LOGOUT, EXPORT.
	descripcion text NULL, -- Descripción detallada de los cambios o acción realizada (formato JSON para cambios de campo).
	tabla_afectada varchar(100) NULL, -- Nombre de la tabla sobre la que se ejecutó la acción.
	registro_id int4 NULL, -- ID del registro afectado en la tabla correspondiente.
	ip varchar(45) NULL, -- Dirección IP desde la cual se ejecutó la acción.
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL, -- Fecha y hora en que se registró la acción (timestamp UTC).
	CONSTRAINT auditoria_logs_pkey PRIMARY KEY (id)
);
COMMENT ON TABLE public.auditoria_logs IS 'Registro de auditoría para trazabilidad de todas las operaciones CRUD y acciones administrativas en el sistema.';

-- Column comments

COMMENT ON COLUMN public.auditoria_logs.id IS 'Identificador único del registro de auditoría.';
COMMENT ON COLUMN public.auditoria_logs.usuario_id IS 'ID del usuario que ejecutó la acción (FK hacia usuarios).';
COMMENT ON COLUMN public.auditoria_logs.usuario_nombre IS 'Nombre del usuario en el momento de la acción (denormalizado para preservar contexto).';
COMMENT ON COLUMN public.auditoria_logs.usuario_rol IS 'Rol del usuario al momento de la acción (admin, funcionario, ciudadano).';
COMMENT ON COLUMN public.auditoria_logs.accion IS 'Tipo de operación realizada: INSERT, UPDATE, DELETE, LOGIN, LOGOUT, EXPORT.';
COMMENT ON COLUMN public.auditoria_logs.descripcion IS 'Descripción detallada de los cambios o acción realizada (formato JSON para cambios de campo).';
COMMENT ON COLUMN public.auditoria_logs.tabla_afectada IS 'Nombre de la tabla sobre la que se ejecutó la acción.';
COMMENT ON COLUMN public.auditoria_logs.registro_id IS 'ID del registro afectado en la tabla correspondiente.';
COMMENT ON COLUMN public.auditoria_logs.ip IS 'Dirección IP desde la cual se ejecutó la acción.';
COMMENT ON COLUMN public.auditoria_logs.created_at IS 'Fecha y hora en que se registró la acción (timestamp UTC).';

-- Permissions

ALTER TABLE public.auditoria_logs OWNER TO postgres;
GRANT ALL ON TABLE public.auditoria_logs TO postgres;