-- public.dias_festivos definition

-- Drop table

-- DROP TABLE public.dias_festivos;

CREATE TABLE public.dias_festivos (
	id serial4 NOT NULL, -- Identificador único del día festivo.
	fecha date NOT NULL, -- Fecha del día festivo (YYYY-MM-DD).
	descripcion varchar(100) NOT NULL, -- Nombre o motivo del festivo (ej: 1 de Mayo, Día de la Independencia).
	recurrente bool DEFAULT false NULL, -- Indica si el festivo se repite anualmente (true) o es excepcional (false).
	activo bool DEFAULT true NULL, -- Estado del registro festivo.
	created_at timestamp DEFAULT now() NULL, -- Fecha y hora de creación del registro.
	CONSTRAINT dias_festivos_fecha_key UNIQUE (fecha),
	CONSTRAINT dias_festivos_pkey PRIMARY KEY (id)
);
COMMENT ON TABLE public.dias_festivos IS 'Calendario de días festivos o no laborables donde no se agendan citas.';

-- Column comments

COMMENT ON COLUMN public.dias_festivos.id IS 'Identificador único del día festivo.';
COMMENT ON COLUMN public.dias_festivos.fecha IS 'Fecha del día festivo (YYYY-MM-DD).';
COMMENT ON COLUMN public.dias_festivos.descripcion IS 'Nombre o motivo del festivo (ej: 1 de Mayo, Día de la Independencia).';
COMMENT ON COLUMN public.dias_festivos.recurrente IS 'Indica si el festivo se repite anualmente (true) o es excepcional (false).';
COMMENT ON COLUMN public.dias_festivos.activo IS 'Estado del registro festivo.';
COMMENT ON COLUMN public.dias_festivos.created_at IS 'Fecha y hora de creación del registro.';

-- Permissions

ALTER TABLE public.dias_festivos OWNER TO postgres;
GRANT ALL ON TABLE public.dias_festivos TO postgres;