-- public.login_attempts definition

-- Drop table

-- DROP TABLE public.login_attempts;

CREATE TABLE public.login_attempts (
	id serial4 NOT NULL,
	ip varchar(45) NOT NULL,
	email varchar(255) NULL,
	created_at timestamptz DEFAULT now() NOT NULL,
	CONSTRAINT login_attempts_pkey PRIMARY KEY (id)
);
CREATE INDEX idx_login_attempts_ip ON public.login_attempts USING btree (ip, created_at);

-- Permissions

ALTER TABLE public.login_attempts OWNER TO postgres;
GRANT ALL ON TABLE public.login_attempts TO postgres;