--
-- PostgreSQL database dump
--

\restrict DYHK3yOct1s40gm6NcrJaPbRAXxFSz5SDbacyoRdD3wfdwie3qC9HpMcL7NfLfr

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2026-02-25 10:25:16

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 16976)
-- Name: dim_education; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_education (
    education_id integer NOT NULL,
    years_of_education integer NOT NULL,
    highest_degree_level character varying(100) NOT NULL,
    graduation_year integer NOT NULL
);


ALTER TABLE public.dim_education OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16975)
-- Name: dim_education_education_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_education_education_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_education_education_id_seq OWNER TO postgres;

--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 219
-- Name: dim_education_education_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_education_education_id_seq OWNED BY public.dim_education.education_id;


--
-- TOC entry 228 (class 1259 OID 17023)
-- Name: dim_employmentcategory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_employmentcategory (
    employment_id integer NOT NULL,
    employment_status character varying(50) NOT NULL,
    occupation character varying(100) NOT NULL,
    industry character varying(100) NOT NULL,
    contract_type character varying(50) NOT NULL
);


ALTER TABLE public.dim_employmentcategory OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17022)
-- Name: dim_employmentcategory_employment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_employmentcategory_employment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_employmentcategory_employment_id_seq OWNER TO postgres;

--
-- TOC entry 5072 (class 0 OID 0)
-- Dependencies: 227
-- Name: dim_employmentcategory_employment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_employmentcategory_employment_id_seq OWNED BY public.dim_employmentcategory.employment_id;


--
-- TOC entry 224 (class 1259 OID 16999)
-- Name: dim_geographic_area; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_geographic_area (
    geographic_area_id integer NOT NULL,
    country character varying(100) NOT NULL,
    region character varying(100) NOT NULL,
    state character varying(100) NOT NULL,
    city character varying(100) NOT NULL
);


ALTER TABLE public.dim_geographic_area OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16998)
-- Name: dim_geographic_area_geographic_area_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_geographic_area_geographic_area_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_geographic_area_geographic_area_id_seq OWNER TO postgres;

--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 223
-- Name: dim_geographic_area_geographic_area_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_geographic_area_geographic_area_id_seq OWNED BY public.dim_geographic_area.geographic_area_id;


--
-- TOC entry 226 (class 1259 OID 17011)
-- Name: dim_populationcharacteristics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_populationcharacteristics (
    population_char_id integer NOT NULL,
    age_group character varying(50) NOT NULL,
    gender character varying(20) NOT NULL,
    marital_status character varying(50) NOT NULL,
    birth_country character varying(100) NOT NULL
);


ALTER TABLE public.dim_populationcharacteristics OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17010)
-- Name: dim_populationcharacteristics_population_char_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_populationcharacteristics_population_char_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_populationcharacteristics_population_char_id_seq OWNER TO postgres;

--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 225
-- Name: dim_populationcharacteristics_population_char_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_populationcharacteristics_population_char_id_seq OWNED BY public.dim_populationcharacteristics.population_char_id;


--
-- TOC entry 222 (class 1259 OID 16987)
-- Name: dim_time; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dim_time (
    time_id integer NOT NULL,
    day integer NOT NULL,
    month integer NOT NULL,
    quarter integer NOT NULL,
    year integer NOT NULL
);


ALTER TABLE public.dim_time OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16986)
-- Name: dim_time_time_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dim_time_time_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dim_time_time_id_seq OWNER TO postgres;

--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 221
-- Name: dim_time_time_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dim_time_time_id_seq OWNED BY public.dim_time.time_id;


--
-- TOC entry 229 (class 1259 OID 17034)
-- Name: fact_labourmarket; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fact_labourmarket (
    education_id integer NOT NULL,
    time_id integer NOT NULL,
    geographic_area_id integer NOT NULL,
    population_char_id integer NOT NULL,
    employment_id integer NOT NULL,
    employed_count integer DEFAULT 0,
    unemployed_count integer DEFAULT 0,
    long_term_unemp_count integer DEFAULT 0,
    avg_employment_duration numeric(5,2),
    CONSTRAINT fact_labourmarket_employed_count_check CHECK ((employed_count >= 0)),
    CONSTRAINT fact_labourmarket_long_term_unemp_count_check CHECK ((long_term_unemp_count >= 0)),
    CONSTRAINT fact_labourmarket_unemployed_count_check CHECK ((unemployed_count >= 0))
);


ALTER TABLE public.fact_labourmarket OWNER TO postgres;

--
-- TOC entry 4880 (class 2604 OID 16979)
-- Name: dim_education education_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_education ALTER COLUMN education_id SET DEFAULT nextval('public.dim_education_education_id_seq'::regclass);


--
-- TOC entry 4884 (class 2604 OID 17026)
-- Name: dim_employmentcategory employment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_employmentcategory ALTER COLUMN employment_id SET DEFAULT nextval('public.dim_employmentcategory_employment_id_seq'::regclass);


--
-- TOC entry 4882 (class 2604 OID 17002)
-- Name: dim_geographic_area geographic_area_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_geographic_area ALTER COLUMN geographic_area_id SET DEFAULT nextval('public.dim_geographic_area_geographic_area_id_seq'::regclass);


--
-- TOC entry 4883 (class 2604 OID 17014)
-- Name: dim_populationcharacteristics population_char_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_populationcharacteristics ALTER COLUMN population_char_id SET DEFAULT nextval('public.dim_populationcharacteristics_population_char_id_seq'::regclass);


--
-- TOC entry 4881 (class 2604 OID 16990)
-- Name: dim_time time_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_time ALTER COLUMN time_id SET DEFAULT nextval('public.dim_time_time_id_seq'::regclass);


--
-- TOC entry 5056 (class 0 OID 16976)
-- Dependencies: 220
-- Data for Name: dim_education; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dim_education (education_id, years_of_education, highest_degree_level, graduation_year) FROM stdin;
1	9	Primary	2010
2	12	High School	2012
3	14	Diploma	2014
4	15	Bachelor	2015
5	16	Bachelor	2016
6	17	Master	2017
7	18	Master	2018
8	19	PhD	2019
9	13	Vocational	2013
10	11	Secondary	2011
\.


--
-- TOC entry 5064 (class 0 OID 17023)
-- Dependencies: 228
-- Data for Name: dim_employmentcategory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dim_employmentcategory (employment_id, employment_status, occupation, industry, contract_type) FROM stdin;
1	Employed	Engineer	Technology	Permanent
2	Employed	Teacher	Education	Permanent
3	Unemployed	None	None	None
4	Employed	Nurse	Healthcare	Permanent
5	Employed	Clerk	Retail	Temporary
6	Employed	Driver	Transport	Permanent
7	Unemployed	None	None	None
8	Employed	Analyst	Finance	Permanent
9	Employed	Worker	Manufacturing	Temporary
10	Employed	Consultant	Services	Contract
\.


--
-- TOC entry 5060 (class 0 OID 16999)
-- Dependencies: 224
-- Data for Name: dim_geographic_area; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dim_geographic_area (geographic_area_id, country, region, state, city) FROM stdin;
1	Sweden	North	Norrbotten	Luleå
2	Sweden	South	Skåne	Malmö
3	Sweden	West	Västra Götaland	Göteborg
4	Sweden	East	Stockholm	Stockholm
5	Finland	South	Uusimaa	Helsinki
6	Norway	East	Oslo	Oslo
7	Denmark	Capital	Hovedstaden	Copenhagen
8	Germany	Bavaria	Bayern	Munich
9	France	Ile-de-France	Paris	Paris
10	Italy	Lazio	Rome	Rome
\.


--
-- TOC entry 5062 (class 0 OID 17011)
-- Dependencies: 226
-- Data for Name: dim_populationcharacteristics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dim_populationcharacteristics (population_char_id, age_group, gender, marital_status, birth_country) FROM stdin;
1	18-25	Male	Single	Sweden
2	26-35	Female	Married	Sweden
3	36-45	Male	Married	Finland
4	46-55	Female	Divorced	Norway
5	56-65	Male	Married	Germany
6	18-25	Female	Single	France
7	26-35	Male	Single	Italy
8	36-45	Female	Married	Denmark
9	46-55	Male	Widowed	Sweden
10	56-65	Female	Married	Finland
\.


--
-- TOC entry 5058 (class 0 OID 16987)
-- Dependencies: 222
-- Data for Name: dim_time; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dim_time (time_id, day, month, quarter, year) FROM stdin;
1	1	1	1	2023
2	1	4	2	2023
3	1	7	3	2023
4	1	10	4	2023
5	1	1	1	2024
\.


--
-- TOC entry 5065 (class 0 OID 17034)
-- Dependencies: 229
-- Data for Name: fact_labourmarket; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fact_labourmarket (education_id, time_id, geographic_area_id, population_char_id, employment_id, employed_count, unemployed_count, long_term_unemp_count, avg_employment_duration) FROM stdin;
1	1	1	1	1	500	50	10	24.50
2	1	2	2	2	600	40	8	30.00
3	2	3	3	3	0	120	40	0.00
4	2	4	4	4	450	60	15	20.30
5	3	5	5	5	300	70	20	18.70
10	5	10	10	10	650	35	6	31.40
\.


--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 219
-- Name: dim_education_education_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_education_education_id_seq', 10, true);


--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 227
-- Name: dim_employmentcategory_employment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_employmentcategory_employment_id_seq', 10, true);


--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 223
-- Name: dim_geographic_area_geographic_area_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_geographic_area_geographic_area_id_seq', 10, true);


--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 225
-- Name: dim_populationcharacteristics_population_char_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_populationcharacteristics_population_char_id_seq', 10, true);


--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 221
-- Name: dim_time_time_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dim_time_time_id_seq', 5, true);


--
-- TOC entry 4892 (class 2606 OID 16985)
-- Name: dim_education dim_education_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_education
    ADD CONSTRAINT dim_education_pkey PRIMARY KEY (education_id);


--
-- TOC entry 4900 (class 2606 OID 17033)
-- Name: dim_employmentcategory dim_employmentcategory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_employmentcategory
    ADD CONSTRAINT dim_employmentcategory_pkey PRIMARY KEY (employment_id);


--
-- TOC entry 4896 (class 2606 OID 17009)
-- Name: dim_geographic_area dim_geographic_area_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_geographic_area
    ADD CONSTRAINT dim_geographic_area_pkey PRIMARY KEY (geographic_area_id);


--
-- TOC entry 4898 (class 2606 OID 17021)
-- Name: dim_populationcharacteristics dim_populationcharacteristics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_populationcharacteristics
    ADD CONSTRAINT dim_populationcharacteristics_pkey PRIMARY KEY (population_char_id);


--
-- TOC entry 4894 (class 2606 OID 16997)
-- Name: dim_time dim_time_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dim_time
    ADD CONSTRAINT dim_time_pkey PRIMARY KEY (time_id);


--
-- TOC entry 4902 (class 2606 OID 17049)
-- Name: fact_labourmarket fact_labourmarket_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_labourmarket
    ADD CONSTRAINT fact_labourmarket_pkey PRIMARY KEY (education_id, time_id, geographic_area_id, population_char_id, employment_id);


--
-- TOC entry 4903 (class 2606 OID 17050)
-- Name: fact_labourmarket fact_labourmarket_education_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_labourmarket
    ADD CONSTRAINT fact_labourmarket_education_id_fkey FOREIGN KEY (education_id) REFERENCES public.dim_education(education_id);


--
-- TOC entry 4904 (class 2606 OID 17070)
-- Name: fact_labourmarket fact_labourmarket_employment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_labourmarket
    ADD CONSTRAINT fact_labourmarket_employment_id_fkey FOREIGN KEY (employment_id) REFERENCES public.dim_employmentcategory(employment_id);


--
-- TOC entry 4905 (class 2606 OID 17060)
-- Name: fact_labourmarket fact_labourmarket_geographic_area_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_labourmarket
    ADD CONSTRAINT fact_labourmarket_geographic_area_id_fkey FOREIGN KEY (geographic_area_id) REFERENCES public.dim_geographic_area(geographic_area_id);


--
-- TOC entry 4906 (class 2606 OID 17065)
-- Name: fact_labourmarket fact_labourmarket_population_char_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_labourmarket
    ADD CONSTRAINT fact_labourmarket_population_char_id_fkey FOREIGN KEY (population_char_id) REFERENCES public.dim_populationcharacteristics(population_char_id);


--
-- TOC entry 4907 (class 2606 OID 17055)
-- Name: fact_labourmarket fact_labourmarket_time_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fact_labourmarket
    ADD CONSTRAINT fact_labourmarket_time_id_fkey FOREIGN KEY (time_id) REFERENCES public.dim_time(time_id);


-- Completed on 2026-02-25 10:25:17

--
-- PostgreSQL database dump complete
--

\unrestrict DYHK3yOct1s40gm6NcrJaPbRAXxFSz5SDbacyoRdD3wfdwie3qC9HpMcL7NfLfr

