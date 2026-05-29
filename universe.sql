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
-- Name: exploration_mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.exploration_mission (
    exploration_mission_id integer NOT NULL,
    name character varying(25) NOT NULL,
    planet_id integer
);


ALTER TABLE public.exploration_mission OWNER TO freecodecamp;

--
-- Name: exploration_mission_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.exploration_mission_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.exploration_mission_mission_id_seq OWNER TO freecodecamp;

--
-- Name: exploration_mission_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.exploration_mission_mission_id_seq OWNED BY public.exploration_mission.exploration_mission_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(25) NOT NULL,
    discovery_year integer,
    galaxy_type character varying(30),
    has_supermassive_black_hole boolean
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
    name character varying(25) NOT NULL,
    orbital_period_days numeric(5,1),
    planet_id integer,
    is_spherical boolean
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
    name character varying(25) NOT NULL,
    number_of_moons integer,
    water_percentage numeric(5,2),
    is_habitable text,
    has_water boolean,
    is_dwarf_planet boolean,
    star_id integer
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
    name character varying(25) NOT NULL,
    galaxy_id integer,
    number_of_planets integer,
    star_type text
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
-- Name: exploration_mission exploration_mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.exploration_mission ALTER COLUMN exploration_mission_id SET DEFAULT nextval('public.exploration_mission_mission_id_seq'::regclass);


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
-- Data for Name: exploration_mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.exploration_mission VALUES (1, 'Mariner 10', 2);
INSERT INTO public.exploration_mission VALUES (2, 'Venera 7', 3);
INSERT INTO public.exploration_mission VALUES (3, 'Pioneer 10', 4);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 1610, 'Spiral', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1612, 'Spiral', true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 1764, 'Spiral', true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 1773, 'Spiral', true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 1781, 'Spiral', true);
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 1779, 'Spiral', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 29.5, 1, true);
INSERT INTO public.moon VALUES (2, 'Europa', 3.6, 4, true);
INSERT INTO public.moon VALUES (3, 'Ganymede', 7.2, 4, true);
INSERT INTO public.moon VALUES (4, 'Io', 1.8, 4, true);
INSERT INTO public.moon VALUES (5, 'Callisto', 16.7, 4, true);
INSERT INTO public.moon VALUES (6, 'Amalthea', 0.5, 4, false);
INSERT INTO public.moon VALUES (7, 'Himalia', 250.6, 4, false);
INSERT INTO public.moon VALUES (8, 'Elara', 259.6, 4, false);
INSERT INTO public.moon VALUES (9, 'Pasiphae', 743.6, 4, false);
INSERT INTO public.moon VALUES (10, 'Sinope', 758.9, 4, false);
INSERT INTO public.moon VALUES (11, 'Lysithea', 259.2, 4, false);
INSERT INTO public.moon VALUES (12, 'Carme', 702.8, 4, false);
INSERT INTO public.moon VALUES (13, 'Ananke', 629.8, 4, false);
INSERT INTO public.moon VALUES (14, 'Leda', 240.9, 4, false);
INSERT INTO public.moon VALUES (15, 'Thebe', 0.7, 4, false);
INSERT INTO public.moon VALUES (16, 'Adrastea', 0.3, 4, false);
INSERT INTO public.moon VALUES (17, 'Metis', 0.3, 4, false);
INSERT INTO public.moon VALUES (18, 'Callirrhoe', 758.8, 4, false);
INSERT INTO public.moon VALUES (19, 'Themisto', 130.0, 4, false);
INSERT INTO public.moon VALUES (20, 'Taygete', 732.2, 4, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 71.00, 'yes', true, false, 1);
INSERT INTO public.planet VALUES (2, 'Mercury', 0, 0.00, 'no', false, false, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 0, 0.00, 'no', false, false, 1);
INSERT INTO public.planet VALUES (4, 'Jupiter', 95, 0.00, 'no', false, false, 1);
INSERT INTO public.planet VALUES (5, 'Mars', 2, 0.03, 'no', true, false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 146, 0.00, 'no', false, false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 28, 0.00, 'no', false, false, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 16, 0.00, 'no', false, false, 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 5, 30.00, 'no', true, true, 1);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', 0, 0.00, 'unknown', false, false, 2);
INSERT INTO public.planet VALUES (11, 'Proxima Centauri d', 0, 0.00, 'no', false, false, 2);
INSERT INTO public.planet VALUES (12, 'Alpha Centauri Bb', 0, 0.00, 'no', false, false, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 8, 'Yellow Dwarf');
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 1, 'Red Dwarf');
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 1, 2, 'Main Sequence');
INSERT INTO public.star VALUES (4, 'Sirius', 1, 0, 'Main Sequence');
INSERT INTO public.star VALUES (5, 'S Andromedae', 2, 0, 'Supernova');
INSERT INTO public.star VALUES (6, 'M33 Variable Star', 3, 0, 'Variable Star');


--
-- Name: exploration_mission_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.exploration_mission_mission_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: exploration_mission exploration_mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.exploration_mission
    ADD CONSTRAINT exploration_mission_pkey PRIMARY KEY (exploration_mission_id);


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
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: exploration_mission unique_exploration_mission_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.exploration_mission
    ADD CONSTRAINT unique_exploration_mission_name UNIQUE (name);


--
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: moon unique_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_name UNIQUE (name);


--
-- Name: planet unique_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_name UNIQUE (name);


--
-- Name: star unique_star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_name UNIQUE (name);


--
-- Name: exploration_mission exploration_mission_target_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.exploration_mission
    ADD CONSTRAINT exploration_mission_target_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

