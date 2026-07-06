-- public.citas definition

-- Drop table

-- DROP TABLE public.citas;

CREATE TABLE public.citas (
	id_cita serial4 NOT NULL, -- Identificador único de la cita.
	funcionario_id int4 NOT NULL, -- ID del funcionario que atenderá la cita (FK hacia funcionarios).
	dependencia_id int4 NOT NULL, -- ID de la dependencia donde se realiza la cita (FK hacia dependencias).
	fecha date NOT NULL, -- Fecha programada para la cita (formato YYYY-MM-DD).
	hora_inicio time NOT NULL, -- Hora de inicio programada de la cita (formato HH24:MI:SS).
	hora_fin time NOT NULL, -- Hora de finalización programada de la cita.
	motivo text NOT NULL, -- Motivo o asunto de la cita (ej: solicitud de documentos, asesoría, trámite).
	estado varchar(50) DEFAULT 'pendiente'::character varying NOT NULL, -- Estado actual de la cita: pendiente, confirmada, completada, cancelada, reprogramada.
	gestionado_por int4 NULL, -- ID del usuario/funcionario que realizó la última gestión sobre la cita.
	nota_gestion text NULL, -- Notas internas del funcionario sobre la gestión o atención de la cita.
	cancelado_por_ciudadano bool DEFAULT false NOT NULL, -- Flag booleano que indica si la cancelación fue iniciada por el ciudadano (true) o por sistema/funcionario (false).
	motivo_cancelacion text NULL, -- Razón proporcionada para la cancelación de la cita.
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora de creación del registro de cita.
	updated_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora de la última modificación del registro.
	hora_ingreso timestamp NULL, -- Hora real de ingreso del ciudadano a la cita (timestamp).
	hora_salida timestamp NULL, -- Hora real de finalización de la cita (timestamp).
	ciudadano_id int4 NOT NULL, -- ID del ciudadano que solicita o tiene asignada la cita (FK hacia ciudadanos).
	token_expira timestamp NULL, -- Fecha y hora de expiración del token de respuesta.
	token_respuesta varchar(64) NULL, -- Token generado para validación de asistencia o encuesta post-cita.
	motivo_reprogramacion text NULL, -- Razón proporcionada para la reprogramación de la cita.
	hora_propuesta time NULL, -- Hora alternativa propuesta por el ciudadano para reprogramación.
	fecha_propuesta date NULL, -- Fecha alternativa propuesta por el ciudadano para reprogramación.
	CONSTRAINT chk_estado CHECK (((estado)::text = ANY ((ARRAY['pendiente'::character varying, 'confirmada'::character varying, 'cancelada'::character varying, 'completada'::character varying, 'no_asistio'::character varying, 'en_curso'::character varying, 'finalizada'::character varying, 'propuesta_reprogramacion'::character varying, 'contrapropuesta_ciudadano'::character varying])::text[]))),
	CONSTRAINT citas_pkey PRIMARY KEY (id_cita)
);
CREATE INDEX idx_citas_ciudadano ON public.citas USING btree (ciudadano_id);
CREATE INDEX idx_citas_estado ON public.citas USING btree (estado);
CREATE INDEX idx_citas_fecha_estado ON public.citas USING btree (fecha, estado);
CREATE INDEX idx_citas_funcionario_fecha ON public.citas USING btree (funcionario_id, fecha);
CREATE UNIQUE INDEX idx_citas_sin_solapamiento ON public.citas USING btree (funcionario_id, fecha, hora_inicio) WHERE ((estado)::text <> 'cancelada'::text);
COMMENT ON TABLE public.citas IS 'Gestión de citas programadas entre ciudadanos y funcionarios para trámites o atenciones.';

-- Column comments

COMMENT ON COLUMN public.citas.id_cita IS 'Identificador único de la cita.';
COMMENT ON COLUMN public.citas.funcionario_id IS 'ID del funcionario que atenderá la cita (FK hacia funcionarios).';
COMMENT ON COLUMN public.citas.dependencia_id IS 'ID de la dependencia donde se realiza la cita (FK hacia dependencias).';
COMMENT ON COLUMN public.citas.fecha IS 'Fecha programada para la cita (formato YYYY-MM-DD).';
COMMENT ON COLUMN public.citas.hora_inicio IS 'Hora de inicio programada de la cita (formato HH24:MI:SS).';
COMMENT ON COLUMN public.citas.hora_fin IS 'Hora de finalización programada de la cita.';
COMMENT ON COLUMN public.citas.motivo IS 'Motivo o asunto de la cita (ej: solicitud de documentos, asesoría, trámite).';
COMMENT ON COLUMN public.citas.estado IS 'Estado actual de la cita: pendiente, confirmada, completada, cancelada, reprogramada.';
COMMENT ON COLUMN public.citas.gestionado_por IS 'ID del usuario/funcionario que realizó la última gestión sobre la cita.';
COMMENT ON COLUMN public.citas.nota_gestion IS 'Notas internas del funcionario sobre la gestión o atención de la cita.';
COMMENT ON COLUMN public.citas.cancelado_por_ciudadano IS 'Flag booleano que indica si la cancelación fue iniciada por el ciudadano (true) o por sistema/funcionario (false).';
COMMENT ON COLUMN public.citas.motivo_cancelacion IS 'Razón proporcionada para la cancelación de la cita.';
COMMENT ON COLUMN public.citas.created_at IS 'Fecha y hora de creación del registro de cita.';
COMMENT ON COLUMN public.citas.updated_at IS 'Fecha y hora de la última modificación del registro.';
COMMENT ON COLUMN public.citas.hora_ingreso IS 'Hora real de ingreso del ciudadano a la cita (timestamp).';
COMMENT ON COLUMN public.citas.hora_salida IS 'Hora real de finalización de la cita (timestamp).';
COMMENT ON COLUMN public.citas.ciudadano_id IS 'ID del ciudadano que solicita o tiene asignada la cita (FK hacia ciudadanos).';
COMMENT ON COLUMN public.citas.token_expira IS 'Fecha y hora de expiración del token de respuesta.';
COMMENT ON COLUMN public.citas.token_respuesta IS 'Token generado para validación de asistencia o encuesta post-cita.';
COMMENT ON COLUMN public.citas.motivo_reprogramacion IS 'Razón proporcionada para la reprogramación de la cita.';
COMMENT ON COLUMN public.citas.hora_propuesta IS 'Hora alternativa propuesta por el ciudadano para reprogramación.';
COMMENT ON COLUMN public.citas.fecha_propuesta IS 'Fecha alternativa propuesta por el ciudadano para reprogramación.';

-- Table Triggers

create trigger trg_calcular_hora_fin before
insert
    or
update
    on
    public.citas for each row execute function calcular_hora_fin();
create trigger trg_updated_at_citas before
update
    on
    public.citas for each row execute function actualizar_updated_at();

-- Permissions

ALTER TABLE public.citas OWNER TO postgres;
GRANT ALL ON TABLE public.citas TO postgres;


-- public.citas foreign keys

ALTER TABLE public.citas ADD CONSTRAINT citas_ciudadano_id_fkey FOREIGN KEY (ciudadano_id) REFERENCES public.ciudadanos(id_ciudadano) ON DELETE RESTRICT;
ALTER TABLE public.citas ADD CONSTRAINT citas_dependencia_id_fkey FOREIGN KEY (dependencia_id) REFERENCES public.dependencias(id_dependencia) ON DELETE RESTRICT;
ALTER TABLE public.citas ADD CONSTRAINT citas_funcionario_id_fkey FOREIGN KEY (funcionario_id) REFERENCES public.funcionarios(id_funcionario) ON DELETE RESTRICT;
ALTER TABLE public.citas ADD CONSTRAINT citas_gestionado_por_fkey FOREIGN KEY (gestionado_por) REFERENCES public.usuarios(id_usuario) ON DELETE SET NULL;