--
-- PostgreSQL database dump
--

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 17.0

-- Started on 2026-12-09 19:17:46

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
-- TOC entry 216 (class 1259 OID 57347)
-- Name: authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.authors (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL
);
ALTER TABLE ONLY public.authors ALTER COLUMN id SET (pg_attver=36971272);
ALTER TABLE ONLY public.authors ALTER COLUMN name SET (pg_attver=36971272);
ALTER TABLE ONLY public.authors ALTER COLUMN email SET (pg_attver=36971272);


ALTER TABLE public.authors OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 57346)
-- Name: authors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.authors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.authors_id_seq OWNER TO postgres;

--
-- TOC entry 3533 (class 0 OID 0)
-- Dependencies: 215
-- Name: authors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.authors_id_seq OWNED BY public.authors.id;


--
-- TOC entry 220 (class 1259 OID 57370)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name character varying(50) NOT NULL,
    slug character varying(100) NOT NULL
);
ALTER TABLE ONLY public.categories ALTER COLUMN id SET (pg_attver=37198368);
ALTER TABLE ONLY public.categories ALTER COLUMN name SET (pg_attver=37198368);
ALTER TABLE ONLY public.categories ALTER COLUMN slug SET (pg_attver=37198368);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 65540)
-- Name: categories_1; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories_1 (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);
ALTER TABLE ONLY public.categories_1 ALTER COLUMN id SET (pg_attver=37768616);
ALTER TABLE ONLY public.categories_1 ALTER COLUMN name SET (pg_attver=37768616);


ALTER TABLE public.categories_1 OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 65539)
-- Name: categories_1_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_1_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_1_id_seq OWNER TO postgres;

--
-- TOC entry 3534 (class 0 OID 0)
-- Dependencies: 224
-- Name: categories_1_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_1_id_seq OWNED BY public.categories_1.id;


--
-- TOC entry 229 (class 1259 OID 65559)
-- Name: categories_2; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories_2 (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);
ALTER TABLE ONLY public.categories_2 ALTER COLUMN id SET (pg_attver=37957848);
ALTER TABLE ONLY public.categories_2 ALTER COLUMN name SET (pg_attver=37957848);


ALTER TABLE public.categories_2 OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 65558)
-- Name: categories_2_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_2_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_2_id_seq OWNER TO postgres;

--
-- TOC entry 3535 (class 0 OID 0)
-- Dependencies: 228
-- Name: categories_2_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_2_id_seq OWNED BY public.categories_2.id;


--
-- TOC entry 233 (class 1259 OID 65606)
-- Name: categories_3; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories_3 (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);
ALTER TABLE ONLY public.categories_3 ALTER COLUMN id SET (pg_attver=38243968);
ALTER TABLE ONLY public.categories_3 ALTER COLUMN name SET (pg_attver=38243968);


ALTER TABLE public.categories_3 OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 65605)
-- Name: categories_3_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_3_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_3_id_seq OWNER TO postgres;

--
-- TOC entry 3536 (class 0 OID 0)
-- Dependencies: 232
-- Name: categories_3_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_3_id_seq OWNED BY public.categories_3.id;


--
-- TOC entry 219 (class 1259 OID 57369)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO postgres;

--
-- TOC entry 3537 (class 0 OID 0)
-- Dependencies: 219
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 218 (class 1259 OID 57356)
-- Name: posts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posts (
    id integer NOT NULL,
    title character varying(150) NOT NULL,
    content text NOT NULL,
    author_id integer,
    category_id integer,
    views integer,
    rating numeric(3,1),
    CONSTRAINT chk_rating_range CHECK (((rating >= (0)::numeric) AND (rating <= (5)::numeric)))
);
ALTER TABLE ONLY public.posts ALTER COLUMN id SET (pg_attver=37058232);
ALTER TABLE ONLY public.posts ALTER COLUMN title SET (pg_attver=37058232);
ALTER TABLE ONLY public.posts ALTER COLUMN content SET (pg_attver=37058232);
ALTER TABLE ONLY public.posts ALTER COLUMN author_id SET (pg_attver=37058232);
ALTER TABLE ONLY public.posts ALTER COLUMN category_id SET (pg_attver=37256064);
ALTER TABLE ONLY public.posts ALTER COLUMN views SET (pg_attver=37496776);
ALTER TABLE ONLY public.posts ALTER COLUMN rating SET (pg_attver=37515888);


ALTER TABLE public.posts OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 65547)
-- Name: posts_1; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posts_1 (
    id integer NOT NULL,
    title character varying(150) NOT NULL,
    categ_id integer
);
ALTER TABLE ONLY public.posts_1 ALTER COLUMN id SET (pg_attver=37841184);
ALTER TABLE ONLY public.posts_1 ALTER COLUMN title SET (pg_attver=37841184);
ALTER TABLE ONLY public.posts_1 ALTER COLUMN categ_id SET (pg_attver=37841184);


ALTER TABLE public.posts_1 OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 65546)
-- Name: posts_1_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.posts_1_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.posts_1_id_seq OWNER TO postgres;

--
-- TOC entry 3538 (class 0 OID 0)
-- Dependencies: 226
-- Name: posts_1_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posts_1_id_seq OWNED BY public.posts_1.id;


--
-- TOC entry 231 (class 1259 OID 65566)
-- Name: posts_2; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posts_2 (
    id integer NOT NULL,
    title character varying(150) NOT NULL,
    categ_id integer
);
ALTER TABLE ONLY public.posts_2 ALTER COLUMN id SET (pg_attver=38024944);
ALTER TABLE ONLY public.posts_2 ALTER COLUMN title SET (pg_attver=38024944);
ALTER TABLE ONLY public.posts_2 ALTER COLUMN categ_id SET (pg_attver=38024944);


ALTER TABLE public.posts_2 OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 65565)
-- Name: posts_2_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.posts_2_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.posts_2_id_seq OWNER TO postgres;

--
-- TOC entry 3539 (class 0 OID 0)
-- Dependencies: 230
-- Name: posts_2_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posts_2_id_seq OWNED BY public.posts_2.id;


--
-- TOC entry 235 (class 1259 OID 65613)
-- Name: posts_3; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posts_3 (
    id integer NOT NULL,
    title character varying(150) NOT NULL,
    categ_id integer
);
ALTER TABLE ONLY public.posts_3 ALTER COLUMN id SET (pg_attver=38302776);
ALTER TABLE ONLY public.posts_3 ALTER COLUMN title SET (pg_attver=38302776);
ALTER TABLE ONLY public.posts_3 ALTER COLUMN categ_id SET (pg_attver=38302776);


ALTER TABLE public.posts_3 OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 65612)
-- Name: posts_3_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.posts_3_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.posts_3_id_seq OWNER TO postgres;

--
-- TOC entry 3540 (class 0 OID 0)
-- Dependencies: 234
-- Name: posts_3_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posts_3_id_seq OWNED BY public.posts_3.id;


--
-- TOC entry 217 (class 1259 OID 57355)
-- Name: posts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.posts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.posts_id_seq OWNER TO postgres;

--
-- TOC entry 3541 (class 0 OID 0)
-- Dependencies: 217
-- Name: posts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posts_id_seq OWNED BY public.posts.id;


--
-- TOC entry 223 (class 1259 OID 57392)
-- Name: posts_tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posts_tags (
    post_id integer NOT NULL,
    tag_id integer NOT NULL
);
ALTER TABLE ONLY public.posts_tags ALTER COLUMN post_id SET (pg_attver=37470496);
ALTER TABLE ONLY public.posts_tags ALTER COLUMN tag_id SET (pg_attver=37470496);


ALTER TABLE public.posts_tags OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 57384)
-- Name: tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tags (
    id integer NOT NULL,
    name character varying(50) NOT NULL
);
ALTER TABLE ONLY public.tags ALTER COLUMN id SET (pg_attver=37411440);
ALTER TABLE ONLY public.tags ALTER COLUMN name SET (pg_attver=37411440);


ALTER TABLE public.tags OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 57383)
-- Name: tags_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tags_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tags_id_seq OWNER TO postgres;

--
-- TOC entry 3542 (class 0 OID 0)
-- Dependencies: 221
-- Name: tags_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tags_id_seq OWNED BY public.tags.id;


--
-- TOC entry 3316 (class 2604 OID 57350)
-- Name: authors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors ALTER COLUMN id SET DEFAULT nextval('public.authors_id_seq'::regclass);


--
-- TOC entry 3318 (class 2604 OID 57373)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 3320 (class 2604 OID 65543)
-- Name: categories_1 id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories_1 ALTER COLUMN id SET DEFAULT nextval('public.categories_1_id_seq'::regclass);


--
-- TOC entry 3322 (class 2604 OID 65562)
-- Name: categories_2 id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories_2 ALTER COLUMN id SET DEFAULT nextval('public.categories_2_id_seq'::regclass);


--
-- TOC entry 3324 (class 2604 OID 65609)
-- Name: categories_3 id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories_3 ALTER COLUMN id SET DEFAULT nextval('public.categories_3_id_seq'::regclass);


--
-- TOC entry 3317 (class 2604 OID 57359)
-- Name: posts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts ALTER COLUMN id SET DEFAULT nextval('public.posts_id_seq'::regclass);


--
-- TOC entry 3321 (class 2604 OID 65550)
-- Name: posts_1 id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_1 ALTER COLUMN id SET DEFAULT nextval('public.posts_1_id_seq'::regclass);


--
-- TOC entry 3323 (class 2604 OID 65569)
-- Name: posts_2 id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_2 ALTER COLUMN id SET DEFAULT nextval('public.posts_2_id_seq'::regclass);


--
-- TOC entry 3325 (class 2604 OID 65616)
-- Name: posts_3 id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_3 ALTER COLUMN id SET DEFAULT nextval('public.posts_3_id_seq'::regclass);


--
-- TOC entry 3319 (class 2604 OID 57387)
-- Name: tags id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags ALTER COLUMN id SET DEFAULT nextval('public.tags_id_seq'::regclass);


--
-- TOC entry 3508 (class 0 OID 57347)
-- Dependencies: 216
-- Data for Name: authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.authors VALUES (1, 'Саша', 'Саша@mail.com');
INSERT INTO public.authors VALUES (2, 'Паша', 'Паша@mail.com');


--
-- TOC entry 3512 (class 0 OID 57370)
-- Dependencies: 220
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories VALUES (1, 'Учебники', 'uchebniki');


--
-- TOC entry 3517 (class 0 OID 65540)
-- Dependencies: 225
-- Data for Name: categories_1; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories_1 VALUES (1, 'Школьный предмет');


--
-- TOC entry 3521 (class 0 OID 65559)
-- Dependencies: 229
-- Data for Name: categories_2; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 3525 (class 0 OID 65606)
-- Dependencies: 233
-- Data for Name: categories_3; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 3510 (class 0 OID 57356)
-- Dependencies: 218
-- Data for Name: posts; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.posts VALUES (4, 'Менеджмент', 'Что такое менеджмент?', 2, NULL, NULL, NULL);
INSERT INTO public.posts VALUES (5, 'not null', 'Что такое not null?', NULL, NULL, NULL, NULL);
INSERT INTO public.posts VALUES (1, 'Математика', 'Что такое математика?', 1, 1, NULL, NULL);
INSERT INTO public.posts VALUES (2, 'Информатика', 'Что такое информатика?', 2, 1, NULL, NULL);
INSERT INTO public.posts VALUES (3, 'Музыка', 'Что такое музыка?', 1, NULL, NULL, NULL);


--
-- TOC entry 3519 (class 0 OID 65547)
-- Dependencies: 227
-- Data for Name: posts_1; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.posts_1 VALUES (2, 'Математика', 1);


--
-- TOC entry 3523 (class 0 OID 65566)
-- Dependencies: 231
-- Data for Name: posts_2; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 3527 (class 0 OID 65613)
-- Dependencies: 235
-- Data for Name: posts_3; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.posts_3 VALUES (1, 'Математика', NULL);


--
-- TOC entry 3515 (class 0 OID 57392)
-- Dependencies: 223
-- Data for Name: posts_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.posts_tags VALUES (1, 1);
INSERT INTO public.posts_tags VALUES (1, 3);
INSERT INTO public.posts_tags VALUES (2, 1);
INSERT INTO public.posts_tags VALUES (2, 2);


--
-- TOC entry 3514 (class 0 OID 57384)
-- Dependencies: 222
-- Data for Name: tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tags VALUES (1, 'точно');
INSERT INTO public.tags VALUES (2, 'интересно');
INSERT INTO public.tags VALUES (3, 'странно');


--
-- TOC entry 3543 (class 0 OID 0)
-- Dependencies: 215
-- Name: authors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.authors_id_seq', 2, true);


--
-- TOC entry 3544 (class 0 OID 0)
-- Dependencies: 224
-- Name: categories_1_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_1_id_seq', 1, true);


--
-- TOC entry 3545 (class 0 OID 0)
-- Dependencies: 228
-- Name: categories_2_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_2_id_seq', 1, true);


--
-- TOC entry 3546 (class 0 OID 0)
-- Dependencies: 232
-- Name: categories_3_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_3_id_seq', 1, true);


--
-- TOC entry 3547 (class 0 OID 0)
-- Dependencies: 219
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 4, true);


--
-- TOC entry 3548 (class 0 OID 0)
-- Dependencies: 226
-- Name: posts_1_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posts_1_id_seq', 2, true);


--
-- TOC entry 3549 (class 0 OID 0)
-- Dependencies: 230
-- Name: posts_2_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posts_2_id_seq', 1, true);


--
-- TOC entry 3550 (class 0 OID 0)
-- Dependencies: 234
-- Name: posts_3_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posts_3_id_seq', 1, true);


--
-- TOC entry 3551 (class 0 OID 0)
-- Dependencies: 217
-- Name: posts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posts_id_seq', 5, true);


--
-- TOC entry 3552 (class 0 OID 0)
-- Dependencies: 221
-- Name: tags_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tags_id_seq', 3, true);


--
-- TOC entry 3328 (class 2606 OID 57354)
-- Name: authors authors_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_email_key UNIQUE (email);


--
-- TOC entry 3330 (class 2606 OID 57352)
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (id);


--
-- TOC entry 3346 (class 2606 OID 65545)
-- Name: categories_1 categories_1_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories_1
    ADD CONSTRAINT categories_1_pkey PRIMARY KEY (id);


--
-- TOC entry 3350 (class 2606 OID 65564)
-- Name: categories_2 categories_2_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories_2
    ADD CONSTRAINT categories_2_pkey PRIMARY KEY (id);


--
-- TOC entry 3354 (class 2606 OID 65611)
-- Name: categories_3 categories_3_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories_3
    ADD CONSTRAINT categories_3_pkey PRIMARY KEY (id);


--
-- TOC entry 3336 (class 2606 OID 57375)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 3338 (class 2606 OID 57377)
-- Name: categories categories_slug_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_slug_key UNIQUE (slug);


--
-- TOC entry 3348 (class 2606 OID 65552)
-- Name: posts_1 posts_1_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_1
    ADD CONSTRAINT posts_1_pkey PRIMARY KEY (id);


--
-- TOC entry 3352 (class 2606 OID 65571)
-- Name: posts_2 posts_2_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_2
    ADD CONSTRAINT posts_2_pkey PRIMARY KEY (id);


--
-- TOC entry 3356 (class 2606 OID 65618)
-- Name: posts_3 posts_3_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_3
    ADD CONSTRAINT posts_3_pkey PRIMARY KEY (id);


--
-- TOC entry 3332 (class 2606 OID 57363)
-- Name: posts posts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_pkey PRIMARY KEY (id);


--
-- TOC entry 3344 (class 2606 OID 57396)
-- Name: posts_tags posts_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_tags
    ADD CONSTRAINT posts_tags_pkey PRIMARY KEY (post_id, tag_id);


--
-- TOC entry 3340 (class 2606 OID 57391)
-- Name: tags tags_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_name_key UNIQUE (name);


--
-- TOC entry 3342 (class 2606 OID 57389)
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- TOC entry 3334 (class 2606 OID 65538)
-- Name: posts uq_author_title; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT uq_author_title UNIQUE (author_id, title);


--
-- TOC entry 3361 (class 2606 OID 65553)
-- Name: posts_1 posts_1_categ_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_1
    ADD CONSTRAINT posts_1_categ_id_fkey FOREIGN KEY (categ_id) REFERENCES public.categories_1(id) ON DELETE RESTRICT;


--
-- TOC entry 3362 (class 2606 OID 65572)
-- Name: posts_2 posts_2_categ_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_2
    ADD CONSTRAINT posts_2_categ_id_fkey FOREIGN KEY (categ_id) REFERENCES public.categories_2(id) ON DELETE CASCADE;


--
-- TOC entry 3363 (class 2606 OID 65619)
-- Name: posts_3 posts_3_categ_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_3
    ADD CONSTRAINT posts_3_categ_id_fkey FOREIGN KEY (categ_id) REFERENCES public.categories_3(id) ON DELETE SET NULL;


--
-- TOC entry 3357 (class 2606 OID 57364)
-- Name: posts posts_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.authors(id) ON DELETE RESTRICT;


--
-- TOC entry 3358 (class 2606 OID 57378)
-- Name: posts posts_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE SET NULL;


--
-- TOC entry 3359 (class 2606 OID 57397)
-- Name: posts_tags posts_tags_post_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_tags
    ADD CONSTRAINT posts_tags_post_id_fkey FOREIGN KEY (post_id) REFERENCES public.posts(id) ON DELETE CASCADE;


--
-- TOC entry 3360 (class 2606 OID 57402)
-- Name: posts_tags posts_tags_tag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts_tags
    ADD CONSTRAINT posts_tags_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES public.tags(id) ON DELETE CASCADE;


-- Completed on 2026-12-09 19:17:47

--
-- PostgreSQL database dump complete
--

