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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_type text NOT NULL,
    distance_mcp numeric(10,2),
    stellar_mass numeric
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
-- Name: mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission (
    mission_id integer NOT NULL,
    name character varying(100) NOT NULL,
    launch_year integer NOT NULL,
    is_active boolean DEFAULT false NOT NULL,
    budget_in_millions numeric(8,2),
    planet_id integer NOT NULL
);


ALTER TABLE public.mission OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.mission_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mission_mission_id_seq OWNER TO freecodecamp;

--
-- Name: mission_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.mission_mission_id_seq OWNED BY public.mission.mission_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    orbital_period_days double precision,
    radius_km double precision NOT NULL,
    density numeric(4,3),
    planet_id integer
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
    has_life character(1) NOT NULL,
    age_in_millions_of_years integer,
    has_water character(1),
    atmosphere_type character varying(100),
    star_id integer NOT NULL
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
    spectral_type character varying(50),
    temperature_on_kelvin integer,
    has_planets boolean DEFAULT false,
    galaxy_id integer NOT NULL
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: mission mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission ALTER COLUMN mission_id SET DEFAULT nextval('public.mission_mission_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via lactea', 'Espiral barrada', 0.00, 15000000000000.00);
INSERT INTO public.galaxy VALUES (2, 'Androme', 'Espiral', 0.77, 1230000000.00);
INSERT INTO public.galaxy VALUES (3, 'Triangulo', 'Espiral', 0.84, 50000000000.00);
INSERT INTO public.galaxy VALUES (4, 'Gran nube de mallaganes', 'Enana irregular', 0.05, 100000000000.00);
INSERT INTO public.galaxy VALUES (5, 'Galaxia del sombrero', 'Lenticular', 9.55, 80000000000.00);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Eliptica', 3.80, 100000000000.00);


--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission VALUES (1, 'Curiosity Rover', 2011, true, 2500.00, 13);
INSERT INTO public.mission VALUES (2, 'Perseverance', 2020, true, 2700.00, 13);
INSERT INTO public.mission VALUES (3, 'Cassini-Huygens', 1997, false, 3260.00, 15);
INSERT INTO public.mission VALUES (4, 'Juno', 2011, true, 1100.00, 14);
INSERT INTO public.mission VALUES (5, 'Galileo', 1989, false, 1600.00, 14);
INSERT INTO public.mission VALUES (6, 'Hubble Space Obs.', 1990, true, 4700.00, 12);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 27.32, 1737.4, 3.334, 12);
INSERT INTO public.moon VALUES (2, 'Fobos', 0.32, 11.26, 1.676, 13);
INSERT INTO public.moon VALUES (3, 'Deimos', 1.26, 6.2, 1.471, 13);
INSERT INTO public.moon VALUES (4, 'Io', 1.77, 1821.6, 3.528, 14);
INSERT INTO public.moon VALUES (5, 'Europa', 3.55, 1560.8, 3.013, 14);
INSERT INTO public.moon VALUES (6, 'Genimedes', 7.15, 2634.1, 1.942, 14);
INSERT INTO public.moon VALUES (7, 'Calisto', 16.69, 2410.3, 1.834, 14);
INSERT INTO public.moon VALUES (8, 'Amaltea', 0.5, 83.5, 0.857, 14);
INSERT INTO public.moon VALUES (9, 'Himalia', 250.56, 85, 2.600, 14);
INSERT INTO public.moon VALUES (10, 'Titán', 15.95, 2574.7, 1.882, 15);
INSERT INTO public.moon VALUES (11, 'Encélado', 1.37, 252.1, 1.609, 15);
INSERT INTO public.moon VALUES (12, 'Mimas', 0.94, 198.2, 1.149, 15);
INSERT INTO public.moon VALUES (13, 'Rea', 4.52, 763.8, 1.236, 15);
INSERT INTO public.moon VALUES (14, 'Jápeto', 79.33, 735.6, 1.088, 15);
INSERT INTO public.moon VALUES (15, 'Dione', 2.74, 561.4, 1.478, 15);
INSERT INTO public.moon VALUES (16, 'Titania', 8.71, 788.4, 1.711, 16);
INSERT INTO public.moon VALUES (17, 'Oberón', 13.46, 761.4, 1.630, 16);
INSERT INTO public.moon VALUES (18, 'Umbriel', 4.14, 584.7, 1.390, 16);
INSERT INTO public.moon VALUES (19, 'Ariel', 2.52, 578.9, 1.660, 16);
INSERT INTO public.moon VALUES (20, 'Tritón', 5.88, 1353.4, 2.061, 17);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (10, 'Mercurio', 'N', 4503, 'N', 'Trazas de oxígeno y sodio', 1);
INSERT INTO public.planet VALUES (11, 'Venus', 'N', 4503, 'N', 'Dióxido de carbono denso', 1);
INSERT INTO public.planet VALUES (12, 'Tierra', 'Y', 4543, 'Y', 'Nitrógeno y oxígeno', 1);
INSERT INTO public.planet VALUES (13, 'Marte', 'N', 4603, 'Y', 'Dióxido de carbono tenue', 1);
INSERT INTO public.planet VALUES (14, 'Júpiter', 'N', 4603, 'Y', 'Hidrógeno y helio', 1);
INSERT INTO public.planet VALUES (15, 'Saturno', 'N', 4503, 'Y', 'Hidrógeno y helio', 1);
INSERT INTO public.planet VALUES (16, 'Urano', 'N', 4503, 'Y', 'Hidrógeno, helio y metano', 1);
INSERT INTO public.planet VALUES (17, 'Neptuno', 'N', 4503, 'Y', 'Hidrógeno, helio y metano', 1);
INSERT INTO public.planet VALUES (18, 'Próxima Centauri b', 'N', 4850, 'Y', 'Desconocida', 4);
INSERT INTO public.planet VALUES (19, 'Próxima Centauri c', 'N', 4850, 'N', 'Desconocida', 4);
INSERT INTO public.planet VALUES (20, 'Próxima Centauri d', 'N', 4850, 'N', 'Trazas tenues', 4);
INSERT INTO public.planet VALUES (21, 'Próxima Centauri e', 'N', 4850, 'N', 'Sin atmósfera', 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 'G2V', 5778, true, 1);
INSERT INTO public.star VALUES (2, 'Sirio A', 'A1V', 9940, false, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'M1-M2Ia-ab', 3500, false, 1);
INSERT INTO public.star VALUES (4, 'Proxima centauri', 'M5.5ve', 3042, true, 1);
INSERT INTO public.star VALUES (5, 'R136a1', 'LBV', 53000, false, 4);
INSERT INTO public.star VALUES (6, 'S Doradus', 'LBV', 7500, false, 4);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: mission_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.mission_mission_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 21, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: mission mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_name_key UNIQUE (name);


--
-- Name: mission mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_pkey PRIMARY KEY (mission_id);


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
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: mission mission_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

