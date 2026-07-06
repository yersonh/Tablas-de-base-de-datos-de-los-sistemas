-- public.ciudadanos definition

-- Drop table

-- DROP TABLE public.ciudadanos;

CREATE TABLE public.ciudadanos (
	id_ciudadano serial4 NOT NULL, -- Identificador único del ciudadano.
	nombres varchar(100) NOT NULL, -- Nombres completos del ciudadano.
	apellidos varchar(100) NOT NULL, -- Apellidos completos del ciudadano.
	tipo_identificacion varchar(3) NOT NULL, -- Tipo de documento de identidad: CC, CE, TI, PASAPORTE.
	numero_identificacion varchar(20) NOT NULL, -- Número del documento de identidad (único por ciudadano).
	telefono varchar(20) NULL, -- Número de teléfono de contacto.
	email varchar(150) NULL, -- Correo electrónico principal (usado para notificaciones y recuperación de cuenta).
	usuario_id int4 NULL, -- ID del usuario asociado en la tabla usuarios (FK para autenticación).
	activo bool DEFAULT true NOT NULL, -- Estado del ciudadano: true para activo, false para suspendido o eliminado lógico.
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora de registro del ciudadano en el sistema.
	updated_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora de la última actualización del perfil.
	direccion varchar(250) NULL, -- Dirección de residencia del ciudadano (opcional).
	proveniencia varchar(150) NULL, -- Ciudad o municipio de procedencia si no es de Monterrey (opcional).
	whatsapp varchar(20) NULL, -- Número de WhatsApp si es distinto al teléfono (opcional).
	CONSTRAINT chk_tipo_id_ciudadano CHECK (((tipo_identificacion)::text = ANY ((ARRAY['CC'::character varying, 'TI'::character varying, 'CE'::character varying, 'PA'::character varying, 'NIT'::character varying, 'RC'::character varying])::text[]))),
	CONSTRAINT ciudadanos_numero_identificacion_key UNIQUE (numero_identificacion),
	CONSTRAINT ciudadanos_pkey PRIMARY KEY (id_ciudadano)
);
CREATE INDEX idx_ciudadanos_activo ON public.ciudadanos USING btree (activo);
CREATE UNIQUE INDEX idx_ciudadanos_numero_id ON public.ciudadanos USING btree (numero_identificacion);
CREATE INDEX idx_ciudadanos_usuario_id ON public.ciudadanos USING btree (usuario_id);
COMMENT ON TABLE public.ciudadanos IS 'Catálogo de ciudadanos registrados en el sistema como usuarios solicitantes de servicios.';

-- Column comments

COMMENT ON COLUMN public.ciudadanos.id_ciudadano IS 'Identificador único del ciudadano.';
COMMENT ON COLUMN public.ciudadanos.nombres IS 'Nombres completos del ciudadano.';
COMMENT ON COLUMN public.ciudadanos.apellidos IS 'Apellidos completos del ciudadano.';
COMMENT ON COLUMN public.ciudadanos.tipo_identificacion IS 'Tipo de documento de identidad: CC, CE, TI, PASAPORTE.';
COMMENT ON COLUMN public.ciudadanos.numero_identificacion IS 'Número del documento de identidad (único por ciudadano).';
COMMENT ON COLUMN public.ciudadanos.telefono IS 'Número de teléfono de contacto.';
COMMENT ON COLUMN public.ciudadanos.email IS 'Correo electrónico principal (usado para notificaciones y recuperación de cuenta).';
COMMENT ON COLUMN public.ciudadanos.usuario_id IS 'ID del usuario asociado en la tabla usuarios (FK para autenticación).';
COMMENT ON COLUMN public.ciudadanos.activo IS 'Estado del ciudadano: true para activo, false para suspendido o eliminado lógico.';
COMMENT ON COLUMN public.ciudadanos.created_at IS 'Fecha y hora de registro del ciudadano en el sistema.';
COMMENT ON COLUMN public.ciudadanos.updated_at IS 'Fecha y hora de la última actualización del perfil.';
COMMENT ON COLUMN public.ciudadanos.direccion IS 'Dirección de residencia del ciudadano (opcional).';
COMMENT ON COLUMN public.ciudadanos.proveniencia IS 'Ciudad o municipio de procedencia si no es de Monterrey (opcional).';
COMMENT ON COLUMN public.ciudadanos.whatsapp IS 'Número de WhatsApp si es distinto al teléfono (opcional).';

-- Table Triggers

create trigger trg_ciudadanos_updated_at before
update
    on
    public.ciudadanos for each row execute function trg_ciudadanos_updated_at_fn();

-- Permissions

ALTER TABLE public.ciudadanos OWNER TO postgres;
GRANT ALL ON TABLE public.ciudadanos TO postgres;


-- public.ciudadanos foreign keys

ALTER TABLE public.ciudadanos ADD CONSTRAINT ciudadanos_usuario_id_fkey FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id_usuario) ON DELETE SET NULL;