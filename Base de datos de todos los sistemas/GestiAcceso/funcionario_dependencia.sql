-- public.funcionario_dependencia definition

-- Drop table

-- DROP TABLE public.funcionario_dependencia;

CREATE TABLE public.funcionario_dependencia (
	id serial4 NOT NULL, -- Identificador único de la relación.
	funcionario_id int4 NOT NULL, -- ID del funcionario (FK hacia funcionarios).
	dependencia_id int4 NOT NULL, -- ID de la dependencia asignada (FK hacia dependencias).
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora de creación de la asignación.
	CONSTRAINT funcionario_dependencia_pkey PRIMARY KEY (id),
	CONSTRAINT uq_funcionario_dependencia UNIQUE (funcionario_id, dependencia_id)
);
CREATE INDEX idx_funcionario_dependencia_dependencia_id ON public.funcionario_dependencia USING btree (dependencia_id);
CREATE INDEX idx_funcionario_dependencia_funcionario ON public.funcionario_dependencia USING btree (funcionario_id, dependencia_id);
CREATE INDEX idx_funcionario_dependencia_funcionario_id ON public.funcionario_dependencia USING btree (funcionario_id);
COMMENT ON TABLE public.funcionario_dependencia IS 'Relación muchos-a-muchos entre funcionarios y dependencias (asignación laboral).';

-- Column comments

COMMENT ON COLUMN public.funcionario_dependencia.id IS 'Identificador único de la relación.';
COMMENT ON COLUMN public.funcionario_dependencia.funcionario_id IS 'ID del funcionario (FK hacia funcionarios).';
COMMENT ON COLUMN public.funcionario_dependencia.dependencia_id IS 'ID de la dependencia asignada (FK hacia dependencias).';
COMMENT ON COLUMN public.funcionario_dependencia.created_at IS 'Fecha y hora de creación de la asignación.';

-- Permissions

ALTER TABLE public.funcionario_dependencia OWNER TO postgres;
GRANT ALL ON TABLE public.funcionario_dependencia TO postgres;


-- public.funcionario_dependencia foreign keys

ALTER TABLE public.funcionario_dependencia ADD CONSTRAINT funcionario_dependencia_dependencia_id_fkey FOREIGN KEY (dependencia_id) REFERENCES public.dependencias(id_dependencia) ON DELETE CASCADE;
ALTER TABLE public.funcionario_dependencia ADD CONSTRAINT funcionario_dependencia_funcionario_id_fkey FOREIGN KEY (funcionario_id) REFERENCES public.funcionarios(id_funcionario) ON DELETE CASCADE;