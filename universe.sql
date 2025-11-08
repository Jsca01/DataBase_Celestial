--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: cluster; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.cluster (
    cluster_id integer NOT NULL,
    name character varying NOT NULL,
    description text
);


ALTER TABLE public.cluster OWNER TO freecodecamp;

--
-- Name: cluster_cluster_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.cluster_cluster_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.cluster_cluster_id_seq OWNER TO freecodecamp;

--
-- Name: cluster_cluster_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.cluster_cluster_id_seq OWNED BY public.cluster.cluster_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    size numeric,
    age integer,
    has_blackhole boolean NOT NULL,
    description text,
    cluster_id integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying NOT NULL,
    diameter numeric,
    orbit_period integer,
    tidal_force boolean NOT NULL,
    planet_id integer NOT NULL,
    description text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    diameter numeric,
    orbit_period integer,
    oxygen boolean NOT NULL,
    star_id integer NOT NULL,
    description text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying NOT NULL,
    brightness numeric,
    temperature integer,
    is_the_sol boolean NOT NULL,
    galaxy_id integer NOT NULL,
    description text
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: start_start_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.start_start_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.start_start_id_seq OWNER TO freecodecamp;

--
-- Name: start_start_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.start_start_id_seq OWNED BY public.star.star_id;


--
-- Name: cluster cluster_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cluster ALTER COLUMN cluster_id SET DEFAULT nextval('public.cluster_cluster_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.start_start_id_seq'::regclass);


--
-- Data for Name: cluster; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.cluster VALUES (2, 'Virgo', NULL);
INSERT INTO public.cluster VALUES (3, 'Coma', NULL);
INSERT INTO public.cluster VALUES (1, 'Grupo Local', NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (5, 'Via Lactea', 400000, 13600, true, 'Donde nos encontramos', 1);
INSERT INTO public.galaxy VALUES (6, 'ANDROMEDA', NULL, 10000, true, 'La más cercana a la via lactea', 1);
INSERT INTO public.galaxy VALUES (7, 'M33', NULL, 3000, true, 'Tercera más grande del grupo local', 1);
INSERT INTO public.galaxy VALUES (8, 'Enana de sagittaurius', NULL, 20000, false, 'Una galaxia pequela que se encuentra siendo absorvida', 1);
INSERT INTO public.galaxy VALUES (9, 'Enana de Carina', NULL, 40000, false, 'Conocida por su baja metalicidad', 1);
INSERT INTO public.galaxy VALUES (10, 'Enana de Forax', NULL, 13000, false, 'Poblacion de estrellas viejas', 1);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', NULL, NULL, true, 3, NULL);
INSERT INTO public.moon VALUES (2, 'titan', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (3, 'Rea', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (4, 'Japeto', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (5, 'Dione', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (6, 'Tethys', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (7, 'Encelado', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (8, 'Mimas', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (9, 'Hyperion', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (10, 'Lapetus', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (11, 'Phome', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (16, 'Talesto', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (17, 'Calipso', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (18, 'Janus', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (19, 'Epimeteo', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (20, 'Ariel', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (21, 'Triton', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (22, 'S/2004 S1', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (23, 'S/2004 S2', NULL, NULL, false, 6, NULL);
INSERT INTO public.moon VALUES (24, 'S/2006 S1', NULL, NULL, false, 6, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 4880, 88, false, 1, 'Más cercano al sol');
INSERT INTO public.planet VALUES (2, 'Venus', 12104, 255, false, 1, 'Similar tamaño tierra, cubierto sulfurico');
INSERT INTO public.planet VALUES (3, 'Tierra', 12742, 365, true, 1, 'Nuestro hogar');
INSERT INTO public.planet VALUES (4, 'Marte', 6779, 687, false, 1, 'El planeta rojo');
INSERT INTO public.planet VALUES (5, 'Jupiter', 139822, 4333, false, 1, 'El más grande del sistema solar');
INSERT INTO public.planet VALUES (6, 'Saturno', 116464, 10759, false, 1, 'Gigante gaseoso con anillos');
INSERT INTO public.planet VALUES (7, 'Urano', 50724, 30687, false, 1, 'Gigate gaseoso frio');
INSERT INTO public.planet VALUES (8, 'Neptuno', 49244, 60190, false, 1, 'Planeta más alejado del sistrma solar');
INSERT INTO public.planet VALUES (9, 'Proxima b', 7500, 365, true, 7, 'Posible oxigeno, zona habitable y se especula tener agua liquida');
INSERT INTO public.planet VALUES (10, 'Proxima c', NULL, 5000, false, 7, 'Posible exoplaneta');
INSERT INTO public.planet VALUES (11, 'Proxima d', NULL, NULL, false, 7, 'Descubierto recientemiente sin datos');
INSERT INTO public.planet VALUES (12, 'Kepler-442b', 12328, 112, false, 8, 'Exoplaneta en zona habitable');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'SOL', -26, 5778, true, 5, 'Donde habita la tierra');
INSERT INTO public.star VALUES (2, 'Sirius', -1, 9940, false, 5, 'La estrella más brillante en el cielo nocturno, es un sistema binario compuesto por una estrella blanca y una enana blanca. Visible desde cualquier parte del mundo.');
INSERT INTO public.star VALUES (3, 'Betelgeuse', NULL, 3500, false, 5, 'Una supergigante roja situada en la constelación de Orión');
INSERT INTO public.star VALUES (4, 'Rigel', NULL, 11000, false, 5, 'Supergigante azul de Orion');
INSERT INTO public.star VALUES (5, 'Antares', NULL, 11000, false, 5, 'Una supergigante roja en la constelación de Escorpio');
INSERT INTO public.star VALUES (6, 'Polaris', 2, 6015, false, 5, 'Conocida como la Estrella del Norte, es una estrella variable situada en la constelación de la Osa Menor');
INSERT INTO public.star VALUES (7, 'Proxima Centauri', NULL, NULL, false, 5, NULL);
INSERT INTO public.star VALUES (8, 'Kepler-442', NULL, NULL, false, 5, NULL);


--
-- Name: cluster_cluster_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.cluster_cluster_id_seq', 3, true);


--
-- Name: galaxy_galaxy_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_seq', 10, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: start_start_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.start_start_id_seq', 8, true);


--
-- Name: cluster cluster_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cluster
    ADD CONSTRAINT cluster_name_key UNIQUE (name);


--
-- Name: cluster cluster_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.cluster
    ADD CONSTRAINT cluster_pkey PRIMARY KEY (cluster_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star start_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT start_name_key UNIQUE (name);


--
-- Name: star start_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT start_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy galaxy_cluster_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_cluster_id_fkey FOREIGN KEY (cluster_id) REFERENCES public.cluster(cluster_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_start_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_start_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star start_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT start_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

