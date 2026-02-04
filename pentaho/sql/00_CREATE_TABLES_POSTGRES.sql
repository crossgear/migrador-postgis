-- Table: public.ly_refe

-- DROP TABLE public.ly_refe;

CREATE TABLE public.ly_refe
(
  objectid numeric(38,0) PRIMARY KEY,
  dpto character varying(1),
  dist smallint,
  padron integer,
  zona smallint,
  mz smallint,
  lote smallint,
  ccatastral character varying(12),
  t_mesa smallint,
  "EXP" integer,
  gest smallint,
  mz_agr character varying(12),
  lote_agr character varying(20),
  sup_sig_m2 numeric(41,11),
  obs character varying(254),
  nuevo smallint,
  id_parcela numeric(38,0),
  shape geometry,
  refe_usring character varying(15),
  refe_fching timestamp without time zone,
  refe_usract character varying(15),
  refe_fchact timestamp without time zone
)
WITH (
  OIDS=FALSE
);
ALTER TABLE public.ly_refe
  OWNER TO postgres;

-- Index: public.idx_ly_refe_lookup

-- DROP INDEX public.idx_ly_refe_lookup;

CREATE INDEX idx_ly_refe_lookup
  ON public.ly_refe
  USING btree
  (objectid );

-- Table: public.ly_parc

-- DROP TABLE public.ly_parc;

CREATE TABLE public.ly_parc
(
  objectid numeric(38,0) PRIMARY KEY,
  dpto character varying(1),
  dist smallint,
  padron integer,
  zona smallint,
  mz smallint,
  lote smallint,
  ccatastral character varying(12),
  t_mesa smallint,
  "EXP" integer,
  gest smallint,
  mz_agr character varying(12),
  lote_agr character varying(20),
  sup_sig_m2 numeric(41,11),
  obs character varying(254),
  nuevo smallint,
  shape geometry,
  id_parcela numeric(38,0),
  tipo smallint,
  tipo_pavim character varying(1),
  nombre_obj character varying(100),
  sup_legal numeric(23,2),
  zona_urban smallint,
  cc_matriz character varying(12),
  orig_parc character varying(10),
  reg_prof character varying(30),
  finca character varying(10),
  colonia character varying(30),
  matricula character varying(10),
  parc_usring character varying(15),
  parc_fching timestamp without time zone,
  parc_usract character varying(15),
  parc_fchact timestamp without time zone
)
WITH (
  OIDS=FALSE
);
ALTER TABLE public.ly_parc
  OWNER TO postgres;

-- Index: public.idx_ly_parc_lookup

-- DROP INDEX public.idx_ly_parc_lookup;

CREATE INDEX idx_ly_parc_lookup
  ON public.ly_parc
  USING btree
  (objectid );

-- Table: public.ly_temp

-- DROP TABLE public.ly_temp;

CREATE TABLE public.ly_temp
(
  objectid numeric(38,0) PRIMARY KEY,
  dpto character varying(1),
  dist smallint,
  padron integer,
  zona smallint,
  mz smallint,
  lote smallint,
  ccatastral character varying(12),
  t_mesa smallint,
  "EXP" integer,
  gest smallint,
  mz_agr character varying(12),
  lote_agr character varying(20),
  sup_sig_m2 numeric(41,11),
  obs character varying(254),
  nuevo smallint,
  shape geometry,
  id_parcela numeric(38,0),
  tipo smallint,
  tipo_pavim character varying(1),
  nombre_obj character varying(100),
  sup_legal numeric(23,2),
  zona_urban smallint,
  cc_matriz character varying(12),
  orig_parc character varying(10),
  reg_prof character varying(30),
  finca character varying(10),
  colonia character varying(30),
  matricula character varying(10),
  id numeric(19,0),
  temp_usring character varying(15),
  temp_fching timestamp without time zone,
  temp_usract character varying(15),
  temp_fchact timestamp without time zone
)
WITH (
  OIDS=FALSE
);
ALTER TABLE public.ly_temp
  OWNER TO postgres;

-- Index: public.idx_ly_temp_lookup

-- DROP INDEX public.idx_ly_temp_lookup;

CREATE INDEX idx_ly_temp_lookup
  ON public.ly_temp
  USING btree
  (objectid );

-- Table: public.etl_ejecucion

-- DROP TABLE public.etl_ejecucion;

CREATE TABLE public.etl_ejecucion
(
  id serial  PRIMARY KEY,
  fecha timestamp without time zone NOT NULL DEFAULT now(),
  tabla character varying(10) NOT NULL,
  estado boolean,
  observacion character varying(500),
  tipo_ejecucion character varying(1)
)
WITH (
  OIDS=FALSE
);
ALTER TABLE public.etl_ejecucion
  OWNER TO postgres;
