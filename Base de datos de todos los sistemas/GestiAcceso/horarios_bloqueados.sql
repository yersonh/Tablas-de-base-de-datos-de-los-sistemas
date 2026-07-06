-- public.horarios_bloqueados definition

-- Drop table

-- DROP TABLE public.horarios_bloqueados;

CREATE TABLE public.horarios_bloqueados (
	id_bloqueo serial4 NOT NULL, -- Identificador único del bloqueo.
	funcionario_id int4 NOT NULL, -- ID del funcionario que tiene el bloqueo en su agenda (FK hacia funcionarios).
	fecha date NOT NULL, -- Fecha del bloqueo (YYYY-MM-DD).
	hora_inicio time NOT NULL, -- Hora de inicio del bloqueo.
	hora_fin time NOT NULL, -- Hora de finalización del bloqueo.
	motivo text NOT NULL, -- Razón del bloqueo: vacaciones, capacitación, reunión, permiso.
	created_at timestamp DEFAULT now() NULL, -- Fecha y hora de creación del bloqueo.
	updated_at timestamp DEFAULT now() NULL, -- Fecha y hora de la última modificación.
	CONSTRAINT horarios_bloqueados_pkey PRIMARY KEY (id_bloqueo)
);
CREATE INDEX idx_horarios_bloqueados_funcionario ON public.horarios_bloqueados USING btree (funcionario_id);
COMMENT ON TABLE public.horarios_bloqueados IS 'Bloques de tiempo no disponibles para agendar citas (vacaciones, capacitaciones, reuniones).';

-- Column comments

COMMENT ON COLUMN public.horarios_bloqueados.id_bloqueo IS 'Identificador único del bloqueo.';
COMMENT ON COLUMN public.horarios_bloqueados.funcionario_id IS 'ID del funcionario que tiene el bloqueo en su agenda (FK hacia funcionarios).';
COMMENT ON COLUMN public.horarios_bloqueados.fecha IS 'Fecha del bloqueo (YYYY-MM-DD).';
COMMENT ON COLUMN public.horarios_bloqueados.hora_inicio IS 'Hora de inicio del bloqueo.';
COMMENT ON COLUMN public.horarios_bloqueados.hora_fin IS 'Hora de finalización del bloqueo.';
COMMENT ON COLUMN public.horarios_bloqueados.motivo IS 'Razón del bloqueo: vacaciones, capacitación, reunión, permiso.';
COMMENT ON COLUMN public.horarios_bloqueados.created_at IS 'Fecha y hora de creación del bloqueo.';
COMMENT ON COLUMN public.horarios_bloqueados.updated_at IS 'Fecha y hora de la última modificación.';

-- Permissions

ALTER TABLE public.horarios_bloqueados OWNER TO postgres;
GRANT ALL ON TABLE public.horarios_bloqueados TO postgres;


-- public.horarios_bloqueados foreign keys

ALTER TABLE public.horarios_bloqueados ADD CONSTRAINT horarios_bloqueados_funcionario_id_fkey FOREIGN KEY (funcionario_id) REFERENCES public.funcionarios(id_funcionario);