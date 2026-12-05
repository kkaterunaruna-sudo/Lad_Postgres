--
-- PostgreSQL database dump
--

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 17.0

-- Started on 2026-12-05 23:46:21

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
-- TOC entry 216 (class 1259 OID 16391)
-- Name: authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.authors (
    id integer NOT NULL,
    username character varying(50) NOT NULL,
    email character varying(255),
    is_active boolean DEFAULT true NOT NULL
);
ALTER TABLE ONLY public.authors ALTER COLUMN id SET (pg_attver=26846808);
ALTER TABLE ONLY public.authors ALTER COLUMN username SET (pg_attver=26846808);
ALTER TABLE ONLY public.authors ALTER COLUMN email SET (pg_attver=26846808);
ALTER TABLE ONLY public.authors ALTER COLUMN is_active SET (pg_attver=26846808);


ALTER TABLE public.authors OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 16390)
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
-- TOC entry 3474 (class 0 OID 0)
-- Dependencies: 215
-- Name: authors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.authors_id_seq OWNED BY public.authors.id;


--
-- TOC entry 218 (class 1259 OID 16401)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name character varying(100) NOT NULL
);
ALTER TABLE ONLY public.categories ALTER COLUMN id SET (pg_attver=27009384);
ALTER TABLE ONLY public.categories ALTER COLUMN name SET (pg_attver=27009384);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16400)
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
-- TOC entry 3475 (class 0 OID 0)
-- Dependencies: 217
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 223 (class 1259 OID 49163)
-- Name: post_tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_tags (
    post_id integer NOT NULL,
    tag_id integer NOT NULL
);
ALTER TABLE ONLY public.post_tags ALTER COLUMN post_id SET (pg_attver=32217024);
ALTER TABLE ONLY public.post_tags ALTER COLUMN tag_id SET (pg_attver=32217024);


ALTER TABLE public.post_tags OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16410)
-- Name: posts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posts (
    id integer NOT NULL,
    author_id integer NOT NULL,
    category_id integer NOT NULL,
    body text,
    title character varying(200) NOT NULL,
    create_at timestamp without time zone DEFAULT now() NOT NULL,
    views integer DEFAULT 0 NOT NULL,
    published boolean DEFAULT false NOT NULL,
    CONSTRAINT posts_views_not_negative CHECK ((views >= 0))
);
ALTER TABLE ONLY public.posts ALTER COLUMN id SET (pg_attver=27161688);
ALTER TABLE ONLY public.posts ALTER COLUMN author_id SET (pg_attver=27161688);
ALTER TABLE ONLY public.posts ALTER COLUMN category_id SET (pg_attver=27161688);
ALTER TABLE ONLY public.posts ALTER COLUMN body SET (pg_attver=27161688);
ALTER TABLE ONLY public.posts ALTER COLUMN title SET (pg_attver=27161688);
ALTER TABLE ONLY public.posts ALTER COLUMN create_at SET (pg_attver=27161688);
ALTER TABLE ONLY public.posts ALTER COLUMN views SET (pg_attver=27246848);
ALTER TABLE ONLY public.posts ALTER COLUMN published SET (pg_attver=27334088);


ALTER TABLE public.posts OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16409)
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
-- TOC entry 3476 (class 0 OID 0)
-- Dependencies: 219
-- Name: posts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posts_id_seq OWNED BY public.posts.id;


--
-- TOC entry 222 (class 1259 OID 49154)
-- Name: tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tags (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    slug character varying(100) NOT NULL
);
ALTER TABLE ONLY public.tags ALTER COLUMN id SET (pg_attver=32066608);
ALTER TABLE ONLY public.tags ALTER COLUMN name SET (pg_attver=32066608);
ALTER TABLE ONLY public.tags ALTER COLUMN slug SET (pg_attver=32066608);


ALTER TABLE public.tags OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 49153)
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
-- TOC entry 3477 (class 0 OID 0)
-- Dependencies: 221
-- Name: tags_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tags_id_seq OWNED BY public.tags.id;


--
-- TOC entry 3286 (class 2604 OID 16394)
-- Name: authors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors ALTER COLUMN id SET DEFAULT nextval('public.authors_id_seq'::regclass);


--
-- TOC entry 3288 (class 2604 OID 16404)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 3289 (class 2604 OID 16413)
-- Name: posts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts ALTER COLUMN id SET DEFAULT nextval('public.posts_id_seq'::regclass);


--
-- TOC entry 3293 (class 2604 OID 49157)
-- Name: tags id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags ALTER COLUMN id SET DEFAULT nextval('public.tags_id_seq'::regclass);


--
-- TOC entry 3461 (class 0 OID 16391)
-- Dependencies: 216
-- Data for Name: authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.authors VALUES (1, 'Екатерина', 'test@mail.ru', true);
INSERT INTO public.authors VALUES (2, 'Алена', 'ds@mail.ru', true);
INSERT INTO public.authors VALUES (3, 'Марина', NULL, true);
INSERT INTO public.authors VALUES (4, 'Семеныч', 'semen@gmail.com', true);


--
-- TOC entry 3463 (class 0 OID 16401)
-- Dependencies: 218
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories VALUES (1, 'База Данных');
INSERT INTO public.categories VALUES (2, 'Новости');
INSERT INTO public.categories VALUES (3, 'Python');


--
-- TOC entry 3468 (class 0 OID 49163)
-- Dependencies: 223
-- Data for Name: post_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.post_tags VALUES (1, 1);
INSERT INTO public.post_tags VALUES (2, 2);
INSERT INTO public.post_tags VALUES (3, 3);
INSERT INTO public.post_tags VALUES (4, 2);


--
-- TOC entry 3465 (class 0 OID 16410)
-- Dependencies: 220
-- Data for Name: posts; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.posts VALUES (3, 1, 1, 'уроки', 'Postgres', '2026-11-18 17:53:34.640766', 300, false);
INSERT INTO public.posts VALUES (2, 2, 2, 'комедия', 'кино', '2026-11-18 17:53:34.640766', 150, true);
INSERT INTO public.posts VALUES (1, 1, 3, 'изучаем кортежи', 'кортежи', '2026-11-18 17:53:34.640766', 20, true);
INSERT INTO public.posts VALUES (4, 2, 3, 'мой 4 пост', 'Литература', '2026-11-21 11:38:44.707', 459, true);
INSERT INTO public.posts VALUES (5, 2, 3, 'изучаем массивы', 'массивы', '2026-12-05 22:20:09.287926', 40, false);
INSERT INTO public.posts VALUES (6, 1, 1, 'создание таблиц ', 'таблицы', '2026-12-05 22:20:09.287926', 70, false);
INSERT INTO public.posts VALUES (7, 2, 2, 'лучший сериал года', 'сериал', '2026-12-05 22:20:09.287926', 100, false);
INSERT INTO public.posts VALUES (9, 4, 3, 'изучаем замыкания и декораторы', 'замыкания и декораторы', '2026-12-05 22:35:41.914418', 210, true);
INSERT INTO public.posts VALUES (11, 4, 2, 'модули, импорты и окружения', 'модуль', '2026-12-05 23:31:29.849841', 210, false);


--
-- TOC entry 3467 (class 0 OID 49154)
-- Dependencies: 222
-- Data for Name: tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tags VALUES (1, 'Базы данных', 'databases');
INSERT INTO public.tags VALUES (2, 'Новости', 'news');
INSERT INTO public.tags VALUES (3, 'Python', 'python');


--
-- TOC entry 3478 (class 0 OID 0)
-- Dependencies: 215
-- Name: authors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.authors_id_seq', 5, true);


--
-- TOC entry 3479 (class 0 OID 0)
-- Dependencies: 217
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 3, true);


--
-- TOC entry 3480 (class 0 OID 0)
-- Dependencies: 219
-- Name: posts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posts_id_seq', 11, true);


--
-- TOC entry 3481 (class 0 OID 0)
-- Dependencies: 221
-- Name: tags_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tags_id_seq', 3, true);


--
-- TOC entry 3296 (class 2606 OID 49180)
-- Name: authors authors_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_email_unique UNIQUE (email);


--
-- TOC entry 3298 (class 2606 OID 16397)
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (id);


--
-- TOC entry 3300 (class 2606 OID 16399)
-- Name: authors authors_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_username_key UNIQUE (username);


--
-- TOC entry 3302 (class 2606 OID 16408)
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- TOC entry 3304 (class 2606 OID 16406)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 3312 (class 2606 OID 49167)
-- Name: post_tags post_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_tags
    ADD CONSTRAINT post_tags_pkey PRIMARY KEY (post_id, tag_id);


--
-- TOC entry 3306 (class 2606 OID 16418)
-- Name: posts posts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_pkey PRIMARY KEY (id);


--
-- TOC entry 3308 (class 2606 OID 49161)
-- Name: tags tags_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_name_key UNIQUE (name);


--
-- TOC entry 3310 (class 2606 OID 49159)
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- TOC entry 3315 (class 2606 OID 49168)
-- Name: post_tags post_tags_post_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_tags
    ADD CONSTRAINT post_tags_post_id_fkey FOREIGN KEY (post_id) REFERENCES public.posts(id) ON DELETE CASCADE;


--
-- TOC entry 3316 (class 2606 OID 49173)
-- Name: post_tags post_tags_tag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_tags
    ADD CONSTRAINT post_tags_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES public.tags(id) ON DELETE CASCADE;


--
-- TOC entry 3313 (class 2606 OID 16419)
-- Name: posts posts_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.authors(id);


--
-- TOC entry 3314 (class 2606 OID 16424)
-- Name: posts posts_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id);


-- Completed on 2026-12-05 23:46:21

--
-- PostgreSQL database dump complete
--

