-- public.usuarios definition

-- Drop table

-- DROP TABLE public.usuarios;

CREATE TABLE public.usuarios (
	id_usuario serial4 NOT NULL, -- Identificador único del usuario.
	email varchar(150) NOT NULL, -- Correo electrónico utilizado como nombre de usuario para autenticación (único).
	password_hash varchar(255) NULL, -- Hash seguro de la contraseña (bcrypt/Argon2).
	rol varchar(20) DEFAULT 'ciudadano'::character varying NOT NULL, -- Rol del usuario en el sistema: ciudadano, funcionario, admin, personal.
	activo bool DEFAULT true NOT NULL, -- Estado de la cuenta: true para activa, false para bloqueada o suspendida.
	fecha_registro timestamp DEFAULT CURRENT_TIMESTAMP NOT NULL, -- Fecha y hora de creación de la cuenta de usuario.
	password_temporal bool DEFAULT false NOT NULL,
	password_temporal_expires_at timestamptz NULL,
	last_login_at timestamptz NULL,
	CONSTRAINT chk_rol CHECK (((rol)::text = ANY (ARRAY[('Superadmin'::character varying)::text, ('Administrador'::character varying)::text, ('Recepcionista'::character varying)::text, ('Funcionario'::character varying)::text, ('Ciudadano'::character varying)::text]))),
	CONSTRAINT usuarios_email_key UNIQUE (email),
	CONSTRAINT usuarios_pkey PRIMARY KEY (id_usuario)
);
CREATE INDEX idx_usuarios_activo ON public.usuarios USING btree (activo);
CREATE INDEX idx_usuarios_email ON public.usuarios USING btree (email);
CREATE INDEX idx_usuarios_rol ON public.usuarios USING btree (rol);
COMMENT ON TABLE public.usuarios IS 'Cuentas de usuario para autenticación en el sistema (abarca ciudadanos, funcionarios y personal).';

-- Column comments

COMMENT ON COLUMN public.usuarios.id_usuario IS 'Identificador único del usuario.';
COMMENT ON COLUMN public.usuarios.email IS 'Correo electrónico utilizado como nombre de usuario para autenticación (único).';
COMMENT ON COLUMN public.usuarios.password_hash IS 'Hash seguro de la contraseña (bcrypt/Argon2).';
COMMENT ON COLUMN public.usuarios.rol IS 'Rol del usuario en el sistema: ciudadano, funcionario, admin, personal.';
COMMENT ON COLUMN public.usuarios.activo IS 'Estado de la cuenta: true para activa, false para bloqueada o suspendida.';
COMMENT ON COLUMN public.usuarios.fecha_registro IS 'Fecha y hora de creación de la cuenta de usuario.';

-- Permissions

ALTER TABLE public.usuarios OWNER TO postgres;
GRANT ALL ON TABLE public.usuarios TO postgres;