-- public.funcionarios definition

-- Drop table

-- DROP TABLE public.funcionarios;

CREATE TABLE public.funcionarios (
	id_funcionario serial4 NOT NULL, -- Identificador único del funcionario.
	nombres varchar(100) NOT NULL, -- Nombres completos del funcionario.
	apellidos varchar(100) NOT NULL, -- Apellidos completos del funcionario.
	tipo_identificacion varchar(3) NOT NULL, -- Tipo de documento de identidad: CC, CE, TI, PASAPORTE.
	numero_identificacion varchar(20) NOT NULL, -- Número del documento de identidad (único por funcionario).
	telefono varchar(20) NULL, -- Número de teléfono de contacto institucional.
	email varchar(150) NULL, -- Correo electrónico institucional.
	cargo varchar(150) NOT NULL, -- Cargo o posición del funcionario (ej: Asesor, Coordinador, Director).
	usuario_id int4 NULL, -- ID del usuario asociado en la tabla usuarios (FK para autenticación).
	activo bool DEFAULT true NOT NULL, -- Estado del funcionario: true para activo, false para inactivo.
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora de registro en el sistema.
	updated_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora de la última actualización.
	CONSTRAINT chk_tipo_id_funcionario CHECK (((tipo_identificacion)::text = ANY ((ARRAY['CC'::character varying, 'TI'::character varying, 'CE'::character varying, 'PA'::character varying, 'NIT'::character varying, 'RC'::character varying])::text[]))),
	CONSTRAINT funcionarios_numero_identificacion_key UNIQUE (numero_identificacion),
	CONSTRAINT funcionarios_pkey PRIMARY KEY (id_funcionario)
);
CREATE INDEX idx_funcionarios_activo ON public.funcionarios USING btree (activo);
CREATE INDEX idx_funcionarios_activo_nombres ON public.funcionarios USING btree (activo, nombres, apellidos);
CREATE INDEX idx_funcionarios_usuario_id ON public.funcionarios USING btree (usuario_id);
COMMENT ON TABLE public.funcionarios IS 'Catálogo de funcionarios públicos que atienden citas y gestionan el sistema.';

-- Column comments

COMMENT ON COLUMN public.funcionarios.id_funcionario IS 'Identificador único del funcionario.';
COMMENT ON COLUMN public.funcionarios.nombres IS 'Nombres completos del funcionario.';
COMMENT ON COLUMN public.funcionarios.apellidos IS 'Apellidos completos del funcionario.';
COMMENT ON COLUMN public.funcionarios.tipo_identificacion IS 'Tipo de documento de identidad: CC, CE, TI, PASAPORTE.';
COMMENT ON COLUMN public.funcionarios.numero_identificacion IS 'Número del documento de identidad (único por funcionario).';
COMMENT ON COLUMN public.funcionarios.telefono IS 'Número de teléfono de contacto institucional.';
COMMENT ON COLUMN public.funcionarios.email IS 'Correo electrónico institucional.';
COMMENT ON COLUMN public.funcionarios.cargo IS 'Cargo o posición del funcionario (ej: Asesor, Coordinador, Director).';
COMMENT ON COLUMN public.funcionarios.usuario_id IS 'ID del usuario asociado en la tabla usuarios (FK para autenticación).';
COMMENT ON COLUMN public.funcionarios.activo IS 'Estado del funcionario: true para activo, false para inactivo.';
COMMENT ON COLUMN public.funcionarios.created_at IS 'Fecha y hora de registro en el sistema.';
COMMENT ON COLUMN public.funcionarios.updated_at IS 'Fecha y hora de la última actualización.';

-- Table Triggers

create trigger trg_funcionarios_updated_at before
update
    on
    public.funcionarios for each row execute function actualizar_updated_at();

-- Permissions

ALTER TABLE public.funcionarios OWNER TO postgres;
GRANT ALL ON TABLE public.funcionarios TO postgres;


-- public.funcionarios foreign keys

ALTER TABLE public.funcionarios ADD CONSTRAINT funcionarios_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id_usuario) ON DELETE SET NULL;