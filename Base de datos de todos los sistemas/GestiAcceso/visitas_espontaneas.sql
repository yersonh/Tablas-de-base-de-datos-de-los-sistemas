-- public.visitas_espontaneas definition

-- Drop table

-- DROP TABLE public.visitas_espontaneas;

CREATE TABLE public.visitas_espontaneas (
	id_visita serial4 NOT NULL, -- Identificador único de la visita espontánea.
	funcionario_id int4 NULL, -- ID del funcionario que atendió (FK hacia funcionarios).
	dependencia_id int4 NOT NULL, -- ID de la dependencia donde se realizó la atención.
	motivo text NOT NULL, -- Motivo o trámite de la visita espontánea.
	hora_ingreso timestamp DEFAULT now() NOT NULL, -- Hora real de ingreso del ciudadano para atención.
	hora_salida timestamp NULL, -- Hora real de finalización de la atención.
	estado varchar(20) DEFAULT 'en_curso'::character varying NOT NULL, -- Estado de la visita: en_espera, en_atención, finalizada, cancelada.
	atendido_por int4 NULL, -- ID del usuario/funcionario que gestionó la atención.
	notas text NULL, -- Notas internas sobre la gestión o trámite realizado.
	created_at timestamp DEFAULT now() NULL, -- Fecha y hora de registro de la visita.
	updated_at timestamp DEFAULT now() NULL, -- Fecha y hora de última modificación.
	ciudadano_id int4 NOT NULL, -- ID del ciudadano atendido (FK hacia ciudadanos).
	CONSTRAINT visitas_espontaneas_estado_check CHECK (((estado)::text = ANY ((ARRAY['en_curso'::character varying, 'finalizada'::character varying])::text[]))),
	CONSTRAINT visitas_espontaneas_pkey PRIMARY KEY (id_visita)
);
CREATE INDEX idx_visitas_atendido_por ON public.visitas_espontaneas USING btree (atendido_por);
CREATE INDEX idx_visitas_ciudadano ON public.visitas_espontaneas USING btree (ciudadano_id);
CREATE INDEX idx_visitas_estado ON public.visitas_espontaneas USING btree (estado);
CREATE INDEX idx_visitas_fecha ON public.visitas_espontaneas USING btree (hora_ingreso);
COMMENT ON TABLE public.visitas_espontaneas IS 'Registro de visitas sin cita previa (atención en ventanilla o mostrador).';

-- Column comments

COMMENT ON COLUMN public.visitas_espontaneas.id_visita IS 'Identificador único de la visita espontánea.';
COMMENT ON COLUMN public.visitas_espontaneas.funcionario_id IS 'ID del funcionario que atendió (FK hacia funcionarios).';
COMMENT ON COLUMN public.visitas_espontaneas.dependencia_id IS 'ID de la dependencia donde se realizó la atención.';
COMMENT ON COLUMN public.visitas_espontaneas.motivo IS 'Motivo o trámite de la visita espontánea.';
COMMENT ON COLUMN public.visitas_espontaneas.hora_ingreso IS 'Hora real de ingreso del ciudadano para atención.';
COMMENT ON COLUMN public.visitas_espontaneas.hora_salida IS 'Hora real de finalización de la atención.';
COMMENT ON COLUMN public.visitas_espontaneas.estado IS 'Estado de la visita: en_espera, en_atención, finalizada, cancelada.';
COMMENT ON COLUMN public.visitas_espontaneas.atendido_por IS 'ID del usuario/funcionario que gestionó la atención.';
COMMENT ON COLUMN public.visitas_espontaneas.notas IS 'Notas internas sobre la gestión o trámite realizado.';
COMMENT ON COLUMN public.visitas_espontaneas.created_at IS 'Fecha y hora de registro de la visita.';
COMMENT ON COLUMN public.visitas_espontaneas.updated_at IS 'Fecha y hora de última modificación.';
COMMENT ON COLUMN public.visitas_espontaneas.ciudadano_id IS 'ID del ciudadano atendido (FK hacia ciudadanos).';

-- Permissions

ALTER TABLE public.visitas_espontaneas OWNER TO postgres;
GRANT ALL ON TABLE public.visitas_espontaneas TO postgres;


-- public.visitas_espontaneas foreign keys

ALTER TABLE public.visitas_espontaneas ADD CONSTRAINT visitas_espontaneas_atendido_por_fkey FOREIGN KEY (atendido_por) REFERENCES public.usuarios(id_usuario);
ALTER TABLE public.visitas_espontaneas ADD CONSTRAINT visitas_espontaneas_ciudadano_id_fkey FOREIGN KEY (ciudadano_id) REFERENCES public.ciudadanos(id_ciudadano) ON DELETE RESTRICT;
ALTER TABLE public.visitas_espontaneas ADD CONSTRAINT visitas_espontaneas_dependencia_id_fkey FOREIGN KEY (dependencia_id) REFERENCES public.dependencias(id_dependencia);
ALTER TABLE public.visitas_espontaneas ADD CONSTRAINT visitas_espontaneas_funcionario_id_fkey FOREIGN KEY (funcionario_id) REFERENCES public.funcionarios(id_funcionario) ON DELETE SET NULL;