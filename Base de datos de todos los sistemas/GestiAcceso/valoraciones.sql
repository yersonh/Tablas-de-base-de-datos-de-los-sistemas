-- public.valoraciones definition

-- Drop table

-- DROP TABLE public.valoraciones;

CREATE TABLE public.valoraciones (
	id_valoracion serial4 NOT NULL, -- Identificador único de la valoración.
	visita_id int4 NULL, -- ID de la cita o visita asociada (FK hacia citas o visitas_espontaneas).
	tipo_visita varchar(10) NULL, -- Tipo de visita valorada: programada, espontánea.
	"token" varchar(64) NOT NULL, -- Token único generado para acceder al formulario de valoración (evita respuestas duplicadas).
	estrellas int2 NULL, -- Calificación numérica de 1 a 5 estrellas (1 = muy insatisfecho, 5 = muy satisfecho).
	solucionado bool NULL, -- Flag que indica si el trámite o problema fue solucionado satisfactoriamente.
	comentario text NULL, -- Comentario libre del ciudadano sobre la atención recibida.
	respondido bool DEFAULT false NOT NULL, -- Flag que indica si el funcionario o administrador respondió a la valoración.
	expires_at timestamp NOT NULL, -- Fecha y hora de expiración del token de valoración.
	created_at timestamp DEFAULT now() NOT NULL, -- Fecha y hora de registro de la valoración.
	CONSTRAINT valoraciones_estrellas_check CHECK (((estrellas >= 1) AND (estrellas <= 5))),
	CONSTRAINT valoraciones_pkey PRIMARY KEY (id_valoracion),
	CONSTRAINT valoraciones_token_key UNIQUE (token)
);
COMMENT ON TABLE public.valoraciones IS 'Encuestas de satisfacción y valoración de la atención recibida post-cita.';

-- Column comments

COMMENT ON COLUMN public.valoraciones.id_valoracion IS 'Identificador único de la valoración.';
COMMENT ON COLUMN public.valoraciones.visita_id IS 'ID de la cita o visita asociada (FK hacia citas o visitas_espontaneas).';
COMMENT ON COLUMN public.valoraciones.tipo_visita IS 'Tipo de visita valorada: programada, espontánea.';
COMMENT ON COLUMN public.valoraciones."token" IS 'Token único generado para acceder al formulario de valoración (evita respuestas duplicadas).';
COMMENT ON COLUMN public.valoraciones.estrellas IS 'Calificación numérica de 1 a 5 estrellas (1 = muy insatisfecho, 5 = muy satisfecho).';
COMMENT ON COLUMN public.valoraciones.solucionado IS 'Flag que indica si el trámite o problema fue solucionado satisfactoriamente.';
COMMENT ON COLUMN public.valoraciones.comentario IS 'Comentario libre del ciudadano sobre la atención recibida.';
COMMENT ON COLUMN public.valoraciones.respondido IS 'Flag que indica si el funcionario o administrador respondió a la valoración.';
COMMENT ON COLUMN public.valoraciones.expires_at IS 'Fecha y hora de expiración del token de valoración.';
COMMENT ON COLUMN public.valoraciones.created_at IS 'Fecha y hora de registro de la valoración.';

-- Permissions

ALTER TABLE public.valoraciones OWNER TO postgres;
GRANT ALL ON TABLE public.valoraciones TO postgres;