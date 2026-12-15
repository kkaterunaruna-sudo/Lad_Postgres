--
-- PostgreSQL database dump
--

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 17.0

-- Started on 2026-12-15 20:44:16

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
-- TOC entry 3500 (class 0 OID 0)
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
-- TOC entry 3501 (class 0 OID 0)
-- Dependencies: 217
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 225 (class 1259 OID 65625)
-- Name: comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comments (
    id bigint NOT NULL,
    author_id bigint NOT NULL,
    body text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);
ALTER TABLE ONLY public.comments ALTER COLUMN id SET (pg_attver=38426112);
ALTER TABLE ONLY public.comments ALTER COLUMN author_id SET (pg_attver=38426112);
ALTER TABLE ONLY public.comments ALTER COLUMN body SET (pg_attver=38426112);
ALTER TABLE ONLY public.comments ALTER COLUMN created_at SET (pg_attver=38426112);


ALTER TABLE public.comments OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 65624)
-- Name: comments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comments_id_seq OWNER TO postgres;

--
-- TOC entry 3502 (class 0 OID 0)
-- Dependencies: 224
-- Name: comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comments_id_seq OWNED BY public.comments.id;


--
-- TOC entry 226 (class 1259 OID 65641)
-- Name: post_comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_comments (
    post_id bigint NOT NULL,
    comment_id bigint NOT NULL
);
ALTER TABLE ONLY public.post_comments ALTER COLUMN post_id SET (pg_attver=38585040);
ALTER TABLE ONLY public.post_comments ALTER COLUMN comment_id SET (pg_attver=38585040);


ALTER TABLE public.post_comments OWNER TO postgres;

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
    metadata jsonb,
    search_vector tsvector GENERATED ALWAYS AS (to_tsvector('russian'::regconfig, (((title)::text || ' '::text) || body))) STORED,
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
ALTER TABLE ONLY public.posts ALTER COLUMN metadata SET (pg_attver=38716960);
ALTER TABLE ONLY public.posts ALTER COLUMN search_vector SET (pg_attver=38753896);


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
-- TOC entry 3503 (class 0 OID 0)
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
-- TOC entry 3504 (class 0 OID 0)
-- Dependencies: 221
-- Name: tags_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tags_id_seq OWNED BY public.tags.id;


--
-- TOC entry 3295 (class 2604 OID 16394)
-- Name: authors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors ALTER COLUMN id SET DEFAULT nextval('public.authors_id_seq'::regclass);


--
-- TOC entry 3297 (class 2604 OID 16404)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 3304 (class 2604 OID 65628)
-- Name: comments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments ALTER COLUMN id SET DEFAULT nextval('public.comments_id_seq'::regclass);


--
-- TOC entry 3298 (class 2604 OID 16413)
-- Name: posts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts ALTER COLUMN id SET DEFAULT nextval('public.posts_id_seq'::regclass);


--
-- TOC entry 3303 (class 2604 OID 49157)
-- Name: tags id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags ALTER COLUMN id SET DEFAULT nextval('public.tags_id_seq'::regclass);


--
-- TOC entry 3484 (class 0 OID 16391)
-- Dependencies: 216
-- Data for Name: authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.authors VALUES (1, 'Екатерина', 'test@mail.ru', true);
INSERT INTO public.authors VALUES (2, 'Алена', 'ds@mail.ru', true);
INSERT INTO public.authors VALUES (3, 'Марина', NULL, true);
INSERT INTO public.authors VALUES (4, 'Семеныч', 'semen@gmail.com', true);


--
-- TOC entry 3486 (class 0 OID 16401)
-- Dependencies: 218
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories VALUES (1, 'База Данных');
INSERT INTO public.categories VALUES (2, 'Новости');
INSERT INTO public.categories VALUES (3, 'Python');
INSERT INTO public.categories VALUES (4, 'Психология');
INSERT INTO public.categories VALUES (5, 'Логика');


--
-- TOC entry 3493 (class 0 OID 65625)
-- Dependencies: 225
-- Data for Name: comments; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.comments VALUES (11, 1, 'Отличная статья, спасибо!', '2026-12-04 16:58:45.523205+00');
INSERT INTO public.comments VALUES (12, 2, 'Не совсем согласен с третьим пунктом.', '2026-12-05 16:58:45.523205+00');
INSERT INTO public.comments VALUES (13, 3, 'А где примеры кода?', '2026-12-05 16:58:45.523205+00');
INSERT INTO public.comments VALUES (14, 1, 'Полезно, сохранил в закладки.', '2026-12-06 16:58:45.523205+00');
INSERT INTO public.comments VALUES (15, 4, 'Спасибо за разбор, очень понятно.', '2026-12-07 16:58:45.523205+00');
INSERT INTO public.comments VALUES (16, 4, 'А будет продолжение?', '2026-12-07 16:58:45.523205+00');
INSERT INTO public.comments VALUES (17, 2, 'Ссылка в конце статьи битая.', '2026-12-08 16:58:45.523205+00');
INSERT INTO public.comments VALUES (18, 3, 'Подтверждаю — работает.', '2026-12-09 04:58:45.523205+00');
INSERT INTO public.comments VALUES (19, 4, 'Автор, добавь ещё про индексы.', '2026-12-09 10:58:45.523205+00');
INSERT INTO public.comments VALUES (20, 1, 'Хороший пример с CTE.', '2026-12-09 14:58:45.523205+00');


--
-- TOC entry 3494 (class 0 OID 65641)
-- Dependencies: 226
-- Data for Name: post_comments; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.post_comments VALUES (1, 11);
INSERT INTO public.post_comments VALUES (1, 12);
INSERT INTO public.post_comments VALUES (1, 13);
INSERT INTO public.post_comments VALUES (2, 14);
INSERT INTO public.post_comments VALUES (2, 15);
INSERT INTO public.post_comments VALUES (3, 16);
INSERT INTO public.post_comments VALUES (3, 17);
INSERT INTO public.post_comments VALUES (4, 18);
INSERT INTO public.post_comments VALUES (4, 19);
INSERT INTO public.post_comments VALUES (4, 20);


--
-- TOC entry 3491 (class 0 OID 49163)
-- Dependencies: 223
-- Data for Name: post_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.post_tags VALUES (1, 1);
INSERT INTO public.post_tags VALUES (2, 2);
INSERT INTO public.post_tags VALUES (3, 3);
INSERT INTO public.post_tags VALUES (4, 2);


--
-- TOC entry 3488 (class 0 OID 16410)
-- Dependencies: 220
-- Data for Name: posts; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.posts VALUES (3, 1, 1, 'уроки', 'Postgres', '2026-11-18 17:53:34.640766', 300, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (2, 2, 2, 'комедия', 'кино', '2026-11-18 17:53:34.640766', 150, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (4, 2, 3, 'мой 4 пост', 'Литература', '2026-11-21 11:38:44.707', 459, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (5, 2, 3, 'изучаем массивы', 'массивы', '2026-12-05 22:20:09.287926', 40, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (6, 1, 1, 'создание таблиц ', 'таблицы', '2026-12-05 22:20:09.287926', 70, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (7, 2, 2, 'лучший сериал года', 'сериал', '2026-12-05 22:20:09.287926', 100, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (11, 4, 2, 'модули, импорты и окружения', 'модуль', '2026-12-05 23:31:29.849841', 210, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (9, 4, 3, 'изучаем замыкания и декораторы', '', '2026-12-05 22:35:41.914418', 210, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (12, 1, 2, 'Что такое математика', 'Математика', '2026-12-13 16:44:01.942386', 100, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (13, 1, 2, 'Математика это наука', ' Высшая математика', '2026-12-13 17:23:59.839025', 150, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (14, 1, 2, 'Это разделы математики в школе', ' Алгебра и геометрия', '2026-12-13 17:23:59.839025', 80, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (15, 1, 2, 'Физика связана с математикой', ' Физика ', '2026-12-13 17:23:59.839025', 300, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1, 1, 3, 'изучаем кортежи', 'кортежи', '2026-11-18 17:53:34.640766', 20, true, '{"цвет": "зеленый", "важность": "первая"}', DEFAULT);
INSERT INTO public.posts VALUES (16, 1, 3, 'Посты о практике на языке Python', 'Практика', '2026-12-14 18:05:33.444565', 1000, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (17, 2, 4, 'Пост о нейропсихологии', 'Практическая нейропсихология', '2026-12-14 18:05:33.444565', 666, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (18, 3, 4, 'Нет поста лучше по психологии', 'Психология', '2026-12-14 18:05:33.444565', 98, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (19, 1, 1, 'Много постов теории о Базе данных', 'Теория', '2026-12-14 18:05:33.444565', 100, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (20, 2, 5, 'Много постов по логике', 'Логика', '2026-12-14 18:05:33.444565', 179, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (21, 1, 3, 'Посты о практике на языке Python', 'Практика о постах ', '2026-12-14 19:44:18.564613', 1000, true, NULL, DEFAULT);
INSERT INTO public.posts VALUES (28, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 1.', 'Сгенерированный пост 1', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (29, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 2.', 'Сгенерированный пост 2', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (30, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 3.', 'Сгенерированный пост 3', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (31, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 4.', 'Сгенерированный пост 4', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (32, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 5.', 'Сгенерированный пост 5', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (33, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 6.', 'Сгенерированный пост 6', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (34, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 7.', 'Сгенерированный пост 7', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (35, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 8.', 'Сгенерированный пост 8', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (36, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 9.', 'Сгенерированный пост 9', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (37, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 10.', 'Сгенерированный пост 10', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (38, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 11.', 'Сгенерированный пост 11', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (39, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 12.', 'Сгенерированный пост 12', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (40, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 13.', 'Сгенерированный пост 13', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (41, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 14.', 'Сгенерированный пост 14', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (42, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 15.', 'Сгенерированный пост 15', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (43, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 16.', 'Сгенерированный пост 16', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (44, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 17.', 'Сгенерированный пост 17', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (45, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 18.', 'Сгенерированный пост 18', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (46, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 19.', 'Сгенерированный пост 19', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (47, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 20.', 'Сгенерированный пост 20', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (48, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 21.', 'Сгенерированный пост 21', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (49, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 22.', 'Сгенерированный пост 22', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (50, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 23.', 'Сгенерированный пост 23', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (51, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 24.', 'Сгенерированный пост 24', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (52, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 25.', 'Сгенерированный пост 25', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (53, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 26.', 'Сгенерированный пост 26', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (54, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 27.', 'Сгенерированный пост 27', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (55, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 28.', 'Сгенерированный пост 28', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (56, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 29.', 'Сгенерированный пост 29', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (57, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 30.', 'Сгенерированный пост 30', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (58, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 31.', 'Сгенерированный пост 31', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (59, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 32.', 'Сгенерированный пост 32', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (60, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 33.', 'Сгенерированный пост 33', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (61, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 34.', 'Сгенерированный пост 34', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (62, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 35.', 'Сгенерированный пост 35', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (63, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 36.', 'Сгенерированный пост 36', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (64, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 37.', 'Сгенерированный пост 37', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (65, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 38.', 'Сгенерированный пост 38', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (66, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 39.', 'Сгенерированный пост 39', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (67, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 40.', 'Сгенерированный пост 40', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (68, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 41.', 'Сгенерированный пост 41', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (69, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 42.', 'Сгенерированный пост 42', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (70, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 43.', 'Сгенерированный пост 43', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (71, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 44.', 'Сгенерированный пост 44', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (72, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 45.', 'Сгенерированный пост 45', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (73, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 46.', 'Сгенерированный пост 46', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (74, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 47.', 'Сгенерированный пост 47', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (75, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 48.', 'Сгенерированный пост 48', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (76, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 49.', 'Сгенерированный пост 49', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (96, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 69.', 'Сгенерированный пост 69', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (77, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 50.', 'Сгенерированный пост 50', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (78, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 51.', 'Сгенерированный пост 51', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (79, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 52.', 'Сгенерированный пост 52', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (80, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 53.', 'Сгенерированный пост 53', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (81, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 54.', 'Сгенерированный пост 54', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (82, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 55.', 'Сгенерированный пост 55', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (83, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 56.', 'Сгенерированный пост 56', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (84, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 57.', 'Сгенерированный пост 57', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (85, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 58.', 'Сгенерированный пост 58', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (86, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 59.', 'Сгенерированный пост 59', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (87, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 60.', 'Сгенерированный пост 60', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (88, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 61.', 'Сгенерированный пост 61', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (89, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 62.', 'Сгенерированный пост 62', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (90, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 63.', 'Сгенерированный пост 63', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (91, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 64.', 'Сгенерированный пост 64', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (92, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 65.', 'Сгенерированный пост 65', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (93, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 66.', 'Сгенерированный пост 66', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (94, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 67.', 'Сгенерированный пост 67', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (95, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 68.', 'Сгенерированный пост 68', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (97, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 70.', 'Сгенерированный пост 70', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (98, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 71.', 'Сгенерированный пост 71', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (99, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 72.', 'Сгенерированный пост 72', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (100, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 73.', 'Сгенерированный пост 73', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (101, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 74.', 'Сгенерированный пост 74', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (102, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 75.', 'Сгенерированный пост 75', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (103, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 76.', 'Сгенерированный пост 76', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (104, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 77.', 'Сгенерированный пост 77', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (105, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 78.', 'Сгенерированный пост 78', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (106, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 79.', 'Сгенерированный пост 79', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (107, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 80.', 'Сгенерированный пост 80', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (108, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 81.', 'Сгенерированный пост 81', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (109, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 82.', 'Сгенерированный пост 82', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (110, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 83.', 'Сгенерированный пост 83', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (111, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 84.', 'Сгенерированный пост 84', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (112, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 85.', 'Сгенерированный пост 85', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (113, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 86.', 'Сгенерированный пост 86', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (114, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 87.', 'Сгенерированный пост 87', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (115, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 88.', 'Сгенерированный пост 88', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (116, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 89.', 'Сгенерированный пост 89', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (117, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 90.', 'Сгенерированный пост 90', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (118, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 91.', 'Сгенерированный пост 91', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (119, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 92.', 'Сгенерированный пост 92', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (120, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 93.', 'Сгенерированный пост 93', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (121, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 94.', 'Сгенерированный пост 94', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (122, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 95.', 'Сгенерированный пост 95', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (123, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 96.', 'Сгенерированный пост 96', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (124, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 97.', 'Сгенерированный пост 97', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (125, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 98.', 'Сгенерированный пост 98', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (126, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 99.', 'Сгенерированный пост 99', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (127, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 100.', 'Сгенерированный пост 100', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (128, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 101.', 'Сгенерированный пост 101', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (129, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 102.', 'Сгенерированный пост 102', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (130, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 103.', 'Сгенерированный пост 103', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (131, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 104.', 'Сгенерированный пост 104', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (132, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 105.', 'Сгенерированный пост 105', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (133, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 106.', 'Сгенерированный пост 106', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (134, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 107.', 'Сгенерированный пост 107', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (135, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 108.', 'Сгенерированный пост 108', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (136, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 109.', 'Сгенерированный пост 109', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (137, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 110.', 'Сгенерированный пост 110', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (138, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 111.', 'Сгенерированный пост 111', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (139, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 112.', 'Сгенерированный пост 112', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (140, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 113.', 'Сгенерированный пост 113', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (141, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 114.', 'Сгенерированный пост 114', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (142, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 115.', 'Сгенерированный пост 115', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (143, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 116.', 'Сгенерированный пост 116', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (144, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 117.', 'Сгенерированный пост 117', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (145, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 118.', 'Сгенерированный пост 118', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (146, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 119.', 'Сгенерированный пост 119', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (147, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 120.', 'Сгенерированный пост 120', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (148, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 121.', 'Сгенерированный пост 121', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (149, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 122.', 'Сгенерированный пост 122', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (150, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 123.', 'Сгенерированный пост 123', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (151, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 124.', 'Сгенерированный пост 124', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (152, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 125.', 'Сгенерированный пост 125', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (153, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 126.', 'Сгенерированный пост 126', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (154, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 127.', 'Сгенерированный пост 127', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (155, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 128.', 'Сгенерированный пост 128', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (156, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 129.', 'Сгенерированный пост 129', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (157, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 130.', 'Сгенерированный пост 130', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (158, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 131.', 'Сгенерированный пост 131', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (159, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 132.', 'Сгенерированный пост 132', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (160, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 133.', 'Сгенерированный пост 133', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (161, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 134.', 'Сгенерированный пост 134', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (162, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 135.', 'Сгенерированный пост 135', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (163, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 136.', 'Сгенерированный пост 136', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (164, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 137.', 'Сгенерированный пост 137', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (165, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 138.', 'Сгенерированный пост 138', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (166, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 139.', 'Сгенерированный пост 139', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (167, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 140.', 'Сгенерированный пост 140', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (168, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 141.', 'Сгенерированный пост 141', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (169, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 142.', 'Сгенерированный пост 142', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (170, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 143.', 'Сгенерированный пост 143', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (171, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 144.', 'Сгенерированный пост 144', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (172, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 145.', 'Сгенерированный пост 145', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (173, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 146.', 'Сгенерированный пост 146', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (174, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 147.', 'Сгенерированный пост 147', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (175, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 148.', 'Сгенерированный пост 148', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (176, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 149.', 'Сгенерированный пост 149', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (177, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 150.', 'Сгенерированный пост 150', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (178, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 151.', 'Сгенерированный пост 151', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (179, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 152.', 'Сгенерированный пост 152', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (180, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 153.', 'Сгенерированный пост 153', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (181, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 154.', 'Сгенерированный пост 154', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (182, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 155.', 'Сгенерированный пост 155', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (183, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 156.', 'Сгенерированный пост 156', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (184, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 157.', 'Сгенерированный пост 157', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (185, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 158.', 'Сгенерированный пост 158', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (186, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 159.', 'Сгенерированный пост 159', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (187, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 160.', 'Сгенерированный пост 160', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (188, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 161.', 'Сгенерированный пост 161', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (189, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 162.', 'Сгенерированный пост 162', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (190, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 163.', 'Сгенерированный пост 163', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (191, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 164.', 'Сгенерированный пост 164', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (192, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 165.', 'Сгенерированный пост 165', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (193, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 166.', 'Сгенерированный пост 166', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (194, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 167.', 'Сгенерированный пост 167', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (195, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 168.', 'Сгенерированный пост 168', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (196, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 169.', 'Сгенерированный пост 169', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (197, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 170.', 'Сгенерированный пост 170', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (198, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 171.', 'Сгенерированный пост 171', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (199, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 172.', 'Сгенерированный пост 172', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (200, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 173.', 'Сгенерированный пост 173', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (201, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 174.', 'Сгенерированный пост 174', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (202, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 175.', 'Сгенерированный пост 175', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (203, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 176.', 'Сгенерированный пост 176', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (204, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 177.', 'Сгенерированный пост 177', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (205, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 178.', 'Сгенерированный пост 178', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (206, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 179.', 'Сгенерированный пост 179', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (207, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 180.', 'Сгенерированный пост 180', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (208, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 181.', 'Сгенерированный пост 181', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (209, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 182.', 'Сгенерированный пост 182', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (210, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 183.', 'Сгенерированный пост 183', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (211, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 184.', 'Сгенерированный пост 184', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (212, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 185.', 'Сгенерированный пост 185', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (213, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 186.', 'Сгенерированный пост 186', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (214, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 187.', 'Сгенерированный пост 187', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (215, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 188.', 'Сгенерированный пост 188', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (216, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 189.', 'Сгенерированный пост 189', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (217, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 190.', 'Сгенерированный пост 190', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (218, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 191.', 'Сгенерированный пост 191', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (219, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 192.', 'Сгенерированный пост 192', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (220, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 193.', 'Сгенерированный пост 193', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (221, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 194.', 'Сгенерированный пост 194', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (222, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 195.', 'Сгенерированный пост 195', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (223, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 196.', 'Сгенерированный пост 196', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (224, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 197.', 'Сгенерированный пост 197', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (225, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 198.', 'Сгенерированный пост 198', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (226, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 199.', 'Сгенерированный пост 199', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (227, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 200.', 'Сгенерированный пост 200', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (228, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 201.', 'Сгенерированный пост 201', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (229, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 202.', 'Сгенерированный пост 202', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (230, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 203.', 'Сгенерированный пост 203', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (231, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 204.', 'Сгенерированный пост 204', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (232, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 205.', 'Сгенерированный пост 205', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (233, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 206.', 'Сгенерированный пост 206', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (234, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 207.', 'Сгенерированный пост 207', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (235, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 208.', 'Сгенерированный пост 208', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (236, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 209.', 'Сгенерированный пост 209', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (237, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 210.', 'Сгенерированный пост 210', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (238, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 211.', 'Сгенерированный пост 211', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (239, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 212.', 'Сгенерированный пост 212', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (240, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 213.', 'Сгенерированный пост 213', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (241, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 214.', 'Сгенерированный пост 214', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (242, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 215.', 'Сгенерированный пост 215', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (243, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 216.', 'Сгенерированный пост 216', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (244, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 217.', 'Сгенерированный пост 217', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (245, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 218.', 'Сгенерированный пост 218', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (246, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 219.', 'Сгенерированный пост 219', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (247, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 220.', 'Сгенерированный пост 220', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (248, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 221.', 'Сгенерированный пост 221', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (249, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 222.', 'Сгенерированный пост 222', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (250, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 223.', 'Сгенерированный пост 223', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (251, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 224.', 'Сгенерированный пост 224', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (252, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 225.', 'Сгенерированный пост 225', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (253, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 226.', 'Сгенерированный пост 226', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (254, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 227.', 'Сгенерированный пост 227', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (255, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 228.', 'Сгенерированный пост 228', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (256, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 229.', 'Сгенерированный пост 229', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (257, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 230.', 'Сгенерированный пост 230', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (258, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 231.', 'Сгенерированный пост 231', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (259, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 232.', 'Сгенерированный пост 232', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (260, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 233.', 'Сгенерированный пост 233', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (261, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 234.', 'Сгенерированный пост 234', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (262, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 235.', 'Сгенерированный пост 235', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (263, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 236.', 'Сгенерированный пост 236', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (264, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 237.', 'Сгенерированный пост 237', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (265, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 238.', 'Сгенерированный пост 238', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (266, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 239.', 'Сгенерированный пост 239', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (267, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 240.', 'Сгенерированный пост 240', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (268, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 241.', 'Сгенерированный пост 241', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (269, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 242.', 'Сгенерированный пост 242', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (270, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 243.', 'Сгенерированный пост 243', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (271, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 244.', 'Сгенерированный пост 244', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (272, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 245.', 'Сгенерированный пост 245', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (273, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 246.', 'Сгенерированный пост 246', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (274, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 247.', 'Сгенерированный пост 247', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (275, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 248.', 'Сгенерированный пост 248', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (276, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 249.', 'Сгенерированный пост 249', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (277, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 250.', 'Сгенерированный пост 250', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (278, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 251.', 'Сгенерированный пост 251', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (279, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 252.', 'Сгенерированный пост 252', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (280, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 253.', 'Сгенерированный пост 253', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (281, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 254.', 'Сгенерированный пост 254', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (282, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 255.', 'Сгенерированный пост 255', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (283, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 256.', 'Сгенерированный пост 256', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (284, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 257.', 'Сгенерированный пост 257', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (285, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 258.', 'Сгенерированный пост 258', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (286, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 259.', 'Сгенерированный пост 259', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (287, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 260.', 'Сгенерированный пост 260', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (288, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 261.', 'Сгенерированный пост 261', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (289, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 262.', 'Сгенерированный пост 262', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (290, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 263.', 'Сгенерированный пост 263', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (291, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 264.', 'Сгенерированный пост 264', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (292, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 265.', 'Сгенерированный пост 265', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (293, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 266.', 'Сгенерированный пост 266', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (294, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 267.', 'Сгенерированный пост 267', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (295, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 268.', 'Сгенерированный пост 268', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (296, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 269.', 'Сгенерированный пост 269', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (297, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 270.', 'Сгенерированный пост 270', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (298, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 271.', 'Сгенерированный пост 271', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (299, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 272.', 'Сгенерированный пост 272', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (300, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 273.', 'Сгенерированный пост 273', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (301, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 274.', 'Сгенерированный пост 274', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (302, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 275.', 'Сгенерированный пост 275', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (303, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 276.', 'Сгенерированный пост 276', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (304, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 277.', 'Сгенерированный пост 277', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (305, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 278.', 'Сгенерированный пост 278', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (306, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 279.', 'Сгенерированный пост 279', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (307, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 280.', 'Сгенерированный пост 280', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (308, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 281.', 'Сгенерированный пост 281', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (309, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 282.', 'Сгенерированный пост 282', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (310, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 283.', 'Сгенерированный пост 283', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (311, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 284.', 'Сгенерированный пост 284', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (312, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 285.', 'Сгенерированный пост 285', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (313, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 286.', 'Сгенерированный пост 286', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (314, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 287.', 'Сгенерированный пост 287', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (315, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 288.', 'Сгенерированный пост 288', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (316, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 289.', 'Сгенерированный пост 289', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (317, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 290.', 'Сгенерированный пост 290', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (318, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 291.', 'Сгенерированный пост 291', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (319, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 292.', 'Сгенерированный пост 292', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (320, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 293.', 'Сгенерированный пост 293', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (321, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 294.', 'Сгенерированный пост 294', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (322, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 295.', 'Сгенерированный пост 295', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (323, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 296.', 'Сгенерированный пост 296', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (324, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 297.', 'Сгенерированный пост 297', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (325, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 298.', 'Сгенерированный пост 298', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (326, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 299.', 'Сгенерированный пост 299', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (327, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 300.', 'Сгенерированный пост 300', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (328, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 301.', 'Сгенерированный пост 301', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (329, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 302.', 'Сгенерированный пост 302', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (330, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 303.', 'Сгенерированный пост 303', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (331, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 304.', 'Сгенерированный пост 304', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (332, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 305.', 'Сгенерированный пост 305', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (333, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 306.', 'Сгенерированный пост 306', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (334, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 307.', 'Сгенерированный пост 307', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (335, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 308.', 'Сгенерированный пост 308', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (336, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 309.', 'Сгенерированный пост 309', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (337, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 310.', 'Сгенерированный пост 310', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (338, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 311.', 'Сгенерированный пост 311', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (339, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 312.', 'Сгенерированный пост 312', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (340, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 313.', 'Сгенерированный пост 313', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (341, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 314.', 'Сгенерированный пост 314', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (342, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 315.', 'Сгенерированный пост 315', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (343, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 316.', 'Сгенерированный пост 316', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (344, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 317.', 'Сгенерированный пост 317', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (345, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 318.', 'Сгенерированный пост 318', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (346, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 319.', 'Сгенерированный пост 319', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (347, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 320.', 'Сгенерированный пост 320', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (348, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 321.', 'Сгенерированный пост 321', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (349, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 322.', 'Сгенерированный пост 322', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (350, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 323.', 'Сгенерированный пост 323', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (351, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 324.', 'Сгенерированный пост 324', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (352, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 325.', 'Сгенерированный пост 325', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (353, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 326.', 'Сгенерированный пост 326', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (354, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 327.', 'Сгенерированный пост 327', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (355, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 328.', 'Сгенерированный пост 328', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (356, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 329.', 'Сгенерированный пост 329', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (357, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 330.', 'Сгенерированный пост 330', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (358, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 331.', 'Сгенерированный пост 331', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (359, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 332.', 'Сгенерированный пост 332', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (360, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 333.', 'Сгенерированный пост 333', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (361, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 334.', 'Сгенерированный пост 334', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (362, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 335.', 'Сгенерированный пост 335', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (363, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 336.', 'Сгенерированный пост 336', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (364, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 337.', 'Сгенерированный пост 337', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (365, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 338.', 'Сгенерированный пост 338', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (366, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 339.', 'Сгенерированный пост 339', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (367, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 340.', 'Сгенерированный пост 340', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (368, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 341.', 'Сгенерированный пост 341', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (369, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 342.', 'Сгенерированный пост 342', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (370, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 343.', 'Сгенерированный пост 343', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (371, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 344.', 'Сгенерированный пост 344', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (372, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 345.', 'Сгенерированный пост 345', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (373, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 346.', 'Сгенерированный пост 346', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (374, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 347.', 'Сгенерированный пост 347', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (375, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 348.', 'Сгенерированный пост 348', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (376, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 349.', 'Сгенерированный пост 349', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (377, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 350.', 'Сгенерированный пост 350', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (378, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 351.', 'Сгенерированный пост 351', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (379, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 352.', 'Сгенерированный пост 352', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (380, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 353.', 'Сгенерированный пост 353', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (381, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 354.', 'Сгенерированный пост 354', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (382, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 355.', 'Сгенерированный пост 355', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (383, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 356.', 'Сгенерированный пост 356', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (384, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 357.', 'Сгенерированный пост 357', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (385, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 358.', 'Сгенерированный пост 358', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (386, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 359.', 'Сгенерированный пост 359', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (387, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 360.', 'Сгенерированный пост 360', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (388, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 361.', 'Сгенерированный пост 361', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (389, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 362.', 'Сгенерированный пост 362', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (390, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 363.', 'Сгенерированный пост 363', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (391, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 364.', 'Сгенерированный пост 364', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (392, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 365.', 'Сгенерированный пост 365', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (393, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 366.', 'Сгенерированный пост 366', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (394, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 367.', 'Сгенерированный пост 367', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (395, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 368.', 'Сгенерированный пост 368', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (396, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 369.', 'Сгенерированный пост 369', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (397, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 370.', 'Сгенерированный пост 370', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (398, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 371.', 'Сгенерированный пост 371', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (399, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 372.', 'Сгенерированный пост 372', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (400, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 373.', 'Сгенерированный пост 373', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (401, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 374.', 'Сгенерированный пост 374', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (402, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 375.', 'Сгенерированный пост 375', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (403, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 376.', 'Сгенерированный пост 376', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (404, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 377.', 'Сгенерированный пост 377', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (405, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 378.', 'Сгенерированный пост 378', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (406, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 379.', 'Сгенерированный пост 379', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (407, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 380.', 'Сгенерированный пост 380', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (408, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 381.', 'Сгенерированный пост 381', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (409, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 382.', 'Сгенерированный пост 382', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (410, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 383.', 'Сгенерированный пост 383', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (411, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 384.', 'Сгенерированный пост 384', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (412, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 385.', 'Сгенерированный пост 385', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (413, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 386.', 'Сгенерированный пост 386', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (414, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 387.', 'Сгенерированный пост 387', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (415, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 388.', 'Сгенерированный пост 388', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (416, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 389.', 'Сгенерированный пост 389', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (417, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 390.', 'Сгенерированный пост 390', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (418, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 391.', 'Сгенерированный пост 391', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (419, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 392.', 'Сгенерированный пост 392', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (420, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 393.', 'Сгенерированный пост 393', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (421, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 394.', 'Сгенерированный пост 394', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (422, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 395.', 'Сгенерированный пост 395', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (423, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 396.', 'Сгенерированный пост 396', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (424, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 397.', 'Сгенерированный пост 397', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (425, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 398.', 'Сгенерированный пост 398', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (426, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 399.', 'Сгенерированный пост 399', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (427, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 400.', 'Сгенерированный пост 400', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (428, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 401.', 'Сгенерированный пост 401', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (429, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 402.', 'Сгенерированный пост 402', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (430, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 403.', 'Сгенерированный пост 403', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (431, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 404.', 'Сгенерированный пост 404', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (432, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 405.', 'Сгенерированный пост 405', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (433, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 406.', 'Сгенерированный пост 406', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (434, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 407.', 'Сгенерированный пост 407', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (435, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 408.', 'Сгенерированный пост 408', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (436, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 409.', 'Сгенерированный пост 409', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (437, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 410.', 'Сгенерированный пост 410', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (438, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 411.', 'Сгенерированный пост 411', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (439, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 412.', 'Сгенерированный пост 412', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (440, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 413.', 'Сгенерированный пост 413', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (441, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 414.', 'Сгенерированный пост 414', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (442, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 415.', 'Сгенерированный пост 415', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (443, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 416.', 'Сгенерированный пост 416', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (444, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 417.', 'Сгенерированный пост 417', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (445, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 418.', 'Сгенерированный пост 418', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (446, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 419.', 'Сгенерированный пост 419', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (447, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 420.', 'Сгенерированный пост 420', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (448, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 421.', 'Сгенерированный пост 421', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (449, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 422.', 'Сгенерированный пост 422', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (450, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 423.', 'Сгенерированный пост 423', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (451, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 424.', 'Сгенерированный пост 424', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (452, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 425.', 'Сгенерированный пост 425', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (453, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 426.', 'Сгенерированный пост 426', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (454, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 427.', 'Сгенерированный пост 427', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (455, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 428.', 'Сгенерированный пост 428', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (456, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 429.', 'Сгенерированный пост 429', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (457, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 430.', 'Сгенерированный пост 430', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (458, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 431.', 'Сгенерированный пост 431', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (459, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 432.', 'Сгенерированный пост 432', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (460, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 433.', 'Сгенерированный пост 433', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (461, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 434.', 'Сгенерированный пост 434', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (462, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 435.', 'Сгенерированный пост 435', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (463, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 436.', 'Сгенерированный пост 436', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (464, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 437.', 'Сгенерированный пост 437', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (465, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 438.', 'Сгенерированный пост 438', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (466, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 439.', 'Сгенерированный пост 439', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (467, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 440.', 'Сгенерированный пост 440', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (468, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 441.', 'Сгенерированный пост 441', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (469, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 442.', 'Сгенерированный пост 442', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (470, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 443.', 'Сгенерированный пост 443', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (471, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 444.', 'Сгенерированный пост 444', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (472, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 445.', 'Сгенерированный пост 445', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (473, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 446.', 'Сгенерированный пост 446', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (474, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 447.', 'Сгенерированный пост 447', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (475, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 448.', 'Сгенерированный пост 448', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (476, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 449.', 'Сгенерированный пост 449', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (477, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 450.', 'Сгенерированный пост 450', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (478, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 451.', 'Сгенерированный пост 451', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (479, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 452.', 'Сгенерированный пост 452', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (480, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 453.', 'Сгенерированный пост 453', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (481, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 454.', 'Сгенерированный пост 454', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (482, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 455.', 'Сгенерированный пост 455', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (483, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 456.', 'Сгенерированный пост 456', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (484, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 457.', 'Сгенерированный пост 457', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (485, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 458.', 'Сгенерированный пост 458', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (486, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 459.', 'Сгенерированный пост 459', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (487, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 460.', 'Сгенерированный пост 460', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (488, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 461.', 'Сгенерированный пост 461', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (489, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 462.', 'Сгенерированный пост 462', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (490, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 463.', 'Сгенерированный пост 463', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (491, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 464.', 'Сгенерированный пост 464', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (492, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 465.', 'Сгенерированный пост 465', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (493, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 466.', 'Сгенерированный пост 466', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (494, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 467.', 'Сгенерированный пост 467', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (495, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 468.', 'Сгенерированный пост 468', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (496, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 469.', 'Сгенерированный пост 469', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (497, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 470.', 'Сгенерированный пост 470', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (498, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 471.', 'Сгенерированный пост 471', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (499, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 472.', 'Сгенерированный пост 472', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (500, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 473.', 'Сгенерированный пост 473', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (501, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 474.', 'Сгенерированный пост 474', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (502, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 475.', 'Сгенерированный пост 475', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (503, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 476.', 'Сгенерированный пост 476', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (504, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 477.', 'Сгенерированный пост 477', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (505, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 478.', 'Сгенерированный пост 478', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (506, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 479.', 'Сгенерированный пост 479', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (507, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 480.', 'Сгенерированный пост 480', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (508, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 481.', 'Сгенерированный пост 481', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (509, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 482.', 'Сгенерированный пост 482', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (510, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 483.', 'Сгенерированный пост 483', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (511, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 484.', 'Сгенерированный пост 484', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (512, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 485.', 'Сгенерированный пост 485', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (513, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 486.', 'Сгенерированный пост 486', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (514, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 487.', 'Сгенерированный пост 487', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (515, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 488.', 'Сгенерированный пост 488', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (516, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 489.', 'Сгенерированный пост 489', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (517, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 490.', 'Сгенерированный пост 490', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (518, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 491.', 'Сгенерированный пост 491', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (519, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 492.', 'Сгенерированный пост 492', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (520, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 493.', 'Сгенерированный пост 493', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (521, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 494.', 'Сгенерированный пост 494', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (522, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 495.', 'Сгенерированный пост 495', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (523, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 496.', 'Сгенерированный пост 496', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (524, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 497.', 'Сгенерированный пост 497', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (525, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 498.', 'Сгенерированный пост 498', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (526, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 499.', 'Сгенерированный пост 499', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (527, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 500.', 'Сгенерированный пост 500', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (528, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 501.', 'Сгенерированный пост 501', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (529, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 502.', 'Сгенерированный пост 502', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (530, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 503.', 'Сгенерированный пост 503', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (531, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 504.', 'Сгенерированный пост 504', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (532, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 505.', 'Сгенерированный пост 505', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (533, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 506.', 'Сгенерированный пост 506', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (534, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 507.', 'Сгенерированный пост 507', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (535, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 508.', 'Сгенерированный пост 508', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (536, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 509.', 'Сгенерированный пост 509', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (537, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 510.', 'Сгенерированный пост 510', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (538, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 511.', 'Сгенерированный пост 511', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (539, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 512.', 'Сгенерированный пост 512', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (540, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 513.', 'Сгенерированный пост 513', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (541, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 514.', 'Сгенерированный пост 514', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (542, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 515.', 'Сгенерированный пост 515', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (543, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 516.', 'Сгенерированный пост 516', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (544, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 517.', 'Сгенерированный пост 517', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (545, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 518.', 'Сгенерированный пост 518', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (546, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 519.', 'Сгенерированный пост 519', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (547, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 520.', 'Сгенерированный пост 520', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (548, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 521.', 'Сгенерированный пост 521', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (549, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 522.', 'Сгенерированный пост 522', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (550, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 523.', 'Сгенерированный пост 523', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (551, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 524.', 'Сгенерированный пост 524', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (552, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 525.', 'Сгенерированный пост 525', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (553, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 526.', 'Сгенерированный пост 526', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (554, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 527.', 'Сгенерированный пост 527', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (555, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 528.', 'Сгенерированный пост 528', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (556, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 529.', 'Сгенерированный пост 529', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (557, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 530.', 'Сгенерированный пост 530', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (558, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 531.', 'Сгенерированный пост 531', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (559, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 532.', 'Сгенерированный пост 532', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (560, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 533.', 'Сгенерированный пост 533', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (561, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 534.', 'Сгенерированный пост 534', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (562, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 535.', 'Сгенерированный пост 535', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (563, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 536.', 'Сгенерированный пост 536', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (564, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 537.', 'Сгенерированный пост 537', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (565, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 538.', 'Сгенерированный пост 538', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (566, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 539.', 'Сгенерированный пост 539', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (567, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 540.', 'Сгенерированный пост 540', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (568, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 541.', 'Сгенерированный пост 541', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (569, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 542.', 'Сгенерированный пост 542', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (570, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 543.', 'Сгенерированный пост 543', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (571, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 544.', 'Сгенерированный пост 544', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (572, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 545.', 'Сгенерированный пост 545', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (573, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 546.', 'Сгенерированный пост 546', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (574, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 547.', 'Сгенерированный пост 547', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (575, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 548.', 'Сгенерированный пост 548', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (576, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 549.', 'Сгенерированный пост 549', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (577, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 550.', 'Сгенерированный пост 550', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (578, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 551.', 'Сгенерированный пост 551', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (579, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 552.', 'Сгенерированный пост 552', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (580, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 553.', 'Сгенерированный пост 553', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (581, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 554.', 'Сгенерированный пост 554', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (582, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 555.', 'Сгенерированный пост 555', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (583, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 556.', 'Сгенерированный пост 556', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (584, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 557.', 'Сгенерированный пост 557', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (585, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 558.', 'Сгенерированный пост 558', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (586, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 559.', 'Сгенерированный пост 559', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (587, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 560.', 'Сгенерированный пост 560', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (588, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 561.', 'Сгенерированный пост 561', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (589, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 562.', 'Сгенерированный пост 562', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (590, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 563.', 'Сгенерированный пост 563', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (591, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 564.', 'Сгенерированный пост 564', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (592, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 565.', 'Сгенерированный пост 565', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (593, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 566.', 'Сгенерированный пост 566', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (594, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 567.', 'Сгенерированный пост 567', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (595, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 568.', 'Сгенерированный пост 568', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (596, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 569.', 'Сгенерированный пост 569', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (597, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 570.', 'Сгенерированный пост 570', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (598, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 571.', 'Сгенерированный пост 571', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (599, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 572.', 'Сгенерированный пост 572', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (600, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 573.', 'Сгенерированный пост 573', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (601, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 574.', 'Сгенерированный пост 574', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (602, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 575.', 'Сгенерированный пост 575', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (603, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 576.', 'Сгенерированный пост 576', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (604, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 577.', 'Сгенерированный пост 577', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (605, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 578.', 'Сгенерированный пост 578', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (606, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 579.', 'Сгенерированный пост 579', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (607, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 580.', 'Сгенерированный пост 580', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (608, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 581.', 'Сгенерированный пост 581', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (609, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 582.', 'Сгенерированный пост 582', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (610, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 583.', 'Сгенерированный пост 583', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (611, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 584.', 'Сгенерированный пост 584', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (612, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 585.', 'Сгенерированный пост 585', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (613, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 586.', 'Сгенерированный пост 586', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (614, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 587.', 'Сгенерированный пост 587', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (615, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 588.', 'Сгенерированный пост 588', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (616, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 589.', 'Сгенерированный пост 589', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (617, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 590.', 'Сгенерированный пост 590', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (618, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 591.', 'Сгенерированный пост 591', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (619, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 592.', 'Сгенерированный пост 592', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (620, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 593.', 'Сгенерированный пост 593', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (621, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 594.', 'Сгенерированный пост 594', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (622, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 595.', 'Сгенерированный пост 595', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (623, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 596.', 'Сгенерированный пост 596', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (624, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 597.', 'Сгенерированный пост 597', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (625, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 598.', 'Сгенерированный пост 598', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (626, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 599.', 'Сгенерированный пост 599', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (627, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 600.', 'Сгенерированный пост 600', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (628, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 601.', 'Сгенерированный пост 601', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (629, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 602.', 'Сгенерированный пост 602', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (630, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 603.', 'Сгенерированный пост 603', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (631, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 604.', 'Сгенерированный пост 604', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (632, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 605.', 'Сгенерированный пост 605', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (633, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 606.', 'Сгенерированный пост 606', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (634, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 607.', 'Сгенерированный пост 607', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (635, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 608.', 'Сгенерированный пост 608', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (636, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 609.', 'Сгенерированный пост 609', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (637, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 610.', 'Сгенерированный пост 610', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (638, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 611.', 'Сгенерированный пост 611', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (639, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 612.', 'Сгенерированный пост 612', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (640, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 613.', 'Сгенерированный пост 613', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (641, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 614.', 'Сгенерированный пост 614', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (642, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 615.', 'Сгенерированный пост 615', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (643, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 616.', 'Сгенерированный пост 616', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (644, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 617.', 'Сгенерированный пост 617', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (645, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 618.', 'Сгенерированный пост 618', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (646, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 619.', 'Сгенерированный пост 619', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (647, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 620.', 'Сгенерированный пост 620', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (648, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 621.', 'Сгенерированный пост 621', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (649, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 622.', 'Сгенерированный пост 622', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (650, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 623.', 'Сгенерированный пост 623', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (651, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 624.', 'Сгенерированный пост 624', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (652, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 625.', 'Сгенерированный пост 625', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (653, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 626.', 'Сгенерированный пост 626', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (654, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 627.', 'Сгенерированный пост 627', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (655, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 628.', 'Сгенерированный пост 628', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (656, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 629.', 'Сгенерированный пост 629', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (657, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 630.', 'Сгенерированный пост 630', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (658, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 631.', 'Сгенерированный пост 631', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (659, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 632.', 'Сгенерированный пост 632', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (660, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 633.', 'Сгенерированный пост 633', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (661, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 634.', 'Сгенерированный пост 634', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (662, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 635.', 'Сгенерированный пост 635', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (663, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 636.', 'Сгенерированный пост 636', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (664, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 637.', 'Сгенерированный пост 637', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (665, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 638.', 'Сгенерированный пост 638', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (666, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 639.', 'Сгенерированный пост 639', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (667, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 640.', 'Сгенерированный пост 640', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (668, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 641.', 'Сгенерированный пост 641', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (669, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 642.', 'Сгенерированный пост 642', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (670, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 643.', 'Сгенерированный пост 643', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (671, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 644.', 'Сгенерированный пост 644', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (672, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 645.', 'Сгенерированный пост 645', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (673, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 646.', 'Сгенерированный пост 646', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (674, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 647.', 'Сгенерированный пост 647', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (675, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 648.', 'Сгенерированный пост 648', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (676, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 649.', 'Сгенерированный пост 649', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (677, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 650.', 'Сгенерированный пост 650', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (678, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 651.', 'Сгенерированный пост 651', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (679, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 652.', 'Сгенерированный пост 652', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (680, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 653.', 'Сгенерированный пост 653', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (681, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 654.', 'Сгенерированный пост 654', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (682, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 655.', 'Сгенерированный пост 655', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (683, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 656.', 'Сгенерированный пост 656', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (684, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 657.', 'Сгенерированный пост 657', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (685, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 658.', 'Сгенерированный пост 658', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (686, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 659.', 'Сгенерированный пост 659', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (687, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 660.', 'Сгенерированный пост 660', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (688, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 661.', 'Сгенерированный пост 661', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (689, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 662.', 'Сгенерированный пост 662', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (690, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 663.', 'Сгенерированный пост 663', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (691, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 664.', 'Сгенерированный пост 664', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (692, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 665.', 'Сгенерированный пост 665', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (693, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 666.', 'Сгенерированный пост 666', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (694, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 667.', 'Сгенерированный пост 667', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (695, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 668.', 'Сгенерированный пост 668', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (696, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 669.', 'Сгенерированный пост 669', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (697, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 670.', 'Сгенерированный пост 670', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (698, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 671.', 'Сгенерированный пост 671', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (699, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 672.', 'Сгенерированный пост 672', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (700, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 673.', 'Сгенерированный пост 673', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (701, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 674.', 'Сгенерированный пост 674', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (702, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 675.', 'Сгенерированный пост 675', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (703, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 676.', 'Сгенерированный пост 676', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (704, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 677.', 'Сгенерированный пост 677', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (705, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 678.', 'Сгенерированный пост 678', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (706, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 679.', 'Сгенерированный пост 679', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (707, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 680.', 'Сгенерированный пост 680', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (708, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 681.', 'Сгенерированный пост 681', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (709, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 682.', 'Сгенерированный пост 682', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (710, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 683.', 'Сгенерированный пост 683', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (711, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 684.', 'Сгенерированный пост 684', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (712, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 685.', 'Сгенерированный пост 685', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (713, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 686.', 'Сгенерированный пост 686', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (714, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 687.', 'Сгенерированный пост 687', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (715, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 688.', 'Сгенерированный пост 688', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (716, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 689.', 'Сгенерированный пост 689', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (717, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 690.', 'Сгенерированный пост 690', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (718, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 691.', 'Сгенерированный пост 691', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (719, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 692.', 'Сгенерированный пост 692', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (720, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 693.', 'Сгенерированный пост 693', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (721, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 694.', 'Сгенерированный пост 694', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (722, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 695.', 'Сгенерированный пост 695', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (723, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 696.', 'Сгенерированный пост 696', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (724, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 697.', 'Сгенерированный пост 697', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (725, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 698.', 'Сгенерированный пост 698', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (726, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 699.', 'Сгенерированный пост 699', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (727, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 700.', 'Сгенерированный пост 700', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (728, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 701.', 'Сгенерированный пост 701', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (729, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 702.', 'Сгенерированный пост 702', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (730, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 703.', 'Сгенерированный пост 703', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (731, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 704.', 'Сгенерированный пост 704', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (732, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 705.', 'Сгенерированный пост 705', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (733, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 706.', 'Сгенерированный пост 706', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (734, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 707.', 'Сгенерированный пост 707', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (735, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 708.', 'Сгенерированный пост 708', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (736, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 709.', 'Сгенерированный пост 709', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (737, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 710.', 'Сгенерированный пост 710', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (738, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 711.', 'Сгенерированный пост 711', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (739, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 712.', 'Сгенерированный пост 712', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (740, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 713.', 'Сгенерированный пост 713', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (741, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 714.', 'Сгенерированный пост 714', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (742, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 715.', 'Сгенерированный пост 715', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (743, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 716.', 'Сгенерированный пост 716', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (744, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 717.', 'Сгенерированный пост 717', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (745, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 718.', 'Сгенерированный пост 718', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (746, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 719.', 'Сгенерированный пост 719', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (747, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 720.', 'Сгенерированный пост 720', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (748, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 721.', 'Сгенерированный пост 721', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (749, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 722.', 'Сгенерированный пост 722', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (750, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 723.', 'Сгенерированный пост 723', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (751, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 724.', 'Сгенерированный пост 724', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (752, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 725.', 'Сгенерированный пост 725', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (753, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 726.', 'Сгенерированный пост 726', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (754, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 727.', 'Сгенерированный пост 727', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (755, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 728.', 'Сгенерированный пост 728', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (756, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 729.', 'Сгенерированный пост 729', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (757, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 730.', 'Сгенерированный пост 730', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (758, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 731.', 'Сгенерированный пост 731', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (759, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 732.', 'Сгенерированный пост 732', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (760, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 733.', 'Сгенерированный пост 733', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (761, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 734.', 'Сгенерированный пост 734', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (762, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 735.', 'Сгенерированный пост 735', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (763, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 736.', 'Сгенерированный пост 736', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (764, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 737.', 'Сгенерированный пост 737', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (765, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 738.', 'Сгенерированный пост 738', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (766, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 739.', 'Сгенерированный пост 739', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (767, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 740.', 'Сгенерированный пост 740', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (768, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 741.', 'Сгенерированный пост 741', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (769, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 742.', 'Сгенерированный пост 742', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (770, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 743.', 'Сгенерированный пост 743', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (771, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 744.', 'Сгенерированный пост 744', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (772, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 745.', 'Сгенерированный пост 745', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (773, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 746.', 'Сгенерированный пост 746', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (774, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 747.', 'Сгенерированный пост 747', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (775, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 748.', 'Сгенерированный пост 748', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (776, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 749.', 'Сгенерированный пост 749', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (777, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 750.', 'Сгенерированный пост 750', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (778, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 751.', 'Сгенерированный пост 751', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (779, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 752.', 'Сгенерированный пост 752', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (780, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 753.', 'Сгенерированный пост 753', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (781, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 754.', 'Сгенерированный пост 754', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (782, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 755.', 'Сгенерированный пост 755', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (783, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 756.', 'Сгенерированный пост 756', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (784, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 757.', 'Сгенерированный пост 757', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (785, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 758.', 'Сгенерированный пост 758', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (786, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 759.', 'Сгенерированный пост 759', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (787, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 760.', 'Сгенерированный пост 760', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (788, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 761.', 'Сгенерированный пост 761', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (789, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 762.', 'Сгенерированный пост 762', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (790, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 763.', 'Сгенерированный пост 763', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (791, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 764.', 'Сгенерированный пост 764', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (792, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 765.', 'Сгенерированный пост 765', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (793, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 766.', 'Сгенерированный пост 766', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (794, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 767.', 'Сгенерированный пост 767', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (795, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 768.', 'Сгенерированный пост 768', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (796, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 769.', 'Сгенерированный пост 769', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (797, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 770.', 'Сгенерированный пост 770', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (798, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 771.', 'Сгенерированный пост 771', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (799, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 772.', 'Сгенерированный пост 772', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (800, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 773.', 'Сгенерированный пост 773', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (801, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 774.', 'Сгенерированный пост 774', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (802, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 775.', 'Сгенерированный пост 775', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (803, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 776.', 'Сгенерированный пост 776', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (804, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 777.', 'Сгенерированный пост 777', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (805, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 778.', 'Сгенерированный пост 778', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (806, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 779.', 'Сгенерированный пост 779', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (807, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 780.', 'Сгенерированный пост 780', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (808, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 781.', 'Сгенерированный пост 781', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (809, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 782.', 'Сгенерированный пост 782', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (810, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 783.', 'Сгенерированный пост 783', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (811, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 784.', 'Сгенерированный пост 784', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (812, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 785.', 'Сгенерированный пост 785', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (813, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 786.', 'Сгенерированный пост 786', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (814, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 787.', 'Сгенерированный пост 787', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (815, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 788.', 'Сгенерированный пост 788', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (816, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 789.', 'Сгенерированный пост 789', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (817, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 790.', 'Сгенерированный пост 790', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (818, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 791.', 'Сгенерированный пост 791', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (819, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 792.', 'Сгенерированный пост 792', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (820, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 793.', 'Сгенерированный пост 793', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (821, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 794.', 'Сгенерированный пост 794', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (822, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 795.', 'Сгенерированный пост 795', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (823, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 796.', 'Сгенерированный пост 796', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (824, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 797.', 'Сгенерированный пост 797', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (825, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 798.', 'Сгенерированный пост 798', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (826, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 799.', 'Сгенерированный пост 799', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (827, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 800.', 'Сгенерированный пост 800', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (828, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 801.', 'Сгенерированный пост 801', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (829, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 802.', 'Сгенерированный пост 802', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (830, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 803.', 'Сгенерированный пост 803', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (831, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 804.', 'Сгенерированный пост 804', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (832, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 805.', 'Сгенерированный пост 805', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (833, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 806.', 'Сгенерированный пост 806', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (834, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 807.', 'Сгенерированный пост 807', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (835, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 808.', 'Сгенерированный пост 808', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (836, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 809.', 'Сгенерированный пост 809', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (837, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 810.', 'Сгенерированный пост 810', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (838, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 811.', 'Сгенерированный пост 811', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (839, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 812.', 'Сгенерированный пост 812', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (840, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 813.', 'Сгенерированный пост 813', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (841, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 814.', 'Сгенерированный пост 814', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (842, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 815.', 'Сгенерированный пост 815', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (843, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 816.', 'Сгенерированный пост 816', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (844, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 817.', 'Сгенерированный пост 817', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (845, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 818.', 'Сгенерированный пост 818', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (846, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 819.', 'Сгенерированный пост 819', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (847, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 820.', 'Сгенерированный пост 820', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (848, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 821.', 'Сгенерированный пост 821', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (849, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 822.', 'Сгенерированный пост 822', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (850, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 823.', 'Сгенерированный пост 823', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (851, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 824.', 'Сгенерированный пост 824', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (852, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 825.', 'Сгенерированный пост 825', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (853, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 826.', 'Сгенерированный пост 826', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (854, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 827.', 'Сгенерированный пост 827', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (855, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 828.', 'Сгенерированный пост 828', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (856, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 829.', 'Сгенерированный пост 829', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (857, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 830.', 'Сгенерированный пост 830', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (858, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 831.', 'Сгенерированный пост 831', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (859, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 832.', 'Сгенерированный пост 832', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (860, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 833.', 'Сгенерированный пост 833', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (861, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 834.', 'Сгенерированный пост 834', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (862, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 835.', 'Сгенерированный пост 835', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (863, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 836.', 'Сгенерированный пост 836', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (864, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 837.', 'Сгенерированный пост 837', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (865, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 838.', 'Сгенерированный пост 838', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (866, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 839.', 'Сгенерированный пост 839', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (867, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 840.', 'Сгенерированный пост 840', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (868, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 841.', 'Сгенерированный пост 841', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (869, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 842.', 'Сгенерированный пост 842', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (870, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 843.', 'Сгенерированный пост 843', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (871, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 844.', 'Сгенерированный пост 844', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (872, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 845.', 'Сгенерированный пост 845', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (873, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 846.', 'Сгенерированный пост 846', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (874, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 847.', 'Сгенерированный пост 847', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (875, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 848.', 'Сгенерированный пост 848', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (876, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 849.', 'Сгенерированный пост 849', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (877, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 850.', 'Сгенерированный пост 850', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (878, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 851.', 'Сгенерированный пост 851', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (879, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 852.', 'Сгенерированный пост 852', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (880, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 853.', 'Сгенерированный пост 853', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (881, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 854.', 'Сгенерированный пост 854', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (882, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 855.', 'Сгенерированный пост 855', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (883, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 856.', 'Сгенерированный пост 856', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (884, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 857.', 'Сгенерированный пост 857', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (885, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 858.', 'Сгенерированный пост 858', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (886, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 859.', 'Сгенерированный пост 859', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (887, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 860.', 'Сгенерированный пост 860', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (888, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 861.', 'Сгенерированный пост 861', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (889, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 862.', 'Сгенерированный пост 862', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (890, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 863.', 'Сгенерированный пост 863', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (891, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 864.', 'Сгенерированный пост 864', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (892, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 865.', 'Сгенерированный пост 865', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (893, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 866.', 'Сгенерированный пост 866', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (894, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 867.', 'Сгенерированный пост 867', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (895, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 868.', 'Сгенерированный пост 868', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (896, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 869.', 'Сгенерированный пост 869', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (897, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 870.', 'Сгенерированный пост 870', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (898, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 871.', 'Сгенерированный пост 871', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (899, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 872.', 'Сгенерированный пост 872', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (900, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 873.', 'Сгенерированный пост 873', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (901, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 874.', 'Сгенерированный пост 874', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (902, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 875.', 'Сгенерированный пост 875', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (903, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 876.', 'Сгенерированный пост 876', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (904, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 877.', 'Сгенерированный пост 877', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (905, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 878.', 'Сгенерированный пост 878', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (906, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 879.', 'Сгенерированный пост 879', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (907, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 880.', 'Сгенерированный пост 880', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (908, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 881.', 'Сгенерированный пост 881', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (909, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 882.', 'Сгенерированный пост 882', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (910, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 883.', 'Сгенерированный пост 883', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (911, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 884.', 'Сгенерированный пост 884', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (912, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 885.', 'Сгенерированный пост 885', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (913, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 886.', 'Сгенерированный пост 886', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (914, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 887.', 'Сгенерированный пост 887', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (915, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 888.', 'Сгенерированный пост 888', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (916, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 889.', 'Сгенерированный пост 889', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (917, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 890.', 'Сгенерированный пост 890', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (918, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 891.', 'Сгенерированный пост 891', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (919, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 892.', 'Сгенерированный пост 892', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (920, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 893.', 'Сгенерированный пост 893', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (921, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 894.', 'Сгенерированный пост 894', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (922, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 895.', 'Сгенерированный пост 895', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (923, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 896.', 'Сгенерированный пост 896', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (924, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 897.', 'Сгенерированный пост 897', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (925, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 898.', 'Сгенерированный пост 898', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (926, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 899.', 'Сгенерированный пост 899', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (927, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 900.', 'Сгенерированный пост 900', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (928, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 901.', 'Сгенерированный пост 901', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (929, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 902.', 'Сгенерированный пост 902', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (930, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 903.', 'Сгенерированный пост 903', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (931, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 904.', 'Сгенерированный пост 904', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (932, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 905.', 'Сгенерированный пост 905', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (933, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 906.', 'Сгенерированный пост 906', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (934, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 907.', 'Сгенерированный пост 907', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (935, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 908.', 'Сгенерированный пост 908', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (936, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 909.', 'Сгенерированный пост 909', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (937, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 910.', 'Сгенерированный пост 910', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (938, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 911.', 'Сгенерированный пост 911', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (939, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 912.', 'Сгенерированный пост 912', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (940, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 913.', 'Сгенерированный пост 913', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (941, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 914.', 'Сгенерированный пост 914', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (942, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 915.', 'Сгенерированный пост 915', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (943, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 916.', 'Сгенерированный пост 916', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (944, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 917.', 'Сгенерированный пост 917', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (945, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 918.', 'Сгенерированный пост 918', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (946, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 919.', 'Сгенерированный пост 919', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (947, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 920.', 'Сгенерированный пост 920', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (948, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 921.', 'Сгенерированный пост 921', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (949, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 922.', 'Сгенерированный пост 922', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (950, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 923.', 'Сгенерированный пост 923', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (951, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 924.', 'Сгенерированный пост 924', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (952, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 925.', 'Сгенерированный пост 925', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (953, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 926.', 'Сгенерированный пост 926', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (954, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 927.', 'Сгенерированный пост 927', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (955, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 928.', 'Сгенерированный пост 928', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (956, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 929.', 'Сгенерированный пост 929', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (957, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 930.', 'Сгенерированный пост 930', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (958, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 931.', 'Сгенерированный пост 931', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (959, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 932.', 'Сгенерированный пост 932', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (960, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 933.', 'Сгенерированный пост 933', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (961, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 934.', 'Сгенерированный пост 934', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (962, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 935.', 'Сгенерированный пост 935', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (963, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 936.', 'Сгенерированный пост 936', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (964, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 937.', 'Сгенерированный пост 937', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (965, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 938.', 'Сгенерированный пост 938', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (966, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 939.', 'Сгенерированный пост 939', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (967, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 940.', 'Сгенерированный пост 940', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (968, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 941.', 'Сгенерированный пост 941', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (969, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 942.', 'Сгенерированный пост 942', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (970, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 943.', 'Сгенерированный пост 943', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (971, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 944.', 'Сгенерированный пост 944', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (972, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 945.', 'Сгенерированный пост 945', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (973, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 946.', 'Сгенерированный пост 946', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (974, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 947.', 'Сгенерированный пост 947', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (975, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 948.', 'Сгенерированный пост 948', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (976, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 949.', 'Сгенерированный пост 949', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (977, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 950.', 'Сгенерированный пост 950', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (978, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 951.', 'Сгенерированный пост 951', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (979, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 952.', 'Сгенерированный пост 952', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (980, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 953.', 'Сгенерированный пост 953', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (981, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 954.', 'Сгенерированный пост 954', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (982, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 955.', 'Сгенерированный пост 955', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (983, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 956.', 'Сгенерированный пост 956', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (984, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 957.', 'Сгенерированный пост 957', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (985, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 958.', 'Сгенерированный пост 958', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (986, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 959.', 'Сгенерированный пост 959', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (987, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 960.', 'Сгенерированный пост 960', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (988, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 961.', 'Сгенерированный пост 961', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (989, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 962.', 'Сгенерированный пост 962', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (990, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 963.', 'Сгенерированный пост 963', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (991, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 964.', 'Сгенерированный пост 964', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (992, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 965.', 'Сгенерированный пост 965', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (993, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 966.', 'Сгенерированный пост 966', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (994, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 967.', 'Сгенерированный пост 967', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (995, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 968.', 'Сгенерированный пост 968', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (996, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 969.', 'Сгенерированный пост 969', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (997, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 970.', 'Сгенерированный пост 970', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (998, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 971.', 'Сгенерированный пост 971', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (999, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 972.', 'Сгенерированный пост 972', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1000, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 973.', 'Сгенерированный пост 973', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1001, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 974.', 'Сгенерированный пост 974', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1002, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 975.', 'Сгенерированный пост 975', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1003, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 976.', 'Сгенерированный пост 976', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1004, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 977.', 'Сгенерированный пост 977', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1005, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 978.', 'Сгенерированный пост 978', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1006, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 979.', 'Сгенерированный пост 979', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1007, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 980.', 'Сгенерированный пост 980', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1008, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 981.', 'Сгенерированный пост 981', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1009, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 982.', 'Сгенерированный пост 982', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1010, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 983.', 'Сгенерированный пост 983', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1011, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 984.', 'Сгенерированный пост 984', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1012, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 985.', 'Сгенерированный пост 985', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1013, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 986.', 'Сгенерированный пост 986', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1014, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 987.', 'Сгенерированный пост 987', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1015, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 988.', 'Сгенерированный пост 988', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1016, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 989.', 'Сгенерированный пост 989', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1017, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 990.', 'Сгенерированный пост 990', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1018, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 991.', 'Сгенерированный пост 991', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1019, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 992.', 'Сгенерированный пост 992', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1020, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 993.', 'Сгенерированный пост 993', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1021, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 994.', 'Сгенерированный пост 994', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1022, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 995.', 'Сгенерированный пост 995', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1023, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 996.', 'Сгенерированный пост 996', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1024, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 997.', 'Сгенерированный пост 997', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1025, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 998.', 'Сгенерированный пост 998', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1026, 1, 1, 'Текст про программирование в целом, без фреймворков. Номер 999.', 'Сгенерированный пост 999', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);
INSERT INTO public.posts VALUES (1027, 1, 1, 'Текст про программирование в целом. Отдельно упомянут django. Номер 1000.', 'Сгенерированный пост 1000', '2026-12-15 20:25:26.761086', 0, false, NULL, DEFAULT);


--
-- TOC entry 3490 (class 0 OID 49154)
-- Dependencies: 222
-- Data for Name: tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tags VALUES (1, 'Базы данных', 'databases');
INSERT INTO public.tags VALUES (2, 'Новости', 'news');
INSERT INTO public.tags VALUES (3, 'Python', 'python');


--
-- TOC entry 3505 (class 0 OID 0)
-- Dependencies: 215
-- Name: authors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.authors_id_seq', 5, true);


--
-- TOC entry 3506 (class 0 OID 0)
-- Dependencies: 217
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 5, true);


--
-- TOC entry 3507 (class 0 OID 0)
-- Dependencies: 224
-- Name: comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comments_id_seq', 20, true);


--
-- TOC entry 3508 (class 0 OID 0)
-- Dependencies: 219
-- Name: posts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posts_id_seq', 1027, true);


--
-- TOC entry 3509 (class 0 OID 0)
-- Dependencies: 221
-- Name: tags_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tags_id_seq', 3, true);


--
-- TOC entry 3308 (class 2606 OID 49180)
-- Name: authors authors_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_email_unique UNIQUE (email);


--
-- TOC entry 3310 (class 2606 OID 16397)
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (id);


--
-- TOC entry 3312 (class 2606 OID 16399)
-- Name: authors authors_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_username_key UNIQUE (username);


--
-- TOC entry 3314 (class 2606 OID 16408)
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- TOC entry 3316 (class 2606 OID 16406)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 3327 (class 2606 OID 65633)
-- Name: comments comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_pkey PRIMARY KEY (id);


--
-- TOC entry 3332 (class 2606 OID 65645)
-- Name: post_comments post_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_comments
    ADD CONSTRAINT post_comments_pkey PRIMARY KEY (post_id, comment_id);


--
-- TOC entry 3325 (class 2606 OID 49167)
-- Name: post_tags post_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_tags
    ADD CONSTRAINT post_tags_pkey PRIMARY KEY (post_id, tag_id);


--
-- TOC entry 3318 (class 2606 OID 16418)
-- Name: posts posts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_pkey PRIMARY KEY (id);


--
-- TOC entry 3321 (class 2606 OID 49161)
-- Name: tags tags_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_name_key UNIQUE (name);


--
-- TOC entry 3323 (class 2606 OID 49159)
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- TOC entry 3328 (class 1259 OID 65639)
-- Name: idx_comments_author; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_comments_author ON public.comments USING btree (author_id);


--
-- TOC entry 3329 (class 1259 OID 65640)
-- Name: idx_comments_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_comments_created_at ON public.comments USING btree (created_at);


--
-- TOC entry 3330 (class 1259 OID 65656)
-- Name: idx_post_comments_comment; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_post_comments_comment ON public.post_comments USING btree (comment_id);


--
-- TOC entry 3319 (class 1259 OID 73737)
-- Name: posts_search_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX posts_search_idx ON public.posts USING gin (search_vector);


--
-- TOC entry 3337 (class 2606 OID 65634)
-- Name: comments comments_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.authors(id) ON DELETE CASCADE;


--
-- TOC entry 3338 (class 2606 OID 65651)
-- Name: post_comments post_comments_comment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_comments
    ADD CONSTRAINT post_comments_comment_id_fkey FOREIGN KEY (comment_id) REFERENCES public.comments(id) ON DELETE CASCADE;


--
-- TOC entry 3339 (class 2606 OID 65646)
-- Name: post_comments post_comments_post_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_comments
    ADD CONSTRAINT post_comments_post_id_fkey FOREIGN KEY (post_id) REFERENCES public.posts(id) ON DELETE CASCADE;


--
-- TOC entry 3335 (class 2606 OID 49168)
-- Name: post_tags post_tags_post_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_tags
    ADD CONSTRAINT post_tags_post_id_fkey FOREIGN KEY (post_id) REFERENCES public.posts(id) ON DELETE CASCADE;


--
-- TOC entry 3336 (class 2606 OID 49173)
-- Name: post_tags post_tags_tag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_tags
    ADD CONSTRAINT post_tags_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES public.tags(id) ON DELETE CASCADE;


--
-- TOC entry 3333 (class 2606 OID 16419)
-- Name: posts posts_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.authors(id);


--
-- TOC entry 3334 (class 2606 OID 16424)
-- Name: posts posts_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posts
    ADD CONSTRAINT posts_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id);


-- Completed on 2026-12-15 20:44:16

--
-- PostgreSQL database dump complete
--

