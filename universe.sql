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
    name character varying(30) NOT NULL,
    galaxy_type character varying(30),
    diameter_light_years integer,
    estimated_stars_billion numeric(4,1)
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
-- Name: lifeforms; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.lifeforms (
    lifeforms_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    classification character varying(50),
    population_millions integer
);


ALTER TABLE public.lifeforms OWNER TO freecodecamp;

--
-- Name: lifeforms_species_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.lifeforms_species_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.lifeforms_species_id_seq OWNER TO freecodecamp;

--
-- Name: lifeforms_species_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.lifeforms_species_id_seq OWNED BY public.lifeforms.lifeforms_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer,
    has_atmoshpere boolean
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
    name character varying(30) NOT NULL,
    star_id integer NOT NULL,
    description text,
    has_life boolean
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
    name character varying(30) NOT NULL,
    galaxy_id integer NOT NULL,
    star_classification character varying(10),
    age_billion_years numeric(3,1)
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
-- Name: lifeforms lifeforms_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.lifeforms ALTER COLUMN lifeforms_id SET DEFAULT nextval('public.lifeforms_species_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (5, 'Milky Way', 'Barred Spiral', 105700, 434.5);
INSERT INTO public.galaxy VALUES (6, 'Aethermoor', 'Elliptical', 250000, 850.6);
INSERT INTO public.galaxy VALUES (7, 'Crimson Veil', 'Irregular', 45000, 15.6);
INSERT INTO public.galaxy VALUES (8, 'Nexus Prime', 'Spiral', 180000, 45.7);
INSERT INTO public.galaxy VALUES (9, 'Voids Edge', 'Spheroidal', 8200, 2.0);
INSERT INTO public.galaxy VALUES (10, 'Luminar Cascade', 'Ring', 320000, 657.7);


--
-- Data for Name: lifeforms; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.lifeforms VALUES (1, 'Humans', 1, 'Mammals', 8100);
INSERT INTO public.lifeforms VALUES (2, 'Vortani', 3, 'Hexapods', 450);
INSERT INTO public.lifeforms VALUES (3, 'Deepkin', 7, 'Aquatic Cephalopods', 17);
INSERT INTO public.lifeforms VALUES (4, 'Zenith Nomads', 8, 'Reptilian Wanderers', 7);
INSERT INTO public.lifeforms VALUES (5, 'Canopy Singers', 12, 'Fungal Networks', 3400);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 1, 3474, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 222, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 126, false);
INSERT INTO public.moon VALUES (4, 'Io', 3, 3643, true);
INSERT INTO public.moon VALUES (5, 'Euphora', 3, 4543, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4, 5178, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 4, 779, false);
INSERT INTO public.moon VALUES (8, 'Vex Minor', 5, 1556, false);
INSERT INTO public.moon VALUES (9, 'Vex Major', 5, 8552, true);
INSERT INTO public.moon VALUES (10, 'Frostholm', 6, 167, true);
INSERT INTO public.moon VALUES (11, 'Emberclaw', 6, 789, true);
INSERT INTO public.moon VALUES (12, 'Ashwell', 7, 1207, false);
INSERT INTO public.moon VALUES (13, 'Stormwatch', 8, 2667, false);
INSERT INTO public.moon VALUES (14, 'Deepreach', 8, 903, false);
INSERT INTO public.moon VALUES (15, 'Tidecaller', 9, 649, false);
INSERT INTO public.moon VALUES (16, 'Shardlight', 9, 6287, true);
INSERT INTO public.moon VALUES (17, 'Duskmantle', 10, 755, false);
INSERT INTO public.moon VALUES (18, 'Whispoor', 10, 555, false);
INSERT INTO public.moon VALUES (19, 'Ironcore', 11, 54, false);
INSERT INTO public.moon VALUES (20, 'Skyveil', 12, 1227, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 'Rocky world with liquid water oceans, diverse biomes, and oxygen-rich atmosphere', true);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'Cold desert planet with polar ice caps, thin CO2 atmosphere, and ancient dried riverbeds', false);
INSERT INTO public.planet VALUES (3, 'Vortania Prime', 2, 'Dense super-Earth with bioluminescent forests, purple skies, and crystalline mountain ranges', true);
INSERT INTO public.planet VALUES (4, 'Crystallix', 2, 'Pale blue ice giant with diamond rain in upper atmosphere and frozen methane seas', false);
INSERT INTO public.planet VALUES (5, 'Sangrath', 3, 'Scorched volcanic world with rivers of molten rock, ash clouds, and constant seismic activity', false);
INSERT INTO public.planet VALUES (6, 'Veilshroud', 3, 'Stormy gas giant shrouded in crimson clouds with lightning storms visible from space', false);
INSERT INTO public.planet VALUES (7, 'Axiom Alpha', 4, 'Entirely covered by deep oceans with floating kelp-like ecosystems and underwater volcanic vents', true);
INSERT INTO public.planet VALUES (8, 'Zenithara', 4, 'Arid world with vast canyon systems, sparse vegetation in polar regions, and twin rings of debris', true);
INSERT INTO public.planet VALUES (9, 'Umbra Tertius', 5, 'Tidally locked rocky planet with eternal twilight zone harboring extremophile microbes', true);
INSERT INTO public.planet VALUES (10, 'Gloomhaven', 5, 'Frozen wasteland covered in nitrogen ice with subsurface cryovolcanic activity', false);
INSERT INTO public.planet VALUES (11, 'Prism Major', 6, 'Giant planet with rainbow-hued atmosphere caused by exotic chemical reactions and intense radiation', false);
INSERT INTO public.planet VALUES (12, 'Verdantis', 6, 'Jungle-covered world with constant rainfall, towering megaflora, and complex aerial ecosystems', true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Solar System', 5, 'G2V', 4.6);
INSERT INTO public.star VALUES (2, 'Vortania', 6, 'K5V', 8.3);
INSERT INTO public.star VALUES (3, 'Bloodstar Nexus', 7, 'M1V', 2.1);
INSERT INTO public.star VALUES (4, 'Axiom Core', 8, 'F3V', 1.8);
INSERT INTO public.star VALUES (5, 'Shadowpeak', 9, 'M8V', 11.4);
INSERT INTO public.star VALUES (6, 'Prismlight Binary', 10, 'A0V', 0.8);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: lifeforms_species_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.lifeforms_species_id_seq', 5, true);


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
-- Name: lifeforms lifeforms_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.lifeforms
    ADD CONSTRAINT lifeforms_name_key UNIQUE (name);


--
-- Name: lifeforms lifeforms_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.lifeforms
    ADD CONSTRAINT lifeforms_pkey PRIMARY KEY (lifeforms_id);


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
-- Name: lifeforms lifeforms_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.lifeforms
    ADD CONSTRAINT lifeforms_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

