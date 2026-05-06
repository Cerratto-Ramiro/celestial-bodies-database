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
-- Name: alternative; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.alternative (
    alternative_id integer NOT NULL,
    name character varying(100),
    quesito character varying(100),
    peso character varying(100) NOT NULL
);


ALTER TABLE public.alternative OWNER TO freecodecamp;

--
-- Name: alternative_alternative_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.alternative_alternative_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.alternative_alternative_id_seq OWNER TO freecodecamp;

--
-- Name: alternative_alternative_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.alternative_alternative_id_seq OWNED BY public.alternative.alternative_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100),
    light integer,
    numerico numeric NOT NULL,
    estrellita integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    light integer,
    texto text,
    planet_id integer NOT NULL,
    roca character varying(10)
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
    name character varying(100) NOT NULL,
    light integer,
    booleano boolean,
    star_id integer NOT NULL,
    agua character varying(10)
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
    name character varying(100) NOT NULL,
    light integer,
    booleano boolean,
    galaxy_id integer NOT NULL,
    muerte character varying(10)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: alternative alternative_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alternative ALTER COLUMN alternative_id SET DEFAULT nextval('public.alternative_alternative_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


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

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: alternative; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.alternative VALUES (1, 'Opcion A', NULL, '10kg');
INSERT INTO public.alternative VALUES (2, 'Opcion B', NULL, '20kg');
INSERT INTO public.alternative VALUES (3, 'Opcion C', NULL, '30kg');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Lactea', 100, 1.5, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 250, 2.5, NULL);
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 300, 30.7, NULL);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 300, 4.5, NULL);
INSERT INTO public.galaxy VALUES (5, 'Triangulo', 180, 1.2, NULL);
INSERT INTO public.galaxy VALUES (6, 'Centaurus', 400, 9.8, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (7, 'Luna Uno', 10, 'Primera fila', 1, NULL);
INSERT INTO public.moon VALUES (8, 'Luna Dos', 20, 'Segunda fila', 1, NULL);
INSERT INTO public.moon VALUES (9, 'Luna Tres', 30, 'Tercera fila', 1, NULL);
INSERT INTO public.moon VALUES (10, 'Luna 4', 4, NULL, 1, NULL);
INSERT INTO public.moon VALUES (11, 'Luna 5', 5, NULL, 1, NULL);
INSERT INTO public.moon VALUES (12, 'Luna 6', 6, NULL, 1, NULL);
INSERT INTO public.moon VALUES (13, 'Luna 7', 7, NULL, 1, NULL);
INSERT INTO public.moon VALUES (14, 'Luna 8', 8, NULL, 1, NULL);
INSERT INTO public.moon VALUES (15, 'Luna 9', 9, NULL, 1, NULL);
INSERT INTO public.moon VALUES (16, 'Luna 10', 10, NULL, 1, NULL);
INSERT INTO public.moon VALUES (17, 'Luna 11', 11, NULL, 1, NULL);
INSERT INTO public.moon VALUES (18, 'Luna 12', 12, NULL, 1, NULL);
INSERT INTO public.moon VALUES (19, 'Luna 13', 13, NULL, 1, NULL);
INSERT INTO public.moon VALUES (20, 'Luna 14', 14, NULL, 1, NULL);
INSERT INTO public.moon VALUES (21, 'Luna 15', 15, NULL, 1, NULL);
INSERT INTO public.moon VALUES (22, 'Luna 16', 16, NULL, 1, NULL);
INSERT INTO public.moon VALUES (23, 'Luna 17', 17, NULL, 1, NULL);
INSERT INTO public.moon VALUES (24, 'Luna 18', 18, NULL, 1, NULL);
INSERT INTO public.moon VALUES (25, 'Luna 19', 19, NULL, 1, NULL);
INSERT INTO public.moon VALUES (26, 'Luna 20', 20, NULL, 1, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Tierra', 100, true, 1, NULL);
INSERT INTO public.planet VALUES (2, 'Marte', 50, false, 1, NULL);
INSERT INTO public.planet VALUES (3, 'Jupiter', 500, false, 1, NULL);
INSERT INTO public.planet VALUES (4, 'Mercurio', 10, false, 1, NULL);
INSERT INTO public.planet VALUES (5, 'Venus', 90, false, 1, NULL);
INSERT INTO public.planet VALUES (6, 'Saturno', 400, false, 1, NULL);
INSERT INTO public.planet VALUES (7, 'Urano', 150, false, 1, NULL);
INSERT INTO public.planet VALUES (8, 'Neptuno', 120, false, 1, NULL);
INSERT INTO public.planet VALUES (9, 'Pluton', 5, false, 1, NULL);
INSERT INTO public.planet VALUES (10, 'Eris', 2, false, 1, NULL);
INSERT INTO public.planet VALUES (11, 'Ceres', 1, false, 1, NULL);
INSERT INTO public.planet VALUES (12, 'Haumea', 2, false, 1, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 100, true, 1, NULL);
INSERT INTO public.star VALUES (2, 'Sirio', 250, false, 1, NULL);
INSERT INTO public.star VALUES (3, 'Vega', 180, true, 1, NULL);
INSERT INTO public.star VALUES (4, 'Antares', 450, true, 1, NULL);
INSERT INTO public.star VALUES (5, 'Canopus', 600, false, 1, NULL);
INSERT INTO public.star VALUES (6, 'Rigel', 800, true, 1, NULL);


--
-- Name: alternative_alternative_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.alternative_alternative_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 26, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: alternative alternative_peso_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alternative
    ADD CONSTRAINT alternative_peso_key UNIQUE (peso);


--
-- Name: alternative alternative_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alternative
    ADD CONSTRAINT alternative_pkey PRIMARY KEY (alternative_id);


--
-- Name: alternative alternative_quesito_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.alternative
    ADD CONSTRAINT alternative_quesito_key UNIQUE (quesito);


--
-- Name: galaxy galaxy_estrellita_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_estrellita_key UNIQUE (estrellita);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_roca_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_roca_key UNIQUE (roca);


--
-- Name: planet planet_agua_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_agua_key UNIQUE (agua);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_muerte_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_muerte_key UNIQUE (muerte);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

