--
-- PostgreSQL database dump
--

\restrict a9YB6IrU35T5F9QhhmeAWWGiRrZwsaT5o6DdxbHzWxWi5qtp3j4OdWa9mmBq1Sk

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

-- Started on 2026-12-30 01:00:20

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
-- TOC entry 222 (class 1259 OID 16440)
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id_cliente integer NOT NULL,
    nome character varying(150) NOT NULL,
    email character varying(150),
    telefone character varying(20),
    cidade character varying(100),
    estado character(2),
    data_cadastro timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16439)
-- Name: clientes_id_cliente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.clientes ALTER COLUMN id_cliente ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.clientes_id_cliente_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 16415)
-- Name: estoque_motos_eletricas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estoque_motos_eletricas (
    id integer NOT NULL,
    sku character varying(20) NOT NULL,
    modelo text NOT NULL,
    marca text NOT NULL,
    autonomia_km integer NOT NULL,
    potencia_w integer NOT NULL,
    preco numeric(10,2) NOT NULL,
    quantidade integer DEFAULT 0 NOT NULL,
    data_cadastro date DEFAULT CURRENT_DATE NOT NULL,
    CONSTRAINT estoque_motos_eletricas_autonomia_km_check CHECK ((autonomia_km > 0)),
    CONSTRAINT estoque_motos_eletricas_potencia_w_check CHECK ((potencia_w > 0)),
    CONSTRAINT estoque_motos_eletricas_preco_check CHECK ((preco > (0)::numeric)),
    CONSTRAINT estoque_motos_eletricas_quantidade_check CHECK ((quantidade >= 0))
);


ALTER TABLE public.estoque_motos_eletricas OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16414)
-- Name: estoque_motos_eletricas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.estoque_motos_eletricas ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.estoque_motos_eletricas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 226 (class 1259 OID 16471)
-- Name: itens_venda; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.itens_venda (
    id_item integer NOT NULL,
    id_venda integer NOT NULL,
    id_moto integer NOT NULL,
    quantidade integer NOT NULL,
    preco_unitario numeric(12,2) NOT NULL,
    CONSTRAINT chk_preco CHECK ((preco_unitario >= (0)::numeric)),
    CONSTRAINT chk_quantidade CHECK ((quantidade > 0))
);


ALTER TABLE public.itens_venda OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16470)
-- Name: itens_venda_id_item_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.itens_venda ALTER COLUMN id_item ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.itens_venda_id_item_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 224 (class 1259 OID 16451)
-- Name: vendas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vendas (
    id_venda integer NOT NULL,
    id_cliente integer NOT NULL,
    data_venda timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    valor_total numeric(12,2) DEFAULT 0 NOT NULL,
    status character varying(30) DEFAULT 'PENDENTE'::character varying NOT NULL,
    CONSTRAINT chk_status_venda CHECK (((status)::text = ANY ((ARRAY['PENDENTE'::character varying, 'CONCLUIDA'::character varying, 'CANCELADA'::character varying])::text[]))),
    CONSTRAINT chk_valor_total CHECK ((valor_total >= (0)::numeric))
);


ALTER TABLE public.vendas OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16450)
-- Name: vendas_id_venda_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.vendas ALTER COLUMN id_venda ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.vendas_id_venda_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5050 (class 0 OID 16440)
-- Dependencies: 222
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id_cliente, nome, email, telefone, cidade, estado, data_cadastro) FROM stdin;
1	Carlos Silva	carlos@email.com	81999990001	Recife	PE	2026-12-30 00:42:55.135475
2	Mariana Souza	mariana@email.com	81999990002	Jaboatão dos Guararapes	PE	2026-12-30 00:42:55.135475
3	Pedro Oliveira	pedro@email.com	81999990003	Olinda	PE	2026-12-30 00:42:55.135475
\.


--
-- TOC entry 5048 (class 0 OID 16415)
-- Dependencies: 220
-- Data for Name: estoque_motos_eletricas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estoque_motos_eletricas (id, sku, modelo, marca, autonomia_km, potencia_w, preco, quantidade, data_cadastro) FROM stdin;
2	MOTO-TRL-02	Trail E-Cross	TerraVolt	120	5000	22500.00	5	2026-12-30
3	MOTO-SPT-03	Apex Thunder R	ApexEV	160	8000	34990.00	3	2026-12-30
1	MOTO-URB-01	Urban Volt S1	VoltMotors	85	3000	14900.00	11	2026-12-30
\.


--
-- TOC entry 5054 (class 0 OID 16471)
-- Dependencies: 226
-- Data for Name: itens_venda; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.itens_venda (id_item, id_venda, id_moto, quantidade, preco_unitario) FROM stdin;
1	1	1	1	14900.00
\.


--
-- TOC entry 5052 (class 0 OID 16451)
-- Dependencies: 224
-- Data for Name: vendas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vendas (id_venda, id_cliente, data_venda, valor_total, status) FROM stdin;
1	1	2026-12-30 00:48:30.809269	14900.00	CONCLUIDA
\.


--
-- TOC entry 5060 (class 0 OID 0)
-- Dependencies: 221
-- Name: clientes_id_cliente_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clientes_id_cliente_seq', 3, true);


--
-- TOC entry 5061 (class 0 OID 0)
-- Dependencies: 219
-- Name: estoque_motos_eletricas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estoque_motos_eletricas_id_seq', 3, true);


--
-- TOC entry 5062 (class 0 OID 0)
-- Dependencies: 225
-- Name: itens_venda_id_item_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.itens_venda_id_item_seq', 1, true);


--
-- TOC entry 5063 (class 0 OID 0)
-- Dependencies: 223
-- Name: vendas_id_venda_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vendas_id_venda_seq', 1, true);


--
-- TOC entry 4890 (class 2606 OID 16449)
-- Name: clientes clientes_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_email_key UNIQUE (email);


--
-- TOC entry 4892 (class 2606 OID 16447)
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id_cliente);


--
-- TOC entry 4886 (class 2606 OID 16436)
-- Name: estoque_motos_eletricas estoque_motos_eletricas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estoque_motos_eletricas
    ADD CONSTRAINT estoque_motos_eletricas_pkey PRIMARY KEY (id);


--
-- TOC entry 4888 (class 2606 OID 16438)
-- Name: estoque_motos_eletricas estoque_motos_eletricas_sku_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estoque_motos_eletricas
    ADD CONSTRAINT estoque_motos_eletricas_sku_key UNIQUE (sku);


--
-- TOC entry 4896 (class 2606 OID 16482)
-- Name: itens_venda itens_venda_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.itens_venda
    ADD CONSTRAINT itens_venda_pkey PRIMARY KEY (id_item);


--
-- TOC entry 4894 (class 2606 OID 16464)
-- Name: vendas vendas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendas
    ADD CONSTRAINT vendas_pkey PRIMARY KEY (id_venda);


--
-- TOC entry 4898 (class 2606 OID 16488)
-- Name: itens_venda fk_itens_motos; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.itens_venda
    ADD CONSTRAINT fk_itens_motos FOREIGN KEY (id_moto) REFERENCES public.estoque_motos_eletricas(id);


--
-- TOC entry 4899 (class 2606 OID 16483)
-- Name: itens_venda fk_itens_venda; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.itens_venda
    ADD CONSTRAINT fk_itens_venda FOREIGN KEY (id_venda) REFERENCES public.vendas(id_venda);


--
-- TOC entry 4897 (class 2606 OID 16465)
-- Name: vendas fk_vendas_clientes; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vendas
    ADD CONSTRAINT fk_vendas_clientes FOREIGN KEY (id_cliente) REFERENCES public.clientes(id_cliente);


-- Completed on 2026-12-30 01:00:20

--
-- PostgreSQL database dump complete
--

\unrestrict a9YB6IrU35T5F9QhhmeAWWGiRrZwsaT5o6DdxbHzWxWi5qtp3j4OdWa9mmBq1Sk

