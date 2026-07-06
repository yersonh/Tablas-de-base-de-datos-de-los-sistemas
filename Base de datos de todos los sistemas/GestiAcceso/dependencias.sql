-- public.dependencias definition

-- Drop table

-- DROP TABLE public.dependencias;

CREATE TABLE public.dependencias (
	id_dependencia serial4 NOT NULL, -- Identificador único de la dependencia.
	nombre varchar(150) NOT NULL, -- Nombre oficial de la dependencia (ej: Secretaría de Gobierno, Ventanilla Única).
	descripcion text NULL, -- Descripción de los servicios o funciones de la dependencia.
	activo bool DEFAULT true NOT NULL, -- Estado de la dependencia: true para activa, false para inactiva/baja.
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora de creación del registro.
	updated_at timestamp DEFAULT CURRENT_TIMESTAMP NULL, -- Fecha y hora de la última modificación.
	CONSTRAINT dependencias_pkey PRIMARY KEY (id_dependencia)
);
CREATE INDEX idx_dependencias_activo ON public.dependencias USING btree (activo);
CREATE INDEX idx_dependencias_activo_id ON public.dependencias USING btree (activo, id_dependencia, nombre);
COMMENT ON TABLE public.dependencias IS 'Catálogo de dependencias, oficinas o áreas administrativas que ofrecen servicios de atención.';

-- Column comments

COMMENT ON COLUMN public.dependencias.id_dependencia IS 'Identificador único de la dependencia.';
COMMENT ON COLUMN public.dependencias.nombre IS 'Nombre oficial de la dependencia (ej: Secretaría de Gobierno, Ventanilla Única).';
COMMENT ON COLUMN public.dependencias.descripcion IS 'Descripción de los servicios o funciones de la dependencia.';
COMMENT ON COLUMN public.dependencias.activo IS 'Estado de la dependencia: true para activa, false para inactiva/baja.';
COMMENT ON COLUMN public.dependencias.created_at IS 'Fecha y hora de creación del registro.';
COMMENT ON COLUMN public.dependencias.updated_at IS 'Fecha y hora de la última modificación.';

-- Permissions

ALTER TABLE public.dependencias OWNER TO postgres;
GRANT ALL ON TABLE public.dependencias TO postgres;