--
-- PostgreSQL database dump
--

\restrict YPxZRwouTfftFELFsu4n97hkj1c1I7zwnoEpRGTeihoilw5uO3ExDzOvXGCYQoe

-- Dumped from database version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 17.10 (Ubuntu 17.10-1.pgdg24.04+1)

-- Started on 2026-08-02 16:12:57 -03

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
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- TOC entry 3477 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 215 (class 1259 OID 24577)
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id integer NOT NULL,
    nome character varying(100),
    email character varying(100),
    cidade character varying(80)
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 33026)
-- Name: clientes_base; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.clientes_base AS
 SELECT id,
    nome,
    email,
    cidade
   FROM public.clientes;


ALTER VIEW public.clientes_base OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 24580)
-- Name: clientes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clientes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clientes_id_seq OWNER TO postgres;

--
-- TOC entry 3478 (class 0 OID 0)
-- Dependencies: 216
-- Name: clientes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clientes_id_seq OWNED BY public.clientes.id;


--
-- TOC entry 227 (class 1259 OID 33041)
-- Name: clientes_tratados; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.clientes_tratados AS
 SELECT id,
    initcap(TRIM(BOTH FROM nome)) AS nome,
    lower(TRIM(BOTH FROM email)) AS email,
    initcap(TRIM(BOTH FROM cidade)) AS cidade
   FROM public.clientes_base;


ALTER VIEW public.clientes_tratados OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 24581)
-- Name: imoveis; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.imoveis (
    id integer NOT NULL,
    nome character varying(100),
    cidade character varying(80),
    tipo character varying(50),
    valor_diaria numeric(10,2),
    status character varying(30)
);


ALTER TABLE public.imoveis OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 33030)
-- Name: imoveis_base; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.imoveis_base AS
 SELECT id,
    nome,
    cidade,
    tipo,
    valor_diaria,
    status
   FROM public.imoveis;


ALTER VIEW public.imoveis_base OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 24584)
-- Name: imoveis_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.imoveis_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.imoveis_id_seq OWNER TO postgres;

--
-- TOC entry 3479 (class 0 OID 0)
-- Dependencies: 218
-- Name: imoveis_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.imoveis_id_seq OWNED BY public.imoveis.id;


--
-- TOC entry 229 (class 1259 OID 33049)
-- Name: imoveis_tratados; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.imoveis_tratados AS
 SELECT id,
    initcap(TRIM(BOTH FROM nome)) AS nome,
    initcap(TRIM(BOTH FROM cidade)) AS cidade,
    initcap(TRIM(BOTH FROM tipo)) AS tipo,
    valor_diaria,
    lower(TRIM(BOTH FROM status)) AS status
   FROM public.imoveis_base;


ALTER VIEW public.imoveis_tratados OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 33034)
-- Name: my_first_dbt_model; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.my_first_dbt_model (
    id integer
);


ALTER TABLE public.my_first_dbt_model OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 33045)
-- Name: my_second_dbt_model; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.my_second_dbt_model AS
 SELECT id,
    nome,
    lower((email)::text) AS email
   FROM public.clientes_base;


ALTER VIEW public.my_second_dbt_model OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 24585)
-- Name: pagamentos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pagamentos (
    id integer NOT NULL,
    reserva_id integer,
    valor numeric(10,2),
    forma_pagamento character varying(50),
    status character varying(30)
);


ALTER TABLE public.pagamentos OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 24588)
-- Name: pagamentos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pagamentos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pagamentos_id_seq OWNER TO postgres;

--
-- TOC entry 3480 (class 0 OID 0)
-- Dependencies: 220
-- Name: pagamentos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pagamentos_id_seq OWNED BY public.pagamentos.id;


--
-- TOC entry 221 (class 1259 OID 24589)
-- Name: reservas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reservas (
    id integer NOT NULL,
    cliente_id integer,
    imovel_id integer,
    data_inicio date,
    status character varying(30),
    data_fim date
);


ALTER TABLE public.reservas OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 33037)
-- Name: reservas_base; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.reservas_base AS
 SELECT id,
    cliente_id,
    imovel_id,
    data_inicio,
    data_fim,
    status
   FROM public.reservas;


ALTER VIEW public.reservas_base OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 24592)
-- Name: reservas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reservas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reservas_id_seq OWNER TO postgres;

--
-- TOC entry 3481 (class 0 OID 0)
-- Dependencies: 222
-- Name: reservas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reservas_id_seq OWNED BY public.reservas.id;


--
-- TOC entry 230 (class 1259 OID 33053)
-- Name: reservas_tratados; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.reservas_tratados AS
 SELECT id,
    cliente_id,
    imovel_id,
    data_inicio,
    data_fim,
        CASE
            WHEN (lower(TRIM(BOTH FROM status)) = 'confirmado'::text) THEN 'confirmada'::text
            ELSE lower(TRIM(BOTH FROM status))
        END AS status,
        CASE
            WHEN (data_fim < data_inicio) THEN 'data_invalida'::text
            ELSE 'data_valida'::text
        END AS status_data,
        CASE
            WHEN (data_fim >= data_inicio) THEN (data_fim - data_inicio)
            ELSE NULL::integer
        END AS quantidade_dias
   FROM public.reservas_base;


ALTER VIEW public.reservas_tratados OWNER TO postgres;

--
-- TOC entry 3298 (class 2604 OID 24593)
-- Name: clientes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes ALTER COLUMN id SET DEFAULT nextval('public.clientes_id_seq'::regclass);


--
-- TOC entry 3299 (class 2604 OID 24594)
-- Name: imoveis id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.imoveis ALTER COLUMN id SET DEFAULT nextval('public.imoveis_id_seq'::regclass);


--
-- TOC entry 3300 (class 2604 OID 24595)
-- Name: pagamentos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagamentos ALTER COLUMN id SET DEFAULT nextval('public.pagamentos_id_seq'::regclass);


--
-- TOC entry 3301 (class 2604 OID 24596)
-- Name: reservas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservas ALTER COLUMN id SET DEFAULT nextval('public.reservas_id_seq'::regclass);


--
-- TOC entry 3463 (class 0 OID 24577)
-- Dependencies: 215
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id, nome, email, cidade) FROM stdin;
1	Fernando Pereira	fernando@gmail.com	Catalão
2	Carlos Henrique	carlos@gmail.com	Goiania
3	Amanda Gomes da Silva	amanditagsilva@gmail.com	Catalão
4	Emily Flávio	eminha@gmail.com	São Paulo
5	Nathaly	nathaly@gmail.com	Abadia
6	Karen Santos Silva	karen.santos6@email.com	Campinas
7	Leonardo Alves Silva	 leonardo.alves7@email.com 	Santos
8	Lucas Rodrigues Costa	lucas.rodrigues8@email.com	SAO PAULO
9	Felipe Santos Mendes	\N	Rio de Janeiro
10	Sofia Rocha Araújo	sofia.rocha10@email.com	Recife
11	Kauã Santos Oliveira	kaua.santos11@email.com	Belo Horizonte
12	Lucas Fernandes Costa	lucas.fernandes12@email.com	Porto Alegre
13	Henrique Martins Almeida	henrique.martins13@email.com	Recife
14	Larissa Nascimento Pereira	larissa.nascimento14@email.com	Porto Alegre
15	Arthur Nascimento Carvalho	arthur.nascimento15@email.com	Uberlândia
16	Felipe Nascimento Lima	FELIPE.NASCIMENTO16@EMAIL.COM	Campinas
17	Lucas Fernandes Lima	lucas.fernandes17@email.com	Rio de Janeiro
18	Caio Alves Monteiro	caio.alves18@email.com	Brasília
19	Yasmin Almeida Ribeiro	yasmin.almeida19@email.com	Fortaleza
20	Sofia Gomes Lima	sofia.gomes20@email.com	Santos
21	Renata Martins Monteiro	\N	Belo Horizonte
22	Talita Nascimento Rocha	talita.nascimento22@email.com	São Paulo
23	Otávio Monteiro Ribeiro	otavio.monteiro23@email.com	Uberlândia
24	Felipe Nascimento Carvalho	FELIPE.NASCIMENTO16@EMAIL.COM	Florianópolis
25	ISABELA PEREIRA MARTINS	isabela.pereira25@email.com	Florianópolis
26	Daniel Nascimento Pereira	daniel.nascimento26@email.com	Salvador
27	Débora Rocha Nascimento	debora.rocha27@email.com	Vitória
28	marina mendes rocha	marina.mendes28@email.com	Vitória
29	Emily Oliveira Lima	emily.oliveira29@email.com	Salvador
30	Gabriela Silva Costa	sofia.rocha10@email.com	Belo Horizonte
31	Paulo Nascimento Monteiro	paulo.nascimento31@email.com	Campinas
32	Débora Martins Oliveira	debora.martins32@email.com	Vitória
33	Enzo Mendes Monteiro	enzo.mendes33@email.com	Santos
34	Yasmin Gomes Monteiro	yasmin.gomes34@email.com	Uberlândia
35	flávia souza oliveira	flavia.souza35@email.com	Salvador
36	Igor Costa Gomes	igor.costa36@email.com	Goiania
37	Carlos Lima Alves	carlos.lima37@email.com	São Paulo
38	Nicolas Silva Martins	nicolas.silva38@email.com	São Paulo
39	Priscila Silva Ribeiro	priscila.silva39@email.com	Rio de Janeiro
40	Otávio Ribeiro Ribeiro	otavio.ribeiro40@email.com	Fortaleza
41	Helena Almeida Silva	helena.almeida41@email.com	Salvador
42	Vinicius Silva Araújo	vinicius.silva42@email.com	Brasília
43	Samuel Silva Gomes	samuel.silva43@email.com	São Paulo
44	Pedro Rocha Souza	pedro.rocha44@email.com	Brasília
45	Otávio Fernandes Gomes	otavio.fernandes45@email.com	Belo Horizonte
46	Kauã Oliveira Almeida	kaua.oliveira46@email.com	Porto Alegre
47	Daniel Silva Gomes	daniel.silva47@email.com	Vitória
48	Helena Oliveira Santos	helena.oliveira48@email.com	Brasília
49	Enzo Oliveira Lima	enzo.oliveira49@email.com	Rio de Janeiro
50	caio pereira araújo	caio.pereira50@email.com	Curitiba
51	Paulo Rocha Santos	paulo.rocha51@email.com	Campinas
52	Matheus Rodrigues Nascimento	matheus.rodrigues52@email.com	Campinas
53	Carlos Nascimento Martins	carlos.nascimento53@email.com	Florianópolis
54	Eduarda Martins Rocha	eduarda.martins54@email.com	Campinas
55	Bruno Oliveira Oliveira	 bruno.oliveira55@email.com 	Belo Horizonte
56	Carlos Gomes Silva	carlos.gomes56@email.com	Goiânia
57	Matheus Mendes Oliveira	matheus.mendes57@email.com	Salvador
58	Yasmin Fernandes Fernandes	yasmin.fernandes58@email.com	São Paulo
59	Renata Souza Gomes	renata.souza59@email.com	Belo Horizonte
60	Thiago Mendes Silva	thiago.mendes60@email.com	Campinas
61	Gabriela Carvalho Carvalho	gabriela.carvalho61@email.com	RIO DE JANEIRO
62	FELIPE GOMES SILVA	felipe.gomes62@email.com	porto alegre
63	Talita Martins Santos	talita.martins63@email.com	Uberlândia
64	Isabela Lima Rocha	isabela.lima64@email.com	Curitiba
65	BEATRIZ ARAÚJO CARVALHO	beatriz.araujo65@email.com	Campinas
66	 Camila Oliveira Nascimento 	camila.oliveira66@email.com	São Paulo
67	Gustavo Carvalho Silva	gustavo.carvalho67@email.com	Rio de Janeiro
68	Pedro Oliveira Martins	pedro.oliveira68@email.com	Santos
69	Otávio Almeida Rodrigues	otavio.almeida69@email.com	Curitiba
70	Carlos Monteiro Ribeiro	carlos.monteiro70@email.com	Brasília
71	Caio Martins Ribeiro	caio.martins71@email.com	Rio de Janeiro
72	ISABELA MARTINS SANTOS	isabela.martins72@email.com	Porto Alegre
73	Natália Santos Carvalho	natalia.santos73@email.com	porto alegre
74	carlos rocha monteiro	carlos.rocha74@email.com	Fortaleza
75	Camila Mendes Monteiro	camila.mendes75@email.com	Vitória
76	Gabriela Silva Gomes	gabriela.silva76@email.com	Porto Alegre
77	Leonardo Alves Carvalho	leonardo.alves77@email.com	Rio de Janeiro
78	Lucas Almeida Rocha	lucas.almeida78@email.com	Uberlândia
79	José Carvalho Gomes	jose.carvalho79@email.com	Uberlândia
80	Daniel Souza Oliveira	daniel.souza80@email.com	Rio de Janeiro
81	Igor Silva Martins	igor.silva81@email.com	Salvador
82	Raul Almeida Lima	raul.almeida82@email.com	São Paulo
83	Amanda Martins Costa	amanda.martins83@email.com	Fortaleza
84	Sofia Silva Gomes	sofia.silva84@email.com	santos
85	João Ribeiro Alves	joao.ribeiro85@email.com	Vitória
86	Bianca Monteiro Rocha	bianca.monteiro86@email.com	Uberlândia
87	Olivia Costa Araújo	olivia.costa87@email.com	Uberlândia
88	gabriela lima rocha	gabriela.lima88@email.com	Santos
89	João Silva Carvalho	joao.silva89@email.com	Florianópolis
90	Vinicius Mendes Nascimento	vinicius.mendes90@email.com	SANTOS
91	Paulo Monteiro Martins	paulo.monteiro91@email.com	São Paulo
92	Nicolas Monteiro Fernandes	nicolas.monteiro92@email.com	Santos
93	Fernanda Gomes Carvalho	fernanda.gomes93@email.com	Fortaleza
94	Flávia Fernandes Fernandes	flavia.fernandes94@email.com	Vitória
95	Mariana Araújo Martins	mariana.araujo95@email.com	Belo Horizonte
96	Larissa Monteiro Ribeiro	larissa.monteiro96@email.com	Vitória
97	Natália Silva Carvalho	natalia.silva97@email.com	Uberlândia
98	Raul Alves Carvalho	\N	Vitória
99	Flávia Ribeiro Lima	FLAVIA.RIBEIRO99@EMAIL.COM	Santos
100	Priscila Araújo Pereira	priscila.araujo100@email.com	são paulo
101	Flávia Carvalho Martins	flavia.carvalho101@email.com	Santos
102	Ana Almeida Silva	emily.oliveira29@email.com	Curitiba
103	Ana Lima Pereira	ana.lima103@email.com	SANTOS
104	João Rocha Silva	joao.rocha104@email.com	Fortaleza
105	Caio Martins Mendes	caio.martins105@email.com	Rio de Janeiro
106	João Monteiro Pereira	joao.monteiro106@email.com	RIO DE JANEIRO
107	Bianca Ribeiro Lima	bianca.ribeiro107@email.com	Belo Horizonte
108	João Rodrigues Costa	joao.rodrigues108@email.com	Uberlândia
109	Raul Souza Souza	raul.souza109@email.com	Santos
110	Matheus Mendes Mendes	matheus.mendes110@email.com	Goiânia
111	Isabela Souza Oliveira	isabela.souza111@email.com	Belo Horizonte
112	Carlos Fernandes Alves	carlos.fernandes112@email.com	Santos
113	Carlos Santos Alves	carlos.santos113@email.com	GOIANIA
114	Rafael Rocha Lima	rafael.rocha114@email.com	Recife
115	Daniel Santos Santos	daniel.santos115@email.com	Fortaleza
116	Priscila Rodrigues Rocha	priscila.rodrigues116@email.com	Uberlândia
117	Eduarda Mendes Gomes	EDUARDA.MENDES117@EMAIL.COM	Uberlândia
118	Karen Nascimento Almeida	karen.nascimento118@email.com	FORTALEZA
119	ISABELA ARAÚJO MENDES	isabela.araujo119@email.com	Goiânia
120	Helena Lima Silva	helena.lima120@email.com	GOIANIA
121	Henrique Mendes Oliveira	henrique.mendes121@email.com	Goiânia
122	João Santos Monteiro	joao.santos122@email.com	Santos
123	 Felipe Alves Alves 	felipe.alves123@email.com	São Paulo
124	Carlos Carvalho Ribeiro	carlos.carvalho124@email.com	Campinas
125	Leonardo Pereira Almeida	leonardo.pereira125@email.com	RECIFE
126	Priscila Nascimento Rocha	priscila.nascimento126@email.com	Florianópolis
127	Renata Monteiro Rodrigues	renata.monteiro127@email.com	Recife
128	Priscila Nascimento Silva	priscila.nascimento128@email.com	Campinas
129	Larissa Araújo Araújo	larissa.araujo129@email.com	Campinas
130	Natália Rodrigues Mendes	natalia.rodrigues130@email.com	FLORIANOPOLIS
131	Vinicius Ribeiro Nascimento	vinicius.ribeiro131@email.com	Goiânia
132	Emily Oliveira Rocha	emily.oliveira132@email.com	Curitiba
133	Gabriela Monteiro Alves	gabriela.monteiro133@email.com	Belo Horizonte
134	Talita Rodrigues Souza	talita.rodrigues134@email.com	Vitória
135	Fernanda Alves Costa	fernanda.alves135@email.com	Campinas
136	Leonardo Rodrigues Pereira	 leonardo.rodrigues136@email.com 	CURITIBA
137	Bianca Carvalho Alves	bianca.carvalho137@email.com	Rio de Janeiro
138	Leonardo Gomes Alves	leonardo.gomes138@email.com	Curitiba
139	Flávia Silva Souza	\N	Fortaleza
140	José Alves Rodrigues	jose.alves140@email.com	Curitiba
141	Bianca Mendes Martins	bianca.mendes141@email.com	Fortaleza
142	Arthur Alves Alves	arthur.alves142@email.com	São Paulo
143	Otávio Souza Rodrigues	priscila.silva39@email.com	Florianópolis
144	Flávia Lima Araújo	flavia.lima144@email.com	Fortaleza
145	Ana Santos Alves	ANA.SANTOS145@EMAIL.COM	Porto Alegre
146	Gabriela Rocha Santos	gabriela.rocha146@email.com	Salvador
147	Raul Alves Ribeiro	raul.alves147@email.com	Vitória
148	Talita Silva Pereira	talita.silva148@email.com	Santos
149	Samuel Monteiro Souza	\N	FLORIANOPOLIS
150	Henrique Lima Rodrigues	henrique.lima150@email.com	Rio de Janeiro
151	Arthur Nascimento Santos	arthur.nascimento151@email.com	Rio de Janeiro
152	Paulo Monteiro Silva	paulo.monteiro152@email.com	Salvador
153	Bianca Carvalho Ribeiro	bianca.carvalho153@email.com	Curitiba
154	Vinicius Gomes Carvalho	vinicius.gomes154@email.com	Florianópolis
155	Eduarda Rodrigues Carvalho	eduarda.rodrigues155@email.com	Goiânia
156	Vinicius Ribeiro Lima	 vinicius.ribeiro156@email.com 	Brasília
157	Henrique Ribeiro Monteiro	henrique.ribeiro157@email.com	Belo Horizonte
158	Priscila Rocha Santos	priscila.rocha158@email.com	SALVADOR
159	Talita Nascimento Silva	talita.nascimento159@email.com	Vitória
160	ANA ARAÚJO SANTOS	ana.araujo160@email.com	Campinas
161	Priscila Alves Carvalho	priscila.alves161@email.com	Uberlândia
162	Mariana Rocha Monteiro	mariana.rocha162@email.com	São Paulo
163	Bruno Almeida Costa	bruno.almeida163@email.com	Fortaleza
164	Talita Gomes Souza	talita.gomes164@email.com	Santos
165	Henrique Gomes Silva	HENRIQUE.GOMES165@EMAIL.COM	Uberlândia
166	Yasmin Monteiro Lima	yasmin.monteiro166@email.com	Vitória
167	arthur almeida carvalho	arthur.almeida167@email.com	Florianópolis
168	Caio Rodrigues Ribeiro	caio.rodrigues168@email.com	Campinas
169	Thiago Carvalho Oliveira	thiago.carvalho169@email.com	Salvador
170	Débora Rodrigues Alves	 leonardo.rodrigues136@email.com 	VITORIA
171	Talita Mendes Fernandes	talita.mendes171@email.com	Florianópolis
172	Bianca Nascimento Gomes	\N	goiânia
173	Renata Mendes Souza	renata.mendes173@email.com	Vitória
174	Emily Carvalho Costa	emily.carvalho174@email.com	Florianópolis
175	Larissa Almeida Alves	larissa.almeida175@email.com	Uberlândia
176	Bianca Gomes Nascimento	bianca.gomes176@email.com	Salvador
177	Helena Silva Alves	\N	Fortaleza
178	Larissa Gomes Mendes	larissa.gomes178@email.com	Uberlândia
179	Rafael Silva Costa	carlos.monteiro70@email.com	Campinas
180	eduarda mendes carvalho	eduarda.mendes180@email.com	Uberlândia
181	Fernanda Ribeiro Santos	fernanda.ribeiro181@email.com	FORTALEZA
182	Kauã Mendes Carvalho	kaua.mendes182@email.com	Florianópolis
183	Vinicius Souza Santos	vinicius.souza183@email.com	Porto Alegre
184	Amanda Santos Fernandes	amanda.santos184@email.com	Uberlândia
185	Carlos Silva Santos	carlos.silva185@email.com	Belo Horizonte
186	Eduarda Souza Almeida	eduarda.souza186@email.com	Goiania
187	Renata Lima Silva	 renata.lima187@email.com 	Recife
188	Otávio Costa Souza	otavio.costa188@email.com	Belo Horizonte
189	Felipe Costa Souza	\N	Rio de Janeiro
190	Raul Costa Mendes	raul.costa190@email.com	Santos
191	Bianca Pereira Rocha	bianca.pereira191@email.com	Fortaleza
192	Leonardo Nascimento Ribeiro	leonardo.nascimento192@email.com	Florianópolis
193	daniel pereira ribeiro	vinicius.souza183@email.com	Belo Horizonte
194	Gustavo Alves Nascimento	gustavo.alves194@email.com	fortaleza
195	Gustavo Costa Monteiro	gustavo.costa195@email.com	Goiânia
196	Gabriela Costa Araújo	gabriela.costa196@email.com	Uberlândia
197	Thiago Alves Fernandes	thiago.alves197@email.com	Uberlândia
198	 Carlos Carvalho Pereira 	carlos.carvalho198@email.com	Goiânia
199	Enzo Costa Silva	enzo.costa199@email.com	Goiânia
200	Fernanda Silva Rocha	fernanda.silva200@email.com	Campinas
201	Gabriela Alves Alves	gabriela.alves201@email.com	Goiânia
202	NICOLAS FERNANDES SANTOS	nicolas.fernandes202@email.com	Porto Alegre
203	bianca araújo alves	bianca.araujo203@email.com	Vitória
204	Sofia Araújo Souza	sofia.araujo204@email.com	Florianópolis
205	Raul Almeida Fernandes	\N	Uberlândia
206	Renata Souza Carvalho	renata.souza206@email.com	Curitiba
207	Larissa Martins Silva	matheus.mendes57@email.com	Porto Alegre
208	Lucas Costa Silva	lucas.costa208@email.com	BELO HORIZONTE
209	Vinicius Lima Pereira	vinicius.lima209@email.com	curitiba
210	Bianca Santos Oliveira	bianca.santos210@email.com	São Paulo
211	Pedro Rocha Ribeiro	pedro.rocha211@email.com	Salvador
212	Daniel Almeida Gomes	daniel.almeida212@email.com	 São Paulo 
213	Paulo Araújo Araújo	paulo.araujo213@email.com	Belo Horizonte
214	Emily Nascimento Mendes	emily.nascimento214@email.com	Rio de Janeiro
215	Caio Costa Oliveira	caio.costa215@email.com	Florianópolis
216	Ana Nascimento Ribeiro	ana.nascimento216@email.com	Belo Horizonte
217	Carlos Araújo Oliveira	carlos.araujo217@email.com	Curitiba
218	 Isabela Ribeiro Pereira 	isabela.ribeiro218@email.com	Campinas
219	Pedro Martins Carvalho	pedro.martins219@email.com	Santos
220	Yasmin Mendes Nascimento	YASMIN.MENDES220@EMAIL.COM	Vitória
221	Natália Almeida Monteiro	natalia.almeida221@email.com	VITORIA
222	Carlos Araújo Rocha	carlos.araujo222@email.com	Uberlândia
223	 Caio Rodrigues Nascimento 	caio.rodrigues223@email.com	Salvador
224	kauã oliveira silva	kaua.oliveira224@email.com	Curitiba
225	FERNANDA LIMA OLIVEIRA	fernanda.lima225@email.com	Santos
226	Isabela Oliveira Costa	isabela.oliveira226@email.com	Recife
227	Bruno Rocha Carvalho	bruno.rocha227@email.com	Vitória
228	Isabela Fernandes Carvalho	isabela.fernandes228@email.com	Curitiba
229	Talita Oliveira Pereira	talita.oliveira229@email.com	Uberlândia
230	Débora Monteiro Mendes	debora.monteiro230@email.com	Porto Alegre
231	Marina Costa Pereira	marina.costa231@email.com	Brasília
232	Ana Gomes Nascimento	ana.gomes232@email.com	Campinas
233	Emily Araújo Fernandes	emily.araujo233@email.com	São Paulo
234	Júlia Lima Rocha	julia.lima234@email.com	Florianópolis
235	Larissa Martins Pereira	larissa.martins235@email.com	Belo Horizonte
236	Samuel Rocha Ribeiro	samuel.rocha236@email.com	Recife
237	Olivia Gomes Almeida	raul.alves147@email.com	Salvador
238	Matheus Fernandes Carvalho	matheus.fernandes238@email.com	Salvador
239	Júlia Souza Souza	julia.souza239@email.com	Porto Alegre
240	Emily Monteiro Nascimento	carlos.monteiro70@email.com	GOIANIA
241	Helena Rodrigues Ribeiro	helena.rodrigues241@email.com	Porto Alegre
242	Thiago Pereira Rodrigues	thiago.pereira242@email.com	Goiânia
243	Olivia Santos Oliveira	olivia.santos243@email.com	Rio de Janeiro
244	Rafael Pereira Ribeiro	rafael.pereira244@email.com	Brasília
245	Gabriela Gomes Araújo	gabriela.gomes245@email.com	Vitória
246	João Nascimento Rodrigues	joao.nascimento246@email.com	São Paulo
247	Nicolas Almeida Costa	 nicolas.almeida247@email.com 	FLORIANOPOLIS
248	Isabela Silva Fernandes	isabela.silva248@email.com	Salvador
249	Natália Fernandes Monteiro	 natalia.fernandes249@email.com 	Salvador
250	Arthur Monteiro Lima	arthur.monteiro250@email.com	Vitória
251	Enzo Oliveira Lima	enzo.oliveira251@email.com	Santos
252	ana rodrigues rocha	ana.rodrigues252@email.com	Belo Horizonte
253	flávia carvalho fernandes	flavia.carvalho253@email.com	Belo Horizonte
254	Paulo Mendes Carvalho	paulo.mendes254@email.com	CAMPINAS
255	Bruno Araújo Rodrigues	bruno.araujo255@email.com	São Paulo
256	Rafael Alves Oliveira	rafael.alves256@email.com	Porto Alegre
257	Pedro Santos Almeida	pedro.santos257@email.com	Campinas
258	Gabriela Ribeiro Costa	gabriela.ribeiro258@email.com	fortaleza
259	Nicolas Ribeiro Mendes	nicolas.ribeiro259@email.com	Florianópolis
260	Henrique Rocha Ribeiro	henrique.rocha260@email.com	Rio de Janeiro
261	 Rafael Monteiro Souza 	rafael.monteiro261@email.com	Salvador
262	Olivia Lima Alves	 olivia.lima262@email.com 	Recife
263	kauã rodrigues silva	 kaua.rodrigues263@email.com 	Fortaleza
264	Helena Pereira Monteiro	helena.pereira264@email.com	Salvador
265	Igor Oliveira Oliveira	igor.oliveira265@email.com	Goiânia
266	Sofia Mendes Almeida	sofia.mendes266@email.com	Recife
267	CARLOS SOUZA SOUZA	carlos.souza267@email.com	Porto Alegre
268	Bruno Lima Almeida	bruno.lima268@email.com	Goiânia
269	Helena Souza Fernandes	helena.souza269@email.com	brasília
270	otávio carvalho souza	otavio.carvalho270@email.com	Santos
271	Leonardo Costa Oliveira	leonardo.costa271@email.com	Fortaleza
272	Beatriz Alves Pereira	beatriz.alves272@email.com	Curitiba
273	Marina Pereira Araújo	marina.pereira273@email.com	Vitória
274	Yasmin Lima Ribeiro	yasmin.lima274@email.com	Vitória
275	Daniel Mendes Rodrigues	daniel.mendes275@email.com	Porto Alegre
276	Nicolas Silva Pereira	nicolas.silva276@email.com	Brasília
277	Yasmin Souza Ribeiro	yasmin.souza277@email.com	Vitória
278	Mariana Araújo Monteiro	mariana.araujo278@email.com	São Paulo
279	Matheus Costa Mendes	matheus.costa279@email.com	Uberlândia
280	João Rodrigues Monteiro	joao.rodrigues280@email.com	Belo Horizonte
281	PEDRO COSTA SILVA	pedro.costa281@email.com	belo horizonte
282	Thiago Mendes Mendes	thiago.mendes282@email.com	Brasília
283	Flávia Carvalho Fernandes	flavia.carvalho283@email.com	Fortaleza
284	Beatriz Gomes Pereira	beatriz.gomes284@email.com	São Paulo
285	Júlia Pereira Rocha	julia.pereira285@email.com	Goiânia
286	Paulo Costa Ribeiro	paulo.costa286@email.com	Santos
287	José Martins Nascimento	jose.martins287@email.com	Curitiba
288	Arthur Fernandes Fernandes	arthur.fernandes288@email.com	CURITIBA
289	Otávio Rodrigues Santos	otavio.rodrigues289@email.com	São Paulo
290	Fernanda Silva Ribeiro	fernanda.silva290@email.com	Fortaleza
291	Vinicius Monteiro Carvalho	vinicius.monteiro291@email.com	Belo Horizonte
292	Priscila Ribeiro Almeida	gustavo.costa195@email.com	Brasília
293	Fernanda Mendes Oliveira	fernanda.mendes293@email.com	Campinas
294	Bianca Silva Lima	bianca.silva294@email.com	Uberlândia
295	Arthur Monteiro Carvalho	leonardo.alves77@email.com	Florianópolis
296	Gustavo Martins Monteiro	gustavo.martins296@email.com	Belo Horizonte
297	Bruno Monteiro Almeida	bruno.monteiro297@email.com	Brasília
298	Júlia Lima Almeida	julia.lima298@email.com	Belo Horizonte
299	João Souza Mendes	joao.souza299@email.com	Florianópolis
300	Raul Rodrigues Mendes	samuel.rocha236@email.com	Recife
301	Paulo Almeida Fernandes	paulo.almeida301@email.com	Florianópolis
302	Sofia Carvalho Carvalho	sofia.carvalho302@email.com	florianópolis
303	Enzo Pereira Fernandes	enzo.pereira303@email.com	Santos
304	Bianca Araújo Santos	bianca.araujo304@email.com	Fortaleza
305	Natália Costa Mendes	natalia.costa305@email.com	Goiânia
306	Samuel Gomes Oliveira	samuel.gomes306@email.com	Recife
307	Fernanda Monteiro Oliveira	fernanda.monteiro307@email.com	Brasilia
308	Fernanda Fernandes Santos	fernanda.fernandes308@email.com	CURITIBA
309	Thiago Rodrigues Fernandes	thiago.rodrigues309@email.com	Florianópolis
310	Matheus Silva Oliveira	matheus.silva310@email.com	Santos
311	Enzo Monteiro Oliveira	enzo.monteiro311@email.com	Brasília
312	 Gustavo Costa Rodrigues 	gustavo.costa312@email.com	Campinas
313	Olivia Alves Souza	carlos.nascimento53@email.com	Sao Paulo
314	Raul Fernandes Araújo	raul.fernandes314@email.com	Recife
315	Caio Gomes Almeida	caio.gomes315@email.com	Vitória
316	Felipe Ribeiro Ribeiro	felipe.ribeiro316@email.com	fortaleza
317	Carlos Araújo Martins	carlos.araujo317@email.com	Brasília
318	Rafael Rodrigues Lima	rafael.rodrigues318@email.com	Vitória
319	Bianca Almeida Ribeiro	bianca.almeida319@email.com	Uberlândia
320	Priscila Gomes Almeida	priscila.gomes320@email.com	São Paulo
321	Fernanda Gomes Alves	fernanda.gomes321@email.com	Santos
322	Débora Nascimento Gomes	debora.nascimento322@email.com	são paulo
323	Igor Nascimento Martins	igor.nascimento323@email.com	São Paulo
324	Larissa Gomes Silva	larissa.gomes324@email.com	Campinas
325	Sofia Fernandes Carvalho	sofia.fernandes325@email.com	Rio de Janeiro
326	Nicolas Carvalho Pereira	nicolas.carvalho326@email.com	Salvador
327	Daniel Alves Rocha	daniel.alves327@email.com	Brasília
328	YASMIN OLIVEIRA SANTOS	yasmin.oliveira328@email.com	Curitiba
329	Isabela Pereira Almeida	isabela.pereira329@email.com	Florianópolis
330	Ana Pereira Fernandes	ana.pereira330@email.com	Recife
331	Emily Rocha Nascimento	emily.rocha331@email.com	Porto Alegre
332	MARIANA MENDES RODRIGUES	mariana.mendes332@email.com	Campinas
333	Arthur Araújo Costa	arthur.araujo333@email.com	Uberlândia
334	Henrique Costa Silva	henrique.costa334@email.com	Goiânia
335	Débora Nascimento Lima	debora.nascimento335@email.com	SANTOS
336	Caio Rodrigues Carvalho	caio.rodrigues336@email.com	Belo Horizonte
337	Larissa Nascimento Rodrigues	larissa.nascimento337@email.com	Uberlândia
338	Rafael Nascimento Santos	rafael.nascimento338@email.com	Curitiba
339	Rafael Rocha Costa	rafael.rocha339@email.com	Fortaleza
340	Flávia Rodrigues Rocha	flavia.rodrigues340@email.com	Brasília
341	Camila Mendes Carvalho	camila.mendes341@email.com	Curitiba
342	Bruno Nascimento Rodrigues	bruno.nascimento342@email.com	Rio de Janeiro
343	Sofia Rodrigues Fernandes	sofia.rodrigues343@email.com	Curitiba
344	Beatriz Pereira Lima	beatriz.pereira344@email.com	Porto Alegre
345	PAULO FERNANDES SILVA	paulo.fernandes345@email.com	Goiânia
346	Rafael Ribeiro Rodrigues	rafael.ribeiro346@email.com	Curitiba
347	ana monteiro alves	ana.monteiro347@email.com	Santos
348	Leonardo Araújo Mendes	camila.oliveira66@email.com	Goiânia
349	Débora Oliveira Santos	debora.oliveira349@email.com	Vitória
350	Arthur Rocha Ribeiro	arthur.rocha350@email.com	Vitória
351	Daniel Fernandes Nascimento	daniel.fernandes351@email.com	Fortaleza
352	Eduarda Ribeiro Souza	eduarda.ribeiro352@email.com	Uberlândia
353	Flávia Souza Araújo	flavia.souza353@email.com	Fortaleza
354	Talita Lima Araújo	talita.lima354@email.com	Porto Alegre
355	Samuel Ribeiro Araújo	samuel.ribeiro355@email.com	Florianópolis
356	Lucas Alves Oliveira	lucas.alves356@email.com	Florianópolis
357	matheus carvalho costa	matheus.carvalho357@email.com	Porto Alegre
358	Samuel Ribeiro Lima	samuel.ribeiro358@email.com	Brasília
359	Renata Rocha Almeida	renata.rocha359@email.com	salvador
360	Camila Silva Mendes	camila.silva360@email.com	São Paulo
361	Bianca Fernandes Souza	bianca.fernandes361@email.com	brasília
362	Gustavo Santos Gomes	gustavo.santos362@email.com	Curitiba
363	Kauã Gomes Pereira	kaua.gomes363@email.com	Recife
364	Rafael Carvalho Gomes	rafael.carvalho364@email.com	Santos
365	Arthur Alves Almeida	arthur.alves365@email.com	Porto Alegre
366	Olivia Ribeiro Costa	caio.pereira50@email.com	Santos
367	Henrique Monteiro Oliveira	henrique.monteiro367@email.com	Brasília
368	Matheus Alves Fernandes	carlos.monteiro70@email.com	Florianopolis
369	Bianca Fernandes Lima	bianca.fernandes369@email.com	Santos
370	Sofia Mendes Carvalho	sofia.mendes370@email.com	Brasília
371	Matheus Martins Gomes	matheus.martins371@email.com	Fortaleza
372	Amanda Fernandes Costa	amanda.fernandes372@email.com	Goiânia
373	Talita Costa Costa	talita.costa373@email.com	Santos
374	Bianca Almeida Carvalho	bianca.almeida374@email.com	BELO HORIZONTE
375	Henrique Fernandes Gomes	yasmin.souza277@email.com	são paulo
376	Renata Nascimento Nascimento	renata.nascimento376@email.com	São Paulo
377	Priscila Costa Fernandes	priscila.costa377@email.com	Salvador
378	Gustavo Fernandes Ribeiro	flavia.carvalho253@email.com	Goiânia
379	Camila Carvalho Lima	camila.carvalho379@email.com	Curitiba
380	Leonardo Rodrigues Araújo	leonardo.rodrigues380@email.com	Curitiba
381	OTÁVIO SOUZA OLIVEIRA	otavio.souza381@email.com	Salvador
382	Emily Silva Mendes	 emily.silva382@email.com 	Fortaleza
383	Amanda Lima Araújo	amanda.lima383@email.com	rio de janeiro
384	Henrique Almeida Martins	henrique.almeida384@email.com	salvador
385	Arthur Alves Fernandes	arthur.alves385@email.com	Brasília
386	Kauã Rocha Almeida	kaua.rocha386@email.com	Recife
387	Kauã Araújo Oliveira	kaua.araujo387@email.com	Rio de Janeiro
388	Ana Rocha Rocha	ana.rocha388@email.com	Uberlândia
389	Felipe Alves Santos	felipe.alves389@email.com	Santos
390	Nicolas Lima Nascimento	nicolas.lima390@email.com	Santos
391	Júlia Santos Alves	julia.santos391@email.com	Brasília
392	Henrique Costa Costa	HENRIQUE.COSTA392@EMAIL.COM	Curitiba
393	Karen Pereira Mendes	karen.pereira393@email.com	Florianópolis
394	Matheus Rodrigues Ribeiro	matheus.rodrigues394@email.com	Goiânia
395	Karen Santos Araújo	karen.santos395@email.com	Florianópolis
396	Eduarda Carvalho Mendes	eduarda.carvalho396@email.com	Goiânia
397	Ana Alves Lima	ana.alves397@email.com	Salvador
398	Lucas Silva Rodrigues	lucas.silva398@email.com	Rio de Janeiro
399	Sofia Souza Gomes	SOFIA.SOUZA399@EMAIL.COM	Santos
400	Gustavo Nascimento Santos	gustavo.nascimento400@email.com	Goiânia
401	José Gomes Pereira	jose.gomes401@email.com	Campinas
402	VINICIUS CARVALHO NASCIMENTO	\N	Curitiba
403	Emily Fernandes Gomes	emily.fernandes403@email.com	Vitória
404	Sofia Nascimento Martins	SOFIA.NASCIMENTO404@EMAIL.COM	Uberlândia
405	Bianca Souza Oliveira	bianca.souza405@email.com	Fortaleza
406	Larissa Ribeiro Rocha	larissa.ribeiro406@email.com	Uberlândia
407	Gabriela Nascimento Oliveira	gabriela.nascimento407@email.com	Belo Horizonte
408	beatriz lima carvalho	beatriz.lima408@email.com	Vitória
409	Mariana Rocha Ribeiro	mariana.rocha409@email.com	Vitória
410	Igor Pereira Fernandes	igor.pereira410@email.com	Santos
411	Lucas Santos Araújo	daniel.almeida212@email.com	rio de janeiro
412	Beatriz Martins Gomes	beatriz.martins412@email.com	Sao Paulo
413	Bianca Rodrigues Martins	bianca.rodrigues413@email.com	Uberlândia
414	Priscila Rocha Martins	priscila.rocha414@email.com	Goiânia
415	Bruno Nascimento Silva	bruno.nascimento415@email.com	Belo Horizonte
416	Natália Souza Costa	natalia.souza416@email.com	Uberlândia
417	Paulo Santos Lima	paulo.santos417@email.com	Salvador
418	Bianca Nascimento Carvalho	BIANCA.NASCIMENTO418@EMAIL.COM	Florianópolis
419	Gabriela Monteiro Nascimento	lucas.silva398@email.com	Vitória
420	Paulo Rocha Lima	paulo.rocha420@email.com	CAMPINAS
421	Helena Pereira Rodrigues	helena.pereira421@email.com	Salvador
422	José Alves Mendes	jose.alves422@email.com	Vitória
423	Kauã Alves Costa	kaua.alves423@email.com	Curitiba
424	Daniel Araújo Rocha	daniel.araujo424@email.com	São Paulo
425	Otávio Lima Fernandes	otavio.lima425@email.com	São Paulo
426	Isabela Martins Lima	isabela.martins426@email.com	Curitiba
427	Amanda Lima Silva	amanda.lima427@email.com	Goiânia
428	Igor Souza Pereira	igor.souza428@email.com	São Paulo
429	Daniel Costa Silva	daniel.costa429@email.com	Brasília
430	Enzo Martins Rodrigues	enzo.martins430@email.com	Fortaleza
431	Arthur Silva Oliveira	arthur.silva431@email.com	Campinas
432	Pedro Martins Rodrigues	pedro.martins432@email.com	Santos
433	Felipe Alves Silva	felipe.alves433@email.com	Uberlândia
434	marina costa fernandes	marina.costa434@email.com	Campinas
435	Renata Pereira Rocha	renata.pereira435@email.com	Goiânia
436	Ana Carvalho Araújo	ana.carvalho436@email.com	Campinas
437	Enzo Almeida Araújo	enzo.almeida437@email.com	São Paulo
438	Otávio Nascimento Oliveira	otavio.nascimento438@email.com	curitiba
439	Fernanda Araújo Nascimento	fernanda.araujo439@email.com	Santos
440	João Nascimento Souza	joao.nascimento440@email.com	Curitiba
441	Otávio Mendes Nascimento	otavio.mendes441@email.com	Salvador
442	Bianca Rocha Martins	bianca.rocha442@email.com	Salvador
443	Gustavo Araújo Mendes	gustavo.araujo443@email.com	São Paulo
444	Beatriz Nascimento Gomes	beatriz.nascimento444@email.com	Campinas
445	Emily Mendes Nascimento	emily.mendes445@email.com	Florianópolis
446	Isabela Mendes Martins	isabela.mendes446@email.com	Recife
447	Matheus Rocha Alves	matheus.rocha447@email.com	Belo Horizonte
448	rafael monteiro mendes	rafael.monteiro448@email.com	Recife
449	Matheus Mendes Santos	matheus.mendes449@email.com	Curitiba
450	Camila Souza Carvalho	camila.souza450@email.com	RECIFE
451	Arthur Rodrigues Carvalho	arthur.rodrigues451@email.com	Vitória
452	Kauã Oliveira Ribeiro	isabela.oliveira226@email.com	Santos
453	gabriela martins ribeiro	gabriela.martins453@email.com	São Paulo
454	Vinicius Martins Monteiro	vinicius.martins454@email.com	Fortaleza
455	Matheus Araújo Rocha	matheus.araujo455@email.com	Santos
456	Olivia Rocha Almeida	\N	Curitiba
457	Amanda Santos Carvalho	amanda.santos457@email.com	Fortaleza
458	Matheus Monteiro Nascimento	matheus.rodrigues52@email.com	São Paulo
459	Samuel Araújo Souza	samuel.araujo459@email.com	Curitiba
460	Paulo Silva Martins	paulo.silva460@email.com	Recife
461	Carlos Almeida Araújo	carlos.almeida461@email.com	Goiânia
462	GUSTAVO LIMA ARAÚJO	\N	VITORIA
463	Rafael Nascimento Lima	rafael.nascimento463@email.com	São Paulo
464	Henrique Rodrigues Monteiro	 henrique.rodrigues464@email.com 	Florianopolis
465	JOÃO RIBEIRO RODRIGUES	joao.ribeiro465@email.com	Belo Horizonte
466	Ana Martins Ribeiro	ana.martins466@email.com	São Paulo
467	igor martins costa	igor.martins467@email.com	Porto Alegre
468	Emily Lima Fernandes	emily.lima468@email.com	Vitória
469	Isabela Costa Gomes	isabela.costa469@email.com	Belo Horizonte
470	Carlos Lima Nascimento	carlos.lima470@email.com	Porto Alegre
471	Isabela Oliveira Souza	isabela.oliveira471@email.com	Porto Alegre
472	Yasmin Pereira Araújo	yasmin.pereira472@email.com	Salvador
473	Nicolas Nascimento Ribeiro	nicolas.nascimento473@email.com	Porto Alegre
474	GABRIELA FERNANDES GOMES	gabriela.fernandes474@email.com	Goiânia
475	Gustavo Almeida Carvalho	 gustavo.almeida475@email.com 	Goiânia
476	 Isabela Martins Almeida 	isabela.martins476@email.com	Florianópolis
477	Otávio Araújo Almeida	otavio.araujo477@email.com	vitória
478	 Igor Fernandes Ribeiro 	igor.fernandes478@email.com	Recife
479	Gabriela Fernandes Ribeiro	gabriela.fernandes479@email.com	São Paulo
480	Nicolas Costa Lima	 nicolas.costa480@email.com 	Florianópolis
481	Beatriz Monteiro Gomes	beatriz.monteiro481@email.com	são paulo
482	Eduarda Alves Silva	eduarda.alves482@email.com	recife
483	Bianca Gomes Ribeiro	bianca.gomes483@email.com	Recife
484	Carlos Almeida Monteiro	carlos.almeida484@email.com	Uberlândia
485	Priscila Santos Almeida	priscila.santos485@email.com	PORTO ALEGRE
486	Enzo Pereira Costa	enzo.pereira486@email.com	Vitoria
487	Flávia Carvalho Araújo	flavia.carvalho487@email.com	Brasília
488	 Daniel Monteiro Oliveira 	daniel.monteiro488@email.com	Curitiba
489	Gustavo Ribeiro Costa	gustavo.ribeiro489@email.com	Belo Horizonte
490	 Thiago Fernandes Mendes 	thiago.fernandes490@email.com	Belo Horizonte
491	Marina Fernandes Carvalho	marina.fernandes491@email.com	Santos
492	Otávio Nascimento Martins	otavio.nascimento492@email.com	CURITIBA
493	pedro souza silva	pedro.souza493@email.com	Fortaleza
494	PRISCILA MENDES GOMES	priscila.mendes494@email.com	Recife
495	Thiago Lima Santos	thiago.lima495@email.com	Goiânia
496	Karen Pereira Nascimento	karen.pereira496@email.com	rio de janeiro
497	Pedro Mendes Araújo	pedro.mendes497@email.com	goiânia
498	 Júlia Carvalho Alves 	julia.carvalho498@email.com	Brasília
499	Flávia Costa Rocha	flavia.costa499@email.com	Belo Horizonte
500	Gabriela Rocha Fernandes	gabriela.rocha500@email.com	Porto Alegre
501	Carlos Silva Martins	carlos.silva501@email.com	São Paulo
502	Otávio Gomes Mendes	otavio.gomes502@email.com	Porto Alegre
503	Gustavo Martins Ribeiro	gustavo.martins503@email.com	Uberlândia
504	Júlia Alves Pereira	julia.alves504@email.com	São Paulo
505	Yasmin Araújo Rocha	yasmin.araujo505@email.com	Florianópolis
506	Renata Gomes Rocha	renata.gomes506@email.com	Porto Alegre
507	JOÃO NASCIMENTO FERNANDES	joao.nascimento507@email.com	Belo Horizonte
508	Caio Silva Ribeiro	caio.silva508@email.com	Fortaleza
509	GABRIELA ROCHA SANTOS	gabriela.rocha509@email.com	Curitiba
510	Karen Alves Santos	karen.alves510@email.com	Uberlândia
511	Olivia Pereira Almeida	olivia.pereira511@email.com	Vitoria
512	Leonardo Mendes Monteiro	leonardo.mendes512@email.com	Salvador
513	Arthur Almeida Nascimento	arthur.almeida513@email.com	São Paulo
514	Gustavo Rocha Alves	gustavo.rocha514@email.com	Rio de Janeiro
515	Paulo Nascimento Gomes	paulo.nascimento515@email.com	goiânia
516	Helena Oliveira Costa	helena.oliveira516@email.com	Curitiba
517	Helena Rocha Ribeiro	helena.rocha517@email.com	Vitória
518	Ana Gomes Pereira	ana.gomes518@email.com	Florianopolis
519	Júlia Gomes Carvalho	julia.gomes519@email.com	Fortaleza
520	Beatriz Mendes Nascimento	beatriz.mendes520@email.com	Rio de Janeiro
521	 Karen Mendes Carvalho 	karen.mendes521@email.com	Salvador
522	Kauã Santos Alves	kaua.santos522@email.com	brasília
523	Mariana Araújo Silva	mariana.araujo523@email.com	Campinas
524	Enzo Almeida Gomes	enzo.almeida524@email.com	RIO DE JANEIRO
525	 Débora Almeida Silva 	debora.almeida525@email.com	Vitoria
526	Kauã Martins Silva	kaua.martins526@email.com	Uberlândia
527	isabela ribeiro nascimento	isabela.ribeiro527@email.com	Florianópolis
528	Daniel Lima Alves	daniel.lima528@email.com	Uberlândia
529	Lucas Ribeiro Monteiro	lucas.ribeiro529@email.com	Vitoria
530	Henrique Souza Rodrigues	\N	Recife
531	raul martins fernandes	raul.martins531@email.com	Recife
532	Larissa Gomes Souza	larissa.gomes532@email.com	São Paulo
533	Raul Nascimento Carvalho	raul.nascimento533@email.com	Florianópolis
534	Beatriz Fernandes Almeida	beatriz.fernandes534@email.com	Curitiba
535	Fernanda Martins Almeida	 fernanda.martins535@email.com 	Brasília
536	Eduarda Pereira Oliveira	eduarda.pereira536@email.com	Fortaleza
537	Júlia Santos Martins	julia.santos537@email.com	Santos
538	Eduarda Oliveira Costa	eduarda.oliveira538@email.com	Vitória
539	Marina Alves Almeida	marina.alves539@email.com	Campinas
540	Lucas Araújo Souza	lucas.araujo540@email.com	PORTO ALEGRE
541	Priscila Martins Almeida	priscila.martins541@email.com	Brasília
542	Karen Monteiro Araújo	karen.monteiro542@email.com	Brasília
543	Mariana Silva Rocha	 mariana.silva543@email.com 	Uberlândia
544	Rafael Fernandes Martins	rafael.fernandes544@email.com	BRASILIA
545	BIANCA GOMES SANTOS	bianca.gomes545@email.com	Recife
546	Priscila Costa Almeida	thiago.fernandes490@email.com	Uberlândia
547	Caio Santos Fernandes	 caio.santos547@email.com 	Brasília
548	João Ribeiro Pereira	joao.ribeiro548@email.com	recife
549	Gabriela Silva Araújo	gabriela.silva549@email.com	Santos
550	Camila Almeida Costa	camila.almeida550@email.com	Florianópolis
551	Renata Araújo Oliveira	renata.araujo551@email.com	Curitiba
552	Priscila Mendes Santos	PRISCILA.MENDES552@EMAIL.COM	Uberlândia
553	Fernanda Oliveira Fernandes	fernanda.oliveira553@email.com	São Paulo
554	Leonardo Araújo Fernandes	leonardo.araujo554@email.com	Uberlândia
555	Arthur Monteiro Fernandes	arthur.monteiro555@email.com	Belo Horizonte
556	Felipe Nascimento Rocha	felipe.nascimento556@email.com	Belo Horizonte
557	Daniel Silva Santos	daniel.silva557@email.com	Fortaleza
558	Emily Gomes Monteiro	emily.gomes558@email.com	Belo Horizonte
559	Natália Mendes Silva	natalia.mendes559@email.com	Belo Horizonte
560	Felipe Carvalho Costa	felipe.carvalho560@email.com	Campinas
561	Kauã Nascimento Alves	kaua.nascimento561@email.com	Porto Alegre
562	Gustavo Pereira Costa	gustavo.pereira562@email.com	Curitiba
563	Talita Araújo Silva	talita.araujo563@email.com	Recife
564	Yasmin Gomes Araújo	 yasmin.gomes564@email.com 	Fortaleza
565	Lucas Ribeiro Mendes	lucas.ribeiro565@email.com	Porto Alegre
566	Natália Monteiro Santos	natalia.monteiro566@email.com	Curitiba
567	camila rocha costa	camila.rocha567@email.com	brasília
568	Vinicius Araújo Costa	vinicius.araujo568@email.com	Goiânia
569	Amanda Rodrigues Pereira	amanda.rodrigues569@email.com	Brasília
570	Marina Monteiro Souza	marina.monteiro570@email.com	Uberlândia
571	Larissa Martins Pereira	larissa.martins571@email.com	Uberlândia
572	Camila Araújo Gomes	camila.araujo572@email.com	Porto Alegre
573	Natália Araújo Mendes	natalia.araujo573@email.com	Brasília
574	Marina Rocha Oliveira	marina.rocha574@email.com	Rio de Janeiro
575	Natália Carvalho Araújo	joao.ribeiro465@email.com	Belo Horizonte
576	Daniel Souza Martins	daniel.souza576@email.com	Recife
577	Sofia Souza Martins	sofia.souza577@email.com	fortaleza
578	Emily Santos Almeida	emily.santos578@email.com	Vitória
579	Mariana Nascimento Carvalho	mariana.nascimento579@email.com	Recife
580	Débora Lima Silva	debora.lima580@email.com	Santos
581	Nicolas Ribeiro Rodrigues	nicolas.ribeiro581@email.com	Florianópolis
582	Raul Pereira Alves	raul.pereira582@email.com	Recife
583	José Ribeiro Nascimento	jose.ribeiro583@email.com	Uberlândia
584	Olivia Monteiro Rocha	olivia.monteiro584@email.com	fortaleza
585	Marina Araújo Ribeiro	marina.araujo585@email.com	Uberlândia
586	Samuel Mendes Almeida	samuel.mendes586@email.com	Curitiba
587	Renata Martins Carvalho	renata.martins587@email.com	Rio de Janeiro
588	Felipe Rocha Rocha	felipe.rocha588@email.com	goiânia
589	Camila Carvalho Almeida	camila.carvalho589@email.com	Florianópolis
590	Bruno Almeida Carvalho	bruno.almeida590@email.com	Uberlândia
591	Pedro Costa Martins	PEDRO.COSTA591@EMAIL.COM	Porto Alegre
592	Mariana Mendes Mendes	mariana.mendes592@email.com	Brasília
593	Samuel Souza Lima	samuel.souza593@email.com	Vitória
594	Larissa Lima Costa	larissa.lima594@email.com	Santos
595	Felipe Mendes Rocha	julia.carvalho498@email.com	Rio de Janeiro
596	Amanda Souza Fernandes	enzo.monteiro311@email.com	Salvador
597	Sofia Carvalho Carvalho	sofia.carvalho597@email.com	Vitória
598	Priscila Carvalho Araújo	priscila.carvalho598@email.com	São Paulo
599	Rafael Martins Souza	rafael.martins599@email.com	São Paulo
600	Otávio Nascimento Rodrigues	otavio.nascimento600@email.com	Curitiba
601	Olivia Pereira Lima	olivia.pereira601@email.com	Brasília
602	Daniel Mendes Costa	daniel.mendes602@email.com	Vitória
603	Carlos Mendes Lima	CARLOS.MENDES603@EMAIL.COM	Curitiba
604	 Paulo Martins Oliveira 	PAULO.MARTINS604@EMAIL.COM	Brasília
605	THIAGO SOUZA FERNANDES	thiago.souza605@email.com	Vitória
606	ARTHUR MONTEIRO GOMES	arthur.monteiro606@email.com	Santos
607	Enzo Alves Monteiro	enzo.alves607@email.com	Uberlândia
608	Karen Carvalho Fernandes	 vinicius.ribeiro156@email.com 	Rio de Janeiro
609	Sofia Pereira Santos	sofia.pereira609@email.com	Curitiba
610	Pedro Nascimento Rodrigues	pedro.nascimento610@email.com	Recife
611	Enzo Gomes Oliveira	enzo.gomes611@email.com	Florianópolis
612	Felipe Carvalho Pereira	felipe.carvalho612@email.com	Uberlândia
613	Nicolas Costa Souza	nicolas.costa613@email.com	Brasília
614	Kauã Pereira Rocha	kaua.pereira614@email.com	Rio de Janeiro
615	Olivia Mendes Mendes	olivia.mendes615@email.com	Rio de Janeiro
616	Carlos Souza Silva	carlos.souza616@email.com	São Paulo
617	Gustavo Almeida Lima	 gustavo.almeida617@email.com 	Florianópolis
618	Bianca Martins Alves	bianca.martins618@email.com	Goiânia
619	Igor Rocha Silva	igor.rocha619@email.com	são paulo
620	raul gomes fernandes	raul.gomes620@email.com	SALVADOR
621	Arthur Alves Fernandes	arthur.alves621@email.com	Porto Alegre
622	Nicolas Ribeiro Monteiro	nicolas.ribeiro622@email.com	Porto Alegre
623	 Olivia Lima Santos 	olivia.lima623@email.com	Porto Alegre
624	Enzo Almeida Martins	enzo.almeida624@email.com	Florianópolis
625	Gabriela Carvalho Silva	gabriela.carvalho625@email.com	salvador
626	Gustavo Lima Rocha	gustavo.lima626@email.com	Recife
627	João Silva Lima	joao.silva627@email.com	Salvador
628	Olivia Araújo Nascimento	olivia.araujo628@email.com	Porto Alegre
629	Rafael Martins Lima	rafael.martins629@email.com	Brasília
630	Débora Monteiro Gomes	debora.monteiro630@email.com	Recife
631	Débora Rocha Carvalho	debora.rocha631@email.com	Recife
632	débora souza fernandes	debora.souza632@email.com	Campinas
633	Ana Silva Rocha	 ana.silva633@email.com 	Campinas
634	Gabriela Pereira Rodrigues	gabriela.pereira634@email.com	Goiania
635	Júlia Nascimento Almeida	julia.nascimento635@email.com	Salvador
636	Raul Ribeiro Alves	RAUL.RIBEIRO636@EMAIL.COM	Recife
637	Helena Ribeiro Alves	helena.ribeiro637@email.com	Vitória
638	Rafael Santos Rodrigues	rafael.santos638@email.com	Campinas
639	Caio Alves Fernandes	caio.alves639@email.com	Fortaleza
640	Bruno Santos Almeida	bruno.santos640@email.com	Goiânia
641	priscila almeida lima	priscila.almeida641@email.com	Vitória
642	Lucas Fernandes Costa	lucas.fernandes642@email.com	Curitiba
643	Marina Martins Monteiro	marina.martins643@email.com	Campinas
644	Renata Nascimento Souza	renata.nascimento644@email.com	fortaleza
645	Priscila Ribeiro Martins	priscila.ribeiro645@email.com	VITORIA
646	Renata Rodrigues Mendes	renata.rodrigues646@email.com	Vitória
647	Bruno Silva Rodrigues	bruno.silva647@email.com	Fortaleza
648	Larissa Rodrigues Oliveira	larissa.rodrigues648@email.com	Vitória
649	Nicolas Fernandes Santos	nicolas.fernandes649@email.com	São Paulo
650	Natália Carvalho Araújo	 natalia.carvalho650@email.com 	Brasília
651	Bruno Carvalho Nascimento	bruno.carvalho651@email.com	Goiânia
652	Olivia Souza Mendes	olivia.souza652@email.com	Florianópolis
653	Arthur Gomes Lima	arthur.gomes653@email.com	Goiânia
654	Enzo Souza Almeida	enzo.souza654@email.com	Goiânia
655	Larissa Souza Alves	larissa.souza655@email.com	Brasília
656	vinicius rocha almeida	vinicius.rocha656@email.com	Florianópolis
657	otávio pereira almeida	otavio.pereira657@email.com	Goiânia
658	Eduarda Monteiro Ribeiro	eduarda.monteiro658@email.com	Fortaleza
659	Júlia Araújo Fernandes	julia.araujo659@email.com	Salvador
660	José Lima Almeida	jose.lima660@email.com	Brasília
661	Gustavo Fernandes Martins	gustavo.fernandes661@email.com	Fortaleza
662	Paulo Rocha Lima	paulo.rocha662@email.com	Porto Alegre
663	Caio Martins Mendes	caio.martins663@email.com	Florianópolis
664	José Almeida Mendes	jose.almeida664@email.com	brasília
665	Lucas Alves Carvalho	lucas.alves665@email.com	Porto Alegre
666	Eduarda Oliveira Pereira	eduarda.oliveira666@email.com	santos
667	Samuel Gomes Costa	samuel.gomes667@email.com	Brasília
668	Caio Martins Carvalho	caio.martins668@email.com	Curitiba
669	Igor Mendes Gomes	igor.mendes669@email.com	Brasília
670	Raul Oliveira Almeida	raul.oliveira670@email.com	Brasília
671	Eduarda Oliveira Fernandes	eduarda.oliveira671@email.com	campinas
672	Karen Rodrigues Lima	karen.rodrigues672@email.com	Rio de Janeiro
673	Natália Fernandes Silva	natalia.fernandes673@email.com	Porto Alegre
674	 Amanda Souza Almeida 	amanda.souza674@email.com	Porto Alegre
675	NATÁLIA COSTA OLIVEIRA	natalia.costa675@email.com	Florianópolis
676	Karen Monteiro Fernandes	karen.monteiro676@email.com	São Paulo
677	Talita Martins Gomes	talita.martins677@email.com	Rio de Janeiro
678	Eduarda Santos Martins	eduarda.santos678@email.com	SALVADOR
679	Kauã Pereira Alves	kaua.pereira679@email.com	Uberlândia
680	Amanda Lima Santos	amanda.lima680@email.com	Fortaleza
681	Yasmin Rocha Monteiro	bianca.fernandes369@email.com	Santos
682	Mariana Souza Oliveira	mariana.souza682@email.com	Fortaleza
683	Paulo Ribeiro Almeida	paulo.ribeiro683@email.com	São Paulo
684	Renata Lima Carvalho	renata.lima684@email.com	Florianópolis
685	Ana Alves Oliveira	ana.alves685@email.com	Brasília
686	NATÁLIA ALVES MARTINS	natalia.alves686@email.com	Rio de Janeiro
687	Gabriela Rocha Mendes	gabriela.rocha687@email.com	Recife
688	Eduarda Silva Silva	eduarda.silva688@email.com	Florianópolis
689	Fernanda Rodrigues Gomes	fernanda.rodrigues689@email.com	Belo Horizonte
690	Marina Nascimento Martins	MARINA.NASCIMENTO690@EMAIL.COM	Uberlândia
691	Larissa Nascimento Gomes	larissa.nascimento691@email.com	Recife
692	Lucas Lima Costa	lucas.lima692@email.com	Recife
693	Talita Pereira Souza	talita.pereira693@email.com	Recife
694	Nicolas Alves Araújo	nicolas.alves694@email.com	Salvador
695	Raul Nascimento Santos	 raul.nascimento695@email.com 	Santos
696	Marina Souza Carvalho	marina.souza696@email.com	Vitória
697	Emily Ribeiro Fernandes	emily.ribeiro697@email.com	São Paulo
698	Bianca Rocha Rodrigues	bianca.rocha698@email.com	porto alegre
699	Carlos Silva Almeida	carlos.silva699@email.com	Uberlândia
700	PRISCILA SANTOS COSTA	priscila.santos700@email.com	Fortaleza
701	Olivia Rocha Alves	olivia.rocha701@email.com	Campinas
702	José Costa Mendes	jose.costa702@email.com	Brasília
703	Kauã Araújo Gomes	kaua.araujo703@email.com	Belo Horizonte
704	Flávia Ribeiro Alves	\N	Belo Horizonte
705	Otávio Araújo Almeida	otavio.araujo705@email.com	Goiânia
706	Daniel Fernandes Lima	daniel.fernandes706@email.com	Brasília
707	Igor Souza Santos	igor.souza707@email.com	Fortaleza
708	Emily Monteiro Monteiro	emily.monteiro708@email.com	Goiânia
709	Bianca Ribeiro Almeida	bianca.ribeiro709@email.com	Brasília
710	Bruno Lima Costa	bruno.lima710@email.com	Belo Horizonte
711	Mariana Alves Rocha	mariana.alves711@email.com	Vitória
712	Daniel Almeida Fernandes	gabriela.nascimento407@email.com	Fortaleza
713	Thiago Rocha Rocha	thiago.rocha713@email.com	São Paulo
714	Marina Costa Silva	marina.costa714@email.com	Recife
715	Priscila Martins Gomes	PRISCILA.MARTINS715@EMAIL.COM	CAMPINAS
716	Arthur Costa Silva	arthur.costa716@email.com	Porto Alegre
717	Gabriela Pereira Silva	gabriela.pereira717@email.com	Curitiba
718	Igor Silva Rocha	igor.silva718@email.com	Goiânia
719	Eduarda Rocha Carvalho	eduarda.rocha719@email.com	Florianópolis
720	Júlia Mendes Rocha	julia.mendes720@email.com	Florianópolis
721	Talita Silva Santos	talita.silva721@email.com	Curitiba
722	Yasmin Rocha Fernandes	yasmin.rocha722@email.com	Rio de Janeiro
723	Camila Gomes Araújo	\N	Florianópolis
724	Arthur Silva Pereira	arthur.silva724@email.com	rio de janeiro
725	priscila martins rocha	priscila.martins725@email.com	Goiânia
726	Leonardo Silva Monteiro	leonardo.silva726@email.com	Porto Alegre
727	Thiago Costa Souza	thiago.costa727@email.com	Santos
728	Paulo Oliveira Gomes	paulo.oliveira728@email.com	Salvador
729	Yasmin Lima Oliveira	yasmin.lima729@email.com	uberlândia
730	Bruno Nascimento Lima	bruno.nascimento730@email.com	Florianópolis
731	Flávia Souza Monteiro	flavia.souza731@email.com	Belo Horizonte
732	Renata Rodrigues Lima	renata.rodrigues732@email.com	Uberlândia
733	Lucas Oliveira Martins	lucas.oliveira733@email.com	Salvador
734	Leonardo Gomes Mendes	leonardo.gomes734@email.com	Porto Alegre
735	Vinicius Rocha Rocha	bruno.araujo255@email.com	São Paulo
736	Carlos Pereira Mendes	carlos.pereira736@email.com	Santos
737	Yasmin Gomes Gomes	yasmin.gomes737@email.com	Goiânia
738	Matheus Almeida Ribeiro	matheus.almeida738@email.com	Salvador
739	Júlia Pereira Oliveira	julia.pereira739@email.com	Belo Horizonte
740	Emily Mendes Santos	emily.mendes740@email.com	Porto Alegre
741	Felipe Pereira Santos	felipe.pereira741@email.com	Vitória
742	Beatriz Ribeiro Costa	beatriz.ribeiro742@email.com	Campinas
743	Eduarda Fernandes Alves	eduarda.fernandes743@email.com	Rio de Janeiro
744	Fernanda Martins Oliveira	fernanda.martins744@email.com	Curitiba
745	Camila Ribeiro Fernandes	camila.ribeiro745@email.com	Porto Alegre
746	Daniel Pereira Rodrigues	daniel.pereira746@email.com	Goiânia
747	Amanda Pereira Souza	amanda.pereira747@email.com	Salvador
748	Bianca Fernandes Martins	bianca.fernandes748@email.com	Salvador
749	Nicolas Mendes Rocha	nicolas.mendes749@email.com	São Paulo
750	Raul Ribeiro Monteiro	raul.ribeiro750@email.com	Florianópolis
751	Mariana Carvalho Ribeiro	mariana.carvalho751@email.com	Rio de Janeiro
752	Kauã Alves Costa	kaua.alves752@email.com	Salvador
753	Thiago Santos Fernandes	thiago.santos753@email.com	Uberlândia
754	Enzo Santos Almeida	enzo.santos754@email.com	curitiba
755	Leonardo Rodrigues Fernandes	leonardo.rodrigues755@email.com	Recife
756	Débora Pereira Souza	debora.pereira756@email.com	Rio de Janeiro
757	Samuel Oliveira Costa	samuel.oliveira757@email.com	Salvador
758	Felipe Carvalho Carvalho	felipe.carvalho758@email.com	belo horizonte
759	Fernanda Carvalho Rocha	fernanda.carvalho759@email.com	Florianópolis
760	Helena Ribeiro Santos	helena.ribeiro760@email.com	Uberlândia
761	Paulo Santos Fernandes	paulo.santos761@email.com	Fortaleza
762	Amanda Araújo Ribeiro	 amanda.araujo762@email.com 	Vitória
763	Caio Silva Nascimento	caio.silva763@email.com	Santos
764	Vinicius Santos Santos	vinicius.santos764@email.com	Santos
765	Fernanda Mendes Almeida	fernanda.mendes765@email.com	belo horizonte
766	José Santos Silva	jose.santos766@email.com	Curitiba
767	Marina Oliveira Carvalho	marina.oliveira767@email.com	Brasília
768	Paulo Souza Santos	 paulo.souza768@email.com 	Recife
769	Beatriz Carvalho Rocha	beatriz.carvalho769@email.com	Sao Paulo
770	Leonardo Oliveira Pereira	leonardo.oliveira770@email.com	Recife
771	Leonardo Mendes Gomes	leonardo.mendes771@email.com	São Paulo
772	Karen Fernandes Silva	karen.fernandes772@email.com	Santos
773	Mariana Araújo Monteiro	mariana.araujo773@email.com	Rio de Janeiro
774	Otávio Silva Fernandes	otavio.silva774@email.com	Porto Alegre
775	Amanda Araújo Monteiro	amanda.araujo775@email.com	Curitiba
776	Emily Rodrigues Santos	emily.rodrigues776@email.com	Santos
777	Júlia Ribeiro Rocha	JULIA.RIBEIRO777@EMAIL.COM	Vitória
778	Carlos Souza Rocha	 carlos.souza778@email.com 	porto alegre
779	Fernanda Nascimento Rodrigues	fernanda.nascimento779@email.com	Porto Alegre
780	Yasmin Oliveira Lima	yasmin.oliveira780@email.com	Florianópolis
781	Beatriz Araújo Nascimento	beatriz.araujo781@email.com	Santos
782	Carlos Fernandes Monteiro	CARLOS.FERNANDES782@EMAIL.COM	São Paulo
783	Pedro Almeida Alves	pedro.almeida783@email.com	Goiânia
784	ENZO RIBEIRO RODRIGUES	enzo.ribeiro784@email.com	Rio de Janeiro
785	Enzo Alves Monteiro	enzo.alves785@email.com	Recife
786	Ana Ribeiro Rodrigues	ana.ribeiro786@email.com	Campinas
787	Leonardo Monteiro Mendes	LEONARDO.MONTEIRO787@EMAIL.COM	Curitiba
788	Pedro Martins Rodrigues	pedro.martins788@email.com	Campinas
789	Eduarda Silva Nascimento	eduarda.silva789@email.com	Porto Alegre
790	Felipe Gomes Silva	felipe.gomes790@email.com	Brasília
791	Isabela Almeida Oliveira	isabela.almeida791@email.com	Uberlândia
792	Leonardo Lima Santos	leonardo.lima792@email.com	Rio de Janeiro
793	Flávia Santos Gomes	flavia.santos793@email.com	 São Paulo 
794	Emily Costa Gomes	emily.costa794@email.com	Goiânia
795	bianca nascimento oliveira	bianca.nascimento795@email.com	São Paulo
796	Felipe Mendes Gomes	felipe.mendes796@email.com	Brasília
797	Sofia Fernandes Monteiro	SOFIA.FERNANDES797@EMAIL.COM	Rio de Janeiro
798	Beatriz Nascimento Gomes	beatriz.nascimento798@email.com	Goiânia
799	Otávio Oliveira Silva	otavio.oliveira799@email.com	Vitória
800	Daniel Rocha Gomes	daniel.rocha800@email.com	Uberlândia
801	Sofia Gomes Oliveira	sofia.gomes801@email.com	Curitiba
802	Felipe Gomes Rocha	eduarda.oliveira666@email.com	Uberlândia
803	Lucas Silva Araújo	lucas.silva803@email.com	Uberlândia
804	Eduarda Carvalho Nascimento	eduarda.carvalho804@email.com	Fortaleza
805	Samuel Ribeiro Almeida	samuel.ribeiro805@email.com	Santos
806	Thiago Lima Monteiro	thiago.lima806@email.com	Uberlândia
807	Camila Carvalho Silva	camila.carvalho807@email.com	Vitória
808	José Nascimento Oliveira	jose.nascimento808@email.com	SALVADOR
809	Igor Gomes Santos	igor.gomes809@email.com	Curitiba
810	Igor Almeida Oliveira	igor.almeida810@email.com	Vitória
811	Marina Araújo Nascimento	marina.araujo811@email.com	Recife
812	Flávia Ribeiro Carvalho	flavia.ribeiro812@email.com	Brasília
813	Gustavo Mendes Pereira	 gustavo.mendes813@email.com 	Brasília
814	Gabriela Souza Costa	gabriela.souza814@email.com	Curitiba
815	Priscila Nascimento Santos	\N	Fortaleza
816	Pedro Costa Santos	pedro.costa816@email.com	Porto Alegre
817	Mariana Gomes Araújo	mariana.gomes817@email.com	Fortaleza
818	Raul Pereira Mendes	raul.pereira818@email.com	Porto Alegre
819	Amanda Martins Souza	amanda.martins819@email.com	Uberlândia
820	Beatriz Lima Araújo	beatriz.lima820@email.com	Curitiba
821	Leonardo Araújo Martins	leonardo.araujo821@email.com	Fortaleza
822	Beatriz Nascimento Gomes	beatriz.nascimento822@email.com	Porto Alegre
823	Leonardo Rocha Rodrigues	leonardo.rocha823@email.com	Salvador
824	Bruno Ribeiro Silva	bruno.ribeiro824@email.com	porto alegre
825	Marina Santos Fernandes	marina.santos825@email.com	Salvador
826	Priscila Araújo Oliveira	priscila.araujo826@email.com	Curitiba
827	larissa souza pereira	larissa.souza827@email.com	Porto Alegre
828	Sofia Fernandes Ribeiro	sofia.fernandes828@email.com	São Paulo
829	karen silva costa	karen.silva829@email.com	Rio de Janeiro
830	Thiago Carvalho Silva	natalia.almeida221@email.com	santos
831	Nicolas Fernandes Silva	nicolas.fernandes831@email.com	CAMPINAS
832	Pedro Araújo Martins	pedro.araujo832@email.com	Curitiba
833	Henrique Pereira Ribeiro	henrique.pereira833@email.com	Recife
834	Bianca Carvalho Fernandes	bianca.carvalho834@email.com	Florianópolis
835	Mariana Almeida Santos	mariana.almeida835@email.com	São Paulo
836	Júlia Oliveira Almeida	julia.oliveira836@email.com	curitiba
837	Pedro Santos Araújo	pedro.santos837@email.com	Florianópolis
838	Júlia Santos Rocha	julia.santos838@email.com	Belo Horizonte
839	RENATA LIMA ALVES	renata.lima839@email.com	Campinas
840	 Paulo Oliveira Pereira 	paulo.oliveira840@email.com	Goiânia
841	Lucas Fernandes Silva	lucas.fernandes841@email.com	Fortaleza
842	Arthur Pereira Carvalho	arthur.pereira842@email.com	Uberlândia
843	Henrique Mendes Araújo	henrique.mendes843@email.com	Florianópolis
844	Flávia Lima Almeida	flavia.lima844@email.com	belo horizonte
845	 Thiago Nascimento Rocha 	thiago.nascimento845@email.com	Recife
846	Júlia Silva Rodrigues	julia.silva846@email.com	Uberlândia
847	Emily Silva Nascimento	emily.silva847@email.com	Porto Alegre
848	Emily Rocha Pereira	EMILY.ROCHA848@EMAIL.COM	Curitiba
849	Helena Nascimento Oliveira	helena.nascimento849@email.com	Curitiba
850	Thiago Santos Pereira	thiago.santos850@email.com	Salvador
851	Otávio Lima Fernandes	otavio.lima851@email.com	Curitiba
852	Caio Santos Lima	bruno.araujo255@email.com	UBERLANDIA
853	Flávia Martins Rodrigues	yasmin.souza277@email.com	Salvador
854	Paulo Oliveira Rodrigues	paulo.oliveira854@email.com	Uberlândia
855	Emily Gomes Oliveira	emily.gomes855@email.com	Belo Horizonte
856	Vinicius Rodrigues Rocha	vinicius.rodrigues856@email.com	Rio de Janeiro
857	Mariana Nascimento Mendes	mariana.nascimento857@email.com	Rio de Janeiro
858	Renata Mendes Rodrigues	RENATA.MENDES858@EMAIL.COM	Brasília
859	Raul Mendes Santos	raul.mendes859@email.com	Santos
860	Júlia Araújo Souza	julia.araujo860@email.com	Belo Horizonte
861	 Mariana Nascimento Monteiro 	mariana.nascimento861@email.com	Santos
862	eduarda araújo monteiro	eduarda.araujo862@email.com	florianópolis
863	Helena Rocha Mendes	HELENA.ROCHA863@EMAIL.COM	Curitiba
864	Gabriela Lima Rodrigues	gabriela.lima864@email.com	Curitiba
865	Gustavo Almeida Souza	arthur.nascimento151@email.com	Porto Alegre
866	Mariana Mendes Almeida	mariana.mendes866@email.com	Florianópolis
867	Camila Lima Rodrigues	camila.lima867@email.com	Fortaleza
868	Gustavo Mendes Gomes	gustavo.mendes868@email.com	Santos
869	Olivia Oliveira Rodrigues	olivia.oliveira869@email.com	Uberlândia
870	Sofia Carvalho Monteiro	sofia.carvalho870@email.com	Curitiba
871	Sofia Monteiro Santos	igor.gomes809@email.com	vitória
872	Gabriela Carvalho Oliveira	gabriela.carvalho872@email.com	 São Paulo 
873	Otávio Rocha Gomes	otavio.rocha873@email.com	Recife
874	Henrique Gomes Oliveira	henrique.gomes874@email.com	Rio de Janeiro
875	Pedro Costa Carvalho	PEDRO.COSTA875@EMAIL.COM	Santos
876	Thiago Silva Monteiro	thiago.silva876@email.com	Uberlândia
877	FLÁVIA COSTA GOMES	flavia.costa877@email.com	Florianópolis
878	Thiago Ribeiro Alves	thiago.ribeiro878@email.com	Curitiba
879	Matheus Araújo Gomes	matheus.araujo879@email.com	Campinas
880	Karen Santos Monteiro	karen.santos880@email.com	Recife
881	Otávio Rodrigues Pereira	otavio.rodrigues881@email.com	Belo Horizonte
882	Gustavo Ribeiro Ribeiro	GUSTAVO.RIBEIRO882@EMAIL.COM	Santos
883	Vinicius Monteiro Oliveira	vinicius.monteiro883@email.com	Brasília
884	Enzo Silva Carvalho	enzo.silva884@email.com	Porto Alegre
885	Samuel Lima Rodrigues	samuel.lima885@email.com	Belo Horizonte
886	Otávio Souza Lima	\N	Santos
887	Arthur Araújo Almeida	arthur.araujo887@email.com	São Paulo
888	Carlos Souza Almeida	carlos.souza888@email.com	Florianópolis
889	Igor Silva Rocha	igor.silva889@email.com	São Paulo
890	NATÁLIA ALVES ALVES	natalia.alves890@email.com	Goiânia
891	Igor Rodrigues Fernandes	daniel.pereira746@email.com	Belo Horizonte
892	Felipe Lima Alves	felipe.lima892@email.com	São Paulo
893	Thiago Ribeiro Araújo	thiago.ribeiro893@email.com	Brasília
894	Thiago Ribeiro Fernandes	thiago.ribeiro894@email.com	Fortaleza
895	Igor Souza Almeida	igor.souza895@email.com	Recife
896	Larissa Gomes Carvalho	larissa.gomes896@email.com	Belo Horizonte
897	Larissa Rodrigues Fernandes	larissa.rodrigues897@email.com	Santos
898	Lucas Silva Lima	lucas.silva898@email.com	Rio de Janeiro
899	Ana Oliveira Carvalho	ana.oliveira899@email.com	Goiânia
900	Felipe Alves Rocha	felipe.alves900@email.com	Santos
901	Isabela Nascimento Mendes	thiago.santos753@email.com	Vitória
902	Fernanda Santos Costa	fernanda.santos902@email.com	Campinas
903	Renata Carvalho Martins	renata.carvalho903@email.com	Florianópolis
904	Lucas Rodrigues Rocha	LUCAS.RODRIGUES904@EMAIL.COM	Belo Horizonte
905	Matheus Carvalho Mendes	matheus.carvalho905@email.com	São Paulo
906	 Kauã Almeida Araújo 	kaua.almeida906@email.com	Florianópolis
907	Matheus Rodrigues Monteiro	matheus.rodrigues907@email.com	Rio de Janeiro
908	Talita Fernandes Ribeiro	talita.fernandes908@email.com	Vitória
909	Camila Santos Mendes	camila.santos909@email.com	Rio de Janeiro
910	Mariana Lima Alves	mariana.lima910@email.com	Campinas
911	Talita Carvalho Almeida	talita.carvalho911@email.com	Curitiba
912	Nicolas Monteiro Rodrigues	nicolas.monteiro912@email.com	São Paulo
913	Rafael Rodrigues Lima	rafael.rodrigues913@email.com	São Paulo
914	Raul Nascimento Fernandes	raul.nascimento914@email.com	Santos
915	Larissa Carvalho Martins	larissa.carvalho915@email.com	Rio de Janeiro
916	Caio Souza Santos	caio.souza916@email.com	Fortaleza
917	Gustavo Araújo Oliveira	 gustavo.araujo917@email.com 	florianópolis
918	Beatriz Alves Pereira	beatriz.alves918@email.com	Florianópolis
919	bruno gomes nascimento	bruno.gomes919@email.com	Goiânia
920	EDUARDA LIMA SANTOS	eduarda.lima920@email.com	Campinas
921	Priscila Mendes Martins	priscila.mendes921@email.com	Rio de Janeiro
922	Camila Lima Lima	camila.lima922@email.com	Belo Horizonte
923	Gustavo Gomes Fernandes	gustavo.gomes923@email.com	Uberlândia
924	Ana Monteiro Monteiro	ana.monteiro924@email.com	 São Paulo 
925	Bianca Pereira Alves	bianca.pereira925@email.com	Brasília
926	Mariana Alves Araújo	mariana.alves926@email.com	Vitória
927	Leonardo Rocha Pereira	leonardo.rocha927@email.com	Curitiba
928	Samuel Mendes Fernandes	samuel.mendes928@email.com	Belo Horizonte
929	Amanda Rodrigues Monteiro	igor.souza707@email.com	Brasília
930	Igor Rocha Araújo	igor.rocha930@email.com	Goiânia
931	Henrique Araújo Almeida	henrique.araujo931@email.com	Vitória
932	Henrique Fernandes Pereira	henrique.fernandes932@email.com	Fortaleza
933	Débora Gomes Gomes	debora.gomes933@email.com	Brasília
934	Helena Gomes Mendes	helena.gomes934@email.com	São Paulo
935	Talita Mendes Ribeiro	\N	Uberlândia
936	Thiago Gomes Souza	thiago.gomes936@email.com	Santos
937	Gustavo Rocha Araújo	gustavo.rocha937@email.com	Santos
938	Caio Pereira Silva	caio.pereira938@email.com	Recife
939	 Bruno Alves Rodrigues 	bruno.lima268@email.com	Salvador
940	Paulo Pereira Rodrigues	paulo.pereira940@email.com	Sao Paulo
941	Débora Nascimento Silva	debora.nascimento941@email.com	Campinas
942	Raul Carvalho Alves	raul.carvalho942@email.com	Rio de Janeiro
943	Isabela Costa Rocha	isabela.costa943@email.com	Recife
944	Flávia Fernandes Ribeiro	flavia.fernandes944@email.com	Goiânia
945	Felipe Costa Costa	felipe.costa945@email.com	uberlândia
946	Flávia Rocha Almeida	flavia.rocha946@email.com	Campinas
947	Natália Oliveira Oliveira	natalia.oliveira947@email.com	Brasília
948	Olivia Rodrigues Martins	olivia.rodrigues948@email.com	Vitória
949	Henrique Martins Rocha	henrique.martins949@email.com	São Paulo
950	Enzo Martins Lima	enzo.martins950@email.com	Campinas
951	Isabela Lima Santos	\N	CURITIBA
952	Priscila Oliveira Mendes	priscila.oliveira952@email.com	Uberlândia
953	Paulo Oliveira Rocha	paulo.oliveira953@email.com	Recife
954	Mariana Mendes Silva	mariana.mendes954@email.com	Santos
955	João Almeida Silva	joao.almeida955@email.com	Uberlândia
956	Nicolas Silva Oliveira	nicolas.silva956@email.com	Brasília
957	Eduarda Gomes Carvalho	eduarda.gomes957@email.com	Brasília
958	Igor Rodrigues Pereira	igor.rodrigues958@email.com	Brasília
959	Flávia Pereira Silva	flavia.pereira959@email.com	Recife
960	Beatriz Nascimento Silva	beatriz.nascimento960@email.com	Porto Alegre
961	júlia pereira souza	julia.pereira961@email.com	santos
962	Emily Oliveira Lima	emily.oliveira962@email.com	Brasília
963	Vinicius Nascimento Araújo	vinicius.nascimento963@email.com	Santos
964	Natália Oliveira Silva	natalia.oliveira964@email.com	Vitoria
965	Natália Silva Monteiro	natalia.silva965@email.com	Curitiba
966	Leonardo Rodrigues Carvalho	leonardo.rodrigues966@email.com	 São Paulo 
967	Enzo Alves Mendes	enzo.alves967@email.com	BELO HORIZONTE
968	Eduarda Alves Mendes	eduarda.alves968@email.com	Belo Horizonte
969	Karen Nascimento Martins	karen.nascimento969@email.com	goiânia
970	Flávia Almeida Martins	flavia.almeida970@email.com	Recife
971	Débora Souza Santos	debora.souza971@email.com	Uberlândia
972	Arthur Silva Pereira	arthur.silva972@email.com	Brasília
973	Samuel Fernandes Oliveira	samuel.fernandes973@email.com	Brasília
974	José Nascimento Rodrigues	jose.nascimento974@email.com	Recife
975	Thiago Fernandes Souza	thiago.fernandes975@email.com	Vitória
976	Emily Oliveira Silva	emily.oliveira976@email.com	Salvador
977	Bruno Pereira Mendes	bruno.pereira977@email.com	CURITIBA
978	Olivia Ribeiro Fernandes	olivia.ribeiro978@email.com	Florianópolis
979	Talita Gomes Almeida	TALITA.GOMES979@EMAIL.COM	Vitória
980	Amanda Ribeiro Oliveira	 amanda.ribeiro980@email.com 	São Paulo
981	Lucas Santos Nascimento	lucas.santos981@email.com	Belo Horizonte
982	Pedro Souza Santos	pedro.souza982@email.com	Salvador
983	Matheus Lima Fernandes	matheus.lima983@email.com	Campinas
984	PRISCILA GOMES MENDES	priscila.gomes984@email.com	Porto Alegre
985	Amanda Rocha Araújo	amanda.rocha985@email.com	Florianopolis
986	VINICIUS LIMA SILVA	vinicius.lima986@email.com	São Paulo
987	Vinicius Pereira Ribeiro	vinicius.pereira987@email.com	Goiânia
988	 Nicolas Rodrigues Fernandes 	nicolas.rodrigues988@email.com	Porto Alegre
989	Samuel Monteiro Fernandes	samuel.monteiro989@email.com	Fortaleza
990	Igor Costa Alves	igor.costa990@email.com	Vitória
991	HENRIQUE ROCHA SANTOS	henrique.rocha991@email.com	Recife
992	 Gabriela Mendes Oliveira 	gabriela.mendes992@email.com	Rio de Janeiro
993	Raul Santos Monteiro	raul.santos993@email.com	Porto Alegre
994	Pedro Santos Rodrigues	pedro.santos994@email.com	RIO DE JANEIRO
995	Yasmin Gomes Martins	yasmin.gomes995@email.com	São Paulo
996	Raul Rodrigues Oliveira	raul.rodrigues996@email.com	Brasília
997	Emily Alves Lima	emily.alves997@email.com	Campinas
998	Caio Costa Oliveira	caio.costa998@email.com	Fortaleza
999	Natália Souza Nascimento	natalia.souza999@email.com	Porto Alegre
1000	Samuel Rodrigues Monteiro	samuel.rodrigues1000@email.com	Fortaleza
1001	Thiago Mendes Rodrigues	thiago.mendes1001@email.com	Recife
1002	Júlia Costa Rodrigues	julia.costa1002@email.com	Goiânia
1003	Marina Rodrigues Almeida	marina.rodrigues1003@email.com	Vitória
1004	Yasmin Mendes Ribeiro	yasmin.mendes1004@email.com	Brasília
1005	Ana Mendes Fernandes	ana.mendes1005@email.com	Brasília
\.


--
-- TOC entry 3465 (class 0 OID 24581)
-- Dependencies: 217
-- Data for Name: imoveis; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.imoveis (id, nome, cidade, tipo, valor_diaria, status) FROM stdin;
1	studio paulista	sao paulo	studio	180.00	disponivel
3	apartamento	Catalão	apartamento	400.00	disponivel
5	casa	Goiania	casa	300.00	disponivel
6	studio tattoo	ipameri	studio	200.00	ocupado
7	casa	Anapolis	casa	150.00	disponivel
8	Studio Vista 8	Fortaleza	Studio	387.14	manutencao
9	Loft Park 9	Recife	Loft	279.78	ocupado
10	APARTAMENTO VISTA 10	Santos	Apartamento	609.42	ocupado
11	Flat Residence 11	Florianópolis	Flat	489.89	inativo
12	Casa compacta Park 12	Florianópolis	Casa compacta	236.17	disponivel
13	Loft Vista 13	Uberlândia	Loft	332.92	disponivel
14	Loft Park 14	Goiânia	Loft	371.74	manutencao
15	Casa compacta Centro 15	Brasília	Casa compacta	445.84	ocupado
16	Apartamento Residence 16	Vitória	Apartamento	512.23	disponivel
17	Apartamento Residence 17	campinas	Apartamento	330.60	disponivel
18	APARTAMENTO VISTA 18	Porto Alegre	Apartamento	608.77	disponivel
19	Studio Urban 19	Porto Alegre	Studio	255.50	disponivel
20	Apartamento Urban 20	Salvador	Apartamento	637.41	inativo
21	Casa compacta Centro 21	Uberlândia	Casa compacta	285.65	ocupado
22	Loft Vista 22	Recife	Loft	196.04	disponivel
23	Loft Jardins 23	Porto Alegre	Loft	589.49	disponivel
24	Studio Centro 24	uberlândia	Studio	430.34	disponivel
25	Loft Urban 25	Vitória	Loft	183.51	disponivel
26	Studio Jardins 26	Recife	Studio	351.12	disponivel
27	Loft Prime 27	Vitória	Loft	556.56	disponivel
28	Studio Smart 28	Porto Alegre	Studio	315.79	manutencao
29	Studio Prime 29	Curitiba	Studio	425.37	manutencao
30	Studio Smart 30	Goiânia	Studio	369.53	disponivel
31	Flat Residence 31	Porto Alegre	Flat	206.87	disponivel
32	Apartamento Park 32	Florianópolis	Apartamento	454.88	disponivel
33	Loft Jardins 33	Salvador	Loft	576.68	inativo
34	Studio Prime 34	Rio de Janeiro	Studio	263.87	disponivel
35	Casa compacta Centro 35	São Paulo	Casa compacta	274.81	disponivel
36	Casa compacta Park 36	Campinas	Casa compacta	202.61	ocupado
37	Studio Residence 37	Florianópolis	Studio	400.61	disponivel
38	Flat Smart 38	Campinas	Flat	209.86	disponivel
39	Loft Centro 39	Uberlândia	Loft	323.42	disponivel
40	Loft Jardins 40	Campinas	Loft	443.55	ocupado
41	Loft Vista 41	Uberlândia	Loft	495.10	disponivel
42	Casa compacta Vista 42	Uberlândia	Casa compacta	469.74	disponivel
43	Casa compacta Centro 43	Santos	Casa compacta	598.39	inativo
44	Studio Residence 44	Belo Horizonte	Studio	558.16	disponivel
45	Flat Urban 45	Recife	Flat	448.14	ocupado
46	Flat Jardins 46	Fortaleza	Flat	473.84	ocupado
47	CASA COMPACTA PARK 47	Belo Horizonte	Casa compacta	346.54	disponivel
48	Loft Smart 48	Vitória	Loft	562.30	disponivel
49	Casa compacta Smart 49	Rio de Janeiro	Casa compacta	643.06	disponivel
50	Apartamento Smart 50	Campinas	Apartamento	338.81	disponivel
51	Loft Smart 51	Campinas	Loft	437.60	ocupado
52	Flat Vista 52	Recife	Flat	230.03	disponivel
53	Studio Park 53	Porto Alegre	Studio	139.67	ocupado
54	Casa compacta Smart 54	Recife	Casa compacta	555.14	manutencao
55	Casa compacta Residence 55	Recife	Casa compacta	165.67	manutencao
56	Flat Smart 56	Recife	Flat	584.39	ocupado
57	Studio Prime 57	Brasília	Studio	277.41	ocupado
58	Loft Jardins 58	São Paulo	Loft	530.32	ocupado
59	Casa compacta Prime 59	Campinas	Casa compacta	185.33	disponivel
60	Studio Residence 60	Uberlândia	Studio	463.43	ocupado
61	Apartamento Jardins 61	Curitiba	Apartamento	625.37	ocupado
62	Casa compacta Prime 62	Salvador	Casa compacta	467.37	ocupado
63	Flat Jardins 63	Vitória	Flat	201.14	manutencao
64	Loft Residence 64	Brasília	Loft	351.28	disponivel
65	Apartamento Park 65	Goiânia	Apartamento	539.33	ocupado
66	Loft Residence 66	Belo Horizonte	Loft	163.09	disponivel
67	Apartamento Smart 67	Rio de Janeiro	Apartamento	195.98	disponivel
68	Flat Park 68	Porto Alegre	Flat	530.25	manutencao
69	Loft Residence 69	Santos	Loft	467.44	disponivel
70	Studio Prime 70	São Paulo	Studio	610.63	inativo
71	Apartamento Vista 71	Porto Alegre	Apartamento	614.98	ocupado
72	Flat Urban 72	Vitória	Flat	316.76	disponivel
73	Apartamento Jardins 73	Campinas	Apartamento	582.15	disponivel
74	Loft Centro 74	recife	Loft	249.57	disponivel
75	Flat Residence 75	Santos	Flat	494.11	disponivel
76	LOFT CENTRO 76	Goiânia	Loft	364.06	disponivel
77	Apartamento Smart 77	Rio de Janeiro	Apartamento	227.75	disponivel
78	Loft Smart 78	Campinas	Loft	200.16	disponivel
79	Apartamento Smart 79	Belo Horizonte	Apartamento	234.03	disponivel
80	STUDIO RESIDENCE 80	Recife	Studio	189.07	disponivel
81	Casa compacta Jardins 81	Recife	Casa compacta	214.10	ocupado
82	Casa compacta Smart 82	Florianópolis	Casa compacta	155.10	disponivel
83	Casa compacta Smart 83	Goiânia	Casa compacta	262.79	disponivel
84	Loft Smart 84	Rio de Janeiro	Loft	429.29	ocupado
85	Flat Urban 85	Curitiba	Flat	193.20	ocupado
86	Studio Vista 86	Vitória	Studio	466.23	disponivel
87	Loft Centro 87	Fortaleza	Loft	350.42	disponivel
88	Loft Residence 88	Vitória	Loft	159.47	disponivel
89	Casa compacta Prime 89	Florianópolis	Casa compacta	610.59	ocupado
90	Loft Park 90	Rio de Janeiro	Loft	514.34	disponivel
91	Apartamento Residence 91	Uberlândia	Apartamento	365.59	disponivel
92	Loft Jardins 92	Rio de Janeiro	Loft	278.81	manutencao
93	Studio Vista 93	Rio de Janeiro	Studio	391.35	disponivel
94	Flat Park 94	Belo Horizonte	Flat	343.25	disponivel
95	Loft Smart 95	Vitória	Loft	221.67	manutencao
96	Flat Vista 96	Rio de Janeiro	Flat	574.63	disponivel
97	Apartamento Park 97	Porto Alegre	Apartamento	260.50	ocupado
98	Flat Centro 98	Florianópolis	Flat	647.07	ocupado
99	Casa compacta Prime 99	Goiânia	Casa compacta	143.08	ocupado
100	Apartamento Smart 100	São Paulo	Apartamento	160.19	disponivel
101	Loft Prime 101	Campinas	Loft	246.45	disponivel
102	Casa compacta Vista 102	Brasília	Casa compacta	240.15	disponivel
103	STUDIO VISTA 103	Porto Alegre	Studio	196.21	ocupado
104	Loft Smart 104	Vitória	Loft	204.33	ocupado
105	Casa compacta Jardins 105	Rio de Janeiro	Casa compacta	567.78	disponivel
106	Apartamento Residence 106	Santos	Apartamento	574.48	disponivel
107	Studio Urban 107	São Paulo	Studio	468.72	disponivel
108	Loft Jardins 108	Porto Alegre	Loft	247.87	inativo
109	Studio Jardins 109	rio de janeiro	Studio	414.15	disponivel
110	Loft Park 110	Curitiba	Loft	488.79	ocupado
111	Loft Centro 111	Porto Alegre	Loft	172.81	ocupado
112	Apartamento Urban 112	Fortaleza	Apartamento	628.32	disponivel
113	Casa compacta Park 113	Goiânia	Casa compacta	363.18	disponivel
114	Casa compacta Vista 114	PORTO ALEGRE	Casa compacta	404.84	ocupado
115	Studio Park 115	Recife	Studio	365.53	disponivel
116	Flat Vista 116	Brasília	Flat	549.40	disponivel
117	Apartamento Vista 117	Brasília	Apartamento	488.39	disponivel
118	Studio Centro 118	Curitiba	Studio	127.04	disponivel
119	Flat Urban 119	Santos	Flat	355.38	disponivel
120	Loft Park 120	Vitória	Loft	224.78	disponivel
121	Casa compacta Residence 121	Campinas	Casa compacta	150.84	ocupado
122	Apartamento Residence 122	Belo Horizonte	Apartamento	247.66	ocupado
123	Loft Urban 123	Belo Horizonte	Loft	326.10	disponivel
124	Apartamento Jardins 124	Porto Alegre	Apartamento	543.40	manutencao
125	Casa compacta Centro 125	Campinas	Casa compacta	388.79	disponivel
126	Flat Residence 126	Recife	Flat	399.88	ocupado
127	Studio Park 127	São Paulo	Studio	518.86	disponivel
128	Flat Jardins 128	Recife	Flat	438.45	disponivel
129	Apartamento Residence 129	Uberlândia	Apartamento	375.46	disponivel
130	Flat Vista 130	Recife	Flat	423.46	disponivel
131	Apartamento Residence 131	Brasília	Apartamento	556.62	disponivel
132	Studio Urban 132	Porto Alegre	Studio	148.88	ocupado
133	Loft Prime 133	Vitória	Loft	300.36	disponivel
134	Casa compacta Residence 134	São Paulo	Casa compacta	560.04	disponivel
135	Apartamento Vista 135	Brasília	Apartamento	455.90	disponivel
136	LOFT CENTRO 136	Salvador	Loft	330.38	manutencao
137	CASA COMPACTA JARDINS 137	VITORIA	Casa compacta	339.63	disponivel
138	Apartamento Residence 138	Campinas	Apartamento	640.60	ocupado
139	Studio Vista 139	Recife	Studio	463.06	disponivel
140	Studio Jardins 140	Curitiba	Studio	535.49	ocupado
141	Casa compacta Centro 141	CURITIBA	Casa compacta	503.78	disponivel
142	Casa compacta Prime 142	Recife	Casa compacta	574.73	disponivel
143	Flat Prime 143	Belo Horizonte	Flat	225.48	ocupado
144	Flat Smart 144	Recife	Flat	319.54	disponivel
145	Studio Smart 145	Curitiba	Studio	246.89	manutencao
146	Flat Vista 146	Rio de Janeiro	Flat	259.37	disponivel
147	Casa compacta Residence 147	Campinas	Casa compacta	323.03	disponivel
148	LOFT CENTRO 148	Salvador	Loft	369.72	disponivel
149	Studio Vista 149	Recife	Studio	555.04	disponivel
150	Casa compacta Vista 150	Rio de Janeiro	Casa compacta	608.64	disponivel
151	Flat Centro 151	Goiânia	Flat	169.84	disponivel
152	Loft Park 152	Campinas	Loft	449.06	disponivel
153	Apartamento Park 153	Santos	Apartamento	621.02	disponivel
154	Flat Prime 154	Fortaleza	Flat	444.02	manutencao
155	Loft Smart 155	Campinas	Loft	416.93	manutencao
156	Loft Vista 156	Florianópolis	Loft	527.52	ocupado
157	Apartamento Vista 157	Campinas	Apartamento	616.81	disponivel
158	Apartamento Centro 158	Vitória	Apartamento	131.02	disponivel
159	Flat Urban 159	Santos	Flat	550.21	ocupado
160	Flat Jardins 160	Belo Horizonte	Flat	2038.82	ocupado
161	Apartamento Centro 161	Florianópolis	Apartamento	516.66	disponivel
162	FLAT SMART 162	Curitiba	Flat	458.49	disponivel
163	Loft Jardins 163	Campinas	Loft	183.60	disponivel
164	Flat Urban 164	Belo Horizonte	Flat	591.43	disponivel
165	Studio Residence 165	Santos	Studio	444.81	manutencao
166	Studio Centro 166	Fortaleza	Studio	497.11	disponivel
167	Flat Park 167	Belo Horizonte	Flat	212.76	disponivel
168	Studio Residence 168	Santos	Studio	583.36	manutencao
169	Studio Prime 169	Curitiba	Studio	220.09	manutencao
170	Apartamento Vista 170	Salvador	Apartamento	411.10	disponivel
171	Flat Jardins 171	Rio de Janeiro	Flat	548.41	manutencao
172	Apartamento Vista 172	Salvador	Apartamento	437.07	disponivel
173	Loft Vista 173	Uberlândia	Loft	121.43	disponivel
174	Flat Vista 174	Recife	Flat	434.96	disponivel
175	Studio Prime 175	recife	Studio	277.99	disponivel
176	Apartamento Urban 176	SALVADOR	Apartamento	524.30	ocupado
177	Flat Vista 177	São Paulo	Flat	517.47	disponivel
178	Loft Park 178	Florianópolis	Loft	138.74	disponivel
179	Studio Residence 179	Fortaleza	Studio	142.56	disponivel
180	Casa compacta Smart 180	São Paulo	Casa compacta	236.97	disponivel
181	Casa compacta Urban 181	Vitória	Casa compacta	174.50	disponivel
182	Loft Centro 182	Belo Horizonte	Loft	542.41	disponivel
183	Casa compacta Vista 183	Curitiba	Casa compacta	131.84	disponivel
184	Flat Residence 184	Rio de Janeiro	Flat	513.55	disponivel
185	Studio Smart 185	Santos	Studio	535.44	disponivel
186	Flat Park 186	Rio de Janeiro	Flat	174.06	ocupado
187	Flat Centro 187	Belo Horizonte	Flat	175.23	disponivel
188	Flat Centro 188	Rio de Janeiro	Flat	131.70	ocupado
189	Loft Jardins 189	São Paulo	Loft	632.52	disponivel
190	Loft Jardins 190	Uberlandia	Loft	598.98	inativo
191	Apartamento Residence 191	Santos	Apartamento	286.97	disponivel
192	Loft Prime 192	Curitiba	Loft	506.64	manutencao
193	Casa compacta Vista 193	Belo Horizonte	Casa compacta	356.93	disponivel
194	Loft Jardins 194	Rio de Janeiro	Loft	136.09	ocupado
195	Casa compacta Residence 195	Porto Alegre	Casa compacta	511.21	disponivel
196	Loft Jardins 196	Florianópolis	Loft	493.04	inativo
197	Studio Centro 197	FORTALEZA	Studio	264.00	ocupado
198	Loft Smart 198	Uberlândia	Loft	146.97	ocupado
199	Apartamento Park 199	Curitiba	Apartamento	432.40	disponivel
200	Flat Smart 200	Florianópolis	Flat	188.34	disponivel
201	Apartamento Jardins 201	Vitória	Apartamento	281.83	disponivel
202	Apartamento Urban 202	Santos	Apartamento	473.80	disponivel
203	Studio Vista 203	Uberlândia	Studio	270.80	inativo
204	Apartamento Centro 204	Belo Horizonte	Apartamento	289.18	disponivel
205	Loft Jardins 205	Fortaleza	Loft	130.02	disponivel
206	Studio Jardins 206	Rio de Janeiro	Studio	450.74	ocupado
207	Apartamento Vista 207	Santos	Apartamento	553.00	disponivel
208	Flat Jardins 208	Porto Alegre	Flat	359.95	disponivel
209	Studio Park 209	Rio de Janeiro	Studio	252.94	disponivel
210	Casa compacta Residence 210	Santos	Casa compacta	204.39	disponivel
211	Apartamento Smart 211	Campinas	Apartamento	145.24	disponivel
212	Casa compacta Centro 212	Curitiba	Casa compacta	432.77	ocupado
213	Casa compacta Urban 213	São Paulo	Casa compacta	372.36	disponivel
214	Apartamento Urban 214	Fortaleza	Apartamento	568.78	ocupado
215	Apartamento Residence 215	Florianópolis	Apartamento	293.47	ocupado
216	Studio Residence 216	Vitória	Studio	361.70	ocupado
217	Studio Residence 217	Uberlândia	Studio	565.92	disponivel
218	Casa compacta Smart 218	Goiânia	Casa compacta	448.00	disponivel
219	Flat Urban 219	Campinas	Flat	474.92	disponivel
220	Flat Residence 220	Rio de Janeiro	Flat	180.62	disponivel
221	Studio Residence 221	Curitiba	Studio	952.31	disponivel
222	Flat Vista 222	Curitiba	Flat	180.14	disponivel
223	Flat Residence 223	Rio de Janeiro	Flat	588.94	disponivel
224	Studio Vista 224	Uberlândia	Studio	215.41	disponivel
225	Loft Smart 225	Santos	Loft	334.13	inativo
226	Casa compacta Prime 226	Recife	Casa compacta	227.46	manutencao
227	Casa compacta Prime 227	São Paulo	Casa compacta	459.44	disponivel
228	Studio Prime 228	Porto Alegre	Studio	186.60	disponivel
229	Apartamento Park 229	São Paulo	Apartamento	448.32	disponivel
230	Apartamento Residence 230	GOIANIA	Apartamento	368.56	ocupado
231	Apartamento Vista 231	Campinas	Apartamento	242.68	disponivel
232	Flat Urban 232	Porto Alegre	Flat	507.33	disponivel
233	Apartamento Smart 233	Uberlândia	Apartamento	149.84	disponivel
234	Casa compacta Prime 234	São Paulo	Casa compacta	585.32	disponivel
235	Casa compacta Vista 235	Vitória	Casa compacta	368.41	disponivel
236	Casa compacta Residence 236	Brasília	Casa compacta	368.22	ocupado
237	Loft Prime 237	Fortaleza	Loft	367.56	disponivel
238	Casa compacta Residence 238	Salvador	Casa compacta	402.07	disponivel
239	Casa compacta Urban 239	São Paulo	Casa compacta	453.67	manutencao
240	Flat Vista 240	Fortaleza	Flat	292.44	ocupado
241	Studio Prime 241	Campinas	Studio	286.40	manutencao
242	Loft Park 242	Campinas	Loft	281.43	disponivel
243	Casa compacta Urban 243	Recife	Casa compacta	630.45	disponivel
244	Loft Prime 244	Rio de Janeiro	Loft	609.87	disponivel
245	Loft Park 245	brasília	Loft	422.20	disponivel
246	Casa compacta Park 246	Curitiba	Casa compacta	616.75	disponivel
247	Loft Prime 247	FORTALEZA	Loft	348.70	disponivel
248	Casa compacta Residence 248	Goiânia	Casa compacta	446.24	disponivel
249	Loft Urban 249	São Paulo	Loft	405.19	disponivel
250	Studio Residence 250	Brasília	Studio	225.55	disponivel
251	Studio Centro 251	Salvador	Studio	384.62	ocupado
252	Loft Smart 252	Vitória	Loft	447.07	disponivel
253	Apartamento Urban 253	Brasília	Apartamento	583.64	ocupado
254	Loft Park 254	Curitiba	Loft	167.56	disponivel
255	Apartamento Prime 255	Santos	Apartamento	521.97	disponivel
256	Studio Park 256	Vitória	Studio	425.56	manutencao
257	Studio Urban 257	Curitiba	Studio	401.05	disponivel
258	Loft Centro 258	Goiânia	Loft	570.55	ocupado
259	Studio Jardins 259	SALVADOR	Studio	612.96	ocupado
260	Studio Prime 260	Curitiba	Studio	309.96	disponivel
261	Casa compacta Park 261	Recife	Casa compacta	284.07	disponivel
262	Studio Residence 262	Brasília	Studio	546.28	manutencao
263	Apartamento Vista 263	Porto Alegre	Apartamento	412.66	disponivel
264	Studio Urban 264	Vitória	Studio	230.00	ocupado
265	Flat Smart 265	Recife	Flat	327.86	manutencao
266	Apartamento Prime 266	Porto Alegre	Apartamento	268.03	disponivel
267	Studio Centro 267	São Paulo	Studio	1239.72	ocupado
268	Flat Jardins 268	Uberlândia	Flat	455.36	ocupado
269	Loft Park 269	Uberlândia	Loft	626.96	disponivel
270	Flat Jardins 270	São Paulo	Flat	298.64	ocupado
271	Loft Urban 271	São Paulo	Loft	161.06	ocupado
272	Casa compacta Park 272	São Paulo	Casa compacta	567.54	disponivel
273	APARTAMENTO VISTA 273	Recife	Apartamento	235.45	manutencao
274	Casa compacta Park 274	Fortaleza	Casa compacta	401.77	disponivel
275	Casa compacta Urban 275	Campinas	Casa compacta	376.26	manutencao
276	Studio Centro 276	Salvador	Studio	493.57	disponivel
277	Apartamento Centro 277	Fortaleza	Apartamento	281.45	ocupado
278	Studio Jardins 278	Uberlândia	Studio	585.93	ocupado
279	Studio Vista 279	Rio de Janeiro	Studio	165.65	disponivel
280	Flat Park 280	Brasília	Flat	358.04	disponivel
281	Studio Residence 281	porto alegre	Studio	460.66	disponivel
282	Casa compacta Prime 282	Porto Alegre	Casa compacta	131.24	manutencao
283	CASA COMPACTA SMART 283	Goiânia	Casa compacta	442.31	ocupado
284	Casa compacta Jardins 284	Campinas	Casa compacta	320.54	disponivel
285	Loft Park 285	Vitória	Loft	266.91	disponivel
286	Studio Centro 286	Belo Horizonte	Studio	1315.04	disponivel
287	Loft Vista 287	Uberlândia	Loft	524.88	ocupado
288	Loft Residence 288	Rio de Janeiro	Loft	293.66	disponivel
289	Apartamento Prime 289	Brasília	Apartamento	433.82	disponivel
290	Apartamento Residence 290	São Paulo	Apartamento	510.84	disponivel
291	Studio Vista 291	Goiânia	Studio	607.88	disponivel
292	Loft Centro 292	Uberlândia	Loft	347.31	ocupado
293	STUDIO URBAN 293	Santos	Studio	153.46	disponivel
294	Studio Residence 294	Belo Horizonte	Studio	380.31	disponivel
295	Apartamento Jardins 295	Fortaleza	Apartamento	630.79	disponivel
296	Apartamento Urban 296	Goiânia	Apartamento	302.44	disponivel
297	Studio Residence 297	Goiânia	Studio	649.52	disponivel
298	Apartamento Prime 298	Fortaleza	Apartamento	522.03	disponivel
299	Casa compacta Centro 299	Santos	Casa compacta	627.68	manutencao
300	Loft Vista 300	Vitória	Loft	323.13	disponivel
301	Studio Urban 301	Recife	Studio	633.93	disponivel
302	Loft Jardins 302	Santos	Loft	237.07	disponivel
303	Flat Park 303	UBERLANDIA	Flat	528.20	disponivel
304	Apartamento Jardins 304	Salvador	Apartamento	165.29	disponivel
305	Flat Park 305	Vitória	Flat	452.78	disponivel
306	Loft Park 306	Rio de Janeiro	Loft	392.09	disponivel
307	Apartamento Smart 307	Salvador	Apartamento	603.98	ocupado
308	Casa compacta Park 308	Salvador	Casa compacta	256.58	disponivel
309	Casa compacta Prime 309	Brasília	Casa compacta	124.48	disponivel
310	Loft Centro 310	Vitória	Loft	444.97	disponivel
311	CASA COMPACTA URBAN 311	Salvador	Casa compacta	591.36	disponivel
312	Flat Smart 312	Goiânia	Flat	216.62	disponivel
313	Loft Urban 313	Campinas	Loft	458.06	disponivel
314	Apartamento Smart 314	Brasilia	Apartamento	611.66	disponivel
315	Apartamento Prime 315	Campinas	Apartamento	646.79	ocupado
316	Loft Vista 316	Campinas	Loft	205.75	ocupado
317	Apartamento Jardins 317	Recife	Apartamento	553.36	disponivel
318	Flat Urban 318	Uberlândia	Flat	633.33	ocupado
319	Flat Residence 319	Porto Alegre	Flat	404.43	inativo
320	Loft Centro 320	FORTALEZA	Loft	257.55	disponivel
321	Apartamento Park 321	Campinas	Apartamento	156.93	disponivel
322	Casa compacta Centro 322	 São Paulo 	Casa compacta	155.40	disponivel
323	Casa compacta Centro 323	Belo Horizonte	Casa compacta	549.88	ocupado
324	Apartamento Centro 324	Uberlandia	Apartamento	421.27	disponivel
325	Loft Vista 325	Belo Horizonte	Loft	404.16	disponivel
326	Apartamento Centro 326	Santos	Apartamento	524.14	disponivel
327	Studio Centro 327	Belo Horizonte	Studio	150.90	disponivel
328	Loft Vista 328	Belo Horizonte	Loft	428.20	disponivel
329	Apartamento Prime 329	Salvador	Apartamento	302.73	disponivel
330	Casa compacta Park 330	Goiânia	Casa compacta	221.14	ocupado
331	Loft Smart 331	Vitória	Loft	353.82	disponivel
332	Apartamento Park 332	Porto Alegre	Apartamento	540.83	disponivel
333	Flat Vista 333	BELO HORIZONTE	Flat	203.29	manutencao
334	Loft Smart 334	São Paulo	Loft	281.52	disponivel
335	Apartamento Centro 335	São Paulo	Apartamento	130.27	inativo
336	LOFT JARDINS 336	Belo Horizonte	Loft	631.48	disponivel
337	Flat Prime 337	Porto Alegre	Flat	247.89	disponivel
338	Casa compacta Urban 338	Vitória	Casa compacta	415.55	ocupado
339	Studio Park 339	Curitiba	Studio	366.91	disponivel
340	Apartamento Smart 340	Florianópolis	Apartamento	584.11	disponivel
341	Apartamento Urban 341	Campinas	Apartamento	419.20	disponivel
342	Studio Residence 342	Recife	Studio	591.40	disponivel
343	Studio Vista 343	Recife	Studio	505.57	ocupado
344	Studio Park 344	Rio de Janeiro	Studio	456.52	ocupado
345	Loft Smart 345	Florianópolis	Loft	226.86	ocupado
346	Flat Centro 346	Vitória	Flat	289.38	ocupado
347	LOFT PRIME 347	Recife	Loft	576.45	ocupado
348	FLAT SMART 348	Brasília	Flat	275.41	manutencao
349	Flat Smart 349	Recife	Flat	623.76	ocupado
350	Casa compacta Vista 350	vitória	Casa compacta	287.02	disponivel
351	Loft Prime 351	Fortaleza	Loft	125.64	ocupado
352	Loft Jardins 352	Santos	Loft	136.17	disponivel
353	Studio Park 353	Porto Alegre	Studio	466.13	inativo
354	Flat Residence 354	Brasília	Flat	541.00	disponivel
355	Studio Jardins 355	Vitória	Studio	333.34	disponivel
356	Apartamento Centro 356	Belo Horizonte	Apartamento	335.16	disponivel
357	Loft Centro 357	Uberlândia	Loft	294.05	disponivel
358	Studio Vista 358	rio de janeiro	Studio	166.95	disponivel
359	Flat Urban 359	Salvador	Flat	617.32	disponivel
360	Studio Residence 360	Rio de Janeiro	Studio	615.17	disponivel
361	Apartamento Park 361	Salvador	Apartamento	476.11	disponivel
362	Loft Park 362	fortaleza	Loft	622.86	ocupado
363	Flat Vista 363	Vitória	Flat	217.74	ocupado
364	Loft Urban 364	Goiânia	Loft	311.96	disponivel
365	APARTAMENTO PRIME 365	Brasília	Apartamento	373.70	disponivel
366	Apartamento Jardins 366	Salvador	Apartamento	322.16	disponivel
367	Flat Prime 367	Uberlândia	Flat	235.63	ocupado
368	Studio Residence 368	Campinas	Studio	303.66	ocupado
369	Apartamento Prime 369	Vitória	Apartamento	400.42	ocupado
370	FLAT SMART 370	Rio de Janeiro	Flat	175.31	ocupado
371	Flat Jardins 371	Rio de Janeiro	Flat	435.23	ocupado
372	Studio Residence 372	Brasília	Studio	518.24	manutencao
373	Studio Vista 373	Salvador	Studio	406.01	disponivel
374	Flat Urban 374	Belo Horizonte	Flat	325.30	disponivel
375	Apartamento Urban 375	Fortaleza	Apartamento	585.95	disponivel
376	Flat Urban 376	Salvador	Flat	414.84	disponivel
377	Studio Park 377	goiânia	Studio	306.25	disponivel
378	Apartamento Centro 378	Vitória	Apartamento	416.17	ocupado
379	Apartamento Vista 379	santos	Apartamento	414.92	ocupado
380	Flat Smart 380	Brasília	Flat	144.60	ocupado
381	Studio Prime 381	Recife	Studio	604.46	ocupado
382	Loft Jardins 382	Porto Alegre	Loft	491.67	manutencao
383	Flat Smart 383	Santos	Flat	333.05	inativo
384	Flat Centro 384	Rio de Janeiro	Flat	639.31	ocupado
385	FLAT RESIDENCE 385	Goiânia	Flat	161.05	disponivel
386	Apartamento Centro 386	Brasília	Apartamento	620.20	disponivel
387	Flat Vista 387	Uberlândia	Flat	343.81	disponivel
388	Loft Vista 388	Salvador	Loft	252.17	disponivel
389	Apartamento Urban 389	Fortaleza	Apartamento	427.42	disponivel
390	Casa compacta Vista 390	Fortaleza	Casa compacta	240.76	disponivel
391	Studio Prime 391	Vitória	Studio	552.09	disponivel
392	Loft Park 392	Belo Horizonte	Loft	511.23	manutencao
393	Loft Centro 393	RECIFE	Loft	199.89	disponivel
394	Loft Prime 394	Goiânia	Loft	444.68	disponivel
395	Apartamento Park 395	Santos	Apartamento	384.70	disponivel
396	Flat Park 396	Brasília	Flat	489.72	inativo
397	Loft Park 397	São Paulo	Loft	406.00	disponivel
398	Loft Jardins 398	Fortaleza	Loft	2122.06	ocupado
399	Flat Park 399	são paulo	Flat	627.47	ocupado
400	STUDIO PARK 400	Goiânia	Studio	327.98	disponivel
401	Apartamento Residence 401	São Paulo	Apartamento	137.55	disponivel
402	Casa compacta Vista 402	Santos	Casa compacta	324.48	disponivel
403	Loft Jardins 403	São Paulo	Loft	224.16	inativo
404	Loft Smart 404	Porto Alegre	Loft	140.78	disponivel
405	Studio Smart 405	Porto Alegre	Studio	297.88	disponivel
406	Loft Residence 406	Uberlândia	Loft	156.44	manutencao
407	Flat Jardins 407	SALVADOR	Flat	428.04	ocupado
408	Loft Residence 408	Salvador	Loft	487.58	disponivel
409	Apartamento Park 409	Fortaleza	Apartamento	419.39	ocupado
410	Flat Centro 410	Santos	Flat	509.37	disponivel
411	Studio Park 411	Vitória	Studio	506.82	ocupado
412	Casa compacta Centro 412	Vitória	Casa compacta	390.95	ocupado
413	Casa compacta Jardins 413	Santos	Casa compacta	325.84	disponivel
414	Studio Prime 414	Uberlândia	Studio	516.60	ocupado
415	Casa compacta Residence 415	Campinas	Casa compacta	578.08	manutencao
416	Studio Prime 416	belo horizonte	Studio	378.55	disponivel
417	Casa compacta Urban 417	Fortaleza	Casa compacta	291.43	disponivel
418	Studio Vista 418	Goiânia	Studio	265.80	disponivel
419	Flat Residence 419	Porto Alegre	Flat	341.59	disponivel
420	Flat Residence 420	Salvador	Flat	303.43	disponivel
421	Casa compacta Prime 421	Santos	Casa compacta	368.48	disponivel
422	Apartamento Urban 422	Porto Alegre	Apartamento	614.76	disponivel
423	Loft Residence 423	Uberlândia	Loft	238.21	disponivel
424	Casa compacta Jardins 424	Brasília	Casa compacta	130.59	manutencao
425	Studio Smart 425	Salvador	Studio	188.39	inativo
426	Flat Smart 426	Santos	Flat	363.82	disponivel
427	Studio Vista 427	Brasília	Studio	305.58	disponivel
428	Apartamento Urban 428	Fortaleza	Apartamento	317.28	disponivel
429	Apartamento Vista 429	Salvador	Apartamento	212.13	disponivel
430	FLAT JARDINS 430	São Paulo	Flat	546.28	disponivel
431	Apartamento Residence 431	Rio de Janeiro	Apartamento	379.93	disponivel
432	Loft Jardins 432	Curitiba	Loft	475.59	disponivel
433	Loft Prime 433	Uberlândia	Loft	240.88	disponivel
434	Apartamento Centro 434	São Paulo	Apartamento	293.82	inativo
435	Studio Residence 435	Goiânia	Studio	446.88	manutencao
436	FLAT CENTRO 436	Santos	Flat	611.96	disponivel
437	Studio Park 437	Belo Horizonte	Studio	173.56	disponivel
438	Apartamento Residence 438	Vitória	Apartamento	588.11	disponivel
439	Apartamento Jardins 439	Curitiba	Apartamento	502.47	disponivel
440	Loft Park 440	Fortaleza	Loft	1574.43	disponivel
441	Casa compacta Jardins 441	Rio de Janeiro	Casa compacta	487.46	disponivel
442	Loft Jardins 442	Campinas	Loft	241.10	disponivel
443	Loft Residence 443	Vitória	Loft	329.51	disponivel
444	Loft Vista 444	Fortaleza	Loft	234.55	disponivel
445	Loft Prime 445	Uberlândia	Loft	228.60	disponivel
446	Apartamento Smart 446	Belo Horizonte	Apartamento	500.27	disponivel
447	Studio Residence 447	Belo Horizonte	Studio	152.96	disponivel
448	Flat Urban 448	São Paulo	Flat	539.27	disponivel
449	Flat Smart 449	Santos	Flat	292.12	disponivel
450	Studio Centro 450	Santos	Studio	591.45	disponivel
451	Loft Centro 451	Brasília	Loft	310.46	disponivel
452	Loft Park 452	Porto Alegre	Loft	506.64	disponivel
453	Apartamento Centro 453	Campinas	Apartamento	461.74	disponivel
454	Apartamento Park 454	Florianópolis	Apartamento	391.69	ocupado
455	Flat Smart 455	brasília	Flat	315.73	ocupado
456	Studio Park 456	Vitória	Studio	587.52	ocupado
457	Flat Smart 457	Uberlândia	Flat	600.77	disponivel
458	Studio Smart 458	RECIFE	Studio	313.36	disponivel
459	Loft Smart 459	Fortaleza	Loft	427.02	manutencao
460	Apartamento Prime 460	Florianópolis	Apartamento	276.65	disponivel
461	Loft Centro 461	Curitiba	Loft	512.55	disponivel
462	Studio Jardins 462	São Paulo	Studio	430.79	inativo
463	Casa compacta Prime 463	Salvador	Casa compacta	413.62	disponivel
464	Studio Urban 464	Brasília	Studio	441.16	ocupado
465	Studio Residence 465	São Paulo	Studio	530.77	disponivel
466	Apartamento Vista 466	Campinas	Apartamento	173.95	inativo
467	Studio Centro 467	Recife	Studio	375.28	disponivel
468	Flat Prime 468	Belo Horizonte	Flat	121.81	disponivel
469	Flat Centro 469	Uberlandia	Flat	543.52	manutencao
470	Casa compacta Urban 470	Porto Alegre	Casa compacta	551.85	disponivel
471	Casa compacta Jardins 471	São Paulo	Casa compacta	517.74	disponivel
472	Loft Park 472	Florianópolis	Loft	540.05	manutencao
473	Loft Prime 473	Rio de Janeiro	Loft	504.33	disponivel
474	Loft Vista 474	Recife	Loft	389.84	disponivel
475	Flat Park 475	Florianópolis	Flat	203.53	disponivel
476	Loft Urban 476	FLORIANOPOLIS	Loft	245.19	inativo
477	Flat Vista 477	Santos	Flat	496.37	inativo
478	Casa compacta Prime 478	Uberlândia	Casa compacta	232.36	disponivel
479	Studio Vista 479	Florianópolis	Studio	407.97	ocupado
480	Apartamento Park 480	Curitiba	Apartamento	422.07	disponivel
481	Studio Urban 481	Recife	Studio	530.57	manutencao
482	Flat Prime 482	BRASILIA	Flat	126.98	ocupado
483	Studio Smart 483	Vitória	Studio	370.67	disponivel
484	Flat Vista 484	Brasília	Flat	224.72	ocupado
485	Casa compacta Smart 485	Salvador	Casa compacta	1476.98	inativo
486	Studio Centro 486	Santos	Studio	227.60	ocupado
487	Loft Centro 487	Curitiba	Loft	157.06	disponivel
488	Flat Smart 488	Brasília	Flat	379.52	disponivel
489	APARTAMENTO PARK 489	Porto Alegre	Apartamento	600.08	ocupado
490	Loft Jardins 490	Florianópolis	Loft	267.68	ocupado
491	Studio Urban 491	Belo Horizonte	Studio	500.53	manutencao
492	Apartamento Jardins 492	Florianópolis	Apartamento	463.11	manutencao
493	Loft Prime 493	Curitiba	Loft	617.34	disponivel
494	Apartamento Prime 494	Uberlândia	Apartamento	377.04	manutencao
495	Loft Jardins 495	Rio de Janeiro	Loft	231.44	disponivel
496	Loft Centro 496	santos	Loft	468.28	ocupado
497	Apartamento Vista 497	belo horizonte	Apartamento	532.07	disponivel
498	Studio Vista 498	Curitiba	Studio	380.33	disponivel
499	Apartamento Prime 499	Brasília	Apartamento	624.33	disponivel
500	Apartamento Park 500	Curitiba	Apartamento	178.04	ocupado
501	Apartamento Residence 501	FLORIANOPOLIS	Apartamento	167.19	disponivel
502	Casa compacta Prime 502	Goiânia	Casa compacta	484.21	disponivel
503	Flat Park 503	São Paulo	Flat	312.55	disponivel
504	Casa compacta Residence 504	Porto Alegre	Casa compacta	422.59	ocupado
505	Casa compacta Residence 505	florianópolis	Casa compacta	517.85	ocupado
506	Casa compacta Urban 506	Recife	Casa compacta	311.40	disponivel
507	Casa compacta Prime 507	UBERLANDIA	Casa compacta	468.52	disponivel
508	Loft Residence 508	Vitória	Loft	597.59	disponivel
509	Flat Park 509	São Paulo	Flat	423.60	ocupado
510	Flat Prime 510	Uberlândia	Flat	232.57	disponivel
511	Loft Vista 511	Porto Alegre	Loft	123.66	disponivel
512	Flat Prime 512	Rio de Janeiro	Flat	264.01	disponivel
513	Apartamento Smart 513	Florianópolis	Apartamento	165.78	inativo
514	Studio Smart 514	Recife	Studio	376.66	ocupado
515	Flat Urban 515	Goiânia	Flat	317.57	disponivel
516	Flat Centro 516	Curitiba	Flat	549.49	disponivel
517	Casa compacta Residence 517	Santos	Casa compacta	255.05	disponivel
518	Flat Vista 518	Belo Horizonte	Flat	368.63	disponivel
519	Flat Prime 519	Santos	Flat	344.14	disponivel
520	CASA COMPACTA CENTRO 520	Curitiba	Casa compacta	502.81	disponivel
521	Loft Park 521	Belo Horizonte	Loft	387.17	disponivel
522	Studio Urban 522	Recife	Studio	199.32	manutencao
523	Casa compacta Residence 523	Fortaleza	Casa compacta	476.53	disponivel
524	Loft Park 524	Uberlândia	Loft	150.48	disponivel
525	Studio Smart 525	RECIFE	Studio	431.49	disponivel
526	FLAT RESIDENCE 526	Brasília	Flat	277.92	manutencao
527	Studio Centro 527	Goiânia	Studio	643.79	disponivel
528	Apartamento Urban 528	São Paulo	Apartamento	494.68	disponivel
529	Loft Vista 529	Santos	Loft	546.79	ocupado
530	Flat Vista 530	Belo Horizonte	Flat	353.55	disponivel
531	Flat Park 531	Curitiba	Flat	133.04	disponivel
532	Flat Smart 532	São Paulo	Flat	598.42	disponivel
533	Apartamento Residence 533	Brasília	Apartamento	395.34	ocupado
534	Loft Smart 534	Santos	Loft	146.69	manutencao
535	Flat Urban 535	Uberlândia	Flat	249.79	disponivel
536	Flat Centro 536	Campinas	Flat	367.90	manutencao
537	Studio Smart 537	Uberlândia	Studio	167.25	inativo
538	Flat Urban 538	São Paulo	Flat	181.48	disponivel
539	Loft Vista 539	Rio de Janeiro	Loft	453.10	ocupado
540	Flat Residence 540	São Paulo	Flat	532.17	manutencao
541	LOFT VISTA 541	São Paulo	Loft	596.17	ocupado
542	Studio Centro 542	Salvador	Studio	428.18	disponivel
543	Apartamento Urban 543	Curitiba	Apartamento	274.69	disponivel
544	Flat Vista 544	Goiânia	Flat	435.63	manutencao
545	Apartamento Smart 545	São Paulo	Apartamento	335.32	ocupado
546	Loft Smart 546	Curitiba	Loft	271.96	inativo
547	Flat Prime 547	Rio de Janeiro	Flat	302.87	disponivel
548	Apartamento Vista 548	Florianópolis	Apartamento	530.30	ocupado
549	Loft Urban 549	Uberlândia	Loft	572.14	disponivel
550	Apartamento Jardins 550	Brasília	Apartamento	624.04	disponivel
551	Apartamento Centro 551	Brasília	Apartamento	313.64	disponivel
552	Studio Residence 552	Uberlândia	Studio	532.76	disponivel
553	Studio Residence 553	Recife	Studio	244.70	disponivel
554	Apartamento Smart 554	Goiânia	Apartamento	509.20	disponivel
555	Casa compacta Park 555	Brasilia	Casa compacta	511.97	disponivel
556	Flat Prime 556	Goiânia	Flat	630.84	manutencao
557	Flat Vista 557	Vitória	Flat	584.68	ocupado
558	Studio Prime 558	Campinas	Studio	369.97	ocupado
559	Loft Prime 559	Recife	Loft	439.75	manutencao
560	Loft Urban 560	Belo Horizonte	Loft	322.05	disponivel
561	Casa compacta Vista 561	Porto Alegre	Casa compacta	253.66	disponivel
562	Flat Jardins 562	Fortaleza	Flat	627.39	disponivel
563	APARTAMENTO CENTRO 563	Brasília	Apartamento	121.05	disponivel
564	Apartamento Prime 564	Recife	Apartamento	619.00	disponivel
565	Casa compacta Residence 565	Porto Alegre	Casa compacta	579.46	disponivel
566	Studio Centro 566	Goiânia	Studio	328.40	manutencao
567	Casa compacta Prime 567	Goiânia	Casa compacta	201.51	disponivel
568	Apartamento Prime 568	Brasília	Apartamento	446.41	disponivel
569	Loft Park 569	Salvador	Loft	616.71	disponivel
570	Loft Smart 570	Campinas	Loft	309.15	disponivel
571	Casa compacta Urban 571	Campinas	Casa compacta	636.33	disponivel
572	Loft Jardins 572	Santos	Loft	302.17	ocupado
573	Casa compacta Urban 573	Recife	Casa compacta	505.00	disponivel
574	Loft Park 574	Santos	Loft	1152.49	ocupado
575	Casa compacta Prime 575	Uberlândia	Casa compacta	590.87	disponivel
576	Casa compacta Prime 576	Salvador	Casa compacta	168.22	disponivel
577	Casa compacta Centro 577	Rio de Janeiro	Casa compacta	620.75	manutencao
578	Loft Smart 578	Goiânia	Loft	248.50	disponivel
579	Studio Prime 579	Curitiba	Studio	388.04	disponivel
580	Apartamento Smart 580	Vitória	Apartamento	288.15	disponivel
581	Flat Centro 581	Florianópolis	Flat	177.76	disponivel
582	Casa compacta Urban 582	brasília	Casa compacta	240.81	disponivel
583	Apartamento Vista 583	Rio de Janeiro	Apartamento	471.26	ocupado
584	Studio Urban 584	Fortaleza	Studio	346.58	disponivel
585	Casa compacta Smart 585	Goiânia	Casa compacta	139.94	disponivel
586	Flat Prime 586	Vitória	Flat	260.05	disponivel
587	Loft Jardins 587	Rio de Janeiro	Loft	377.58	disponivel
588	Casa compacta Vista 588	Brasília	Casa compacta	428.71	disponivel
589	Apartamento Centro 589	Santos	Apartamento	632.37	disponivel
590	Studio Vista 590	Belo Horizonte	Studio	155.81	disponivel
591	Flat Centro 591	Vitória	Flat	578.56	disponivel
592	Loft Residence 592	Goiânia	Loft	309.99	disponivel
593	Flat Jardins 593	Florianópolis	Flat	400.58	disponivel
594	Flat Urban 594	Uberlândia	Flat	345.32	ocupado
595	Casa compacta Park 595	Brasília	Casa compacta	641.40	disponivel
596	Apartamento Prime 596	Salvador	Apartamento	639.70	disponivel
597	Loft Park 597	Fortaleza	Loft	357.73	disponivel
598	Flat Smart 598	Recife	Flat	205.09	ocupado
599	Apartamento Residence 599	Belo Horizonte	Apartamento	259.23	ocupado
600	Flat Prime 600	Campinas	Flat	164.22	inativo
601	Studio Urban 601	Belo Horizonte	Studio	475.28	manutencao
602	Apartamento Jardins 602	Belo Horizonte	Apartamento	383.22	disponivel
603	Flat Centro 603	Rio de Janeiro	Flat	486.19	ocupado
604	Studio Urban 604	Florianópolis	Studio	625.07	manutencao
605	Studio Prime 605	Rio de Janeiro	Studio	319.42	ocupado
606	Studio Smart 606	Curitiba	Studio	273.55	disponivel
607	Casa compacta Centro 607	Brasília	Casa compacta	644.91	ocupado
608	Loft Prime 608	Curitiba	Loft	644.64	disponivel
609	Apartamento Vista 609	Santos	Apartamento	473.78	ocupado
610	Loft Centro 610	Vitória	Loft	641.64	disponivel
611	STUDIO PRIME 611	SAO PAULO	Studio	312.46	disponivel
612	Casa compacta Vista 612	Santos	Casa compacta	512.77	disponivel
613	Loft Smart 613	são paulo	Loft	302.88	disponivel
614	Loft Residence 614	UBERLANDIA	Loft	290.99	ocupado
615	Flat Smart 615	Fortaleza	Flat	376.20	manutencao
616	Loft Centro 616	Rio de Janeiro	Loft	168.79	ocupado
617	Apartamento Residence 617	Goiânia	Apartamento	139.67	disponivel
618	Loft Prime 618	Belo Horizonte	Loft	340.30	inativo
619	Apartamento Park 619	SALVADOR	Apartamento	586.26	manutencao
620	Loft Urban 620	Vitória	Loft	431.14	inativo
621	Casa compacta Urban 621	Recife	Casa compacta	336.46	disponivel
622	Apartamento Smart 622	Brasília	Apartamento	580.47	manutencao
623	Apartamento Centro 623	Brasília	Apartamento	195.98	inativo
624	Flat Jardins 624	Campinas	Flat	168.86	disponivel
625	Studio Jardins 625	Recife	Studio	630.81	ocupado
626	Apartamento Vista 626	Florianópolis	Apartamento	284.29	disponivel
627	Studio Smart 627	São Paulo	Studio	634.30	disponivel
628	Casa compacta Centro 628	FORTALEZA	Casa compacta	477.16	ocupado
629	Loft Jardins 629	Goiânia	Loft	185.99	disponivel
630	Flat Centro 630	Goiânia	Flat	451.21	ocupado
631	Casa compacta Residence 631	São Paulo	Casa compacta	136.69	ocupado
632	Flat Jardins 632	Porto Alegre	Flat	474.24	disponivel
633	Loft Centro 633	Campinas	Loft	184.21	disponivel
634	Flat Vista 634	Curitiba	Flat	384.44	disponivel
635	Casa compacta Prime 635	Santos	Casa compacta	581.39	disponivel
636	Studio Vista 636	Santos	Studio	525.92	disponivel
637	Casa compacta Urban 637	Recife	Casa compacta	629.96	disponivel
638	FLAT SMART 638	Uberlândia	Flat	469.87	disponivel
639	Apartamento Centro 639	Belo Horizonte	Apartamento	447.53	disponivel
640	Flat Smart 640	Florianópolis	Flat	212.92	inativo
641	Casa compacta Vista 641	Goiânia	Casa compacta	586.74	disponivel
642	Loft Park 642	Porto Alegre	Loft	366.36	disponivel
643	Casa compacta Residence 643	Uberlândia	Casa compacta	415.81	disponivel
644	Casa compacta Jardins 644	Brasília	Casa compacta	130.86	ocupado
645	Flat Prime 645	Recife	Flat	564.47	ocupado
646	Flat Centro 646	São Paulo	Flat	595.34	disponivel
647	Casa compacta Jardins 647	Salvador	Casa compacta	429.66	disponivel
648	Apartamento Centro 648	santos	Apartamento	519.57	manutencao
649	Casa compacta Smart 649	Porto Alegre	Casa compacta	163.51	disponivel
650	Loft Urban 650	Campinas	Loft	277.86	disponivel
651	Studio Prime 651	Goiânia	Studio	537.37	disponivel
652	Loft Residence 652	são paulo	Loft	377.09	disponivel
653	Flat Centro 653	Rio de Janeiro	Flat	629.38	ocupado
654	Loft Park 654	Vitória	Loft	575.50	disponivel
655	Casa compacta Residence 655	Brasília	Casa compacta	547.09	ocupado
656	Apartamento Centro 656	Belo Horizonte	Apartamento	368.12	disponivel
657	Loft Vista 657	Rio de Janeiro	Loft	292.20	manutencao
658	Flat Prime 658	Rio de Janeiro	Flat	158.04	disponivel
659	Casa compacta Smart 659	Porto Alegre	Casa compacta	161.28	disponivel
660	Flat Centro 660	Belo Horizonte	Flat	626.86	ocupado
661	Apartamento Prime 661	Vitória	Apartamento	446.05	disponivel
662	Apartamento Vista 662	São Paulo	Apartamento	550.34	disponivel
663	Loft Vista 663	Recife	Loft	361.37	disponivel
664	Studio Vista 664	Belo Horizonte	Studio	278.72	ocupado
665	Apartamento Urban 665	Campinas	Apartamento	335.43	ocupado
666	Flat Prime 666	Recife	Flat	255.87	ocupado
667	Flat Vista 667	Santos	Flat	323.73	manutencao
668	Casa compacta Centro 668	florianópolis	Casa compacta	331.97	disponivel
669	Loft Residence 669	Goiânia	Loft	483.41	disponivel
670	Flat Jardins 670	salvador	Flat	257.00	disponivel
671	Studio Jardins 671	Santos	Studio	181.68	disponivel
672	Flat Park 672	Fortaleza	Flat	592.64	disponivel
673	Studio Vista 673	Florianópolis	Studio	611.84	disponivel
674	Loft Residence 674	Brasília	Loft	407.08	ocupado
675	Apartamento Jardins 675	Rio de Janeiro	Apartamento	546.73	disponivel
676	Casa compacta Prime 676	Belo Horizonte	Casa compacta	272.08	disponivel
677	Casa compacta Residence 677	Uberlândia	Casa compacta	205.66	inativo
678	Loft Vista 678	Florianópolis	Loft	215.20	ocupado
679	Apartamento Prime 679	Belo Horizonte	Apartamento	436.14	disponivel
680	Studio Prime 680	Recife	Studio	352.61	disponivel
681	STUDIO SMART 681	Santos	Studio	208.38	disponivel
682	Casa compacta Park 682	São Paulo	Casa compacta	637.65	disponivel
683	Flat Urban 683	Vitória	Flat	476.69	disponivel
684	Studio Urban 684	Florianópolis	Studio	180.44	disponivel
685	Studio Smart 685	Florianópolis	Studio	214.84	ocupado
686	Flat Residence 686	Campinas	Flat	291.46	disponivel
687	Apartamento Jardins 687	Vitória	Apartamento	526.52	ocupado
688	Studio Vista 688	Rio de Janeiro	Studio	270.91	ocupado
689	Studio Vista 689	Brasília	Studio	355.24	disponivel
690	Flat Urban 690	Porto Alegre	Flat	599.89	ocupado
691	Flat Residence 691	Santos	Flat	296.18	disponivel
692	Studio Vista 692	Rio de Janeiro	Studio	389.71	disponivel
693	Loft Prime 693	Salvador	Loft	333.07	disponivel
694	Apartamento Centro 694	Curitiba	Apartamento	451.14	disponivel
695	Studio Centro 695	Curitiba	Studio	416.92	disponivel
696	Apartamento Smart 696	Fortaleza	Apartamento	449.38	ocupado
697	Casa compacta Centro 697	Fortaleza	Casa compacta	233.53	disponivel
698	Flat Prime 698	Santos	Flat	572.81	ocupado
699	Loft Prime 699	São Paulo	Loft	561.85	disponivel
700	Studio Jardins 700	Goiânia	Studio	388.98	disponivel
701	Studio Residence 701	Campinas	Studio	273.68	disponivel
702	Studio Jardins 702	Belo Horizonte	Studio	340.27	manutencao
703	Apartamento Residence 703	Santos	Apartamento	602.35	disponivel
704	Loft Prime 704	Florianopolis	Loft	440.58	disponivel
705	Loft Jardins 705	Campinas	Loft	481.32	disponivel
706	Flat Smart 706	Florianópolis	Flat	512.33	disponivel
707	Casa compacta Park 707	Vitória	Casa compacta	442.22	disponivel
708	Apartamento Urban 708	goiânia	Apartamento	409.67	disponivel
709	Apartamento Residence 709	Rio de Janeiro	Apartamento	535.47	disponivel
710	Studio Jardins 710	Fortaleza	Studio	329.29	ocupado
711	Apartamento Prime 711	Porto Alegre	Apartamento	137.70	disponivel
712	Apartamento Smart 712	Goiânia	Apartamento	614.49	disponivel
713	Casa compacta Park 713	Fortaleza	Casa compacta	621.20	disponivel
714	Flat Centro 714	São Paulo	Flat	518.29	disponivel
715	Casa compacta Smart 715	Brasília	Casa compacta	281.76	ocupado
716	Casa compacta Park 716	Belo Horizonte	Casa compacta	553.84	disponivel
717	Casa compacta Prime 717	Curitiba	Casa compacta	610.46	disponivel
718	Loft Prime 718	Rio de Janeiro	Loft	174.98	disponivel
719	Apartamento Park 719	Fortaleza	Apartamento	267.76	disponivel
720	Casa compacta Prime 720	Goiânia	Casa compacta	203.75	disponivel
721	Apartamento Jardins 721	Campinas	Apartamento	301.54	disponivel
722	Loft Residence 722	Uberlândia	Loft	289.50	ocupado
723	Apartamento Jardins 723	Goiânia	Apartamento	490.55	disponivel
724	Casa compacta Centro 724	Vitória	Casa compacta	545.67	manutencao
725	Flat Residence 725	São Paulo	Flat	520.28	disponivel
726	Casa compacta Centro 726	Curitiba	Casa compacta	335.43	ocupado
727	Flat Prime 727	Campinas	Flat	607.89	disponivel
728	Loft Urban 728	Salvador	Loft	527.18	disponivel
729	Flat Park 729	Brasília	Flat	403.27	disponivel
730	LOFT PRIME 730	Campinas	Loft	524.83	ocupado
731	Apartamento Smart 731	Fortaleza	Apartamento	175.11	disponivel
732	Studio Residence 732	Fortaleza	Studio	491.15	manutencao
733	Casa compacta Residence 733	Santos	Casa compacta	566.91	ocupado
734	Loft Prime 734	goiânia	Loft	578.27	disponivel
735	Studio Vista 735	Vitória	Studio	620.99	inativo
736	Apartamento Smart 736	Vitória	Apartamento	225.61	ocupado
737	STUDIO URBAN 737	Uberlândia	Studio	181.85	disponivel
738	Casa compacta Residence 738	belo horizonte	Casa compacta	501.14	disponivel
739	Studio Residence 739	Rio de Janeiro	Studio	173.06	disponivel
740	Studio Urban 740	Curitiba	Studio	146.05	disponivel
741	Casa compacta Centro 741	Vitoria	Casa compacta	246.27	ocupado
742	Flat Smart 742	Recife	Flat	307.90	disponivel
743	Casa compacta Smart 743	Rio de Janeiro	Casa compacta	640.46	manutencao
744	Loft Centro 744	Rio de Janeiro	Loft	323.49	disponivel
745	Studio Vista 745	Uberlândia	Studio	295.51	disponivel
746	Loft Smart 746	recife	Loft	152.54	disponivel
747	Apartamento Centro 747	Vitória	Apartamento	579.77	manutencao
748	Flat Park 748	São Paulo	Flat	253.18	ocupado
749	Flat Residence 749	Brasília	Flat	329.97	disponivel
750	Casa compacta Centro 750	Rio de Janeiro	Casa compacta	614.13	ocupado
751	Casa compacta Park 751	Fortaleza	Casa compacta	418.85	disponivel
752	Apartamento Smart 752	Fortaleza	Apartamento	289.25	disponivel
753	Apartamento Prime 753	Florianópolis	Apartamento	642.78	ocupado
754	Casa compacta Smart 754	Belo Horizonte	Casa compacta	261.53	inativo
755	Apartamento Jardins 755	Uberlândia	Apartamento	240.62	disponivel
756	Loft Park 756	Curitiba	Loft	334.58	disponivel
757	LOFT PARK 757	CURITIBA	Loft	440.24	disponivel
758	Flat Vista 758	Fortaleza	Flat	382.29	disponivel
759	Casa compacta Smart 759	Brasília	Casa compacta	369.87	disponivel
760	Casa compacta Park 760	Belo Horizonte	Casa compacta	138.75	manutencao
761	Casa compacta Urban 761	Salvador	Casa compacta	217.33	disponivel
762	Casa compacta Jardins 762	São Paulo	Casa compacta	617.55	disponivel
763	Loft Jardins 763	Rio de Janeiro	Loft	337.41	disponivel
764	Loft Vista 764	Salvador	Loft	501.14	ocupado
765	Apartamento Urban 765	Rio de Janeiro	Apartamento	284.36	disponivel
766	Flat Centro 766	Brasília	Flat	364.62	disponivel
767	Loft Centro 767	Rio de Janeiro	Loft	350.72	disponivel
768	Flat Prime 768	Porto Alegre	Flat	178.03	ocupado
769	Studio Centro 769	Recife	Studio	174.04	disponivel
770	Studio Urban 770	Salvador	Studio	181.15	disponivel
771	Flat Jardins 771	Porto Alegre	Flat	579.42	inativo
772	Loft Vista 772	Uberlândia	Loft	595.35	disponivel
773	Loft Vista 773	Campinas	Loft	216.12	disponivel
774	Studio Park 774	Curitiba	Studio	120.09	disponivel
775	Casa compacta Smart 775	Porto Alegre	Casa compacta	298.72	disponivel
776	STUDIO CENTRO 776	Florianópolis	Studio	223.29	disponivel
777	Casa compacta Prime 777	Belo Horizonte	Casa compacta	577.44	ocupado
778	Studio Jardins 778	Vitória	Studio	270.57	disponivel
779	Flat Park 779	Recife	Flat	513.63	manutencao
780	Casa compacta Jardins 780	Santos	Casa compacta	287.11	disponivel
781	Studio Prime 781	CURITIBA	Studio	598.00	disponivel
782	Studio Park 782	Fortaleza	Studio	224.33	disponivel
783	LOFT JARDINS 783	Rio de Janeiro	Loft	137.83	ocupado
784	Flat Residence 784	Recife	Flat	376.56	disponivel
785	Studio Urban 785	Curitiba	Studio	482.40	disponivel
786	Loft Prime 786	Porto Alegre	Loft	565.59	inativo
787	Studio Vista 787	SANTOS	Studio	556.91	disponivel
788	CASA COMPACTA PRIME 788	Porto Alegre	Casa compacta	346.60	disponivel
789	FLAT RESIDENCE 789	Uberlândia	Flat	288.51	ocupado
790	Flat Residence 790	Recife	Flat	318.94	disponivel
791	Loft Smart 791	Santos	Loft	490.69	disponivel
792	Flat Park 792	RIO DE JANEIRO	Flat	323.46	disponivel
793	LOFT SMART 793	rio de janeiro	Loft	208.65	disponivel
794	Studio Urban 794	São Paulo	Studio	572.51	disponivel
795	Flat Jardins 795	Fortaleza	Flat	411.08	ocupado
796	Flat Prime 796	porto alegre	Flat	246.94	disponivel
797	CASA COMPACTA VISTA 797	Belo Horizonte	Casa compacta	2192.70	ocupado
798	Flat Prime 798	Salvador	Flat	447.27	disponivel
799	Casa compacta Residence 799	CAMPINAS	Casa compacta	442.40	ocupado
800	Studio Park 800	Porto Alegre	Studio	122.76	disponivel
801	Apartamento Prime 801	Santos	Apartamento	197.01	disponivel
802	Casa compacta Prime 802	Florianópolis	Casa compacta	237.31	disponivel
803	Casa compacta Centro 803	Goiânia	Casa compacta	270.73	ocupado
804	Studio Vista 804	Brasília	Studio	252.33	ocupado
805	Apartamento Residence 805	Salvador	Apartamento	400.79	inativo
806	Apartamento Smart 806	Brasília	Apartamento	178.74	manutencao
807	Apartamento Urban 807	Goiânia	Apartamento	121.65	ocupado
808	Loft Smart 808	SANTOS	Loft	423.48	ocupado
809	Casa compacta Smart 809	Brasília	Casa compacta	408.67	disponivel
810	Flat Jardins 810	Recife	Flat	599.85	disponivel
811	Loft Centro 811	Salvador	Loft	625.99	disponivel
812	Flat Urban 812	Uberlândia	Flat	636.91	ocupado
813	Flat Vista 813	Santos	Flat	574.23	ocupado
814	Casa compacta Prime 814	Uberlândia	Casa compacta	572.33	disponivel
815	FLAT VISTA 815	Fortaleza	Flat	163.91	disponivel
816	Flat Residence 816	Uberlândia	Flat	518.14	inativo
817	Studio Centro 817	São Paulo	Studio	283.51	disponivel
818	Flat Vista 818	Campinas	Flat	156.59	disponivel
819	Casa compacta Park 819	Rio de Janeiro	Casa compacta	634.98	disponivel
820	Casa compacta Urban 820	Santos	Casa compacta	614.13	ocupado
821	FLAT PRIME 821	Campinas	Flat	338.31	disponivel
822	Loft Residence 822	Florianópolis	Loft	460.40	disponivel
823	Casa compacta Park 823	FORTALEZA	Casa compacta	373.88	disponivel
824	Apartamento Jardins 824	Campinas	Apartamento	142.54	manutencao
825	Casa compacta Urban 825	Goiânia	Casa compacta	447.08	disponivel
826	Flat Urban 826	Brasília	Flat	393.19	ocupado
827	Studio Prime 827	Recife	Studio	544.44	ocupado
828	Studio Residence 828	Rio de Janeiro	Studio	643.27	disponivel
829	Loft Centro 829	Recife	Loft	444.95	disponivel
830	Casa compacta Smart 830	Vitória	Casa compacta	422.30	disponivel
831	Loft Urban 831	Belo Horizonte	Loft	411.68	disponivel
832	Apartamento Smart 832	fortaleza	Apartamento	627.07	ocupado
833	Studio Centro 833	Goiânia	Studio	262.06	manutencao
834	Apartamento Residence 834	FLORIANOPOLIS	Apartamento	290.11	disponivel
835	FLAT CENTRO 835	Vitória	Flat	349.58	disponivel
836	Loft Urban 836	Rio de Janeiro	Loft	435.76	ocupado
837	Flat Vista 837	Belo Horizonte	Flat	283.02	disponivel
838	Loft Urban 838	Uberlândia	Loft	229.05	ocupado
839	Casa compacta Jardins 839	Rio de Janeiro	Casa compacta	506.87	disponivel
840	Flat Smart 840	Campinas	Flat	384.39	disponivel
841	Studio Smart 841	Fortaleza	Studio	641.92	disponivel
842	Studio Smart 842	Uberlândia	Studio	185.63	ocupado
843	Studio Residence 843	Goiânia	Studio	575.22	disponivel
844	Loft Centro 844	Curitiba	Loft	336.72	disponivel
845	Studio Jardins 845	Curitiba	Studio	493.45	inativo
846	Flat Vista 846	Porto Alegre	Flat	613.76	disponivel
847	Flat Vista 847	Florianópolis	Flat	533.94	disponivel
848	Flat Residence 848	Uberlândia	Flat	425.83	ocupado
849	Loft Prime 849	Curitiba	Loft	326.59	disponivel
850	Apartamento Park 850	Curitiba	Apartamento	283.84	disponivel
851	Studio Centro 851	Porto Alegre	Studio	399.58	disponivel
852	Flat Centro 852	São Paulo	Flat	509.41	ocupado
853	Flat Prime 853	Brasília	Flat	521.09	disponivel
854	Casa compacta Smart 854	Recife	Casa compacta	135.71	ocupado
855	Apartamento Smart 855	Brasília	Apartamento	316.32	disponivel
856	STUDIO PRIME 856	Goiânia	Studio	274.57	disponivel
857	Studio Smart 857	Curitiba	Studio	179.91	disponivel
858	Casa compacta Jardins 858	Recife	Casa compacta	227.96	disponivel
859	Casa compacta Jardins 859	Curitiba	Casa compacta	310.75	ocupado
860	Loft Residence 860	Campinas	Loft	1741.46	disponivel
861	Casa compacta Prime 861	BRASILIA	Casa compacta	260.35	manutencao
862	Apartamento Residence 862	São Paulo	Apartamento	571.63	disponivel
863	Loft Jardins 863	salvador	Loft	359.34	manutencao
864	Apartamento Park 864	Salvador	Apartamento	190.17	ocupado
865	Flat Jardins 865	Campinas	Flat	527.28	ocupado
866	Flat Smart 866	Santos	Flat	193.88	disponivel
867	Studio Vista 867	Recife	Studio	421.85	disponivel
868	Flat Park 868	Curitiba	Flat	308.47	ocupado
869	Casa compacta Park 869	Uberlândia	Casa compacta	486.10	ocupado
870	Apartamento Smart 870	Goiânia	Apartamento	606.05	disponivel
871	Casa compacta Smart 871	Curitiba	Casa compacta	633.48	disponivel
872	Studio Smart 872	Rio de Janeiro	Studio	463.49	disponivel
873	Studio Park 873	Campinas	Studio	591.92	disponivel
874	Loft Centro 874	Belo Horizonte	Loft	634.21	inativo
875	Casa compacta Centro 875	Fortaleza	Casa compacta	293.09	disponivel
876	Apartamento Vista 876	Campinas	Apartamento	389.96	disponivel
877	Apartamento Jardins 877	Campinas	Apartamento	390.09	ocupado
878	Flat Prime 878	Uberlândia	Flat	294.67	disponivel
879	Flat Vista 879	Florianópolis	Flat	205.90	ocupado
880	STUDIO RESIDENCE 880	Curitiba	Studio	299.89	disponivel
881	Casa compacta Park 881	Recife	Casa compacta	631.94	ocupado
882	APARTAMENTO CENTRO 882	Uberlândia	Apartamento	293.21	ocupado
883	Loft Prime 883	Rio de Janeiro	Loft	478.80	inativo
884	Flat Jardins 884	Porto Alegre	Flat	283.79	disponivel
885	Casa compacta Jardins 885	Campinas	Casa compacta	526.15	disponivel
886	Casa compacta Urban 886	Goiânia	Casa compacta	437.68	ocupado
887	FLAT CENTRO 887	salvador	Flat	335.83	disponivel
888	Studio Prime 888	Brasília	Studio	406.73	disponivel
889	Loft Residence 889	Curitiba	Loft	194.65	disponivel
890	Casa compacta Smart 890	recife	Casa compacta	265.98	disponivel
891	Casa compacta Urban 891	Goiânia	Casa compacta	186.67	disponivel
892	Studio Smart 892	Fortaleza	Studio	457.32	disponivel
893	Apartamento Prime 893	fortaleza	Apartamento	251.69	disponivel
894	Flat Vista 894	Goiânia	Flat	520.78	disponivel
895	Studio Urban 895	Goiânia	Studio	575.99	disponivel
896	Apartamento Vista 896	Recife	Apartamento	474.40	manutencao
897	Apartamento Residence 897	Curitiba	Apartamento	627.70	manutencao
898	Apartamento Urban 898	Rio de Janeiro	Apartamento	505.54	ocupado
899	Casa compacta Residence 899	Fortaleza	Casa compacta	582.64	disponivel
900	Apartamento Park 900	Uberlândia	Apartamento	458.07	disponivel
901	Loft Smart 901	Campinas	Loft	286.22	disponivel
902	FLAT JARDINS 902	Fortaleza	Flat	374.10	manutencao
903	APARTAMENTO RESIDENCE 903	Campinas	Apartamento	452.49	ocupado
904	Flat Jardins 904	SANTOS	Flat	209.33	disponivel
905	Studio Park 905	Salvador	Studio	292.43	ocupado
906	Casa compacta Smart 906	Rio de Janeiro	Casa compacta	162.47	ocupado
907	Studio Centro 907	Salvador	Studio	206.55	ocupado
908	Casa compacta Residence 908	Uberlândia	Casa compacta	330.61	manutencao
909	Loft Jardins 909	São Paulo	Loft	519.15	disponivel
910	Studio Centro 910	Rio de Janeiro	Studio	323.53	ocupado
911	Studio Park 911	Rio de Janeiro	Studio	313.68	disponivel
912	Flat Smart 912	São Paulo	Flat	249.96	inativo
913	Studio Urban 913	Vitória	Studio	162.72	disponivel
914	Apartamento Centro 914	Belo Horizonte	Apartamento	423.61	ocupado
915	Apartamento Centro 915	Porto Alegre	Apartamento	507.48	disponivel
916	Studio Prime 916	Vitória	Studio	365.31	inativo
917	Apartamento Residence 917	Recife	Apartamento	186.09	disponivel
918	Flat Residence 918	Rio de Janeiro	Flat	305.23	disponivel
919	Flat Urban 919	Santos	Flat	207.74	ocupado
920	Flat Centro 920	Brasília	Flat	605.50	disponivel
921	Studio Prime 921	Curitiba	Studio	433.89	ocupado
922	Flat Residence 922	Fortaleza	Flat	182.95	ocupado
923	LOFT JARDINS 923	Curitiba	Loft	197.68	disponivel
924	Casa compacta Jardins 924	Uberlândia	Casa compacta	332.17	disponivel
925	Studio Residence 925	Vitória	Studio	492.07	disponivel
926	Apartamento Vista 926	São Paulo	Apartamento	338.46	disponivel
927	Casa compacta Smart 927	São Paulo	Casa compacta	572.48	disponivel
928	Flat Residence 928	Goiânia	Flat	434.46	disponivel
929	Apartamento Prime 929	Fortaleza	Apartamento	646.21	disponivel
930	Flat Prime 930	Belo Horizonte	Flat	390.37	disponivel
931	Loft Vista 931	Goiânia	Loft	498.57	inativo
932	Studio Jardins 932	Recife	Studio	631.18	disponivel
933	Casa compacta Residence 933	Curitiba	Casa compacta	415.82	ocupado
934	Flat Vista 934	São Paulo	Flat	151.65	disponivel
935	Apartamento Prime 935	São Paulo	Apartamento	598.09	disponivel
936	Flat Urban 936	Florianópolis	Flat	175.80	disponivel
937	Apartamento Vista 937	Salvador	Apartamento	229.11	disponivel
938	Studio Smart 938	Goiânia	Studio	266.32	disponivel
939	Loft Centro 939	Vitoria	Loft	174.81	disponivel
940	Studio Jardins 940	Campinas	Studio	305.37	ocupado
941	Flat Urban 941	BELO HORIZONTE	Flat	503.25	ocupado
942	Studio Vista 942	Rio de Janeiro	Studio	519.61	ocupado
943	Apartamento Park 943	Goiânia	Apartamento	519.73	disponivel
944	Loft Jardins 944	RIO DE JANEIRO	Loft	183.87	ocupado
945	Apartamento Vista 945	Fortaleza	Apartamento	245.78	ocupado
946	Casa compacta Prime 946	Uberlândia	Casa compacta	271.62	disponivel
947	Studio Prime 947	Belo Horizonte	Studio	271.57	ocupado
948	Flat Smart 948	Salvador	Flat	533.67	disponivel
949	Apartamento Smart 949	Fortaleza	Apartamento	424.26	ocupado
950	Studio Prime 950	são paulo	Studio	178.54	ocupado
951	Loft Jardins 951	Curitiba	Loft	501.57	disponivel
952	Flat Prime 952	Curitiba	Flat	428.81	disponivel
953	Studio Prime 953	salvador	Studio	316.81	disponivel
954	Apartamento Park 954	Goiânia	Apartamento	218.46	inativo
955	Loft Park 955	Campinas	Loft	571.79	disponivel
956	Loft Smart 956	Uberlandia	Loft	290.66	disponivel
957	Casa compacta Smart 957	Florianópolis	Casa compacta	304.51	ocupado
958	Studio Vista 958	GOIANIA	Studio	394.12	inativo
959	Casa compacta Jardins 959	Recife	Casa compacta	389.05	disponivel
960	Studio Urban 960	Goiânia	Studio	394.93	disponivel
961	Studio Smart 961	Santos	Studio	623.64	ocupado
962	Loft Urban 962	fortaleza	Loft	281.46	ocupado
963	Studio Urban 963	Brasília	Studio	534.01	disponivel
964	Casa compacta Centro 964	Rio de Janeiro	Casa compacta	503.29	ocupado
965	Casa compacta Smart 965	Porto Alegre	Casa compacta	420.35	manutencao
966	Studio Jardins 966	Vitória	Studio	587.17	disponivel
967	Flat Residence 967	Santos	Flat	396.84	disponivel
968	Loft Smart 968	Recife	Loft	276.55	disponivel
969	Flat Jardins 969	São Paulo	Flat	292.05	disponivel
970	Flat Urban 970	Rio de Janeiro	Flat	505.07	disponivel
971	Loft Prime 971	Goiânia	Loft	314.09	ocupado
972	Studio Centro 972	Rio de Janeiro	Studio	260.84	disponivel
973	Casa compacta Residence 973	Rio de Janeiro	Casa compacta	555.71	disponivel
974	Studio Park 974	santos	Studio	530.87	ocupado
975	Loft Prime 975	Goiânia	Loft	457.67	disponivel
976	Apartamento Park 976	Vitória	Apartamento	166.30	inativo
977	Apartamento Vista 977	São Paulo	Apartamento	197.49	manutencao
978	Loft Park 978	FLORIANOPOLIS	Loft	569.09	disponivel
979	Apartamento Residence 979	Recife	Apartamento	520.07	disponivel
980	Apartamento Smart 980	Brasília	Apartamento	255.64	disponivel
981	Studio Vista 981	Goiânia	Studio	172.69	disponivel
982	Studio Jardins 982	SALVADOR	Studio	259.79	disponivel
983	Studio Residence 983	Brasília	Studio	645.94	disponivel
984	Loft Smart 984	Santos	Loft	507.55	disponivel
985	Loft Jardins 985	Vitória	Loft	229.63	disponivel
986	CASA COMPACTA PRIME 986	Goiânia	Casa compacta	277.06	disponivel
987	Apartamento Smart 987	Uberlândia	Apartamento	252.27	disponivel
988	Flat Residence 988	Rio de Janeiro	Flat	347.86	manutencao
989	Apartamento Park 989	Florianópolis	Apartamento	429.26	ocupado
990	Studio Vista 990	BRASILIA	Studio	277.39	disponivel
991	Flat Residence 991	Curitiba	Flat	593.10	inativo
992	Apartamento Prime 992	Salvador	Apartamento	524.04	disponivel
993	Flat Urban 993	Rio de Janeiro	Flat	480.84	manutencao
994	FLAT PARK 994	Fortaleza	Flat	134.27	disponivel
995	Studio Centro 995	Fortaleza	Studio	151.49	disponivel
996	Casa compacta Residence 996	Florianópolis	Casa compacta	588.51	ocupado
997	Studio Vista 997	Florianópolis	Studio	434.89	ocupado
998	Casa compacta Jardins 998	Florianópolis	Casa compacta	431.17	ocupado
999	Casa compacta Residence 999	Rio de Janeiro	Casa compacta	326.24	disponivel
1000	Casa compacta Smart 1000	Campinas	Casa compacta	597.65	disponivel
1001	Studio Smart 1001	São Paulo	Studio	430.82	ocupado
1002	Studio Vista 1002	São Paulo	Studio	186.59	ocupado
1003	Flat Vista 1003	Goiânia	Flat	616.86	disponivel
1004	Apartamento Centro 1004	recife	Apartamento	586.19	disponivel
1005	Apartamento Residence 1005	Rio de Janeiro	Apartamento	423.12	ocupado
1006	Casa compacta Smart 1006	Recife	Casa compacta	556.75	disponivel
1007	Flat Vista 1007	Rio de Janeiro	Flat	367.33	disponivel
\.


--
-- TOC entry 3471 (class 0 OID 33034)
-- Dependencies: 225
-- Data for Name: my_first_dbt_model; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.my_first_dbt_model (id) FROM stdin;
1
\N
\.


--
-- TOC entry 3467 (class 0 OID 24585)
-- Dependencies: 219
-- Data for Name: pagamentos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pagamentos (id, reserva_id, valor, forma_pagamento, status) FROM stdin;
\.


--
-- TOC entry 3469 (class 0 OID 24589)
-- Dependencies: 221
-- Data for Name: reservas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reservas (id, cliente_id, imovel_id, data_inicio, status, data_fim) FROM stdin;
1	1	1	2026-06-20	confirmada	2026-07-20
2	3	3	2026-01-01	pendente	2027-03-06
3	2	5	2026-07-12	confirmada	2027-07-12
4	1	6	2026-08-20	confirmada	2030-11-26
5	268	137	2025-08-11	 confirmada 	2025-08-30
6	6	776	2025-04-24	confirmada	2025-06-05
7	335	323	2026-07-13	pendente	2026-07-17
8	88	931	2025-03-18	CONCLUIDA	2025-04-07
9	125	196	2025-10-26	concluida	2025-11-30
10	532	401	2025-09-15	confirmada	2025-10-27
11	908	880	2025-01-09	confirmada	2025-01-12
12	376	401	2025-01-20	confirmada	2025-03-03
13	549	736	2026-06-12	cancelada	2026-06-28
14	14	806	2026-04-11	confirmada	2026-05-14
15	686	929	2026-05-07	concluida	2026-05-14
16	261	1000	2026-05-24	concluida	2026-06-20
17	931	399	2026-01-10	pendente	2026-01-28
18	465	60	2026-03-27	confirmada	2026-04-27
19	152	311	2025-11-11	concluida	2025-12-21
20	382	48	2025-12-09	concluida	2025-12-25
21	485	178	2025-11-20	concluida	2025-12-09
22	626	328	2026-02-27	concluida	2026-04-02
23	784	447	2025-06-13	concluida	2025-07-06
24	710	88	2025-03-16	concluida	2025-04-13
25	733	231	2025-03-09	concluida	2025-03-27
26	587	624	2025-02-09	confirmada	2025-03-21
27	785	160	2025-07-12	cancelada	2025-08-06
28	523	17	2025-08-20	confirmada	2025-08-22
29	782	804	2025-01-12	concluida	2025-01-31
30	500	979	2026-02-15	concluida	2026-03-29
31	968	66	2025-08-14	confirmada	2025-09-18
32	723	276	2026-06-28	pendente	2026-08-01
33	836	197	2025-07-06	confirmada	2025-07-28
34	65	903	2025-11-29	confirmada	2025-12-18
35	226	60	2025-07-26	concluida	2025-08-27
36	126	501	2025-03-07	concluida	2025-03-09
37	688	913	2026-01-26	concluida	2026-02-28
38	579	905	2025-11-05	concluida	2025-11-16
39	165	968	2026-07-17	cancelada	2026-08-03
40	337	661	2026-04-04	concluida	2026-05-07
41	166	815	2026-03-09	concluida	2026-04-22
42	710	971	2025-10-30	NO_SHOW	2025-12-03
43	895	30	2025-01-18	concluida	2025-02-05
44	431	489	2025-05-14	no_show	2025-06-25
45	663	177	2025-06-05	confirmada	2025-06-20
46	269	310	2026-06-09	concluida	2026-07-08
47	999	435	2025-11-29	concluida	2025-11-30
48	779	693	2025-10-29	confirmada	2025-11-10
49	33	624	2026-02-06	concluida	2026-02-09
50	977	386	2025-09-10	concluida	2025-10-02
51	768	935	2025-09-29	concluida	2025-11-06
52	73	941	2025-05-14	no_show	2025-06-27
53	818	805	2026-02-06	confirmada	2026-02-22
54	310	625	2025-08-15	cancelada	2025-09-16
55	852	660	2026-06-30	concluida	2026-08-13
56	629	741	2026-06-16	confirmada	2026-06-25
57	743	474	2025-05-10	cancelada	2025-06-22
58	962	35	2026-05-11	pendente	2026-06-23
59	569	814	2025-01-23	confirmada	2025-02-12
60	68	84	2025-02-13	confirmado	2025-03-28
61	1005	202	2026-05-21	no_show	2026-06-02
62	701	237	2025-03-25	cancelada	2025-05-09
63	896	178	2026-04-21	cancelada	2026-05-21
64	757	569	2026-06-28	 cancelada 	2026-07-19
65	200	635	2026-04-28	cancelada	2026-05-03
66	685	961	2025-09-22	concluida	2025-09-23
67	916	601	2026-01-23	confirmada	2026-01-29
68	203	633	2026-01-16	concluida	2026-01-23
69	650	521	2026-05-02	pendente	2026-05-27
70	326	313	2026-01-06	confirmada	2026-02-19
71	145	256	2025-01-28	concluida	2025-02-21
72	958	309	2025-08-08	cancelada	2025-09-20
73	531	461	2025-09-27	 concluida 	2025-10-31
74	343	685	2026-04-26	confirmada	2026-05-29
75	529	450	2026-01-07	cancelada	2026-02-02
76	40	794	2025-09-16	concluida	2025-10-07
77	972	258	2026-04-16	pendente	2026-04-27
78	814	529	2025-02-15	concluida	2025-03-17
79	49	910	2026-02-21	concluida	2026-03-05
80	805	65	2025-09-24	confirmada	2025-10-01
81	940	531	2025-03-12	confirmada	2025-04-12
82	595	785	2026-03-20	CANCELADA	2026-03-26
83	805	67	2025-09-26	cancelada	2025-10-17
84	553	621	2026-03-26	confirmada	2026-03-27
85	1005	630	2025-08-23	confirmada	2025-09-24
86	498	884	2025-12-11	concluida	2026-01-16
87	537	859	2026-07-19	no_show	2026-08-13
88	122	507	2026-05-02	confirmada	2026-05-29
89	884	556	2025-01-15	confirmada	2025-02-03
90	133	280	2026-07-16	confirmada	2026-08-28
91	573	250	2026-03-21	 cancelada 	2026-04-03
92	531	208	2025-11-08	confirmada	2025-12-15
93	731	313	2025-05-15	cancelada	2025-06-21
94	590	796	2025-11-26	concluida	2025-12-20
95	82	125	2025-08-18	concluida	2025-09-16
96	431	340	2026-03-11	concluida	2026-03-23
97	420	510	2025-03-09	concluida	2025-04-10
98	586	805	2025-01-23	concluida	2025-02-27
99	437	593	2025-03-07	 concluida 	2025-03-18
100	287	626	2025-03-26	concluida	2025-04-03
101	295	214	2025-12-02	concluida	2026-01-15
102	560	352	2026-05-12	concluida	2026-06-12
103	383	763	2025-03-01	concluida	2025-04-07
104	247	82	2026-07-09	confirmada	2026-07-25
105	789	983	2025-02-14	cancelada	2025-03-01
106	381	520	2025-10-22	concluida	2025-12-04
107	786	744	2026-04-16	confirmada	2026-05-31
108	298	461	2026-04-17	concluida	2026-05-12
109	221	148	2025-09-18	pendente	2025-10-27
110	221	744	2025-11-09	concluida	2025-11-10
111	125	413	2025-06-28	confirmada	2025-08-05
112	16	21	2026-05-15	confirmada	2026-06-26
113	869	991	2025-05-22	concluida	2025-06-11
114	712	555	2025-01-30	confirmada	2025-02-19
115	306	139	2025-08-12	cancelada	2025-08-30
116	132	524	2026-06-26	cancelada	2026-06-30
117	990	735	2026-04-09	cancelada	2026-05-09
118	193	243	2025-06-09	confirmada	2025-06-29
119	243	88	2025-02-23	confirmada	2025-04-05
120	246	90	2025-09-11	confirmada	2025-10-12
121	475	816	2025-08-12	cancelada	2025-09-14
122	202	947	2025-08-12	no_show	2025-09-05
123	258	871	2025-09-15	confirmada	2025-10-23
124	506	559	2025-08-01	CONCLUIDA	2025-08-23
125	229	772	2025-06-12	concluida	2025-07-09
126	73	745	2026-07-08	concluida	2026-08-06
127	884	342	2025-07-04	 no_show 	2025-07-16
128	915	536	2025-09-06	confirmada	2025-09-05
129	193	311	2025-11-20	confirmada	2025-11-23
130	657	861	2025-03-30	confirmada	2025-04-25
131	158	945	2026-07-10	concluida	2026-08-10
132	410	133	2026-03-26	cancelada	2026-04-24
133	338	389	2025-02-10	cancelada	2025-03-10
134	419	446	2025-04-26	confirmada	2025-06-04
135	79	786	2025-09-15	concluida	2025-10-07
136	624	39	2026-05-17	confirmada	2026-06-19
137	78	979	2026-02-10	concluida	2026-02-22
138	731	715	2025-09-02	confirmada	2025-10-05
139	136	546	2025-10-18	concluida	2025-12-01
140	373	659	2025-11-23	confirmada	2026-01-01
141	151	408	2025-11-27	confirmada	2025-12-30
142	286	128	2026-03-22	concluida	2026-03-31
143	467	151	2026-04-15	concluida	2026-05-03
144	197	346	2025-01-31	confirmada	2025-02-05
145	846	179	2025-02-28	concluida	2025-04-01
146	156	890	2026-02-04	pendente	2026-03-03
147	869	833	2026-06-07	concluida	2026-07-11
148	549	723	2025-11-09	concluida	2025-12-15
149	947	42	2025-01-08	cancelada	2025-01-31
150	466	790	2025-12-05	 concluida 	2025-12-17
151	1005	957	2026-04-11	confirmada	2026-04-13
152	860	285	2025-12-23	concluida	2026-01-24
153	667	577	2025-03-30	concluida	2025-05-01
154	298	797	2026-05-11	confirmada	2026-06-13
155	431	882	2025-07-17	CONCLUIDA	2025-08-18
156	330	92	2025-06-15	concluida	2025-06-18
157	682	359	2025-07-16	concluida	2025-07-22
158	719	615	2026-05-12	concluida	2026-05-23
159	672	143	2025-11-15	cancelada	2025-12-22
160	416	322	2025-12-20	concluida	2026-01-16
161	499	649	2025-08-02	confirmada	2025-08-20
162	1001	297	2025-12-17	confirmada	2026-01-08
163	497	254	2025-10-03	confirmado	2025-10-09
164	335	83	2025-05-25	concluida	2025-07-09
165	543	430	2026-05-31	confirmada	2026-06-08
166	739	794	2025-11-25	concluida	2025-12-21
167	292	708	2025-05-09	concluida	2025-05-11
168	997	391	2025-08-01	 no_show 	2025-09-12
169	722	919	2026-02-27	pendente	2026-03-14
170	940	260	2025-07-18	confirmada	2025-08-06
171	802	651	2026-06-03	concluida	2026-06-05
172	801	387	2025-05-06	confirmada	2025-05-23
173	882	791	2026-02-08	cancelada	2026-02-19
174	375	345	2025-08-24	confirmada	2025-09-18
175	209	920	2025-08-22	 concluida 	2025-09-29
176	866	382	2026-03-17	cancelada	2026-04-09
177	131	705	2026-01-05	cancelada	2026-02-03
178	226	446	2025-02-13	PENDENTE	2025-03-28
179	385	873	2025-11-11	concluida	2025-12-24
180	223	332	2026-03-23	 concluida 	2026-04-27
181	191	740	2025-08-18	concluida	2025-09-13
182	523	354	2026-02-11	concluida	2026-03-04
183	536	912	2025-11-02	pendente	2025-12-14
184	313	652	2025-12-03	concluida	2026-01-06
185	485	329	2025-01-12	pendente	2025-02-12
186	469	552	2026-03-30	concluida	2026-04-17
187	949	718	2025-10-25	confirmada	2025-12-03
188	676	705	2025-07-18	 no_show 	2025-08-04
189	714	266	2025-03-01	concluida	2025-04-15
190	550	832	2026-06-24	confirmada	2026-07-08
191	567	965	2025-07-16	cancelada	2025-07-25
192	403	348	2026-05-20	concluida	2026-06-16
193	888	545	2025-05-16	concluida	2025-05-19
194	978	722	2025-03-16	concluida	2025-04-07
195	49	554	2025-11-21	no_show	2025-12-27
196	835	974	2025-09-17	confirmada	2025-10-30
197	307	403	2025-05-02	cancelada	2025-06-12
198	626	114	2026-02-21	cancelada	2026-04-01
199	515	908	2026-05-19	concluida	2026-05-27
200	782	469	2025-04-23	confirmada	2025-05-14
201	964	691	2025-08-10	cancelada	2025-08-25
202	140	160	2025-08-07	CONFIRMADA	2025-09-19
203	56	906	2025-08-02	cancelada	2025-08-15
204	736	902	2025-06-17	confirmada	2025-06-29
205	278	600	2025-10-10	cancelada	2025-10-28
206	458	575	2025-02-20	concluida	2025-03-20
207	709	779	2026-01-21	concluida	2026-02-19
208	769	156	2025-06-18	cancelada	2025-07-12
209	250	405	2025-03-07	cancelada	2025-03-18
210	290	998	2026-06-20	pendente	2026-07-24
211	940	230	2025-09-13	concluida	2025-10-17
212	480	776	2026-02-09	confirmada	2026-02-18
213	888	908	2025-04-14	concluida	2025-05-08
214	201	576	2026-05-10	concluida	2026-06-24
215	220	720	2025-12-19	cancelada	2026-01-04
216	256	639	2025-08-19	confirmada	2025-08-23
217	228	787	2026-03-09	concluida	2026-03-10
218	873	263	2025-08-19	confirmado	2025-10-01
219	928	575	2025-10-06	concluida	2025-10-23
220	781	629	2025-07-12	concluida	2025-08-25
221	936	216	2026-03-15	concluida	2026-03-28
222	560	614	2025-05-13	CONFIRMADA	2025-05-24
223	907	702	2026-04-24	confirmada	2026-06-05
224	234	401	2026-06-01	confirmada	2026-06-19
225	43	268	2025-10-26	confirmada	2025-11-16
226	440	349	2025-03-25	confirmada	2025-04-05
227	954	177	2025-05-22	cancelada	2025-05-31
228	10	652	2026-04-18	concluida	2026-04-24
229	861	685	2025-07-30	confirmada	2025-09-13
230	809	543	2025-07-24	concluida	2025-09-02
231	107	97	2025-03-18	pendente	2025-04-20
232	282	503	2025-05-12	confirmada	2025-06-26
233	744	700	2025-03-25	confirmada	2025-04-27
234	222	499	2026-06-20	cancelada	2026-07-18
235	420	191	2026-07-07	confirmada	2026-08-01
236	760	945	2025-02-13	confirmada	2025-02-17
237	565	18	2025-04-12	confirmada	2025-04-14
238	440	436	2025-04-23	CONCLUIDA	2025-05-26
239	384	581	2025-05-26	pendente	2025-07-10
240	506	312	2025-04-11	pendente	2025-04-22
241	24	997	2025-01-26	confirmada	2025-01-29
242	85	792	2025-05-10	confirmada	2025-06-24
243	625	768	2025-05-14	confirmada	2025-05-31
244	108	75	2025-11-07	concluida	2025-12-09
245	537	759	2026-04-02	concluida	2026-04-24
246	132	209	2025-06-05	concluida	2025-06-23
247	424	576	2025-08-31	cancelada	2025-10-01
248	451	81	2025-09-07	concluida	2025-10-01
249	852	764	2026-02-19	confirmada	2026-02-28
250	470	862	2025-07-26	pendente	2025-09-01
251	973	559	2026-07-03	concluida	2026-07-24
252	21	610	2025-07-04	pendente	2025-08-15
253	15	801	2026-04-28	confirmada	2026-04-29
254	150	764	2025-11-30	concluida	2026-01-07
255	257	543	2026-04-07	confirmada	2026-05-02
256	170	177	2026-05-25	 concluida 	2026-06-10
257	843	707	2025-08-27	pendente	2025-10-09
258	227	667	2025-07-29	confirmada	2025-08-07
259	586	802	2026-02-20	confirmada	2026-02-24
260	789	174	2025-02-20	concluida	2025-02-24
261	179	99	2025-05-26	cancelada	2025-06-15
262	49	637	2025-11-01	confirmada	2025-12-16
263	966	132	2026-03-13	confirmada	2026-04-09
264	582	853	2026-05-31	confirmada	2026-06-05
265	589	106	2025-07-13	cancelada	2025-08-15
266	938	647	2025-12-14	no_show	2026-01-05
267	723	895	2025-08-25	confirmada	2025-09-10
268	208	612	2025-01-07	concluida	2025-01-11
269	920	527	2026-05-13	concluida	2026-06-15
270	996	104	2025-06-01	confirmada	2025-07-16
271	88	122	2025-07-05	concluida	2025-07-20
272	363	586	2026-05-08	pendente	2026-06-15
273	789	658	2026-03-09	confirmada	2026-03-12
274	775	124	2025-10-31	confirmada	2025-11-23
275	865	587	2025-08-16	confirmada	2025-08-29
276	31	551	2025-03-18	concluida	2025-04-01
277	742	350	2026-04-11	concluida	2026-05-17
278	362	430	2026-05-31	confirmada	2026-06-25
279	151	206	2026-05-15	confirmada	2026-05-21
280	666	460	2025-07-17	concluida	2025-08-21
281	524	144	2025-10-09	concluida	2025-11-14
282	552	828	2026-03-26	concluida	2026-04-16
283	617	662	2025-12-17	concluida	2025-12-31
284	574	567	2025-12-06	confirmada	2025-12-09
285	397	831	2026-04-02	confirmada	2026-05-14
286	438	840	2025-06-19	CONCLUIDA	2025-07-28
287	173	624	2025-12-19	CONFIRMADA	2025-12-27
288	182	630	2025-12-23	cancelada	2026-01-15
289	37	993	2025-12-01	confirmada	2025-12-09
290	904	785	2025-03-10	concluida	2025-04-05
291	760	388	2026-04-15	confirmada	2026-04-18
292	842	662	2026-01-23	concluida	2026-02-27
293	722	631	2025-04-18	confirmada	2025-06-02
294	505	980	2025-07-12	pendente	2025-08-09
295	843	947	2025-05-30	concluida	2025-05-29
296	805	253	2025-01-22	cancelada	2025-01-29
297	862	872	2025-07-27	confirmada	2025-08-28
298	571	826	2025-08-04	no_show	2025-09-12
299	156	614	2026-04-02	pendente	2026-04-25
300	464	670	2025-02-27	pendente	2025-04-05
301	632	891	2025-09-28	no_show	2025-09-25
302	588	424	2025-12-22	cancelada	2026-02-05
303	382	810	2025-03-03	cancelada	2025-03-16
304	549	923	2025-04-27	concluida	2025-05-30
305	122	158	2025-10-01	confirmada	2025-10-27
306	613	236	2026-01-12	cancelada	2026-02-06
307	535	785	2025-05-16	cancelada	2025-06-21
308	260	150	2026-05-27	 concluida 	2026-06-01
309	400	880	2026-02-04	pendente	2026-03-05
310	786	627	2025-02-17	confirmado	2025-03-17
311	884	713	2025-05-03	concluida	2025-05-21
312	748	898	2026-04-12	concluida	2026-04-22
313	360	1005	2026-03-19	confirmada	2026-03-25
314	86	185	2025-03-16	pendente	2025-04-15
315	927	470	2026-01-15	cancelada	2026-02-12
316	589	141	2026-07-02	cancelada	2026-07-16
317	708	155	2026-04-02	confirmada	2026-04-29
318	925	868	2025-09-26	confirmada	2025-10-20
319	450	664	2025-03-24	concluida	2025-04-24
320	57	938	2025-10-25	confirmada	2025-11-30
321	501	925	2025-07-29	confirmada	2025-08-29
322	196	319	2025-08-11	confirmada	2025-08-18
323	143	196	2026-03-03	 concluida 	2026-03-17
324	555	822	2026-05-10	concluida	2026-06-03
325	648	528	2026-01-16	confirmada	2026-02-14
326	910	524	2025-01-15	concluida	2025-01-27
327	898	151	2025-04-27	concluida	2025-05-24
328	911	489	2026-07-03	confirmada	2026-07-08
329	435	733	2025-11-11	cancelada	2025-11-25
330	450	843	2026-07-14	concluida	2026-08-04
331	633	133	2025-05-05	concluida	2025-05-08
332	645	674	2026-04-15	confirmada	2026-05-08
333	165	839	2026-01-04	concluida	2026-02-10
334	723	791	2026-04-22	concluida	2026-05-07
335	498	506	2025-06-04	confirmada	2025-06-21
336	17	356	2026-04-27	pendente	2026-05-30
337	195	712	2025-12-05	 confirmada 	2026-01-01
338	56	481	2026-04-20	concluida	2026-05-21
339	62	734	2026-06-28	no_show	2026-07-10
340	163	136	2025-03-22	confirmada	2025-04-19
341	732	828	2026-03-18	confirmada	2026-03-29
342	191	403	2026-07-17	confirmada	2026-08-18
343	551	297	2025-09-27	concluida	2025-09-29
344	466	886	2026-03-14	no_show	2026-04-03
345	494	474	2025-01-17	confirmada	2025-02-01
346	34	548	2025-08-06	confirmada	2025-08-19
347	890	991	2025-06-09	confirmada	2025-06-29
348	580	207	2025-03-12	concluida	2025-04-12
349	73	109	2026-07-18	concluida	2026-08-28
350	941	907	2025-05-24	cancelada	2025-05-26
351	193	697	2025-06-28	concluida	2025-07-05
352	328	250	2025-04-08	concluida	2025-05-23
353	997	70	2026-01-29	confirmado	2026-02-21
354	323	80	2025-03-27	confirmada	2025-03-24
355	270	119	2025-02-26	confirmada	2025-03-19
356	475	233	2026-01-29	concluida	2026-03-09
357	288	899	2025-10-20	confirmada	2025-11-01
358	917	676	2025-02-15	CONFIRMADA	2025-03-14
359	975	162	2025-05-10	cancelada	2025-05-12
360	394	67	2025-09-08	concluida	2025-10-06
361	56	578	2025-06-29	confirmada	2025-08-03
362	277	562	2025-08-05	confirmada	2025-08-18
363	77	498	2025-08-31	cancelada	2025-09-09
364	857	89	2026-06-13	no_show	2026-07-28
365	737	880	2025-02-08	confirmada	2025-03-07
366	124	640	2025-10-15	confirmada	2025-10-18
367	517	700	2026-04-29	confirmada	2026-06-05
368	328	85	2025-12-26	no_show	2026-01-06
369	185	359	2025-05-06	concluida	2025-06-08
370	416	202	2025-06-02	confirmada	2025-06-14
371	25	226	2025-03-09	concluida	2025-03-20
372	930	367	2025-07-30	confirmada	2025-09-07
373	136	388	2025-07-24	pendente	2025-08-14
374	847	102	2026-07-18	CONFIRMADA	2026-08-20
375	971	869	2025-07-29	pendente	2025-09-06
376	538	323	2025-01-22	concluida	2025-02-10
377	144	29	2025-10-04	confirmado	2025-10-27
378	78	787	2025-11-09	confirmada	2025-11-15
379	659	606	2025-06-01	cancelada	2025-07-14
380	425	14	2026-01-06	confirmada	2026-02-08
381	338	208	2025-05-05	no_show	2025-05-16
382	298	479	2025-01-29	cancelada	2025-02-06
383	700	826	2026-02-16	concluida	2026-03-09
384	595	665	2026-06-03	no_show	2026-06-21
385	580	588	2025-07-29	confirmada	2025-08-31
386	659	236	2025-07-28	concluida	2025-08-04
387	289	1007	2026-03-03	confirmada	2026-03-11
388	846	710	2025-12-26	confirmada	2026-01-16
389	860	70	2025-05-23	cancelada	2025-06-20
390	386	332	2025-11-10	cancelada	2025-11-11
391	97	214	2025-04-03	cancelada	2025-04-17
392	921	677	2025-12-17	concluida	2025-12-26
393	386	382	2025-08-12	concluida	2025-08-19
394	388	70	2025-07-25	cancelada	2025-08-07
395	984	929	2025-10-23	pendente	2025-11-01
396	505	326	2026-01-21	concluida	2026-01-25
397	24	438	2026-06-14	concluida	2026-07-18
398	245	256	2026-01-19	confirmada	2026-02-26
399	223	18	2025-11-18	confirmada	2025-12-28
400	240	316	2025-10-11	confirmada	2025-11-03
401	983	705	2025-10-01	confirmada	2025-10-17
402	833	954	2026-06-09	confirmada	2026-07-11
403	161	206	2026-05-11	confirmada	2026-06-12
404	563	400	2026-06-08	concluida	2026-07-23
405	623	325	2025-12-18	concluida	2026-01-09
406	871	584	2026-05-10	CONCLUIDA	2026-05-19
407	29	436	2025-06-30	confirmada	2025-07-02
408	350	770	2026-03-26	pendente	2026-04-10
409	236	105	2025-12-08	confirmada	2025-12-18
410	274	146	2026-05-18	concluida	2026-05-26
411	962	192	2026-02-26	confirmada	2026-03-27
412	46	619	2025-11-03	confirmada	2025-11-08
413	89	789	2025-10-01	concluida	2025-11-05
414	259	624	2026-01-19	 confirmada 	2026-03-03
415	355	876	2025-10-05	concluida	2025-10-14
416	787	978	2025-02-26	cancelada	2025-03-26
417	842	959	2025-12-12	concluida	2025-12-27
418	558	815	2025-03-20	concluida	2025-03-24
419	497	508	2026-03-28	confirmada	2026-04-19
420	903	408	2025-12-14	concluida	2026-01-24
421	588	610	2025-08-19	concluida	2025-09-04
422	570	403	2025-04-30	confirmada	2025-05-02
423	496	916	2025-03-16	concluida	2025-04-27
424	765	547	2026-07-09	concluida	2026-07-17
425	435	905	2025-09-21	confirmada	2025-10-08
426	695	373	2025-08-30	confirmada	2025-09-30
427	147	526	2025-02-19	no_show	2025-03-23
428	80	727	2025-03-07	confirmada	2025-04-02
429	745	808	2025-09-08	concluida	2025-09-13
430	24	309	2026-06-15	confirmado	2026-07-18
431	36	426	2025-05-29	confirmada	2025-07-03
432	491	177	2026-05-20	cancelada	2026-07-01
433	845	675	2026-06-16	no_show	2026-07-14
434	382	918	2026-04-28	cancelada	2026-06-06
435	344	873	2025-06-26	confirmada	2025-08-08
436	525	790	2025-06-08	concluida	2025-07-01
437	638	486	2025-02-13	pendente	2025-02-17
438	249	324	2026-01-03	CONFIRMADA	2026-01-07
439	138	292	2025-05-27	concluida	2025-06-29
440	140	682	2025-12-12	confirmada	2026-01-20
441	726	736	2026-01-12	pendente	2026-01-18
442	920	182	2025-12-09	CONFIRMADA	2025-12-26
443	591	823	2025-06-27	confirmada	2025-07-23
444	790	834	2025-02-14	confirmada	2025-03-03
445	387	765	2025-10-07	confirmada	2025-10-18
446	315	775	2026-02-12	concluida	2026-02-21
447	825	240	2025-07-23	confirmada	2025-08-03
448	423	544	2025-02-17	concluida	2025-02-19
449	654	93	2026-03-24	confirmada	2026-04-19
450	885	419	2025-05-18	concluida	2025-05-20
451	919	691	2025-01-02	NO_SHOW	2025-02-02
452	998	779	2026-04-11	concluida	2026-04-29
453	520	580	2025-11-27	cancelada	2025-11-28
454	369	708	2026-02-04	confirmada	2026-03-12
455	210	829	2025-09-28	pendente	2025-11-11
456	14	343	2025-01-03	concluida	2025-02-12
457	837	515	2026-02-16	concluida	2026-03-06
458	26	827	2025-03-21	cancelada	2025-04-09
459	821	353	2025-04-25	confirmada	2025-05-22
460	597	270	2026-02-15	confirmada	2026-03-05
461	456	597	2025-01-07	cancelada	2025-01-28
462	822	806	2025-03-11	cancelada	2025-03-20
463	906	184	2025-02-06	cancelada	2025-02-26
464	555	558	2025-07-09	cancelada	2025-08-23
465	54	339	2025-04-25	concluida	2025-04-29
466	459	223	2026-06-06	no_show	2026-06-30
467	989	162	2025-06-06	confirmada	2025-07-20
468	343	957	2026-04-13	pendente	2026-05-02
469	881	919	2026-02-02	cancelada	2026-03-01
470	79	12	2026-04-06	concluida	2026-05-05
471	265	140	2025-09-11	cancelada	2025-09-23
472	875	489	2025-04-15	concluida	2025-04-16
473	314	852	2025-06-02	concluida	2025-06-07
474	251	336	2026-05-13	 no_show 	2026-06-26
475	268	279	2025-07-16	confirmada	2025-08-21
476	272	400	2026-06-05	cancelada	2026-07-05
477	260	689	2025-02-15	confirmada	2025-02-27
478	385	848	2025-12-13	pendente	2025-12-18
479	470	943	2026-06-09	confirmada	2026-07-23
480	452	262	2025-10-24	concluida	2025-11-28
481	129	527	2026-02-14	 confirmada 	2026-03-14
482	313	532	2026-07-13	confirmada	2026-08-17
483	583	567	2025-08-02	concluida	2025-08-01
484	288	555	2026-01-17	no_show	2026-02-07
485	878	439	2025-12-26	cancelada	2026-01-06
486	615	868	2025-12-22	confirmada	2026-01-21
487	778	879	2026-07-14	concluida	2026-07-28
488	583	595	2025-05-10	concluida	2025-05-17
489	542	649	2025-12-22	concluida	2026-01-23
490	436	457	2025-12-29	confirmada	2026-02-03
491	814	77	2025-06-02	pendente	2025-06-22
492	639	277	2025-08-28	cancelada	2025-10-06
493	819	625	2026-07-11	pendente	2026-08-04
494	294	213	2025-09-13	confirmada	2025-10-02
495	384	442	2025-12-30	 concluida 	2026-01-18
496	324	447	2025-08-29	concluida	2025-08-31
497	648	570	2026-04-27	confirmada	2026-05-06
498	107	94	2026-03-22	concluida	2026-05-05
499	283	858	2026-04-25	concluida	2026-05-27
500	167	662	2026-01-25	confirmada	2026-02-20
501	993	279	2025-07-21	confirmada	2025-07-26
502	764	842	2026-01-22	concluida	2026-02-16
503	669	69	2026-04-23	confirmada	2026-05-19
504	18	928	2025-01-17	confirmada	2025-01-23
505	134	63	2025-03-09	concluida	2025-04-20
506	697	27	2025-10-25	confirmada	2025-11-26
507	418	742	2026-02-12	confirmada	2026-03-16
508	996	305	2025-09-15	confirmada	2025-09-17
509	447	764	2025-07-15	concluida	2025-08-18
510	864	79	2025-10-27	no_show	2025-10-31
511	525	877	2025-04-18	concluida	2025-05-23
512	158	59	2025-03-20	 cancelada 	2025-03-23
513	394	235	2025-11-03	concluida	2025-11-15
514	40	652	2026-03-26	confirmada	2026-04-13
515	190	358	2025-03-22	cancelada	2025-04-26
516	171	412	2025-03-27	PENDENTE	2025-04-24
517	364	471	2026-07-14	pendente	2026-08-01
518	276	994	2025-03-18	concluida	2025-04-15
519	127	853	2025-08-31	no_show	2025-09-28
520	113	684	2025-09-18	confirmado	2025-09-24
521	819	92	2025-05-20	concluida	2025-06-02
522	99	703	2025-11-21	cancelada	2025-12-25
523	214	568	2025-11-22	confirmada	2025-12-17
524	864	351	2025-04-03	confirmada	2025-04-10
525	949	102	2025-01-27	confirmada	2025-02-27
526	18	685	2026-01-21	confirmada	2026-02-14
527	791	984	2026-01-14	concluida	2026-02-04
528	800	816	2025-11-14	confirmada	2025-12-16
529	85	950	2025-11-19	confirmada	2025-12-01
530	322	927	2025-04-08	cancelada	2025-04-19
531	679	478	2025-05-17	concluida	2025-06-10
532	129	475	2025-03-08	confirmada	2025-04-05
533	242	588	2026-01-28	pendente	2026-02-21
534	138	90	2025-11-12	confirmada	2025-12-07
535	692	803	2025-06-16	concluida	2025-06-19
536	281	199	2026-03-25	CANCELADA	2026-03-29
537	9	831	2025-04-03	concluida	2025-04-25
538	233	385	2025-12-17	confirmada	2026-01-20
539	867	46	2025-05-28	cancelada	2025-06-26
540	963	682	2026-05-06	concluida	2026-05-27
541	852	685	2026-01-24	concluida	2026-01-29
542	418	600	2026-01-28	cancelada	2026-02-01
543	866	920	2025-07-17	no_show	2025-08-21
544	404	429	2026-03-12	cancelada	2026-04-09
545	633	191	2025-05-25	cancelada	2025-06-30
546	931	510	2025-11-21	confirmada	2025-11-27
547	422	524	2026-03-18	confirmada	2026-03-23
548	244	574	2025-04-22	confirmada	2025-05-22
549	686	434	2025-09-04	concluida	2025-09-12
550	484	406	2025-06-12	cancelada	2025-06-19
551	682	613	2025-07-22	pendente	2025-08-08
552	412	938	2026-05-14	confirmada	2026-05-30
553	947	101	2025-08-14	pendente	2025-09-05
554	805	885	2025-11-13	confirmada	2025-11-19
555	887	54	2025-03-16	concluida	2025-04-28
556	377	172	2025-10-01	concluida	2025-11-11
557	467	609	2025-06-10	 confirmada 	2025-07-24
558	495	937	2026-04-05	concluida	2026-04-20
559	593	794	2025-03-21	concluida	2025-04-27
560	741	456	2026-06-12	cancelada	2026-07-24
561	397	698	2025-06-04	concluida	2025-07-19
562	829	390	2025-09-21	NO_SHOW	2025-09-25
563	256	182	2025-10-09	CONCLUIDA	2025-11-11
564	690	389	2026-06-12	concluida	2026-07-05
565	479	872	2025-02-13	pendente	2025-03-24
566	550	526	2026-02-22	confirmada	2026-03-22
567	897	177	2025-03-08	 confirmada 	2025-04-13
568	372	164	2025-11-11	confirmada	2025-12-03
569	843	743	2026-03-04	concluida	2026-03-08
570	802	254	2025-12-23	concluida	2026-01-09
571	600	722	2025-06-01	concluida	2025-06-18
572	203	316	2026-04-29	concluida	2026-05-25
573	439	108	2026-04-20	concluida	2026-05-27
574	251	210	2026-07-12	cancelada	2026-08-11
575	303	890	2025-04-21	pendente	2025-05-15
576	811	25	2026-07-05	pendente	2026-08-07
577	348	25	2025-03-28	cancelada	2025-04-28
578	620	26	2025-12-05	concluida	2026-01-03
579	147	617	2026-07-15	pendente	2026-08-28
580	121	414	2025-08-28	cancelada	2025-09-09
581	942	106	2025-08-19	pendente	2025-09-12
582	256	250	2026-01-17	confirmada	2026-02-13
583	655	421	2026-06-18	confirmada	2026-06-30
584	264	493	2025-01-30	confirmada	2025-02-10
585	104	553	2025-02-04	pendente	2025-02-21
586	523	397	2025-09-14	concluida	2025-09-26
587	84	898	2025-03-12	cancelada	2025-04-12
588	40	471	2026-05-13	cancelada	2026-06-10
589	531	745	2026-03-26	concluida	2026-03-28
590	856	732	2025-11-26	CONFIRMADA	2025-11-29
591	643	146	2025-12-26	concluida	2026-01-10
592	285	791	2025-07-30	concluida	2025-09-12
593	774	500	2025-12-23	cancelada	2026-02-02
594	664	178	2026-05-03	pendente	2026-05-14
595	162	434	2026-01-28	concluida	2026-03-14
596	855	253	2025-12-21	cancelada	2026-01-08
597	477	273	2025-10-31	no_show	2025-11-13
598	393	15	2026-01-24	cancelada	2026-02-19
599	167	776	2025-03-06	concluida	2025-04-16
600	202	451	2025-06-21	no_show	2025-07-20
601	955	570	2026-01-21	confirmada	2026-01-26
602	447	324	2025-12-11	concluida	2026-01-21
603	770	762	2025-10-01	confirmada	2025-10-15
604	352	74	2026-01-13	cancelada	2026-02-17
605	77	836	2025-10-02	confirmada	2025-10-13
606	388	143	2026-05-27	no_show	2026-05-28
607	462	771	2026-05-07	concluida	2026-06-01
608	804	853	2025-09-12	concluida	2025-10-01
609	645	993	2025-09-10	pendente	2025-09-20
610	785	790	2025-11-08	confirmada	2025-12-13
611	209	155	2026-05-21	confirmada	2026-06-27
612	571	444	2025-02-13	confirmada	2025-03-17
613	327	702	2025-08-30	concluida	2025-09-27
614	82	680	2026-05-01	no_show	2026-05-17
615	342	52	2025-11-24	concluida	2026-01-05
616	230	140	2026-07-20	confirmada	2026-08-04
617	132	472	2025-05-16	cancelada	2025-06-04
618	384	763	2026-04-16	cancelada	2026-04-25
619	396	370	2025-04-25	confirmada	2025-05-29
620	208	493	2025-05-07	no_show	2025-05-22
621	691	474	2026-02-01	concluida	2026-03-04
622	300	678	2025-09-23	concluida	2025-10-06
623	112	267	2025-11-05	confirmada	2025-12-15
624	360	211	2025-02-21	concluida	2025-03-11
625	321	594	2025-03-10	concluida	2025-04-13
626	702	926	2025-09-15	cancelada	2025-10-04
627	981	439	2026-04-30	pendente	2026-05-01
628	848	639	2025-11-30	confirmada	2026-01-07
629	656	509	2025-05-17	cancelada	2025-05-26
630	271	460	2026-06-29	confirmada	2026-07-27
631	372	421	2025-03-14	cancelada	2025-03-28
632	326	644	2026-02-10	confirmada	2026-02-18
633	952	263	2025-08-08	pendente	2025-09-05
634	462	762	2025-10-24	concluida	2025-10-28
635	523	689	2026-04-22	confirmada	2026-06-01
636	489	536	2026-06-13	concluida	2026-06-30
637	156	697	2025-03-31	pendente	2025-04-07
638	479	762	2025-09-07	confirmada	2025-09-21
639	547	778	2025-03-21	concluida	2025-04-16
640	397	623	2025-04-03	no_show	2025-04-07
641	688	627	2025-03-04	confirmada	2025-03-31
642	447	167	2025-10-09	confirmada	2025-10-16
643	525	973	2025-12-16	cancelada	2026-01-23
644	416	1007	2026-05-03	confirmada	2026-05-16
645	727	316	2026-06-24	cancelada	2026-07-18
646	599	881	2026-04-29	confirmada	2026-05-11
647	437	717	2025-01-08	concluida	2025-01-24
648	554	446	2025-09-22	CONCLUIDA	2025-09-28
649	919	955	2025-06-14	confirmada	2025-07-10
650	754	674	2026-05-28	cancelada	2026-06-18
651	197	692	2025-01-22	no_show	2025-01-28
652	433	619	2025-09-13	confirmada	2025-10-24
653	877	90	2026-01-04	concluida	2026-01-24
654	94	941	2025-07-06	concluida	2025-08-09
655	24	618	2026-05-28	concluida	2026-06-09
656	829	455	2025-08-09	confirmada	2025-09-02
657	217	154	2025-01-09	confirmada	2025-01-23
658	365	173	2025-09-24	cancelada	2025-10-12
659	92	505	2025-01-13	cancelada	2025-01-27
660	630	1000	2025-06-12	cancelada	2025-06-23
661	838	40	2025-08-24	confirmada	2025-09-19
662	934	384	2026-03-22	cancelada	2026-04-17
663	313	293	2025-10-02	pendente	2025-10-11
664	267	564	2025-10-02	confirmada	2025-11-07
665	937	213	2025-02-14	concluida	2025-03-01
666	980	630	2025-04-12	 confirmada 	2025-04-16
667	991	444	2025-07-21	confirmada	2025-08-15
668	197	629	2025-08-25	cancelada	2025-09-20
669	938	448	2025-05-06	cancelada	2025-05-10
670	476	811	2025-12-27	confirmada	2026-02-07
671	510	844	2025-12-29	confirmada	2026-01-25
672	200	962	2025-07-14	concluida	2025-08-08
673	142	961	2025-09-21	confirmada	2025-11-04
674	414	148	2026-02-22	confirmada	2026-04-06
675	793	895	2025-05-04	confirmada	2025-05-15
676	709	534	2025-01-20	cancelada	2025-02-09
677	536	343	2025-01-07	concluida	2025-02-14
678	878	220	2025-03-25	concluida	2025-04-04
679	51	687	2025-08-19	concluida	2025-09-10
680	521	842	2025-09-06	no_show	2025-09-29
681	735	921	2026-04-03	concluida	2026-04-29
682	981	455	2026-04-01	confirmada	2026-04-16
683	751	883	2025-09-24	concluida	2025-11-02
684	677	924	2025-01-15	no_show	2025-02-11
685	931	734	2026-05-21	pendente	2026-06-18
686	168	1004	2025-10-23	 concluida 	2025-10-26
687	315	797	2026-01-18	cancelada	2026-01-30
688	22	834	2025-06-01	concluida	2025-06-18
689	909	715	2026-02-14	confirmada	2026-03-31
690	570	996	2025-05-24	confirmada	2025-06-19
691	373	931	2025-09-16	concluida	2025-10-06
692	469	706	2025-04-02	pendente	2025-04-05
693	991	500	2026-01-24	confirmada	2026-03-05
694	292	483	2025-09-16	cancelada	2025-09-27
695	856	676	2025-09-30	concluida	2025-10-22
696	243	817	2026-02-16	concluida	2026-03-20
697	915	101	2026-02-20	confirmada	2026-02-22
698	705	982	2026-05-29	cancelada	2026-06-06
699	837	508	2025-02-22	concluida	2025-03-29
700	946	320	2025-01-16	concluida	2025-01-29
701	741	800	2025-10-07	concluida	2025-10-26
702	592	677	2025-05-10	confirmada	2025-06-14
703	347	596	2025-12-14	confirmada	2025-12-16
704	467	299	2026-02-22	concluida	2026-02-26
705	940	671	2025-11-27	concluida	2025-12-31
706	632	824	2025-07-06	concluida	2025-07-08
707	520	105	2026-05-01	confirmada	2026-05-31
708	156	536	2026-05-25	confirmada	2026-06-17
709	287	84	2025-04-16	concluida	2025-05-03
710	8	402	2025-10-22	pendente	2025-11-23
711	556	580	2025-05-18	confirmada	2025-06-29
712	489	770	2025-01-28	concluida	2025-02-13
713	371	930	2026-04-29	confirmada	2026-06-05
714	717	858	2026-06-03	concluida	2026-06-29
715	858	220	2025-08-16	cancelada	2025-09-26
716	125	32	2025-04-14	concluida	2025-05-15
717	110	851	2025-04-27	confirmada	2025-05-02
718	841	596	2025-02-08	confirmada	2025-03-07
719	37	955	2025-10-18	confirmada	2025-10-25
720	932	887	2026-07-16	concluida	2026-07-25
721	652	783	2026-04-14	confirmada	2026-04-18
722	489	385	2025-01-27	concluida	2025-02-12
723	531	830	2025-07-31	cancelada	2025-08-19
724	495	752	2025-07-05	concluida	2025-07-12
725	232	882	2026-06-14	cancelada	2026-07-15
726	916	680	2025-06-11	cancelada	2025-06-27
727	845	14	2026-05-12	confirmada	2026-06-02
728	453	500	2026-05-15	confirmada	2026-06-28
729	885	187	2025-03-31	cancelada	2025-04-30
730	593	273	2025-08-11	CONFIRMADA	2025-08-28
731	682	466	2025-07-24	CONCLUIDA	2025-08-02
732	879	973	2025-12-05	pendente	2025-12-20
733	9	69	2025-11-27	concluida	2025-12-16
734	215	136	2025-05-29	concluida	2025-06-21
735	68	661	2025-08-04	confirmada	2025-08-15
736	309	202	2026-07-07	confirmada	2026-08-08
737	223	764	2025-10-23	confirmada	2025-12-03
738	419	281	2026-01-30	confirmada	2026-02-11
739	724	454	2025-06-15	concluida	2025-06-28
740	461	532	2026-04-28	concluida	2026-04-29
741	682	589	2025-06-12	concluida	2025-06-28
742	159	540	2025-09-01	confirmada	2025-09-02
743	740	615	2025-08-10	pendente	2025-09-19
744	413	969	2026-07-18	pendente	2026-08-04
745	824	885	2025-11-09	concluida	2025-11-26
746	423	624	2025-05-04	concluida	2025-05-31
747	396	10	2025-10-26	cancelada	2025-11-12
748	997	334	2025-11-22	confirmada	2025-12-22
749	264	512	2025-01-10	no_show	2025-02-06
750	698	542	2025-01-20	concluida	2025-02-20
751	90	891	2025-03-12	cancelada	2025-03-22
752	916	52	2026-03-05	confirmada	2026-04-05
753	190	559	2026-06-28	concluida	2026-07-08
754	697	893	2025-12-20	confirmada	2026-01-04
755	101	106	2025-03-20	concluida	2025-04-26
756	691	785	2026-06-09	confirmada	2026-06-17
757	335	474	2026-02-24	cancelada	2026-03-13
758	686	217	2026-07-15	confirmada	2026-08-19
759	352	111	2025-02-07	cancelada	2025-03-02
760	941	892	2025-02-22	concluida	2025-03-28
761	96	718	2025-05-06	pendente	2025-05-12
762	327	851	2026-02-05	confirmada	2026-02-03
763	623	17	2025-01-17	pendente	2025-02-04
764	974	680	2025-05-31	concluida	2025-07-06
765	984	70	2025-03-22	confirmada	2025-03-28
766	239	992	2025-06-28	concluida	2025-07-22
767	298	741	2026-04-19	concluida	2026-05-03
768	328	371	2026-06-11	concluida	2026-07-18
769	961	654	2025-09-13	confirmada	2025-10-17
770	28	589	2026-01-23	pendente	2026-02-25
771	323	411	2025-02-09	concluida	2025-02-20
772	558	781	2026-07-09	confirmada	2026-08-20
773	669	823	2025-02-27	confirmada	2025-04-13
774	488	807	2025-01-18	concluida	2025-02-18
775	41	181	2025-07-14	confirmada	2025-07-15
776	736	753	2025-12-12	confirmada	2025-12-29
777	222	708	2025-12-01	confirmada	2025-12-25
778	256	435	2025-05-19	confirmada	2025-06-16
779	663	689	2026-06-25	cancelada	2026-08-05
780	202	170	2025-01-07	pendente	2025-02-07
781	528	528	2025-07-19	confirmado	2025-08-03
782	66	669	2025-08-29	concluida	2025-09-14
783	35	316	2026-04-21	concluida	2026-04-25
784	150	165	2025-01-29	CONFIRMADA	2025-02-18
785	466	873	2025-01-12	pendente	2025-01-19
786	313	832	2026-03-20	pendente	2026-04-30
787	245	901	2025-05-07	concluida	2025-05-27
788	823	635	2026-05-08	CONFIRMADA	2026-05-19
789	360	61	2025-05-13	confirmada	2025-06-20
790	690	103	2026-05-24	confirmada	2026-05-28
791	219	926	2026-03-16	confirmada	2026-03-22
792	786	157	2025-04-13	confirmada	2025-04-20
793	927	458	2025-02-06	no_show	2025-03-21
794	479	422	2025-07-23	concluida	2025-08-10
795	679	700	2025-01-01	concluida	2025-01-07
796	715	772	2025-11-26	cancelada	2025-12-31
797	417	953	2026-02-25	confirmada	2026-03-23
798	282	684	2026-03-05	confirmada	2026-04-10
799	261	599	2025-09-01	confirmada	2025-09-28
800	404	646	2026-07-07	cancelada	2026-08-17
801	894	46	2025-11-04	confirmada	2025-12-03
802	659	153	2026-01-01	no_show	2026-02-13
803	588	352	2025-05-03	concluida	2025-05-05
804	523	536	2025-11-27	concluida	2025-12-07
805	300	663	2025-09-13	concluida	2025-09-19
806	518	518	2025-12-14	concluida	2025-12-28
807	119	251	2026-06-13	pendente	2026-06-14
808	216	671	2025-04-15	cancelada	2025-05-23
809	151	52	2026-03-21	confirmada	2026-03-23
810	629	692	2025-11-21	 confirmada 	2025-12-11
811	713	922	2026-01-14	concluida	2026-01-22
812	821	792	2025-10-04	concluida	2025-11-06
813	125	178	2025-10-11	confirmada	2025-10-25
814	938	542	2025-10-18	pendente	2025-11-05
815	800	310	2025-10-10	PENDENTE	2025-10-13
816	155	922	2025-05-13	concluida	2025-06-03
817	846	833	2026-04-10	concluida	2026-05-08
818	214	267	2025-04-19	concluida	2025-04-25
819	491	103	2025-09-28	confirmada	2025-09-30
820	391	429	2026-02-07	concluida	2026-02-27
821	725	196	2026-05-03	cancelada	2026-05-07
822	987	421	2025-12-04	confirmada	2025-12-17
823	699	243	2026-06-01	cancelada	2026-07-05
824	649	451	2025-11-07	confirmada	2025-11-27
825	439	766	2025-10-15	confirmada	2025-11-24
826	266	876	2026-02-28	pendente	2026-04-09
827	636	968	2026-07-13	concluida	2026-08-13
828	207	292	2025-02-24	 no_show 	2025-04-09
829	827	415	2026-05-09	confirmada	2026-05-14
830	982	507	2026-01-11	pendente	2026-01-19
831	308	596	2025-03-08	concluida	2025-04-04
832	332	316	2026-05-27	confirmada	2026-06-14
833	130	301	2025-07-16	confirmada	2025-08-04
834	53	277	2026-04-21	concluida	2026-04-26
835	548	143	2026-02-25	concluida	2026-03-24
836	11	623	2026-02-21	confirmada	2026-02-20
837	404	352	2025-01-12	confirmada	2025-01-30
838	694	813	2025-03-13	confirmada	2025-04-20
839	271	280	2025-11-01	cancelada	2025-10-30
840	963	893	2026-02-19	cancelada	2026-03-03
841	587	906	2025-12-09	confirmada	2026-01-03
842	670	83	2025-04-18	concluida	2025-05-25
843	227	957	2025-09-05	cancelada	2025-09-08
844	655	498	2026-01-06	concluida	2026-01-17
845	990	103	2025-11-10	concluida	2025-11-30
846	411	591	2026-05-30	confirmada	2026-06-09
847	148	506	2026-04-30	 confirmada 	2026-05-19
848	380	28	2026-04-28	confirmada	2026-04-29
849	31	118	2026-01-11	pendente	2026-01-17
850	745	621	2026-01-08	no_show	2026-02-08
851	824	328	2026-05-26	cancelada	2026-07-04
852	274	1000	2026-03-23	cancelada	2026-04-28
853	893	93	2025-11-02	concluida	2025-11-22
854	929	901	2025-04-29	pendente	2025-06-05
855	802	759	2025-12-19	confirmada	2026-01-25
856	547	215	2025-03-01	concluida	2025-04-14
857	43	775	2026-01-31	concluida	2026-02-18
858	842	171	2025-01-11	no_show	2025-01-19
859	606	614	2026-01-24	concluida	2026-02-03
860	409	455	2025-02-08	concluida	2025-02-12
861	930	60	2025-01-05	pendente	2025-02-07
862	996	389	2026-02-09	no_show	2026-03-14
863	973	681	2026-02-09	concluida	2026-03-18
864	203	832	2026-03-04	confirmada	2026-04-14
865	997	402	2025-09-07	no_show	2025-09-15
866	945	312	2025-04-28	confirmada	2025-05-27
867	442	543	2025-11-25	confirmada	2025-12-09
868	154	356	2025-08-03	confirmada	2025-08-16
869	556	519	2026-02-20	pendente	2026-03-04
870	649	121	2025-10-05	concluida	2025-11-07
871	209	684	2026-03-26	confirmada	2026-04-28
872	549	515	2025-03-17	confirmada	2025-04-18
873	589	882	2025-10-26	CONFIRMADA	2025-12-06
874	113	785	2026-02-06	confirmada	2026-03-04
875	655	362	2025-09-13	confirmada	2025-09-15
876	396	542	2026-07-06	no_show	2026-07-24
877	878	261	2026-04-16	concluida	2026-05-15
878	483	558	2025-05-22	cancelada	2025-06-01
879	597	210	2025-09-15	confirmada	2025-10-30
880	986	11	2026-02-15	cancelada	2026-03-05
881	581	1003	2025-09-22	concluida	2025-10-25
882	674	662	2026-06-11	confirmada	2026-07-11
883	470	823	2025-11-05	confirmada	2025-12-14
884	968	376	2025-01-05	pendente	2025-02-07
885	680	541	2026-03-16	confirmada	2026-04-26
886	257	275	2025-11-19	concluida	2025-12-05
887	350	645	2025-11-05	no_show	2025-12-03
888	148	985	2025-11-16	PENDENTE	2025-12-04
889	591	537	2025-09-25	concluida	2025-11-09
890	215	204	2025-06-07	concluida	2025-06-04
891	825	246	2026-03-14	pendente	2026-03-17
892	219	770	2025-04-23	concluida	2025-05-02
893	918	783	2026-02-04	confirmada	2026-02-16
894	359	388	2025-11-03	confirmada	2025-11-23
895	737	557	2026-03-28	confirmada	2026-04-19
896	406	134	2025-06-01	pendente	2025-06-26
897	630	918	2026-01-27	confirmada	2026-02-10
898	786	252	2025-01-02	cancelada	2025-01-24
899	810	620	2025-11-24	pendente	2025-12-29
900	973	286	2025-04-10	confirmada	2025-05-23
901	864	976	2026-07-13	confirmada	2026-08-09
902	835	735	2026-05-28	CANCELADA	2026-06-10
903	584	46	2025-04-02	concluida	2025-04-12
904	432	131	2025-12-22	confirmada	2026-02-05
905	807	244	2025-12-15	confirmada	2026-01-24
906	888	915	2026-03-21	concluida	2026-04-19
907	193	27	2025-08-25	confirmada	2025-09-21
908	469	333	2025-04-25	concluida	2025-05-17
909	927	427	2025-02-02	confirmada	2025-02-03
910	524	422	2026-02-23	 no_show 	2026-03-23
911	665	310	2025-04-06	NO_SHOW	2025-05-07
912	69	620	2025-03-20	cancelada	2025-03-28
913	229	506	2025-06-09	CONFIRMADA	2025-06-21
914	610	926	2025-11-02	concluida	2025-11-25
915	688	560	2026-03-12	concluida	2026-04-24
916	552	493	2025-03-07	pendente	2025-04-19
917	992	829	2026-05-09	concluida	2026-05-27
918	844	357	2025-07-16	concluida	2025-07-18
919	587	26	2025-07-24	concluida	2025-07-25
920	304	615	2025-10-17	concluida	2025-11-01
921	565	810	2025-06-22	no_show	2025-07-04
922	469	262	2025-02-01	concluida	2025-03-17
923	268	944	2025-07-01	confirmada	2025-07-30
924	804	569	2026-03-16	confirmada	2026-04-08
925	920	292	2025-06-23	confirmada	2025-07-31
926	875	267	2025-08-20	confirmada	2025-09-19
927	50	144	2026-02-24	pendente	2026-04-08
928	555	276	2025-08-29	cancelada	2025-10-08
929	33	464	2026-04-17	confirmada	2026-05-27
930	213	828	2025-05-16	concluida	2025-06-16
931	487	685	2025-08-14	cancelada	2025-09-25
932	187	728	2026-04-30	concluida	2026-06-13
933	718	779	2025-06-30	concluida	2025-07-23
934	410	653	2025-04-03	pendente	2025-04-08
935	630	310	2025-09-16	confirmada	2025-09-21
936	87	680	2026-01-06	pendente	2026-01-18
937	460	79	2026-04-20	no_show	2026-04-28
938	840	660	2025-08-24	concluida	2025-09-20
939	796	919	2026-04-29	pendente	2026-05-23
940	249	167	2025-10-23	PENDENTE	2025-11-10
941	360	254	2025-06-24	concluida	2025-07-26
942	172	122	2025-12-01	cancelada	2025-12-30
943	824	450	2026-03-23	 concluida 	2026-04-30
944	461	786	2025-06-05	concluida	2025-07-07
945	262	230	2025-12-14	confirmada	2026-01-10
946	429	226	2025-12-01	confirmada	2026-01-05
947	412	653	2025-06-03	confirmada	2025-06-15
948	723	829	2025-12-30	concluida	2026-01-01
949	349	831	2025-12-19	concluida	2025-12-22
950	903	803	2025-10-08	concluida	2025-10-25
951	319	876	2025-05-24	concluida	2025-06-07
952	575	431	2025-10-10	confirmada	2025-10-30
953	678	603	2025-03-06	pendente	2025-03-21
954	691	489	2025-05-29	pendente	2025-07-02
955	781	467	2025-01-08	confirmada	2025-01-05
956	207	544	2026-03-05	confirmada	2026-03-28
957	388	947	2025-02-04	cancelada	2025-03-13
958	435	419	2025-07-14	cancelada	2025-08-23
959	199	654	2026-03-08	confirmada	2026-04-04
960	130	310	2025-03-20	no_show	2025-03-29
961	792	913	2026-02-14	concluida	2026-02-19
962	992	97	2025-01-19	confirmada	2025-01-24
963	980	881	2025-01-08	concluida	2025-01-20
964	528	40	2026-03-11	concluida	2026-04-02
965	77	336	2025-01-03	confirmada	2025-02-17
966	255	671	2025-03-22	concluida	2025-04-17
967	547	18	2026-06-15	confirmada	2026-07-10
968	445	661	2025-11-15	 confirmada 	2025-11-22
969	825	609	2026-02-15	confirmada	2026-02-25
970	611	234	2026-04-01	 confirmada 	2026-04-21
971	941	912	2025-05-09	no_show	2025-06-18
972	953	933	2025-08-23	CANCELADA	2025-09-23
973	310	458	2026-04-13	concluida	2026-04-12
974	179	106	2026-02-10	no_show	2026-02-25
975	857	198	2026-06-01	confirmada	2026-07-07
976	351	456	2025-04-09	confirmada	2025-04-22
977	343	845	2026-02-10	pendente	2026-03-02
978	420	897	2026-02-01	confirmada	2026-03-13
979	89	949	2025-04-20	concluida	2025-05-27
980	42	50	2025-07-28	no_show	2025-08-16
981	812	166	2026-01-13	confirmada	2026-02-10
982	558	538	2026-03-16	cancelada	2026-03-21
983	585	388	2026-03-20	concluida	2026-05-04
984	97	654	2026-06-17	concluida	2026-07-11
985	423	608	2025-11-26	confirmada	2025-12-31
986	192	290	2025-05-01	confirmada	2025-05-11
987	664	179	2025-02-02	confirmada	2025-02-15
988	653	161	2025-09-26	confirmada	2025-10-22
989	588	273	2025-06-25	confirmada	2025-07-20
990	896	360	2026-01-02	confirmada	2026-02-11
991	347	192	2025-04-21	concluida	2025-05-27
992	871	513	2026-04-30	pendente	2026-06-02
993	905	917	2025-03-20	concluida	2025-03-23
994	270	245	2025-11-23	confirmada	2025-12-10
995	983	678	2026-01-11	confirmada	2026-02-13
996	12	979	2026-02-16	cancelada	2026-03-24
997	800	165	2026-04-23	NO_SHOW	2026-04-24
998	318	187	2025-02-13	pendente	2025-03-30
999	746	890	2025-09-28	confirmada	2025-10-02
1000	93	437	2025-10-12	concluida	2025-10-27
1001	597	798	2025-10-24	pendente	2025-12-08
1002	974	218	2025-02-04	confirmada	2025-03-02
1003	386	195	2025-02-21	no_show	2025-03-17
1004	610	392	2025-09-16	cancelada	2025-09-21
\.


--
-- TOC entry 3482 (class 0 OID 0)
-- Dependencies: 216
-- Name: clientes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clientes_id_seq', 5, true);


--
-- TOC entry 3483 (class 0 OID 0)
-- Dependencies: 218
-- Name: imoveis_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.imoveis_id_seq', 7, true);


--
-- TOC entry 3484 (class 0 OID 0)
-- Dependencies: 220
-- Name: pagamentos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pagamentos_id_seq', 1, false);


--
-- TOC entry 3485 (class 0 OID 0)
-- Dependencies: 222
-- Name: reservas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reservas_id_seq', 4, true);


--
-- TOC entry 3303 (class 2606 OID 24598)
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id);


--
-- TOC entry 3305 (class 2606 OID 24600)
-- Name: imoveis imoveis_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.imoveis
    ADD CONSTRAINT imoveis_pkey PRIMARY KEY (id);


--
-- TOC entry 3307 (class 2606 OID 24602)
-- Name: pagamentos pagamentos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagamentos
    ADD CONSTRAINT pagamentos_pkey PRIMARY KEY (id);


--
-- TOC entry 3309 (class 2606 OID 24604)
-- Name: reservas reservas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservas
    ADD CONSTRAINT reservas_pkey PRIMARY KEY (id);


--
-- TOC entry 3310 (class 2606 OID 24605)
-- Name: pagamentos pagamentos_reserva_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pagamentos
    ADD CONSTRAINT pagamentos_reserva_id_fkey FOREIGN KEY (reserva_id) REFERENCES public.reservas(id);


--
-- TOC entry 3311 (class 2606 OID 24610)
-- Name: reservas reservas_cliente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservas
    ADD CONSTRAINT reservas_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.clientes(id);


--
-- TOC entry 3312 (class 2606 OID 24615)
-- Name: reservas reservas_imovel_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservas
    ADD CONSTRAINT reservas_imovel_id_fkey FOREIGN KEY (imovel_id) REFERENCES public.imoveis(id);


-- Completed on 2026-08-02 16:12:57 -03

--
-- PostgreSQL database dump complete
--

\unrestrict YPxZRwouTfftFELFsu4n97hkj1c1I7zwnoEpRGTeihoilw5uO3ExDzOvXGCYQoe

