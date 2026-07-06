-- public.personal definition

-- Drop table

-- DROP TABLE public.personal;

CREATE TABLE public.personal (
	id_personal serial4 NOT NULL, -- Identificador único del personal.
	nombres varchar(100) NOT NULL, -- Nombres completos.
	apellidos varchar(100) NOT NULL, -- Apellidos completos.
	tipo_identificacion varchar(3) NOT NULL, -- Tipo de documento de identidad.
	numero_identificacion varchar(20) NOT NULL, -- Número del documento de identidad.
	telefono varchar(20) NULL, -- Número de teléfono de contacto.
	email varchar(150) NULL, -- Correo electrónico institucional.
	cargo varchar(150) NULL, -- Cargo administrativo o de soporte.
	usuario_id int4 NULL, -- ID del usuario asociado en la tabla usuarios (FK para autenticación).
	activo bool DEFAULT true NOT NULL, -- Estado activo/inactivo del personal.
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha de registro en el sistema.
	updated_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha de última actualización.
	CONSTRAINT chk_tipo_id_personal CHECK (((tipo_identificacion)::text = ANY ((ARRAY['CC'::character varying, 'TI'::character varying, 'CE'::character varying, 'PA'::character varying, 'NIT'::character varying, 'RC'::character varying])::text[]))),
	CONSTRAINT personal_numero_identificacion_key UNIQUE (numero_identificacion),
	CONSTRAINT personal_pkey PRIMARY KEY (id_personal)
);
COMMENT ON TABLE public.personal IS 'Catálogo de personal administrativo y de soporte del sistema (no necesariamente funcionarios de atención al público).';

-- Column comments

COMMENT ON COLUMN public.personal.id_personal IS 'Identificador único del personal.';
COMMENT ON COLUMN public.personal.nombres IS 'Nombres completos.';
COMMENT ON COLUMN public.personal.apellidos IS 'Apellidos completos.';
COMMENT ON COLUMN public.personal.tipo_identificacion IS 'Tipo de documento de identidad.';
COMMENT ON COLUMN public.personal.numero_identificacion IS 'Número del documento de identidad.';
COMMENT ON COLUMN public.personal.telefono IS 'Número de teléfono de contacto.';
COMMENT ON COLUMN public.personal.email IS 'Correo electrónico institucional.';
COMMENT ON COLUMN public.personal.cargo IS 'Cargo administrativo o de soporte.';
COMMENT ON COLUMN public.personal.usuario_id IS 'ID del usuario asociado en la tabla usuarios (FK para autenticación).';
COMMENT ON COLUMN public.personal.activo IS 'Estado activo/inactivo del personal.';
COMMENT ON COLUMN public.personal.created_at IS 'Fecha de registro en el sistema.';
COMMENT ON COLUMN public.personal.updated_at IS 'Fecha de última actualización.';

-- Permissions

ALTER TABLE public.personal OWNER TO postgres;
GRANT ALL ON TABLE public.personal TO postgres;


-- public.personal foreign keys

ALTER TABLE public.personal ADD CONSTRAINT personal_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id_usuario) ON DELETE SET NULL;