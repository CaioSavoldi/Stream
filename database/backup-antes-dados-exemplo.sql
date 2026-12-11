--
-- PostgreSQL database dump
--

\restrict RsqEhmWWQp1GLUoe6d3hgE2O2OK7TVen3fZo2ESXfAeiigRq2joAAB32AhmJJta

-- Dumped from database version 17.12
-- Dumped by pg_dump version 18.7 (Ubuntu 18.7-0ubuntu0.26.04.1)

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
-- Data for Name: conteudo; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.conteudo (id, titulo, genero, url_capa, url_banner, descricao, tipo) VALUES (2, 'Bob Esponja', 'Aventura', 'https://picsum.photos/300/450', 'https://picsum.photos/1200/500', NULL, 'FILME');
INSERT INTO public.conteudo (id, titulo, genero, url_capa, url_banner, descricao, tipo) VALUES (3, 'Homem-Aranha no Aranhaverso', 'Animação', 'https://picsum.photos/300/450', 'https://picsum.photos/1200/500', 'Miles Morales se une a outros Homens-Aranha de diferentes universos para enfrentar uma ameaça que coloca em risco toda a realidade.', 'FILME');


--
-- Data for Name: video; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Name: conteudo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.conteudo_id_seq', 3, true);


--
-- Name: video_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.video_id_seq', 1, false);


--
-- PostgreSQL database dump complete
--

\unrestrict RsqEhmWWQp1GLUoe6d3hgE2O2OK7TVen3fZo2ESXfAeiigRq2joAAB32AhmJJta

