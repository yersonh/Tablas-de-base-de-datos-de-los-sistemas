-- public.password_resets definition

-- Drop table

-- DROP TABLE public.password_resets;

CREATE TABLE public.password_resets (
	id serial4 NOT NULL, -- Identificador único del token
	usuario_id int4 NOT NULL, -- ID del usuario que solicita el restablecimiento
	"token" varchar(255) NOT NULL, -- Token único para restablecer contraseña
	expires_at timestamp NOT NULL, -- Fecha y hora de expiración del token
	used bool DEFAULT false NULL, -- Indica si el token ya fue utilizado
	created_at timestamp DEFAULT CURRENT_TIMESTAMP NULL, -- Fecha y hora de creación del token
	updated_at timestamp DEFAULT CURRENT_TIMESTAMP NULL, -- Fecha y hora de última modificación.
	CONSTRAINT password_resets_pkey PRIMARY KEY (id),
	CONSTRAINT password_resets_token_key UNIQUE (token)
);
CREATE INDEX idx_password_resets_expires_at ON public.password_resets USING btree (expires_at);
CREATE INDEX idx_password_resets_token ON public.password_resets USING btree (token);
CREATE INDEX idx_password_resets_used ON public.password_resets USING btree (used);
CREATE INDEX idx_password_resets_usuario_id ON public.password_resets USING btree (usuario_id);
COMMENT ON TABLE public.password_resets IS 'Tokens para restablecimiento de contraseña';

-- Column comments

COMMENT ON COLUMN public.password_resets.id IS 'Identificador único del token';
COMMENT ON COLUMN public.password_resets.usuario_id IS 'ID del usuario que solicita el restablecimiento';
COMMENT ON COLUMN public.password_resets."token" IS 'Token único para restablecer contraseña';
COMMENT ON COLUMN public.password_resets.expires_at IS 'Fecha y hora de expiración del token';
COMMENT ON COLUMN public.password_resets.used IS 'Indica si el token ya fue utilizado';
COMMENT ON COLUMN public.password_resets.created_at IS 'Fecha y hora de creación del token';
COMMENT ON COLUMN public.password_resets.updated_at IS 'Fecha y hora de última modificación.';

-- Permissions

ALTER TABLE public.password_resets OWNER TO postgres;
GRANT ALL ON TABLE public.password_resets TO postgres;


-- public.password_resets foreign keys

ALTER TABLE public.password_resets ADD CONSTRAINT fk_password_resets_usuario FOREIGN KEY (usuario_id) REFERENCES public.usuarios(id_usuario) ON DELETE CASCADE;