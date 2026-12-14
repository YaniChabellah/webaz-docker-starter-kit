--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5 (Debian 17.5-1.pgdg110+1)
-- Dumped by pg_dump version 17.5 (Debian 17.5-1.pgdg110+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: tiger; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA tiger;


ALTER SCHEMA tiger OWNER TO postgres;

--
-- Name: tiger_data; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA tiger_data;


ALTER SCHEMA tiger_data OWNER TO postgres;

--
-- Name: topology; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA topology;


ALTER SCHEMA topology OWNER TO postgres;

--
-- Name: SCHEMA topology; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA topology IS 'PostGIS Topology schema';


--
-- Name: fuzzystrmatch; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS fuzzystrmatch WITH SCHEMA public;


--
-- Name: EXTENSION fuzzystrmatch; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION fuzzystrmatch IS 'determine similarities and distance between strings';


--
-- Name: postgis; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;


--
-- Name: EXTENSION postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis IS 'PostGIS geometry and geography spatial types and functions';


--
-- Name: postgis_tiger_geocoder; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis_tiger_geocoder WITH SCHEMA tiger;


--
-- Name: EXTENSION postgis_tiger_geocoder; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis_tiger_geocoder IS 'PostGIS tiger geocoder and reverse geocoder';


--
-- Name: postgis_topology; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis_topology WITH SCHEMA topology;


--
-- Name: EXTENSION postgis_topology; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis_topology IS 'PostGIS topology spatial types and functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: objets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.objets (
    id integer NOT NULL,
    suivant integer[],
    type text NOT NULL,
    nom text NOT NULL,
    indice text,
    icon text,
    coordonnees public.geometry(Point,4326) NOT NULL,
    min_zoom smallint DEFAULT 0 NOT NULL,
    code text,
    id_bloque integer,
    fin boolean DEFAULT false NOT NULL,
    CONSTRAINT objets_type_check CHECK ((type = ANY (ARRAY['simple'::text, 'bloque'::text, 'bloqueParCode'::text, 'code'::text])))
);


ALTER TABLE public.objets OWNER TO postgres;

--
-- Name: parties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.parties (
    id bigint NOT NULL,
    pseudo character varying NOT NULL,
    score bigint NOT NULL
);


ALTER TABLE public.parties OWNER TO postgres;

--
-- Name: parties_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.parties ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.parties_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: points; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.points (
    id integer NOT NULL,
    name text,
    geom public.geometry(Point,4326)
);


ALTER TABLE public.points OWNER TO postgres;

--
-- Name: points_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.points_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.points_id_seq OWNER TO postgres;

--
-- Name: points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.points_id_seq OWNED BY public.points.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    pseudo character varying NOT NULL,
    mdp character varying NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: points id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.points ALTER COLUMN id SET DEFAULT nextval('public.points_id_seq'::regclass);


--
-- Data for Name: objets; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.objets VALUES (4, NULL, 'bloqueParCode', 'Nom', 'Nous sommes insatiables! On se dirige pour aller pilier la fameuse réserve de jus locale!', 'assets/image/coffre.jpg', '0101000020E6100000E5AA7E90A1B2044072C787CFB06B4840', 16, '1982', 5, true);
INSERT INTO public.objets VALUES (1, '{2}', 'simple', 'Nom', 'Ce jus est l un des plus prétigieux de la Bourgogne-Franche-Comté', 'assets/image/Romanee-conti.png', '0101000020E6100000C6D2EE3517D2134056B15350B3944740', 11, NULL, NULL, false);
INSERT INTO public.objets VALUES (2, '{4}', 'bloque', 'Nom', 'Ce jus sucré est connu pour ses terrasses ensoleillés du Sud de la France', 'assets/image/banyuls.jpg', '0101000020E61000007FA3B2E4170B0940F99713627D3D4540', 11, NULL, 3, false);
INSERT INTO public.objets VALUES (3, NULL, 'simple', 'Nom', 'Il nous faut bien un outil magique pour ouvrir ces bouteilles, pourquoi pas les sabrer avec excalibur? ', 'assets/image/excalibur.jpg', '0101000020E610000063EC8497E0340640931CB0ABC96F4840', 13, NULL, 3, false);
INSERT INTO public.objets VALUES (5, NULL, 'code', 'Nom', 'On va avoir besoin de l aide du légendaire nain Marcel pour pouvoir ouvrir la réserve de jus', 'assets/image/Chouffe.png', '0101000020E61000007CC6EC0A90FB1640C8D5B4814E134940', 11, '1982', 5, false);


--
-- Data for Name: parties; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.parties OVERRIDING SYSTEM VALUE VALUES (1, 'Yani', -1);
INSERT INTO public.parties OVERRIDING SYSTEM VALUE VALUES (2, 'Yani', -10);
INSERT INTO public.parties OVERRIDING SYSTEM VALUE VALUES (3, 'Nohann', 0);
INSERT INTO public.parties OVERRIDING SYSTEM VALUE VALUES (4, 'Nohann', -5);


--
-- Data for Name: points; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.points VALUES (1, 'Paris', '0101000020E6100000A835CD3B4ED1024076E09C11A56D4840');
INSERT INTO public.points VALUES (2, 'Lyon', '0101000020E61000009D11A5BDC15713406F1283C0CAE14640');
INSERT INTO public.points VALUES (3, 'Marseille', '0101000020E6100000423EE8D9AC7A1540CBA145B6F3A54540');


--
-- Data for Name: spatial_ref_sys; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users VALUES ('Yani', 'mdp54');
INSERT INTO public.users VALUES ('Nohann', 'Valpom');
INSERT INTO public.users VALUES ('Yann', 'mdp54');
INSERT INTO public.users VALUES ('jsp', 'jsp2');


--
-- Data for Name: geocode_settings; Type: TABLE DATA; Schema: tiger; Owner: postgres
--



--
-- Data for Name: pagc_gaz; Type: TABLE DATA; Schema: tiger; Owner: postgres
--



--
-- Data for Name: pagc_lex; Type: TABLE DATA; Schema: tiger; Owner: postgres
--



--
-- Data for Name: pagc_rules; Type: TABLE DATA; Schema: tiger; Owner: postgres
--



--
-- Data for Name: topology; Type: TABLE DATA; Schema: topology; Owner: postgres
--



--
-- Data for Name: layer; Type: TABLE DATA; Schema: topology; Owner: postgres
--



--
-- Name: parties_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.parties_id_seq', 4, true);


--
-- Name: points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.points_id_seq', 3, true);


--
-- Name: topology_id_seq; Type: SEQUENCE SET; Schema: topology; Owner: postgres
--

SELECT pg_catalog.setval('topology.topology_id_seq', 1, false);


--
-- Name: objets objets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.objets
    ADD CONSTRAINT objets_pkey PRIMARY KEY (id);


--
-- Name: parties parties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parties
    ADD CONSTRAINT parties_pkey PRIMARY KEY (id);


--
-- Name: points points_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.points
    ADD CONSTRAINT points_pkey PRIMARY KEY (id);


--
-- Name: objets_coordonnees_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX objets_coordonnees_idx ON public.objets USING gist (coordonnees);


--
-- Name: objets objets_id_bloque_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.objets
    ADD CONSTRAINT objets_id_bloque_fkey FOREIGN KEY (id_bloque) REFERENCES public.objets(id) DEFERRABLE INITIALLY DEFERRED;


--
-- PostgreSQL database dump complete
--

