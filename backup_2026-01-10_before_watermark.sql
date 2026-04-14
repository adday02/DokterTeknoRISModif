--
-- PostgreSQL database dump
--

\restrict gG3lwliPkbdcBRU0qTUVVdDO3aYsE8rayOXtNh8JnxUUs61EzZO4KGPJE18g8ZA

-- Dumped from database version 15.15
-- Dumped by pg_dump version 15.15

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
-- Name: alembic_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);


ALTER TABLE public.alembic_version OWNER TO postgres;

--
-- Name: dicom_modalities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dicom_modalities (
    id integer NOT NULL,
    aet character varying(16) NOT NULL,
    name character varying(100) NOT NULL,
    host character varying(255) NOT NULL,
    port integer NOT NULL,
    description character varying(255),
    is_active boolean,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.dicom_modalities OWNER TO postgres;

--
-- Name: dicom_modalities_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dicom_modalities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dicom_modalities_id_seq OWNER TO postgres;

--
-- Name: dicom_modalities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dicom_modalities_id_seq OWNED BY public.dicom_modalities.id;


--
-- Name: modalities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.modalities (
    id integer NOT NULL,
    ae_title character varying(16) NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(255),
    ip_address character varying(45),
    port integer,
    modality_type character varying(16) NOT NULL,
    manufacturer character varying(100),
    model character varying(100),
    location character varying(100),
    is_active boolean,
    can_query_worklist boolean,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.modalities OWNER TO postgres;

--
-- Name: modalities_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.modalities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.modalities_id_seq OWNER TO postgres;

--
-- Name: modalities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.modalities_id_seq OWNED BY public.modalities.id;


--
-- Name: orthanc_studies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orthanc_studies (
    id integer NOT NULL,
    study_instance_uid character varying(255) NOT NULL,
    orthanc_id character varying(255),
    accession_number character varying(64),
    patient_id character varying(64),
    patient_name character varying(255),
    patient_birth_date date,
    patient_sex character varying(1),
    study_date date,
    study_time time without time zone,
    study_description character varying(255),
    modality character varying(16),
    number_of_series integer,
    number_of_instances integer,
    referring_physician character varying(255),
    match_status character varying(20),
    match_strategy character varying(30),
    match_confidence double precision,
    received_at timestamp without time zone,
    matched_at timestamp without time zone,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.orthanc_studies OWNER TO postgres;

--
-- Name: orthanc_studies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orthanc_studies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.orthanc_studies_id_seq OWNER TO postgres;

--
-- Name: orthanc_studies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orthanc_studies_id_seq OWNED BY public.orthanc_studies.id;


--
-- Name: patients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.patients (
    id integer NOT NULL,
    patient_id character varying(64) NOT NULL,
    patient_name character varying(255) NOT NULL,
    birth_date date,
    sex character varying(1),
    phone character varying(20),
    address text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.patients OWNER TO postgres;

--
-- Name: patients_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.patients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.patients_id_seq OWNER TO postgres;

--
-- Name: patients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.patients_id_seq OWNED BY public.patients.id;


--
-- Name: radiology_reports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.radiology_reports (
    id integer NOT NULL,
    accession_number character varying(50) NOT NULL,
    worklist_id integer,
    study_instance_uid character varying(255),
    findings text,
    impression text,
    recommendation text,
    radiologist_id integer,
    radiologist_name character varying(255),
    status character varying(20),
    created_at timestamp without time zone,
    updated_at timestamp without time zone,
    reported_at timestamp without time zone
);


ALTER TABLE public.radiology_reports OWNER TO postgres;

--
-- Name: radiology_reports_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.radiology_reports_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.radiology_reports_id_seq OWNER TO postgres;

--
-- Name: radiology_reports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.radiology_reports_id_seq OWNED BY public.radiology_reports.id;


--
-- Name: studies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.studies (
    id integer NOT NULL,
    study_code character varying(32) NOT NULL,
    description character varying(255) NOT NULL,
    modality character varying(16) NOT NULL,
    body_part character varying(64),
    duration_minutes integer,
    is_active boolean,
    created_at timestamp without time zone
);


ALTER TABLE public.studies OWNER TO postgres;

--
-- Name: studies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.studies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.studies_id_seq OWNER TO postgres;

--
-- Name: studies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.studies_id_seq OWNED BY public.studies.id;


--
-- Name: study_analysis; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.study_analysis (
    id integer NOT NULL,
    study_instance_uid character varying(255) NOT NULL,
    status character varying(20),
    findings json,
    confidence_score double precision,
    model_name character varying(100),
    model_version character varying(50),
    created_at timestamp without time zone,
    completed_at timestamp without time zone
);


ALTER TABLE public.study_analysis OWNER TO postgres;

--
-- Name: study_analysis_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.study_analysis_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.study_analysis_id_seq OWNER TO postgres;

--
-- Name: study_analysis_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.study_analysis_id_seq OWNED BY public.study_analysis.id;


--
-- Name: study_worklist_links; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.study_worklist_links (
    id integer NOT NULL,
    orthanc_study_id integer NOT NULL,
    worklist_id integer NOT NULL,
    link_method character varying(20),
    confidence_score double precision,
    linked_by_user_id integer,
    notes text,
    created_at timestamp without time zone
);


ALTER TABLE public.study_worklist_links OWNER TO postgres;

--
-- Name: study_worklist_links_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.study_worklist_links_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.study_worklist_links_id_seq OWNER TO postgres;

--
-- Name: study_worklist_links_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.study_worklist_links_id_seq OWNED BY public.study_worklist_links.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(64) NOT NULL,
    email character varying(120),
    password_hash character varying(256) NOT NULL,
    full_name character varying(100),
    role character varying(20),
    is_active boolean,
    created_at timestamp without time zone,
    last_login timestamp without time zone,
    menu_permissions json
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: verified_reports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.verified_reports (
    id integer NOT NULL,
    study_instance_uid character varying(255) NOT NULL,
    original_report text NOT NULL,
    corrected_report text NOT NULL,
    verified_by_id integer,
    created_at timestamp without time zone
);


ALTER TABLE public.verified_reports OWNER TO postgres;

--
-- Name: verified_reports_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.verified_reports_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.verified_reports_id_seq OWNER TO postgres;

--
-- Name: verified_reports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.verified_reports_id_seq OWNED BY public.verified_reports.id;


--
-- Name: worklists; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.worklists (
    id integer NOT NULL,
    accession_number character varying(64) NOT NULL,
    patient_id integer NOT NULL,
    study_id integer NOT NULL,
    scheduled_date date NOT NULL,
    scheduled_time time without time zone,
    scheduled_station_ae_title character varying(16),
    scheduled_station_name character varying(64),
    requested_procedure_id character varying(64),
    requested_procedure_description character varying(255),
    scheduled_procedure_step_id character varying(64),
    scheduled_procedure_step_description character varying(255),
    referring_physician character varying(255),
    status character varying(20),
    worklist_file character varying(255),
    sync_status character varying(20),
    sync_error text,
    synced_at timestamp without time zone,
    barcode_data text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.worklists OWNER TO postgres;

--
-- Name: worklists_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.worklists_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.worklists_id_seq OWNER TO postgres;

--
-- Name: worklists_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.worklists_id_seq OWNED BY public.worklists.id;


--
-- Name: dicom_modalities id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dicom_modalities ALTER COLUMN id SET DEFAULT nextval('public.dicom_modalities_id_seq'::regclass);


--
-- Name: modalities id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modalities ALTER COLUMN id SET DEFAULT nextval('public.modalities_id_seq'::regclass);


--
-- Name: orthanc_studies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orthanc_studies ALTER COLUMN id SET DEFAULT nextval('public.orthanc_studies_id_seq'::regclass);


--
-- Name: patients id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patients ALTER COLUMN id SET DEFAULT nextval('public.patients_id_seq'::regclass);


--
-- Name: radiology_reports id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.radiology_reports ALTER COLUMN id SET DEFAULT nextval('public.radiology_reports_id_seq'::regclass);


--
-- Name: studies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.studies ALTER COLUMN id SET DEFAULT nextval('public.studies_id_seq'::regclass);


--
-- Name: study_analysis id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.study_analysis ALTER COLUMN id SET DEFAULT nextval('public.study_analysis_id_seq'::regclass);


--
-- Name: study_worklist_links id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.study_worklist_links ALTER COLUMN id SET DEFAULT nextval('public.study_worklist_links_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: verified_reports id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.verified_reports ALTER COLUMN id SET DEFAULT nextval('public.verified_reports_id_seq'::regclass);


--
-- Name: worklists id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.worklists ALTER COLUMN id SET DEFAULT nextval('public.worklists_id_seq'::regclass);


--
-- Data for Name: alembic_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alembic_version (version_num) FROM stdin;
683049a2548f
\.


--
-- Data for Name: dicom_modalities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dicom_modalities (id, aet, name, host, port, description, is_active, created_at, updated_at) FROM stdin;
1	ORTHANC	ORTHANC LAMA	100.82.224.3	4343	\N	t	2026-01-06 14:58:57.630051	2026-01-06 15:00:21.163047
\.


--
-- Data for Name: modalities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.modalities (id, ae_title, name, description, ip_address, port, modality_type, manufacturer, model, location, is_active, can_query_worklist, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: orthanc_studies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orthanc_studies (id, study_instance_uid, orthanc_id, accession_number, patient_id, patient_name, patient_birth_date, patient_sex, study_date, study_time, study_description, modality, number_of_series, number_of_instances, referring_physician, match_status, match_strategy, match_confidence, received_at, matched_at, created_at, updated_at) FROM stdin;
1	1.2.840.113619.2.55.3.4271045733.996.1449464144.595	\N	\N	123456	TEST PATIENT AI	1980-01-01	M	2026-01-02	\N	CHEST PA	DX	0	0	\N	UNMATCHED	\N	0	2026-01-02 13:45:42.399161	\N	2026-01-02 13:45:42.399163	2026-01-02 13:45:42.399163
2	1.2.276.0.26.1.1.1.2.2025.382.9844.7798750	1a4b845b-3e9f5d08-bc374c07-511811c8-059daf95	USG202512100072	055563	Devi Anggun	1995-12-26	F	2025-12-10	09:44:04			1	0		MATCHED	AUTO	0.7	2026-01-10 01:23:44.704901	2026-01-10 01:23:44.716198	2026-01-10 01:23:44.706014	2026-01-10 01:23:44.744418
3	1.2.276.0.26.1.1.1.2.2022.246.49523.6223035	64ef32db-3659ba89-bb5af668-749f4ca3-5ea55cf2		VP8806240-22-07-29-1	Siti	\N	F	2022-07-29	20:45:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:21.915614	\N	2026-01-10 01:30:21.91655	2026-01-10 01:30:21.91655
4	1.2.826.0.1.3680043.8.498.16007743649262635877402285962241034692	e124506a-5e001841-a0eb9777-d1bcb314-a90d8571	PR202501150001	061078	HJ.MUSINAH^(KAMAR^:^AGB1^BED^1,^AGLONEMA B 1)	1936-12-31	F	2025-01-15	13:13:15	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.682661	\N	2026-01-10 01:30:22.683015	2026-01-10 01:30:22.683017
5	1.2.826.0.1.3680043.8.498.67585192781845299980453048491004874017	4969f8fa-3b7c6d89-c3331ceb-1ed14d1b-5f2779e4	PR202501180002	037107	MARISAH^(KAMAR^:^ROSE2^BED^A,^ROSEMARY^2)	1976-04-09	F	2025-01-18	13:13:14	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.693384	\N	2026-01-10 01:30:22.693684	2026-01-10 01:30:22.693684
6	1.2.826.0.1.3680043.8.498.13810853276198402379277643465995399300	702d9525-8dd1ff1f-05f19fd0-bb7c8626-53980c0c	PR202501180001	065718	KASINEM^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	1965-12-03	F	2025-01-18	13:13:14	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.697188	\N	2026-01-10 01:30:22.697405	2026-01-10 01:30:22.697406
7	1.2.826.0.1.3680043.8.498.84127440973114962581573069260729642862	7a6743f3-4efeb6b1-162ee31d-afe07ac8-3cc39adc	PR202501220001	065747	HAIDAR^ALI^MUSYAFA^(POLI^:^RADIOLOGI)	2019-09-18	M	2025-01-22	13:13:14	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:22.706037	2026-01-10 01:30:22.710568	2026-01-10 01:30:22.706331	2026-01-10 01:30:22.711198
8	1.2.826.0.1.3680043.8.498.96324056910502094617327209894142558250	b770495c-1c066d44-e1cb2056-69581887-aa7ac5de	PR202501230001	063554	ARETHA^NAFIZHA^PRAMUJIAWAN^(POLI^:^UNIT^IGD)	2021-12-08	F	2025-01-23	13:13:14	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:22.722988	2026-01-10 01:30:22.726105	2026-01-10 01:30:22.723295	2026-01-10 01:30:22.726384
9	1.2.826.0.1.3680043.8.498.10175137364266657016020681675596044063	d31f1d27-3fefef56-0fff477c-f22612d8-430fca42	PR202501230001	063554	ARETHA^NAFIZHA^PRAMUJIAWAN^(POLI^:^UNIT^IGD)	2021-12-08	F	2025-01-23	13:13:14	Radiology Image Import		1	0		MATCHED	AUTO	1	2026-01-10 01:30:22.73019	2026-01-10 01:30:22.734468	2026-01-10 01:30:22.730448	2026-01-10 01:30:22.7348
10	1.2.826.0.1.3680043.8.498.13836699639346096873354591401678505488	96570654-fc9772df-91dd5a55-b22880fc-0da5f44b	PR202501280001	065809	SURIP^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	1956-01-01	F	2025-01-28	13:13:14	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.753215	\N	2026-01-10 01:30:22.7535	2026-01-10 01:30:22.753501
11	1.2.826.0.1.3680043.8.498.13046405639191923548809265681103122018	329106a6-af6c273b-c811969f-84d39e7e-64bb5f5d	PR202501300002	065816	KHAMIDAH^(KAMAR^:^ROSE4^BED^B,^ROSEMARY^4)	1962-03-23	F	2025-01-30	13:13:13	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.763882	\N	2026-01-10 01:30:22.764214	2026-01-10 01:30:22.764215
12	1.2.826.0.1.3680043.8.498.11000444569380705326940208610895970600	ccc47050-43260fb0-fd16a33c-93d2cc9e-3370fd31	PR202501300001-	060625	NUNUNG^TRI^RIJANTININGSIH^(KAMAR^:^ROSE5^BED^B,^ROSEMARY^5)	1976-09-26	F	2025-01-30	13:13:13	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.767892	\N	2026-01-10 01:30:22.768174	2026-01-10 01:30:22.768175
13	1.2.826.0.1.3680043.8.498.96051982704041987368083391196039715510	1f53d590-3c6c0116-70c2b37d-820e2bdf-79faa744	PR202501310001	065847	SEMIASIH^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	1975-03-11	F	2025-01-31	13:13:13	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.775159	\N	2026-01-10 01:30:22.775453	2026-01-10 01:30:22.775453
14	1.2.826.0.1.3680043.8.498.54135812751557418731253968431971082144	e03d5543-8f07a810-39634c66-f3b717d2-05b5e901	PR202502060001	044528	KHANZA^AQILA^ANGGRAENI^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2015-09-18	F	2025-02-06	13:13:13	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.788233	\N	2026-01-10 01:30:22.788532	2026-01-10 01:30:22.788533
15	1.2.826.0.1.3680043.8.498.13587306580867256887924537811430160573	f390ebfa-ad6b5cb1-cf76dfa8-50f1d65d-65ca77ce	PR202502070001	065896	HERY^MEI^DWIYANTO^(KAMAR^:^AGB1^BED^1,^AGLONEMA B 1)	1994-05-18	M	2025-02-07	13:13:13	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.796356	\N	2026-01-10 01:30:22.796655	2026-01-10 01:30:22.796656
16	1.2.826.0.1.3680043.8.498.27542537257434392934446128818532892099	0ccf3bac-a0391849-92fe423f-4d0e40e7-d98ae9c4	PR202502080002	065926	ERIYANTO^(KAMAR^:^ROSE1^BED^B,^ROSEMARY^1)	1999-05-29	M	2025-02-08	13:13:13	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.80564	\N	2026-01-10 01:30:22.805935	2026-01-10 01:30:22.805936
17	1.2.826.0.1.3680043.8.498.58984768119622606737964497739794230356	c5292d32-389993f9-fdcb1445-f6010ce0-c230c703	PR202502080003	055555	MADINA^KHANIA^NASYAUQI^SUTARYO^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2023-02-14	F	2025-02-08	13:13:13	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.809264	\N	2026-01-10 01:30:22.80953	2026-01-10 01:30:22.80953
18	1.2.826.0.1.3680043.8.498.12960968861179051490678716764689704512	cd45701c-5a99ce32-3ee055b0-1eb9f515-7bd560c7	PR202502090002	020246	ULY^PRIMALIA^(KAMAR^:^CRA^BED^2,^CHRYSANT^A)	1995-03-27	F	2025-02-09	13:13:13	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.816572	\N	2026-01-10 01:30:22.816867	2026-01-10 01:30:22.816867
19	1.2.826.0.1.3680043.8.498.65027534028142177338575256197114277654	b071ea02-4d6c7c5e-f4ba70d0-bf091014-55487458	PR202502100001	062632	ALZEA^AGUSTINA^MAHARANI^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	2021-08-30	F	2025-02-10	13:13:12	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.825345	\N	2026-01-10 01:30:22.825685	2026-01-10 01:30:22.825685
20	1.2.826.0.1.3680043.8.498.36178684720421403347867055893005570259	bc741d91-77d34c7a-613c0398-f5c8e7dc-61b1da9f	PR202502100002	065930	WAITEM^(KAMAR^:^AGD^BED^B,^AGLONEMA^D)	1977-06-29	F	2025-02-10	13:13:12	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.831226	\N	2026-01-10 01:30:22.831565	2026-01-10 01:30:22.831566
21	1.2.826.0.1.3680043.8.498.17779934047669662843739170827786190585	daa9ce68-f3455eb0-3ab4044f-7d193e2e-6c3842fb	PR202502120002	065956	DARPUNAH^(KAMAR^:^AGD^BED^C,^AGLONEMA^D)	1973-06-02	F	2025-02-12	13:13:12	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.841851	\N	2026-01-10 01:30:22.842131	2026-01-10 01:30:22.842131
22	1.2.826.0.1.3680043.8.498.48151406669849523594911509092498824462	6ffbce42-9b97c444-b5ae1af6-101d2e87-f5448ed1	PR202502150001	065982	MARDIANA^MUTIARA^NUR^RAGITA^(KAMAR^:^ROSE5^BED^A,^ROSEMARY^5)	2004-03-11	F	2025-02-15	13:13:12	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.849633	\N	2026-01-10 01:30:22.84988	2026-01-10 01:30:22.849881
23	1.2.826.0.1.3680043.8.498.39881146055022364080451660950251657148	da1345bf-0df96ac6-f145dbb9-41ee4263-f109ba03	PR202502180001	059123	ALMAIR^FARZAN^ZIFARI^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2021-05-12	M	2025-02-18	13:13:12	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.858305	\N	2026-01-10 01:30:22.8586	2026-01-10 01:30:22.8586
24	1.2.826.0.1.3680043.8.498.29388925203103849002670013814036318534	bfd8c46a-fcbe8f61-ded504da-4b14e54f-2d84630f	PR202502210001	024318	MARIA^GORETI^SULIYEM^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	1968-10-13	F	2025-02-21	13:13:12	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.86735	\N	2026-01-10 01:30:22.867625	2026-01-10 01:30:22.867626
25	1.2.826.0.1.3680043.8.498.22108056282479192895948031898218439498	8cd6dab0-590994d2-da06935e-d074bb51-65c8035e	PR202502240002	066051	^ZHAFI^ALHANAN^(KAMAR^:^AGB^BED^4,^AGLONEMA^B)	2021-03-02	M	2025-02-24	13:13:12	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:22.876477	2026-01-10 01:30:22.879356	2026-01-10 01:30:22.876733	2026-01-10 01:30:22.879608
27	1.2.826.0.1.3680043.8.498.83756449905891772818119702594738107853	72056ceb-fb9bd2ec-00dfb65f-7b215e07-24bcebfe	PR202502280001	066084	ADREENA^KHAIRA^ZIA^(KAMAR^:^CRB^BED^2,^CHRYSANT^B)	2022-01-13	F	2025-02-28	13:13:11	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.896487	\N	2026-01-10 01:30:22.896758	2026-01-10 01:30:22.896759
26	1.2.826.0.1.3680043.8.498.58382499322935508120234181960358715190	d1cce048-2a644363-12012265-4a892621-40c6d9ed	PR202502240003	066055	MUJIATI^(KAMAR^:^AGC5^ISO^A,^AGLONEMA C 5)	1978-02-07	F	2025-02-24	13:13:12	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:22.882964	2026-01-10 01:30:22.885781	2026-01-10 01:30:22.883145	2026-01-10 01:30:22.886138
28	1.2.826.0.1.3680043.8.498.29681673757092176682886434524653626703	c5332c6f-ca1cd3c8-9e9879bd-9fc3597d-414b886f	PR202502280001	066084	ADREENA^KHAIRA^ZIA^(KAMAR^:^CRB^BED^2,^CHRYSANT^B)	2022-01-13	F	2025-02-28	13:13:11	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.89997	\N	2026-01-10 01:30:22.9002	2026-01-10 01:30:22.900201
30	1.2.826.0.1.3680043.8.498.91818726630531732049563321254876104394	babf689a-bf00a646-6aa6bc67-bbfad8a0-b267109b	PR202503010001	059986	DEWI^WULANSARI^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2002-11-02	F	2025-03-01	13:13:11	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.911186	\N	2026-01-10 01:30:22.911376	2026-01-10 01:30:22.911376
32	1.2.826.0.1.3680043.8.498.29048402171329940859763401057049176799	5320fdde-e266608e-91985440-91bd6fea-a5aa08e7	PR202503050001	058097	FALISHA^KAREN^SYAREEFA^PUTRI^(KAMAR^:^CRA^BED^1,^CHRYSANT^A)	2018-01-16	F	2025-03-05	13:13:11	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.930987	\N	2026-01-10 01:30:22.931348	2026-01-10 01:30:22.931348
35	1.2.826.0.1.3680043.8.498.36747775067337591309844484078121418807	5895fd3e-08f5ac47-85ace0c1-bfb02253-359f3266	PR202503080004	050280	QIANNA^ARCELIA^AQILA^(POLI^:^KLINIK^ANAK)	2022-01-06	F	2025-03-08	13:13:10	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:22.960089	2026-01-10 01:30:22.963368	2026-01-10 01:30:22.960382	2026-01-10 01:30:22.963668
36	1.2.826.0.1.3680043.8.498.95305067644786813426305660438834878991	ae46bb10-2dd1e18e-88a0dab3-cf3af2e3-e202900f	PR202503080005	066163	NADIRA^ICA^ELMEERA^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2022-06-20	F	2025-03-08	13:13:10	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.967572	\N	2026-01-10 01:30:22.967861	2026-01-10 01:30:22.967861
38	1.2.826.0.1.3680043.8.498.72251774023870105263908428410688435278	30b04a10-9d185808-5ee76afa-3b7f304e-3e6a785c	PR202503140001	066170	NARA^KUROSI^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	2020-03-16	F	2025-03-14	13:13:10	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.983483	\N	2026-01-10 01:30:22.983799	2026-01-10 01:30:22.9838
40	1.2.826.0.1.3680043.8.498.40691405746512987933496237695899361174	47aef540-76983f41-f1f6560f-75ddb16f-b3b41a4d	PR202503180003	065776	PARWOTO^(POLI^:^KLINIK^BEDAH)	1970-03-21	M	2025-03-18	13:13:10	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.000781	\N	2026-01-10 01:30:23.001175	2026-01-10 01:30:23.001176
42	1.2.826.0.1.3680043.8.498.74261776010970950801503968959468657195	593a6b77-f5506746-ab8755e5-8dd8b442-1352a247	PR202503200001	066252	QIYAMUL^LAYL^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2019-10-11	F	2025-03-20	13:13:09	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.013231	\N	2026-01-10 01:30:23.013529	2026-01-10 01:30:23.01353
44	1.2.826.0.1.3680043.8.498.11660692088670559741034236161506664232	2f8edfbe-ec09504c-d97cbc9b-1d11d147-af0f270f	PR202503220003	064502	HAFIS^ARDIAN^SAPUTRA^(KAMAR^:^AGC2^BED^A,^AGLONEMA^C^2)	2020-04-10	M	2025-03-22	13:13:09	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:23.025318	2026-01-10 01:30:23.028062	2026-01-10 01:30:23.025602	2026-01-10 01:30:23.028315
45	1.2.826.0.1.3680043.8.498.65548505252844956994245634964058446421	33078dc2-0ea68440-6a8728f7-d37c522d-38f9d0e7	PR202503220001	059657	ANIS^FAADHILAH^(KAMAR^:^AGC7^BED^A,^AGLONEMA C 7)	2014-01-29	F	2025-03-22	13:13:09	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.031023	\N	2026-01-10 01:30:23.031207	2026-01-10 01:30:23.031207
47	1.2.826.0.1.3680043.8.498.15341278384170021458099828169297116825	2e21b585-25e3826a-ca4a7352-a6a68c22-1de4b53d	PR202503270001	066311	RAFLI^PRADIPTA^ARRAFIF^(KAMAR^:^AGB^BED^8,^AGLONEMA^B)	2015-09-12	M	2025-03-27	13:13:09	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.047149	\N	2026-01-10 01:30:23.047431	2026-01-10 01:30:23.047431
49	1.2.826.0.1.3680043.8.498.12720893190032436965964683264238979624	56f11497-2e1f33eb-9b7dadda-7e7825b1-599d059b	PR202504030001	066355	BAGAS^RIFAI^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2023-10-02	M	2025-04-03	13:13:09	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:23.061159	2026-01-10 01:30:23.06415	2026-01-10 01:30:23.061441	2026-01-10 01:30:23.064482
50	1.2.826.0.1.3680043.8.498.41946277922086702904595221447210683941	1f296569-2469863c-9c16e481-3376f93a-c9b7700e	PR202504040001	066352	BEKTI^KURNIA^SARI^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	1988-11-20	F	2025-04-04	13:13:09	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.072311	\N	2026-01-10 01:30:23.072576	2026-01-10 01:30:23.072576
53	1.2.826.0.1.3680043.8.498.74227886874112648526249836175752576405	2038e31b-11a93155-a035d7a5-54b681da-64bda0ae	PR202504090005	066399	AF^CAROLINA^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	1954-01-10	F	2025-04-09	13:13:08	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.094611	\N	2026-01-10 01:30:23.094872	2026-01-10 01:30:23.094872
55	1.2.826.0.1.3680043.8.498.11649251555580192127637919560048182758	25d20efe-73892ebd-97448455-9c46a6c6-e3aa9a2a	PR202504120001	063746	NADYA^PRAMESWARI^PURNAWAN^(POLI^:^UNIT^IGD)	2019-10-01	F	2025-04-12	13:13:08	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:23.110486	2026-01-10 01:30:23.113756	2026-01-10 01:30:23.110779	2026-01-10 01:30:23.114033
56	1.2.826.0.1.3680043.8.498.11114636095358907416203959348095768379	a5db8e5b-a2cd175c-84f8d58d-996e11c0-4c936e0e	PR202504120001	063746	NADYA^PRAMESWARI^PURNAWAN^(POLI^:^UNIT^IGD)	2019-10-01	F	2025-04-12	13:13:08	Radiology Image Import		1	0		MATCHED	AUTO	1	2026-01-10 01:30:23.116767	2026-01-10 01:30:23.119248	2026-01-10 01:30:23.116961	2026-01-10 01:30:23.119454
57	1.2.826.0.1.3680043.8.498.94930003237203507591498700890716909631	0e6e27af-58c4a6d5-d886a3c0-158bae51-47d89c39	PR202504140001	066426	RAISYA^DIFA^AULIA^(KAMAR^:^AGB^BED^4,^AGLONEMA^B)	2019-12-30	F	2025-04-14	13:13:08	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.127606	\N	2026-01-10 01:30:23.127867	2026-01-10 01:30:23.127867
59	1.2.826.0.1.3680043.8.498.12077760655210400797241251458329391895	9cb98041-84f5280c-555b3aab-58171bc2-fbd3017e	PR202504190001	066487	NAJWA^KHAIRI^JAYA^NAGARI^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2021-10-01	F	2025-04-19	13:13:07	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.141255	\N	2026-01-10 01:30:23.141526	2026-01-10 01:30:23.141526
62	1.2.826.0.1.3680043.8.498.75172622877012161021706746215006969457	7b0b4470-2c0a527d-0eb080be-74081670-cccb98c0	PR202504280001	064541	GEISHA^CHIMBERLY^ALMAHYRA^(KAMAR^:^AGB^BED^4,^AGLONEMA^B)	2019-11-24	F	2025-04-28	13:13:06	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.168243	\N	2026-01-10 01:30:23.168528	2026-01-10 01:30:23.168528
64	1.2.826.0.1.3680043.8.498.11013738687825605003349914940868263968	4716cbf3-d93019b1-f1882a61-95297c6b-f3384e3f	PR202504290001	066572	UBAY^MAKAREEM^(KAMAR^:^AGB^BED^8,^AGLONEMA^B)	2024-07-21	M	2025-04-29	13:13:06	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.179334	\N	2026-01-10 01:30:23.179609	2026-01-10 01:30:23.17961
66	1.2.826.0.1.3680043.8.498.21441075669450004315189743139869796121	815840cc-00ba2366-7a0666ad-9d2c9e23-8a45eb45	PR202505060003	066643	TUTI^DILLIYANTI^(KAMAR^:^AGB^BED^3,^AGLONEMA^B)	1976-12-27	F	2025-05-06	13:13:06	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.193881	\N	2026-01-10 01:30:23.194261	2026-01-10 01:30:23.194262
68	1.2.826.0.1.3680043.8.498.82891586518907190975605119389378471061	aff4eff9-5f25803a-8b7e8726-e47c1169-497d119d	PR202505120005	066710	ALFAREZKY^HUSAIN^PRASETYA^^(KAMAR^:^AGC7^BED^A,^AGLONEMA C 7)	2025-02-21	M	2025-05-12	13:13:06	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.21128	\N	2026-01-10 01:30:23.211538	2026-01-10 01:30:23.211539
70	1.2.826.0.1.3680043.8.498.92929716327309051877547671468505671930	70b54d42-f74f089d-98c40276-5572483a-d24050f1	PR202505140001	052593	DEVINA^MUTIARA^PUTRI^WIDODO^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	2010-12-31	F	2025-05-14	13:13:05	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.222252	\N	2026-01-10 01:30:23.222524	2026-01-10 01:30:23.222525
73	1.2.826.0.1.3680043.8.498.10155219282086366590738961961240595657	d7297911-524812cf-a12bef8b-8bdec8bd-0d98a910	PR202505280003	066648	SUCI^MANJAWATI^(POLI^:^KLINIK^PENYAKIT^DALAM)	1966-10-16	F	2025-05-28	13:13:05	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.255088	\N	2026-01-10 01:30:23.255356	2026-01-10 01:30:23.255356
29	1.2.826.0.1.3680043.8.498.11004578251605865562527681152618113861	1a031f46-d7fdc1ad-01a940bd-1a74739f-e7c88c8c	PR202503010002	066092	ELVANDRA^AFTAMA^FERNANDO^(KAMAR^:^AGC7^BED^B,^AGLONEMA C 7)	2020-04-22	M	2025-03-01	13:13:11	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.907837	\N	2026-01-10 01:30:22.908128	2026-01-10 01:30:22.908129
31	1.2.826.0.1.3680043.8.498.10394083445937825371373897206152573037	95e9e44e-f23a432f-75f2ff87-940d3bf3-8fbb327b	PR202503040001	011996	NURWULAN^AYU^NINGTYAS^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	2000-06-09	F	2025-03-04	13:13:11	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.922142	\N	2026-01-10 01:30:22.92249	2026-01-10 01:30:22.922491
33	1.2.826.0.1.3680043.8.498.89538481658070502627850423598640545090	67d93d2a-c1b73d28-84fdf562-114be2bc-734179de	PR202503070001	066153	HAIDAR^ALI^INZAGHI^(KAMAR^:^AGC7^BED^A,^AGLONEMA C 7)	2025-01-20	M	2025-03-07	13:13:11	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:22.941109	2026-01-10 01:30:22.944426	2026-01-10 01:30:22.941434	2026-01-10 01:30:22.944765
34	1.2.826.0.1.3680043.8.498.73441652474275996665438254670773503684	1b4eadfc-f5b72d48-ac05f7b3-1b45c887-70149bd3	PR202503080002	066152	SYAEFUR^(KAMAR^:^CRB^BED^2,^CHRYSANT^B)	1966-05-05	M	2025-03-08	13:13:11	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.955747	\N	2026-01-10 01:30:22.956063	2026-01-10 01:30:22.956063
37	1.2.826.0.1.3680043.8.498.10248741678364089345477403978565060655	e9c87d1b-38f62dbc-799a1f1c-3fe7bf4f-308845e3	PR202503080003	066156	ZAIDAN^YAZID^RUZANI^(KAMAR^:^CRB^BED^3,^CHRYSANT^B)	2022-01-19	M	2025-03-08	13:13:10	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.971469	\N	2026-01-10 01:30:22.971832	2026-01-10 01:30:22.971832
39	1.2.826.0.1.3680043.8.498.12441157638806880268961680427959063484	6a09a96b-2ed8bb9f-be84b871-ccd25ffa-8f875a6c	PR202503170001	062036	DAYA^SANTOSA^(KAMAR^:^ROSE5^BED^B,^ROSEMARY^5)	1967-12-25	M	2025-03-17	13:13:10	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:22.992697	\N	2026-01-10 01:30:22.992979	2026-01-10 01:30:22.992979
41	1.2.826.0.1.3680043.8.498.38984755789241713274864032331536264602	84507518-da601bed-9913db5b-6d62bdd0-88429497	PR202503180003	065776	PARWOTO^(POLI^:^KLINIK^BEDAH)	1970-03-21	M	2025-03-18	13:13:10	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.004329	\N	2026-01-10 01:30:23.00455	2026-01-10 01:30:23.004551
43	1.2.826.0.1.3680043.8.498.72020176465823909640245550787871206823	fee790d2-1eafe3ad-b460f234-817f89b1-e9e27a30	PR202503200002	066243	NAHLA^NAZIHA^^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2024-01-19	F	2025-03-20	13:13:09	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.016726	\N	2026-01-10 01:30:23.016913	2026-01-10 01:30:23.016914
46	1.2.826.0.1.3680043.8.498.13005706147548625017802847231407077337	8bb03503-8b36b833-2afd73f3-1b4d431e-07466ef0	PR202503250001	058432	UDIN^BAHRUDIN^RAHARUSUN^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	1978-08-10	M	2025-03-25	13:13:09	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.038497	\N	2026-01-10 01:30:23.038761	2026-01-10 01:30:23.038762
48	1.2.826.0.1.3680043.8.498.12139655912764710688596947907989253388	c0295828-930b71de-3e8eb810-78420364-b6c0b289	PR202503270002	041633	NAOMI^ZOYA^ALMASHYRA^(KAMAR^:^AGB^BED^3,^AGLONEMA^B)	2020-02-12	F	2025-03-27	13:13:09	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.050394	\N	2026-01-10 01:30:23.050593	2026-01-10 01:30:23.050594
51	1.2.826.0.1.3680043.8.498.22399367235884015945178829004618630102	90114dea-3603c347-58f16c9f-82286247-49fe1ee4	PR202504040002	038664	PERMANA^NOVI^WIJAYANTY^(POLI^:^RADIOLOGI)	1987-11-02	F	2025-04-04	13:13:08	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:23.075408	2026-01-10 01:30:23.07767	2026-01-10 01:30:23.075614	2026-01-10 01:30:23.077901
52	1.2.826.0.1.3680043.8.498.79822734452455330677859602687712472838	4c90f86c-52801669-ce8dd0be-1dd92b69-e9c20240	PR202504080001	062480	RADEN^MUS^MULYADI^(KAMAR^:^ROSE4^BED^B,^ROSEMARY^4)	1967-09-27	M	2025-04-08	13:13:08	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.08657	\N	2026-01-10 01:30:23.086942	2026-01-10 01:30:23.086943
54	1.2.826.0.1.3680043.8.498.40000352283162673391378606037633606393	266611bc-d17d110e-d86a2c24-9e15d575-90ed5e25	PR202504090003	066396	ENDANG^SYARIFUDIN^(KAMAR^:^ROSE2^BED^B,^ROSEMARY^2)	1955-12-01	M	2025-04-09	13:13:08	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.097952	\N	2026-01-10 01:30:23.098257	2026-01-10 01:30:23.098258
58	1.2.826.0.1.3680043.8.498.58017026243602934124434372379155937721	26e49421-28a2647b-96a3ce5e-6985a711-be638695	PR202504140002	066432	SUTRISTIANI^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	1993-02-12	F	2025-04-14	13:13:08	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.131317	\N	2026-01-10 01:30:23.131567	2026-01-10 01:30:23.131568
60	1.2.826.0.1.3680043.8.498.12264073962276578468124015491618033785	d4da5ef8-f4e071da-b9727c87-28a8ef81-e12aff3b	PR202504220001	066518	TARSO^SUDIARSO^(POLI^:^UNIT^IGD)	1969-08-27	M	2025-04-22	13:13:07	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:23.149616	2026-01-10 01:30:23.152778	2026-01-10 01:30:23.149909	2026-01-10 01:30:23.153165
61	1.2.826.0.1.3680043.8.498.77392315592561603082881581974207802950	fefecd89-108570e8-c42f8b7b-a3b17582-e25faebb	PR202504220002	066515	ANDARA^AYUNINGTYAS^ZULKARNAEN^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2020-06-20	F	2025-04-22	13:13:07	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.156634	\N	2026-01-10 01:30:23.156841	2026-01-10 01:30:23.156841
63	1.2.826.0.1.3680043.8.498.10144185341831582001972657866515240372	b539a7f0-51500990-6a6823a8-a673e3b6-1a14ee4b	PR202504280002	054053	REYHAN^RAMADHAN^(KAMAR^:^AGC2^BED^A,^AGLONEMA^C^2)	2015-07-01	M	2025-04-28	13:13:07	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.171617	\N	2026-01-10 01:30:23.171848	2026-01-10 01:30:23.171849
65	1.2.826.0.1.3680043.8.498.23215192904964939688150932112165534723	82a9af9d-2edc0c16-adcd4608-3564ec22-d1638cec	PR202504290002	066571	RAFAEL^RAMADHAN^(KAMAR^:^K0000047,^AGLONEMA C 6)	2021-04-21	M	2025-04-29	13:13:06	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.182795	\N	2026-01-10 01:30:23.183006	2026-01-10 01:30:23.183007
67	1.2.826.0.1.3680043.8.498.73048293241608614733750026082011844994	47588ae8-2e9cf291-6f7d164d-24d93f75-4efe1bd8	PR202505120003	066708	LUNARA^HILYA^MAHESWARI^(KAMAR^:^AGB^BED^3,^AGLONEMA^B)	2023-11-22	F	2025-05-12	13:13:05	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.207247	\N	2026-01-10 01:30:23.207533	2026-01-10 01:30:23.207534
69	1.2.826.0.1.3680043.8.498.75658674662286795522463059752454544854	f32b5db4-2312eb32-00ac5e8b-fdad1b67-c8874a14	PR202505120004	066711	AGNIYA^ALESHA^NAJWA^(KAMAR^:^AGC2^BED^B,^AGLONEMA^C^2)	2025-01-23	F	2025-05-12	13:13:06	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.214863	\N	2026-01-10 01:30:23.215137	2026-01-10 01:30:23.215138
71	1.2.826.0.1.3680043.8.498.98059786550954087505852120771624368575	419ed19e-c71a0484-48f7d2d3-692d6cf7-63db3f5e	PR202505210001	066792	ANDI^KURNIAWAN^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	1970-09-03	M	2025-05-21	13:13:05	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:23.233831	2026-01-10 01:30:23.236912	2026-01-10 01:30:23.234166	2026-01-10 01:30:23.237223
72	1.2.826.0.1.3680043.8.498.12261181042777288451658203334991085953	8e8bc689-73c2f1cb-e5f91576-338e768d-c6214e06	PR202505260001	066810	RYUZAKI^D^KAI^SHANKARA^(KAMAR^:^AGC2^BED^B,^AGLONEMA^C^2)	2023-12-03	M	2025-05-26	13:13:05	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.247302	\N	2026-01-10 01:30:23.247652	2026-01-10 01:30:23.247653
74	1.2.826.0.1.3680043.8.498.63110194232011648536770096142333685412	2ee35a3c-226b56ca-14a42137-3cb557cb-afb6bbe5	PR202505290003	066839	REFINA^SITI^ALESHA^(KAMAR^:^CRB^BED^3,^CHRYSANT^B)	2016-01-18	F	2025-05-29	13:13:05	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.261997	\N	2026-01-10 01:30:23.262274	2026-01-10 01:30:23.262274
76	1.2.826.0.1.3680043.8.498.11963788765619179205839995028300684810	9ec3582a-f40489c1-10478aa6-3127e808-8c121e40	PR202505310001	056363	KHOURY^AIDIL^RABBANI^(KAMAR^:^AGC7^BED^B,^AGLONEMA C 7)	2023-03-30	M	2025-05-31	13:13:04	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.274568	\N	2026-01-10 01:30:23.274876	2026-01-10 01:30:23.274877
78	1.2.826.0.1.3680043.8.498.96799302326138613997638140009255957001	aacce292-fe20fbc7-ee311dd2-6f49a7e9-26b05bec	PR202506020002	066826	ONY^ROHAYANI^(POLI^:^KLINIK^PENYAKIT^DALAM)	1966-07-15	F	2025-06-02	13:13:04	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.286671	\N	2026-01-10 01:30:23.286863	2026-01-10 01:30:23.286864
75	1.2.826.0.1.3680043.8.498.78597539286600627093777791211858300281	ee8a7121-8d0376c7-a567f505-76e0f419-a66d801b	PR202505300001	053163	ZAYN^AL^MADIKA^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	2017-12-08	M	2025-05-30	13:13:04	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.268287	\N	2026-01-10 01:30:23.268558	2026-01-10 01:30:23.268558
77	1.2.826.0.1.3680043.8.498.31310871468866436695362298474722309440	86932b6f-74b6ac72-be9ff71e-49c39af5-f42b861a	PR202506020001	052733	IRSYAD^HABSYI^PRATAMA^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2020-02-28	M	2025-06-02	13:13:04	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.283388	\N	2026-01-10 01:30:23.283664	2026-01-10 01:30:23.283665
79	1.2.276.0.26.1.1.1.2.2025.189.44204.4349419	06ff7625-ed029d58-bb4dc855-1f4bad23-cb4111b4		063810	SUNARTI	\N	F	2025-06-03	19:16:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.296768	\N	2026-01-10 01:30:23.29707	2026-01-10 01:30:23.297071
81	1.2.276.0.26.1.1.1.2.2025.189.40562.570196	29c36147-e6543e34-89af09ce-2b7d1d15-b3fcc714		VP8806240-25-06-03-1	LILIS	\N	F	2025-06-03	18:16:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.302739	\N	2026-01-10 01:30:23.302925	2026-01-10 01:30:23.302925
83	1.2.276.0.26.1.1.1.2.2025.190.36167.320315	00789c1d-874e9c1c-1070539a-6a45c5de-2272d62f		066856	Lintang	\N	F	2025-06-04	17:02:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.317408	\N	2026-01-10 01:30:23.317679	2026-01-10 01:30:23.317679
85	1.2.276.0.26.1.1.1.2.2025.190.43771.8155071	016e94e9-83ac7d35-80498c7b-9bf40237-c81a8416		042661	Shelya	\N	F	2025-06-04	19:09:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.323483	\N	2026-01-10 01:30:23.323679	2026-01-10 01:30:23.323679
87	1.2.276.0.26.1.1.1.2.2025.190.45067.8347497	1ceea69f-a08f66f2-03d0f519-c00fa0ac-30e8946a		060129	Sukiyem	\N	F	2025-06-04	19:31:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.328724	\N	2026-01-10 01:30:23.328904	2026-01-10 01:30:23.328904
89	1.2.276.0.26.1.1.1.2.2025.190.6434.2187132	591ba55d-7435dbc2-b056ac28-c7264301-13b096f3		66577	Jirzanah	\N	F	2025-06-04	08:47:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.334016	\N	2026-01-10 01:30:23.334167	2026-01-10 01:30:23.334168
91	1.2.826.0.1.3680043.8.498.10834165348895688066086090716980282803	01875525-25a30c74-465aabda-79161137-7ed70eb9	PR202506070003	066904	SAN^SUMARDI^(KAMAR^:^ROSE6^BED^A,^ROSEMARY^6)	1960-11-19	M	2025-06-07	13:13:04	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.348375	\N	2026-01-10 01:30:23.348648	2026-01-10 01:30:23.348649
93	1.2.826.0.1.3680043.8.498.93745206452876735024303961220683227727	fdba9212-9f0417b5-266d4490-5f620186-b64e461a	PR202506080001	056597	SABRINA^CHOIRUNISA^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2014-01-02	F	2025-06-08	13:13:03	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.357048	\N	2026-01-10 01:30:23.357247	2026-01-10 01:30:23.357248
95	1.2.276.0.26.1.1.1.2.2025.195.8201.6257864	00f7fa8b-87bae40d-8442a6e6-b750a988-51aa2b76		066621	Tri Yuhanda	1994-04-27	F	2025-06-09	09:16:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.377549	\N	2026-01-10 01:30:23.377714	2026-01-10 01:30:23.377715
97	1.2.276.0.26.1.1.1.2.2025.195.2307.1563638	0eedc195-efd60415-944870ca-06d050f8-b337e87b		065950	Valentina Kusumawardani	2005-02-22	F	2025-06-09	07:38:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.382821	\N	2026-01-10 01:30:23.382964	2026-01-10 01:30:23.382965
99	1.2.276.0.26.1.1.1.2.2025.195.11154.7038515	27d3c046-3efb21b9-6946710c-dbfbc454-e65880b5		056083	Lydia Ariella Christiant	1995-08-07	F	2025-06-09	10:05:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.388	\N	2026-01-10 01:30:23.388165	2026-01-10 01:30:23.388165
101	1.2.276.0.26.1.1.1.2.2025.195.26623.6684513	3e6885c8-1f4ff8a8-de1d6b48-2b364c5d-a642a51f		060205	Minati Passa	2000-11-27	F	2025-06-09	14:23:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.392936	\N	2026-01-10 01:30:23.393083	2026-01-10 01:30:23.393084
103	1.2.276.0.26.1.1.1.2.2025.195.39734.1810289	65a0dfd1-5cd50adc-a1490dcd-d7b9e757-8d7c2d76		066923	Lia Fitrotul Uyun	\N	F	2025-06-09	18:02:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.397907	\N	2026-01-10 01:30:23.398051	2026-01-10 01:30:23.398052
105	1.2.826.0.1.3680043.8.498.12448515790438594626854140768557375640	91dfad39-eb4e8895-52a2632b-77c188a0-64346d1a	PR202506090001	066906	FATIR^JULIANTO^(POLI^:^RADIOLOGI)	2019-07-28	M	2025-06-09	13:13:03	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.402838	\N	2026-01-10 01:30:23.402982	2026-01-10 01:30:23.402983
107	1.2.276.0.26.1.1.1.2.2025.196.45991.1015760	1e3e610a-8eb687c9-1ecc67f5-a0bc7bc0-76f892cb		063323	YUSRI	\N	F	2025-06-10	19:46:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.416811	\N	2026-01-10 01:30:23.416965	2026-01-10 01:30:23.416965
109	1.2.276.0.26.1.1.1.2.2025.196.46783.4915161	28dc5dd8-ab407208-702e3cbc-d2013a94-fd8bb8e2		049609	HUSNIAH	\N	F	2025-06-10	19:59:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.421837	\N	2026-01-10 01:30:23.42199	2026-01-10 01:30:23.421991
111	1.2.826.0.1.3680043.8.498.72685268644836526370980439341107821479	48c09599-50899385-ab944e0b-3fc1981a-1ec73c8b	PR202506100001	058641	AYDAN^HASBI^(KAMAR^:^AGC6^BED^B,^AGLONEMA C 6)	2023-08-08	M	2025-06-10	13:13:03	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.427047	\N	2026-01-10 01:30:23.427204	2026-01-10 01:30:23.427204
113	1.2.276.0.26.1.1.1.2.2025.197.6600.5600237	3402b2e4-6fbe6126-9a7d6655-c2d6ab69-2209d857		066944	Anisa Setyowati	\N	F	2025-06-11	08:50:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.443102	\N	2026-01-10 01:30:23.443265	2026-01-10 01:30:23.443266
115	1.2.276.0.26.1.1.1.2.2025.197.9838.6292927	48243db9-faa502a6-0f333e65-54d69474-5572fb2a		056083	Lydia Ariella Christiant	1995-08-07	F	2025-06-11	09:43:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.448105	\N	2026-01-10 01:30:23.448255	2026-01-10 01:30:23.448255
117	1.2.276.0.26.1.1.1.2.2025.197.5512.3067705	4df13949-3ff22b2d-5c71ac9d-ff239076-8b6f3572		050276	Mega	\N	F	2025-06-11	08:31:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.452962	\N	2026-01-10 01:30:23.453111	2026-01-10 01:30:23.453111
119	1.2.826.0.1.3680043.8.498.34353325590566967414118432509249035285	67bfde48-2dde08d7-20ce45c7-3eec4a1b-482784cc	PR202506110001	066926	RADITYA^FADLAN^AL-KHAFI^(KAMAR^:^AGC7^BED^B,^AGLONEMA C 7)	2018-01-09	M	2025-06-11	13:13:03	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.457949	\N	2026-01-10 01:30:23.4581	2026-01-10 01:30:23.4581
121	1.2.276.0.26.1.1.1.2.2025.198.4380.6942473	16fe292e-0ffb36d7-fe0fbc83-3573a123-7c8e0112		041424	Rezzita	\N	F	2025-06-12	08:13:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.47047	\N	2026-01-10 01:30:23.470634	2026-01-10 01:30:23.470635
123	1.2.276.0.26.1.1.1.2.2025.198.47456.360277	32e3fd5a-27a1a80f-dbc6f2ca-d7b0b471-59d37051		063057	Mustafidah	\N	F	2025-06-12	20:10:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.475944	\N	2026-01-10 01:30:23.476103	2026-01-10 01:30:23.476103
125	1.2.276.0.26.1.1.1.2.2025.199.36954.6094798	0c10f161-3da8f7d0-ec0e55b5-3a5822a5-6231639e		064557	Risti Umi	1999-06-05	F	2025-06-13	17:15:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.488125	\N	2026-01-10 01:30:23.488324	2026-01-10 01:30:23.488324
127	1.2.276.0.26.1.1.1.2.2025.199.2284.7069081	479d65a9-b81670c7-f53209ba-cd2fbdb6-ef34d379		037528	Harti	\N	F	2025-06-13	07:38:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.493755	\N	2026-01-10 01:30:23.493901	2026-01-10 01:30:23.493902
129	1.2.826.0.1.3680043.8.498.10903965061044352631410760479695863569	b02800ca-0a2486ea-efaf4a31-18c5c400-5e8b54eb	PR202506130001	061082	FATIH^AHMAD^TABRANI^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	2018-07-23	M	2025-06-13	13:13:02	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.498755	\N	2026-01-10 01:30:23.498898	2026-01-10 01:30:23.498898
131	1.2.276.0.26.1.1.1.2.2025.202.39182.8383539	21635a81-381b7357-1914e2fe-0a8a32f9-cf250ed1		065970	APRININGSIH	\N	F	2025-06-16	17:53:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.520138	\N	2026-01-10 01:30:23.520311	2026-01-10 01:30:23.520312
133	1.2.276.0.26.1.1.1.2.2025.202.37426.6433665	4aeb5ed0-5f50fddf-8b77d909-ff9d9412-9ad990a2		050954	RUBIYATIN	\N	O	2025-06-16	17:23:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.525072	\N	2026-01-10 01:30:23.525225	2026-01-10 01:30:23.525226
135	1.2.276.0.26.1.1.1.2.2025.202.45644.4772103	4d5d6152-ed7ab882-00e998ae-760a6d3b-f6460427		066986	DEBBY	\N	F	2025-06-16	19:40:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.530034	\N	2026-01-10 01:30:23.530206	2026-01-10 01:30:23.530207
137	1.2.276.0.26.1.1.1.2.2025.202.39794.878520	52b817cb-2519d265-f6318d76-d57c4bc2-23795009		055529	Suryati	\N	F	2025-06-16	18:03:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.534836	\N	2026-01-10 01:30:23.534979	2026-01-10 01:30:23.534979
80	1.2.276.0.26.1.1.1.2.2025.189.41271.1273422	110601e0-412e790e-603827c8-e6c4e96b-8d10e4c8		GITA		\N	F	2025-06-03	18:27:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.299976	\N	2026-01-10 01:30:23.300241	2026-01-10 01:30:23.300242
82	1.2.276.0.26.1.1.1.2.2025.189.43787.2194821	687afb7e-cb54964b-a5877528-c43ea58c-cf8e3b58		65405	SAMIYAH	2024-12-19	F	2025-06-03	19:09:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.305223	\N	2026-01-10 01:30:23.305378	2026-01-10 01:30:23.305378
84	1.2.276.0.26.1.1.1.2.2025.190.5915.7569192	00a494ad-baec9c80-7bc2ba51-4ce0627b-0f22d967		55287	SUNARTI	1989-07-03	F	2025-06-04	08:38:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.320689	\N	2026-01-10 01:30:23.320945	2026-01-10 01:30:23.320945
86	1.2.276.0.26.1.1.1.2.2025.190.10468.5865375	13af2514-77230611-d7a3a8fc-aa4e107d-e1945965		066695	Suminah	\N	F	2025-06-04	09:54:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.325981	\N	2026-01-10 01:30:23.326179	2026-01-10 01:30:23.32618
88	1.2.276.0.26.1.1.1.2.2025.190.9307.5897689	2692f2ee-f7d51da3-4e2bc1ec-6bb942c3-aab800e1		064793	Yanti	\N	F	2025-06-04	09:35:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.33129	\N	2026-01-10 01:30:23.331447	2026-01-10 01:30:23.331448
90	1.2.276.0.26.1.1.1.2.2025.191.42468.5783438	64b2144a-2079bcd8-71d4c05b-f68d0f5d-c65281e4		065047	Novita	\N	F	2025-06-05	18:47:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.339459	\N	2026-01-10 01:30:23.33966	2026-01-10 01:30:23.33966
92	1.2.826.0.1.3680043.8.498.11319696869421453044083662948988627023	1655033c-e612b136-6323e776-6bea3cd8-1003bb54	PR202506070002	058810	ZEA^AURORA^PUTRIELA^(KAMAR^:^CRB^BED^2,^CHRYSANT^B)	2022-03-19	F	2025-06-07	13:13:04	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.351552	\N	2026-01-10 01:30:23.351739	2026-01-10 01:30:23.35174
94	1.2.276.0.26.1.1.1.2.2025.195.10485.1376118	00045fac-ffff8db3-c205fb15-adbee7c3-4cd37895		041008	Annisa Nurlita	1997-01-29	F	2025-06-09	09:54:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.374415	\N	2026-01-10 01:30:23.374717	2026-01-10 01:30:23.374718
96	1.2.276.0.26.1.1.1.2.2025.195.35744.4578110	07388c6b-67909d2c-6bb2d13a-d8f55c15-4304065d		066822	Chandira	\N	O	2025-06-09	16:55:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.380263	\N	2026-01-10 01:30:23.380414	2026-01-10 01:30:23.380414
98	1.2.276.0.26.1.1.1.2.2025.195.7605.4692164	1da2ef8b-cb6c8c07-cd92ec64-1710396b-52079fd7		066838	Retno	2003-03-28	F	2025-06-09	09:06:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.385376	\N	2026-01-10 01:30:23.385524	2026-01-10 01:30:23.385525
100	1.2.276.0.26.1.1.1.2.2025.195.7821.4489039	2e62715e-a23b40ac-d5813574-8573cbdb-0bb1c7b4		066575	Faiqotul Muna	2001-07-01	F	2025-06-09	09:10:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.390385	\N	2026-01-10 01:30:23.390532	2026-01-10 01:30:23.390533
102	1.2.276.0.26.1.1.1.2.2025.195.9921.4902608	579a5062-b2e376c6-349e1ef1-05f4a370-79bfe4e3		065791	Leila Febriani	\N	F	2025-06-09	09:45:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.395365	\N	2026-01-10 01:30:23.395512	2026-01-10 01:30:23.395513
104	1.2.276.0.26.1.1.1.2.2025.195.3670.3487742	6c1f1bf6-b37c9fa3-d263ce70-b04159bf-f8a49ef1		013813	Novi Wulandari	1995-11-15	F	2025-06-09	08:01:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.400378	\N	2026-01-10 01:30:23.400526	2026-01-10 01:30:23.400527
106	1.2.276.0.26.1.1.1.2.2025.196.7765.1006378	06c55be2-dcb66fd6-b9c928e0-2e0fec54-e0d10d80		065187	Fani Ayu Febriana	\N	F	2025-06-10	09:09:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.414001	\N	2026-01-10 01:30:23.414219	2026-01-10 01:30:23.41422
108	1.2.276.0.26.1.1.1.2.2025.196.9327.1336563	1ec33660-067658fb-c29320ae-fc067b61-acb155ef		050879	Krisna Mega	1998-10-15	F	2025-06-10	09:35:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.419289	\N	2026-01-10 01:30:23.419438	2026-01-10 01:30:23.419438
110	1.2.276.0.26.1.1.1.2.2025.196.33155.4388275	2aca8181-a75404c3-26156a7d-32ca7266-206a7423		023147	MELINDA	\N	F	2025-06-10	16:12:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.424444	\N	2026-01-10 01:30:23.424594	2026-01-10 01:30:23.424595
112	1.2.276.0.26.1.1.1.2.2025.197.8452.7283544	109e2a37-7da40aed-9e998480-3fd4b432-8b0ab44f		066943	Dede	\N	F	2025-06-11	09:20:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.440168	\N	2026-01-10 01:30:23.440376	2026-01-10 01:30:23.440376
114	1.2.276.0.26.1.1.1.2.2025.197.40936.3915116	3acd367b-602437d3-d6091cb9-c2d7784a-f3bf1e0e		065248	Ngismatul	\N	F	2025-06-11	18:22:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.445704	\N	2026-01-10 01:30:23.445852	2026-01-10 01:30:23.445852
116	1.2.276.0.26.1.1.1.2.2025.197.6124.5365364	4c852326-f13de545-273dfa7d-e3c74674-30be2826		066609	Norma Saputri	1995-11-07	F	2025-06-11	08:42:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.450415	\N	2026-01-10 01:30:23.450561	2026-01-10 01:30:23.450562
118	1.2.276.0.26.1.1.1.2.2025.197.39650.949739	619e8c99-08237fb6-c6412cae-3ed16394-879098e9		066951	Evi Dyah Ayu	\N	F	2025-06-11	18:00:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.455439	\N	2026-01-10 01:30:23.455587	2026-01-10 01:30:23.455587
120	1.2.826.0.1.3680043.8.498.12732199589704898623137164975827690641	0e97fae7-431f1357-d9258cec-4d04e8f6-7de2f555	PR202506120001	066940	TASLAM^MADSUPARTO^(KAMAR^:^AGB^BED^3,^AGLONEMA^B)	1972-05-02	M	2025-06-12	13:13:03	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.467384	\N	2026-01-10 01:30:23.467581	2026-01-10 01:30:23.467581
122	1.2.276.0.26.1.1.1.2.2025.198.4721.2817996	2e349d7c-1d1661e0-3fffa6d1-52db3357-82bde2ef		VP8806240-25-06-12-1	Desi	\N	F	2025-06-12	08:18:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.473236	\N	2026-01-10 01:30:23.473416	2026-01-10 01:30:23.473417
124	1.2.276.0.26.1.1.1.2.2025.198.3405.4390810	40906adb-efea72e5-a3afcc79-84449ec6-03c800c9		066869	Jumirah	\N	F	2025-06-12	07:56:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.478335	\N	2026-01-10 01:30:23.478484	2026-01-10 01:30:23.478484
126	1.2.276.0.26.1.1.1.2.2025.199.39922.1441447	13892c04-49c9a2fa-4a152811-db3778c3-73713464		066750	Putri Dwi	2004-04-12	F	2025-06-13	18:05:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.491022	\N	2026-01-10 01:30:23.491196	2026-01-10 01:30:23.491196
128	1.2.276.0.26.1.1.1.2.2025.199.40788.2060173	6e34f17e-c3244dd2-978e4532-e1cf7240-37e765c6		066872	Durotun	\N	F	2025-06-13	18:19:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.496266	\N	2026-01-10 01:30:23.49642	2026-01-10 01:30:23.496421
130	1.2.276.0.26.1.1.1.2.2025.202.41154.7274331	20cd2e8b-5a4956fb-5a045635-36df0b18-cee06bb6		066984	NUR  NOVITA	\N	F	2025-06-16	18:25:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.51711	\N	2026-01-10 01:30:23.517355	2026-01-10 01:30:23.517356
132	1.2.276.0.26.1.1.1.2.2025.202.37671.1141572	2270b750-dc35faf2-a7591637-3bff62a2-30cae76f		065373	Septi Kurniasih	\N	F	2025-06-16	17:27:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.522667	\N	2026-01-10 01:30:23.522835	2026-01-10 01:30:23.522836
134	1.2.276.0.26.1.1.1.2.2025.202.40852.1768575	4be4e998-7628f074-85642ca9-fea2e689-1fb40130		039631	SEFTINA	\N	F	2025-06-16	18:20:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.527567	\N	2026-01-10 01:30:23.527717	2026-01-10 01:30:23.527718
136	1.2.276.0.26.1.1.1.2.2025.202.40189.4013865	4e732fc6-9cbc8247-799bad07-0a209384-9ef4068d		064438	NANI	\N	F	2025-06-16	18:09:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.532406	\N	2026-01-10 01:30:23.532554	2026-01-10 01:30:23.532554
138	1.2.276.0.26.1.1.1.2.2025.202.14154.4915004	5a02d622-0be965a8-aec18464-0a0f1f17-bf7a6254		066976	Vety	\N	F	2025-06-16	10:55:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.537242	\N	2026-01-10 01:30:23.537391	2026-01-10 01:30:23.537391
140	1.2.276.0.26.1.1.1.2.2025.202.25055.2457465	69d3b43f-90c17e70-365abb5d-b7854f00-9652a67d		066919	KHAFID NGADLAN	1986-07-19	M	2025-06-16	13:57:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.542092	\N	2026-01-10 01:30:23.542253	2026-01-10 01:30:23.542254
142	1.2.276.0.26.1.1.1.2.2025.203.8683.2912234	60ba0371-652c48f1-dbac6c1d-d13b7f07-2eb28d84		066879	Iis	\N	F	2025-06-17	09:24:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.554166	\N	2026-01-10 01:30:23.554323	2026-01-10 01:30:23.554324
144	1.2.826.0.1.3680043.8.498.45851894144279182631810283608546325681	f9cdd904-f46ee7f4-3f1829c0-5b92cd46-af85b451	PR202506170002	064967	M.^FAIQ^AR^-^RAFIQ^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	2023-12-04	M	2025-06-17	13:13:02	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.559477	\N	2026-01-10 01:30:23.559618	2026-01-10 01:30:23.559618
146	1.2.276.0.26.1.1.1.2.2025.204.37106.3012454	5c174be7-e5d2f1eb-0b5e5891-6e2d0f2c-1453a329		022909	Agustin	\N	O	2025-06-18	17:18:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.569599	\N	2026-01-10 01:30:23.569748	2026-01-10 01:30:23.569749
148	1.2.276.0.26.1.1.1.2.2025.205.35682.3780161	0a1ecd07-6c08b070-72f89a4b-14b7f0f7-19cd6605		067007	Tanti	\N	F	2025-06-19	16:54:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.578612	\N	2026-01-10 01:30:23.578865	2026-01-10 01:30:23.578865
139	1.2.276.0.26.1.1.1.2.2025.202.13848.6449623	5d21021b-b5e3569f-29ac349d-7329c3d5-b2176f32		066872	Durotun	\N	F	2025-06-16	10:50:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.539687	\N	2026-01-10 01:30:23.539831	2026-01-10 01:30:23.539831
141	1.2.826.0.1.3680043.8.498.16315734665802613733271768973060119683	2e673705-b5670892-57be35b5-62087e19-a57f4961	PR202506170001	066955	ARSYILA^ROMEESA^FARZANA^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	2018-04-04	F	2025-06-17	13:13:02	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.551302	\N	2026-01-10 01:30:23.551496	2026-01-10 01:30:23.551496
143	1.2.276.0.26.1.1.1.2.2025.203.6869.4353354	6fad6d88-46bd7834-4114b534-2f20e01f-746f4fdf		054691	Ika Setya Ningrum	\N	F	2025-06-17	08:54:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.556829	\N	2026-01-10 01:30:23.556976	2026-01-10 01:30:23.556976
145	1.2.826.0.1.3680043.8.498.83456883952134684097364428528652705610	310ff857-95b36909-72e9445d-df02cd1e-b4e75bbc	PR202506180001	066998	ERINA^PUTRI^PERMATASARI^(KAMAR^:^AGC7^BED^A,^AGLONEMA C 7)	2023-01-15	F	2025-06-18	13:13:02	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.566786	\N	2026-01-10 01:30:23.566966	2026-01-10 01:30:23.566966
147	1.2.276.0.26.1.1.1.2.2025.204.45365.6616847	6fb3bea6-a061eed5-1ec292d3-b3562a1e-c4d3a23c		063220	Anjely	\N	F	2025-06-18	19:36:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.572012	\N	2026-01-10 01:30:23.57216	2026-01-10 01:30:23.572161
149	1.2.276.0.26.1.1.1.2.2025.205.40995.8181299	655b1e56-fca35e87-5c192b63-04df0294-a5f3505a		066180	Rina	\N	F	2025-06-19	18:23:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.581685	\N	2026-01-10 01:30:23.581855	2026-01-10 01:30:23.581856
151	1.2.826.0.1.3680043.8.498.12441115270711081212133936920069588578	45b45196-d2e2463f-4170084c-3487da6d-dff241dd	PR202506200002	067015	HARNANDA^DWI^TANZILA^SUBEKTI^(KAMAR^:^K0000081,^CRHYSANT A 2)	1993-05-11	M	2025-06-20	13:13:02	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.595977	\N	2026-01-10 01:30:23.596143	2026-01-10 01:30:23.596144
153	1.2.276.0.26.1.1.1.2.2025.206.43498.3276645	4e29cc2f-3bdea868-068ac689-a9644c5f-ee96348b		066704	Reni	\N	F	2025-06-20	19:04:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.600949	\N	2026-01-10 01:30:23.601098	2026-01-10 01:30:23.601098
155	1.2.276.0.26.1.1.1.2.2025.206.44640.1408099	652495d0-7c097d64-5d60aa64-1d67f03a-29435d50		066417	Monika	\N	F	2025-06-20	19:24:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.606058	\N	2026-01-10 01:30:23.606207	2026-01-10 01:30:23.606207
157	1.2.826.0.1.3680043.8.498.90750352193360141240318974881597913121	d1260a4f-3b9d5dfd-59a4efad-322ea3dc-24c0c648	PR202506210002	057142	ARSENIO^NATHAN^FADLI^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	2021-11-11	M	2025-06-21	13:13:01	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:23.615	2026-01-10 01:30:23.617356	2026-01-10 01:30:23.615187	2026-01-10 01:30:23.728915
159	1.2.276.0.26.1.1.1.2.2025.209.35331.5636064	02149a9f-74bc2ef0-5f089c26-2e734259-737fad6e		054574	Esti Rahayu	1987-11-01	F	2025-06-23	16:48:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.749483	\N	2026-01-10 01:30:23.749761	2026-01-10 01:30:23.749762
161	1.2.276.0.26.1.1.1.2.2025.209.7229.981957	08fbb7cf-c337b17e-3dbae8c7-bda8ac9b-eaafcb2c		044190	Lita Fiana	\N	F	2025-06-23	09:00:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.755847	\N	2026-01-10 01:30:23.756096	2026-01-10 01:30:23.756097
163	1.2.276.0.26.1.1.1.2.2025.209.8145.4978608	241bd69a-67ea9219-774c8ad0-fb1e134a-cdd6e2cd		060789	Nina	\N	F	2025-06-23	09:15:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.761119	\N	2026-01-10 01:30:23.761273	2026-01-10 01:30:23.761274
165	1.2.276.0.26.1.1.1.2.2025.209.35158.3069950	5050f8ca-33684436-27388252-e7be0afa-e7015e1d		043393	Siti Khotimah	\N	F	2025-06-23	16:45:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.766092	\N	2026-01-10 01:30:23.766243	2026-01-10 01:30:23.766244
167	1.2.826.0.1.3680043.8.498.36522462154361320075594899188030707469	67b43e7a-41bf362e-341cdb38-629fc533-c0d0790c	PR202506230004	054109	SASMAKA^GANENDRA^FARRAND^^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	2022-11-22	M	2025-06-23	13:13:01	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.770903	\N	2026-01-10 01:30:23.771053	2026-01-10 01:30:23.771054
169	1.2.276.0.26.1.1.1.2.2025.210.35828.8311620	09da014e-2b62b01c-6ed961fd-0e66a765-88f8c4bc		062708	Retno	\N	F	2025-06-24	16:57:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.792807	\N	2026-01-10 01:30:23.793098	2026-01-10 01:30:23.793098
171	1.2.276.0.26.1.1.1.2.2025.210.28744.8321671	1514d456-bbb571d8-8b2cf0bb-e17c7c06-c2137f56		067043	Hana Kamila	2020-03-14	F	2025-06-24	14:59:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.798866	\N	2026-01-10 01:30:23.799071	2026-01-10 01:30:23.799072
173	1.2.276.0.26.1.1.1.2.2025.210.47022.4972493	547dd98c-8e60b1a0-b6824728-f7f2413a-941a4a69		063323	YUSRI	\N	F	2025-06-24	20:03:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.804052	\N	2026-01-10 01:30:23.804208	2026-01-10 01:30:23.804208
175	1.2.276.0.26.1.1.1.2.2025.210.36591.8028092	5cba6457-6cd9ea5f-8e52a9bc-e07c105f-989009a0		062768	MA,RIFAH	\N	F	2025-06-24	17:09:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.809046	\N	2026-01-10 01:30:23.809198	2026-01-10 01:30:23.809198
177	1.2.826.0.1.3680043.8.498.35985342246959234472519679541936753557	8f6d8c14-41e177f1-b34b349a-cbcdef68-408c2acd	PR202506240005	067049	BAYI^NYONYA^UMI^HANI^(POLI^:^KLINIK^OBGYN)	2025-06-23	F	2025-06-24	13:13:00	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.814035	\N	2026-01-10 01:30:23.814193	2026-01-10 01:30:23.814193
179	1.2.826.0.1.3680043.8.498.85102609095537512971678466283658284886	d8c51910-0676a6ca-b7550d36-7cf7c686-33f0edc4	PR202506240006	066574	RIFKI^ENDRA^SETIAWAN^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2024-01-24	M	2025-06-24	13:13:00	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.820003	\N	2026-01-10 01:30:23.820174	2026-01-10 01:30:23.820175
181	1.2.826.0.1.3680043.8.498.21905613759696720156048414026283528300	f5f116cc-1eb9fe2c-60b114fa-317bc8a0-3f1b8309	PR202506240001	067036	SURIP^(POLI^:^KLINIK^PENYAKIT^DALAM)	1953-11-01	F	2025-06-24	13:13:01	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.825568	\N	2026-01-10 01:30:23.825717	2026-01-10 01:30:23.825717
183	1.2.276.0.26.1.1.1.2.2025.211.6837.5832007	6bde75bf-88f92b5c-edea72c8-69fecc9a-e2763b52		065248	Ngismatul	\N	F	2025-06-25	08:53:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.835921	\N	2026-01-10 01:30:23.83615	2026-01-10 01:30:23.83615
185	1.2.276.0.26.1.1.1.2.2025.212.44670.809284	1b1ab456-dba8bc0f-e54ee6ec-2ba8a5e4-167cc285		050276	Mega Kelana	1998-03-24	F	2025-06-26	19:24:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.851767	\N	2026-01-10 01:30:23.851949	2026-01-10 01:30:23.851949
187	1.2.276.0.26.1.1.1.2.2025.212.9262.4455820	3abaf686-fbbc68f9-d78321d2-199a9fa0-5d0a685a		048821	Arsini	\N	F	2025-06-26	09:34:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.856905	\N	2026-01-10 01:30:23.857117	2026-01-10 01:30:23.857117
189	1.2.276.0.26.1.1.1.2.2025.212.8739.5598721	6da233bd-d5a18f45-79da0972-524a42e3-e42b5b90		049069	Rasiti	\N	F	2025-06-26	09:25:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.862203	\N	2026-01-10 01:30:23.862358	2026-01-10 01:30:23.862359
191	1.2.276.0.26.1.1.1.2.2025.213.46294.1851318	114dee97-fb34a19b-61dca9c7-0813186b-33dace83		067086	Sinta	\N	F	2025-06-27	19:51:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.872136	\N	2026-01-10 01:30:23.872356	2026-01-10 01:30:23.872357
193	1.2.276.0.26.1.1.1.2.2025.216.46174.1998533	01d126c7-5d7e7e5f-7ff1783f-62e7c5e5-3433e177		066984	NUR  NOVITA	\N	F	2025-06-30	19:49:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.893138	\N	2026-01-10 01:30:23.893419	2026-01-10 01:30:23.893419
195	1.2.276.0.26.1.1.1.2.2025.216.8250.6532913	215109f8-fa694421-d4c37b4f-a048de3b-121127d5		066930	Dewi Reswati	\N	F	2025-06-30	09:17:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.898928	\N	2026-01-10 01:30:23.899171	2026-01-10 01:30:23.899171
197	1.2.276.0.26.1.1.1.2.2025.216.8102.388435	2e010a5b-a50c1f0d-65833504-e631cec3-cb16e45d		060153	Suratmi	\N	F	2025-06-30	09:15:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.904465	\N	2026-01-10 01:30:23.904621	2026-01-10 01:30:23.904622
199	1.2.276.0.26.1.1.1.2.2025.216.9698.1941943	62b0ee7f-aaf46d22-3b2473c8-d08f2268-0bdbb1b3		024643	Paryati	\N	F	2025-06-30	09:41:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.910016	\N	2026-01-10 01:30:23.910183	2026-01-10 01:30:23.910184
201	1.2.276.0.26.1.1.1.2.2025.216.4975.1564925	673bea2b-90b71904-8f278dbb-4a1aeb68-7c64ec32		067100	Rodiyah	\N	F	2025-06-30	08:22:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.915277	\N	2026-01-10 01:30:23.91542	2026-01-10 01:30:23.915421
203	1.2.276.0.26.1.1.1.2.2025.216.40056.6534998	6a413799-a3985aa5-dbe4535f-4ff97d0a-1bfadfc6		066934	Siti Nurismah	\N	F	2025-06-30	18:07:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.920317	\N	2026-01-10 01:30:23.920517	2026-01-10 01:30:23.920518
150	1.2.276.0.26.1.1.1.2.2025.206.43998.5307754	21c5aaa5-7fd956dc-0718da0d-4a40181f-31b5b7c2		066442	Alif	\N	F	2025-06-20	19:13:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.593222	\N	2026-01-10 01:30:23.593429	2026-01-10 01:30:23.59343
152	1.2.276.0.26.1.1.1.2.2025.206.40973.1776926	4c1d4a31-aee73c90-555b6823-0ade2ff6-8524ad94		067020	Galuh Putri	1997-03-24	F	2025-06-20	18:22:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.598637	\N	2026-01-10 01:30:23.598778	2026-01-10 01:30:23.598778
154	1.2.276.0.26.1.1.1.2.2025.206.7992.4711377	5ee3ab26-029ad415-8f236211-d3d142ee-6e039e75		067017	Murtilah	\N	F	2025-06-20	09:13:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.603492	\N	2026-01-10 01:30:23.603642	2026-01-10 01:30:23.603642
156	1.2.826.0.1.3680043.8.498.40030183763243751990444629413507724694	fef0d497-50213842-43f366ab-41f04a8e-753f518b	PR202506200001	067008	AISYAH^KAMILA^SUPANDI^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2021-03-15	F	2025-06-20	13:13:02	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.608546	\N	2026-01-10 01:30:23.608696	2026-01-10 01:30:23.608696
158	1.2.826.0.1.3680043.8.498.86224590655673215727041948272638845015	fc9a61ba-50635bbd-80bae7f9-47e81a85-b040a058	PR202506210001	063277	MICHELLE^ALESHA^HUMAIRA^(KAMAR^:^AGC5^ISO^A,^AGLONEMA C 5)	2024-05-18	F	2025-06-21	13:13:01	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.733223	\N	2026-01-10 01:30:23.73348	2026-01-10 01:30:23.73348
160	1.2.826.0.1.3680043.8.498.43696694483374368352531477943897609770	05be6ee8-148d26e5-c0934e27-eb073944-6b1adbe5	PR202506230002	060189	MOZAMILLIA^CHIKA^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2008-12-20	F	2025-06-23	13:13:01	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.752663	\N	2026-01-10 01:30:23.752885	2026-01-10 01:30:23.752885
162	1.2.276.0.26.1.1.1.2.2025.209.5348.6321972	13c3a724-e125575e-eda9fe57-87499f1a-63076d95		066751	Halimah	\N	F	2025-06-23	08:29:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.758653	\N	2026-01-10 01:30:23.758819	2026-01-10 01:30:23.75882
164	1.2.276.0.26.1.1.1.2.2025.209.43563.7788445	27b6fe63-a9f88fb7-ff0cc883-b1a8f595-b6fd448a		067045	Nimas	\N	F	2025-06-23	19:06:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.763639	\N	2026-01-10 01:30:23.763797	2026-01-10 01:30:23.763797
166	1.2.276.0.26.1.1.1.2.2025.209.5845.3948502	5ca80de3-ac896a9c-0ceb3948-c1ec6bdb-77180be1		066602	Suzan	\N	F	2025-06-23	08:37:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.768491	\N	2026-01-10 01:30:23.768643	2026-01-10 01:30:23.768643
168	1.2.276.0.26.1.1.1.2.2025.209.43899.3145630	6936521a-0b466a30-4ae3ee61-fa2a8280-47fa8faf		018382	Kaminem	\N	F	2025-06-23	19:11:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.773784	\N	2026-01-10 01:30:23.773941	2026-01-10 01:30:23.773941
170	1.2.276.0.26.1.1.1.2.2025.210.8518.2047539	14cb6592-68c98234-cfd9ab9d-97d45ea9-e38e8532		064910	Windhi	\N	F	2025-06-24	09:21:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.795836	\N	2026-01-10 01:30:23.796102	2026-01-10 01:30:23.796103
172	1.2.276.0.26.1.1.1.2.2025.210.7965.5430754	37e042a9-29ab3d67-5762310e-ffb257de-2bd3309e		066746	Marni	\N	F	2025-06-24	09:12:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.801531	\N	2026-01-10 01:30:23.801689	2026-01-10 01:30:23.801689
174	1.2.276.0.26.1.1.1.2.2025.210.45480.3931743	561bb70c-fedd4e47-8918ed58-6981cfa7-9a2ea944		046817	Febi Irmawati	1992-02-27	F	2025-06-24	19:38:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.8065	\N	2026-01-10 01:30:23.80665	2026-01-10 01:30:23.806651
176	1.2.276.0.26.1.1.1.2.2025.210.35261.5139780	6afe1dae-d65796e5-f08832e7-af47f173-70835d0f		038058	Hetty Setyani	1975-04-01	F	2025-06-24	16:47:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.811659	\N	2026-01-10 01:30:23.811808	2026-01-10 01:30:23.811808
178	1.2.826.0.1.3680043.8.498.95508535690879112469411348004428076235	a59b4073-ab20f2b1-79450d00-8fbbaffc-664e172a	PR202506240004	067043	HANA^KAMILA^SAYEKTI^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	2020-03-14	F	2025-06-24	13:13:00	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.816902	\N	2026-01-10 01:30:23.817128	2026-01-10 01:30:23.817129
180	1.2.826.0.1.3680043.8.498.43721524869667927060202054406062301114	dacb1599-db6e6526-befc8b73-ee466d5f-0f0a8c72	PR202506240002	053092	SALSABILA^BINTA^AQILA^(KAMAR^:^K0000081,^CRHYSANT A 2)	2020-03-03	F	2025-06-24	13:13:01	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.822716	\N	2026-01-10 01:30:23.822868	2026-01-10 01:30:23.822868
182	1.2.276.0.26.1.1.1.2.2025.211.6419.7502998	6067fd22-e1fd7162-101e4e03-307fc5ef-5909819b		059046	Widi	\N	F	2025-06-25	08:46:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.83289	\N	2026-01-10 01:30:23.833159	2026-01-10 01:30:23.83316
184	1.2.276.0.26.1.1.1.2.2025.212.41176.6378396	06423caa-c7964df6-e2c89bcd-20035263-af229b9d		024766	Ayu Nirmala	\N	F	2025-06-26	18:26:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.848863	\N	2026-01-10 01:30:23.849145	2026-01-10 01:30:23.849145
186	1.2.276.0.26.1.1.1.2.2025.212.7580.6455208	2dc690e4-ec232070-88234c86-df1dfe4b-7862c53d		010040	Wahyu Apriyani	\N	F	2025-06-26	09:06:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.854311	\N	2026-01-10 01:30:23.854463	2026-01-10 01:30:23.854464
188	1.2.276.0.26.1.1.1.2.2025.212.38396.6881260	6285217c-529ecaa2-067ccd34-2690432d-abdf324c		018778	Zulfa	1996-09-22	F	2025-06-26	17:39:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.859668	\N	2026-01-10 01:30:23.859851	2026-01-10 01:30:23.859852
190	1.2.826.0.1.3680043.8.498.92009845539229000438692310500581477962	724e5e70-17349c7a-a494468b-6aec3757-50d38ee2	PR202506260001	067062	ZARINA^FAUZIYAH^YUMNA^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2021-12-05	F	2025-06-26	13:13:00	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.864773	\N	2026-01-10 01:30:23.864921	2026-01-10 01:30:23.864922
192	1.2.276.0.26.1.1.1.2.2025.213.37558.4839816	47c333d5-088f9c28-12413ba8-9e0e5686-dced7a4c		063535	Septi	\N	F	2025-06-27	17:25:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.874924	\N	2026-01-10 01:30:23.87513	2026-01-10 01:30:23.875131
194	1.2.826.0.1.3680043.8.498.98077029879886347764930622650752807324	12cb715d-5a1de6af-f66a7133-e25c7d5b-9c2ccc96	PR202506300001	067100	RODIYAH^(KAMAR^:^ROSE6^BED^A,^ROSEMARY^6)	1969-09-22	F	2025-06-30	13:13:00	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.895963	\N	2026-01-10 01:30:23.896171	2026-01-10 01:30:23.896172
196	1.2.276.0.26.1.1.1.2.2025.216.9354.6940170	27635a8b-4052b531-7b630454-3cb6d27e-facab9be		055369	Eni Kurniasih	\N	F	2025-06-30	09:35:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.901856	\N	2026-01-10 01:30:23.902033	2026-01-10 01:30:23.902033
198	1.2.276.0.26.1.1.1.2.2025.216.43152.7438084	39ea3d3b-a8bb537d-4618f684-1af92838-f6e3e143		067107	Farida Nurhidayati	\N	F	2025-06-30	18:59:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.906997	\N	2026-01-10 01:30:23.907292	2026-01-10 01:30:23.907293
200	1.2.276.0.26.1.1.1.2.2025.216.6519.2488499	66f29873-e6ddd851-889c220b-0d0ec1e3-0a054c03		026334	Dina Mardianti	\N	F	2025-06-30	08:48:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.912776	\N	2026-01-10 01:30:23.912925	2026-01-10 01:30:23.912926
202	1.2.276.0.26.1.1.1.2.2025.216.41720.6290465	6751d600-0ae1946d-7fafbd5e-a19da049-e68a8418		062635	Katarina Sulistyawati	1980-11-02	F	2025-06-30	18:35:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.917523	\N	2026-01-10 01:30:23.917698	2026-01-10 01:30:23.917699
204	1.2.276.0.26.1.1.1.2.2025.218.40980.4779779	02ab745c-a3266f8d-387b878c-0516de59-c1202b63		055322	Wulan Safitri	\N	F	2025-07-01	18:23:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.930128	\N	2026-01-10 01:30:23.930367	2026-01-10 01:30:23.930368
206	1.2.276.0.26.1.1.1.2.2025.218.45919.7646533	1ed62ee5-18f11850-0b506d26-7fc89e19-a6ef05a0		057309	Devi Inganatul	\N	F	2025-07-01	19:45:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.936234	\N	2026-01-10 01:30:23.93639	2026-01-10 01:30:23.936391
208	1.2.276.0.26.1.1.1.2.2025.219.7552.1474444	39fdc204-f71d4cd0-2d65a474-69ee841d-3588366a		064086	ANGGUN	\N	F	2025-07-02	09:05:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.948017	\N	2026-01-10 01:30:23.948294	2026-01-10 01:30:23.948295
210	1.2.276.0.26.1.1.1.2.2025.219.40606.6090150	61317f16-3ce418b9-b503be05-bde8aa4d-2d7ff84e		067124	DINAR JIHAN L	1999-05-27	F	2025-07-02	18:16:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.953591	\N	2026-01-10 01:30:23.953741	2026-01-10 01:30:23.953741
212	1.2.276.0.26.1.1.1.2.2025.220.41017.5668689	06132e2f-84582b47-9e436ae2-305bd009-ad95322b		066805	Umi Hani	\N	F	2025-07-03	18:23:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.970716	\N	2026-01-10 01:30:23.970998	2026-01-10 01:30:23.970998
214	1.2.276.0.26.1.1.1.2.2025.220.46677.5070751	1039c12c-55881015-ce7e4bc5-c180c241-f9513798		067141	Anah Sutian	1983-07-17	F	2025-07-03	19:57:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.976508	\N	2026-01-10 01:30:23.976657	2026-01-10 01:30:23.976658
205	1.2.276.0.26.1.1.1.2.2025.218.38219.2282473	078e9d19-919d1b50-27db9dad-1d1798d7-5944ccee		067111	Romiati	\N	F	2025-07-01	17:36:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.933639	\N	2026-01-10 01:30:23.933838	2026-01-10 01:30:23.933839
207	1.2.276.0.26.1.1.1.2.2025.218.6142.3767745	2f26049d-d58ea55f-ac004006-5a62e462-387f6d69		043172	Sunarti	\N	F	2025-07-01	08:42:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.938936	\N	2026-01-10 01:30:23.939119	2026-01-10 01:30:23.93912
209	1.2.276.0.26.1.1.1.2.2025.219.41606.32557	4cef002d-1444c7b3-f091984f-54c7e6e5-4ae76668		015277	SULASTRI	\N	F	2025-07-02	18:33:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.951101	\N	2026-01-10 01:30:23.951277	2026-01-10 01:30:23.951277
211	1.2.276.0.26.1.1.1.2.2025.219.8461.4718397	7137536b-0a58f9ea-b3711b8c-634e1ebd-60e4ff2b		067114	YUNI	\N	F	2025-07-02	09:21:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.956207	\N	2026-01-10 01:30:23.956359	2026-01-10 01:30:23.95636
213	1.2.276.0.26.1.1.1.2.2025.220.40150.6504016	0ccb7695-d19cf57b-8f0aa3ff-4a5e0af6-4d7a2e8a		039942	Dwi	\N	F	2025-07-03	18:09:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.973783	\N	2026-01-10 01:30:23.973967	2026-01-10 01:30:23.973967
215	1.2.276.0.26.1.1.1.2.2025.220.38532.2211734	2e4db681-53651133-ac787bb7-e81cae41-23e57fe0		067137	Intan	\N	F	2025-07-03	17:42:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.978947	\N	2026-01-10 01:30:23.979108	2026-01-10 01:30:23.979109
217	1.2.276.0.26.1.1.1.2.2025.220.10723.2096126	384c18b5-454557f2-067cb487-9f3d99eb-04262e39		064910	Windhi	\N	F	2025-07-03	09:58:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.984677	\N	2026-01-10 01:30:23.984887	2026-01-10 01:30:23.984888
219	1.2.276.0.26.1.1.1.2.2025.220.46553.8353419	55f39ada-81b21ef3-f511760e-0bd42749-3ce31b1a		049302	Sureni	\N	F	2025-07-03	19:55:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.989595	\N	2026-01-10 01:30:23.989759	2026-01-10 01:30:23.98976
221	1.2.276.0.26.1.1.1.2.2025.221.45200.5225207	04537d32-115bde5e-33f6b5c4-31abfb22-d73649ac		067021	Eka Fitria Nur Hasanah	1993-03-26	F	2025-07-04	19:33:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.007368	\N	2026-01-10 01:30:24.007646	2026-01-10 01:30:24.007647
223	1.2.276.0.26.1.1.1.2.2025.221.47360.5832217	10d821ef-98e911a6-c5f31cf7-aff3b195-619e1d2b		065086	HIKMATUSSANGADAH	\N	F	2025-07-04	20:09:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.012828	\N	2026-01-10 01:30:24.012977	2026-01-10 01:30:24.012977
225	1.2.276.0.26.1.1.1.2.2025.221.48236.1990619	37d4a9eb-967fdd97-54bb4358-3e15c720-88b8fa3c		067156	ROBIYANTI	\N	F	2025-07-04	20:23:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.017728	\N	2026-01-10 01:30:24.017867	2026-01-10 01:30:24.017867
227	1.2.276.0.26.1.1.1.2.2025.221.38585.570503	47d97720-7c08be01-ac261517-972db0f4-0626aa66		023147	MELINDA	\N	F	2025-07-04	17:43:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.022816	\N	2026-01-10 01:30:24.023026	2026-01-10 01:30:24.023027
229	1.2.276.0.26.1.1.1.2.2025.221.42912.4115828	66e063d2-87f6d610-ff8acda7-84fa661a-22cb44f3		067155	MUJIATI	\N	F	2025-07-04	18:55:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.028139	\N	2026-01-10 01:30:24.028293	2026-01-10 01:30:24.028293
231	1.2.826.0.1.3680043.8.498.38958223163937366415440677857944523071	ceb209d1-851f461d-a254073e-a321b0e1-ce7139e7	PR202507050001	067154	SUYANTI^(KAMAR^:^ROSE1^BED^A,^ROSEMARY^1)	1987-09-01	F	2025-07-05	13:13:00	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.036485	\N	2026-01-10 01:30:24.036719	2026-01-10 01:30:24.03672
233	1.2.276.0.26.1.1.1.2.2025.224.44062.1404234	0a871e0d-7a09be2a-9a4b6e7a-fa550390-fdecf950		066621	Tri Yuhanda	1994-04-27	F	2025-07-07	19:14:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.058087	\N	2026-01-10 01:30:24.058271	2026-01-10 01:30:24.058272
235	1.2.276.0.26.1.1.1.2.2025.224.48255.7491108	20b6ec45-6281a7d9-c58eecd5-5b482d6c-8e71dab2		034187	Anis Supriani	2001-03-25	F	2025-07-07	20:24:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.063271	\N	2026-01-10 01:30:24.063418	2026-01-10 01:30:24.063419
237	1.2.826.0.1.3680043.8.498.13022047560103811305508452814789083310	29b76c05-842be91a-44de69d4-307f6fa2-776e644a	PR202507070001	042018	ALESHA^KHAIRUNNISA^(KAMAR^:^K0000081,^CRHYSANT A 2)	2020-02-24	F	2025-07-07	13:12:59	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.068859	\N	2026-01-10 01:30:24.06902	2026-01-10 01:30:24.069021
239	1.2.276.0.26.1.1.1.2.2025.224.41072.6321303	2c4610e3-b3a2ba45-f0eda93c-dc33e655-3da7a825		066856	Lintang	\N	F	2025-07-07	18:24:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.073704	\N	2026-01-10 01:30:24.073844	2026-01-10 01:30:24.073844
241	1.2.276.0.26.1.1.1.2.2025.224.46395.6127224	3936b82f-2e1cec76-87423063-c6222f60-43852f33		066881	Afnah	2002-06-07	F	2025-07-07	19:53:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.079254	\N	2026-01-10 01:30:24.0794	2026-01-10 01:30:24.0794
243	1.2.276.0.26.1.1.1.2.2025.224.40308.7552912	5d74ca2d-c20d22a9-edc570a1-476e4ab8-64b147d7		066619	Nasiti	\N	F	2025-07-07	18:11:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.084373	\N	2026-01-10 01:30:24.084547	2026-01-10 01:30:24.084547
245	1.2.826.0.1.3680043.8.498.47789625486991923610954597432974433293	042427d0-fbf66dfb-82579729-6da76465-35666640	PR202507080002	067178	ARKANZA^MANDALA^SAKTI^(KAMAR^:^AGB^BED^7,^AGLONEMA^B)	2025-01-22	M	2025-07-08	13:12:59	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.104484	\N	2026-01-10 01:30:24.104716	2026-01-10 01:30:24.104716
247	1.2.276.0.26.1.1.1.2.2025.225.45522.25926	0a988356-969afedc-daddd054-928ec39f-22b95fec		065232	LILIES NOVITA	1999-11-09	F	2025-07-08	19:38:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.110772	\N	2026-01-10 01:30:24.111107	2026-01-10 01:30:24.111108
249	1.2.276.0.26.1.1.1.2.2025.225.6450.4259592	29eef2ec-6880fecd-83324103-59816cf0-5fbf9eb3		051064	Maryam	\N	F	2025-07-08	08:47:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.117426	\N	2026-01-10 01:30:24.117665	2026-01-10 01:30:24.117666
251	1.2.276.0.26.1.1.1.2.2025.225.43393.1463787	41c1c07d-2a3d839a-bce1c3e4-94cf1b0d-97f31ab5		06014	KIKI	\N	F	2025-07-08	19:03:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.122571	\N	2026-01-10 01:30:24.122712	2026-01-10 01:30:24.122712
253	1.2.276.0.26.1.1.1.2.2025.225.42666.294811	47105a00-3d1861c6-cf495014-5119ec79-56946f64		067176	TRIANA	\N	F	2025-07-08	18:51:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.127653	\N	2026-01-10 01:30:24.127798	2026-01-10 01:30:24.127798
255	1.2.276.0.26.1.1.1.2.2025.225.45697.7469401	688c434c-d337908b-64f92bf1-78d0cd9b-e1ccb2f3		067180	ZIANA WALIDAH	\N	F	2025-07-08	19:41:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.132462	\N	2026-01-10 01:30:24.132605	2026-01-10 01:30:24.132606
257	1.2.826.0.1.3680043.8.498.14544045612488213280760260509124602838	061736c4-64f59ef3-e316846c-3cd1e1f8-992bd1b4	PR202507090007	067184	SUDARTI^(KAMAR^:^AGB^BED^3,^AGLONEMA^B)	1959-09-20	F	2025-07-09	13:12:59	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.149648	\N	2026-01-10 01:30:24.149892	2026-01-10 01:30:24.149893
259	1.2.276.0.26.1.1.1.2.2025.226.40693.6930358	1e81dd01-d45f9160-8ba7ed05-fbc5887d-86c4e9a7		067194	Laela	\N	F	2025-07-09	18:18:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.155209	\N	2026-01-10 01:30:24.155352	2026-01-10 01:30:24.155353
261	1.2.276.0.26.1.1.1.2.2025.226.40192.7563239	31d5586a-fa8474a3-43127613-b56e6d1c-853ffcd3		062708	Retno	\N	F	2025-07-09	18:09:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.160034	\N	2026-01-10 01:30:24.160182	2026-01-10 01:30:24.160182
263	1.2.276.0.26.1.1.1.2.2025.226.45288.7301787	5d8e56bd-deb9c6d7-ad21fad4-d53dd1ae-1e6dba6b		067196	Karmiah	\N	F	2025-07-09	19:34:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.165016	\N	2026-01-10 01:30:24.165167	2026-01-10 01:30:24.165168
265	1.2.826.0.1.3680043.8.498.52744473472206637585136407024923797115	999b76b7-d7808f07-7c32284e-59d02a21-c255f6d4	PR202507090006	067159	MUHAMMAD^HAFIDZ^AKBAR^ALFIANSYAH^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2018-01-14	M	2025-07-09	13:12:59	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.170249	\N	2026-01-10 01:30:24.17041	2026-01-10 01:30:24.170411
267	1.2.276.0.26.1.1.1.2.2025.227.40855.6519665	165a4f46-a280b7d2-7e3e57fe-f3331830-01abc2dc		017180	Tasiyem	\N	F	2025-07-10	18:20:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.186434	\N	2026-01-10 01:30:24.18668	2026-01-10 01:30:24.186681
269	1.2.276.0.26.1.1.1.2.2025.227.46288.7503689	42d72fda-6c49f970-43e0a507-8587a89a-e6e4b599		55324	Agustin	\N	F	2025-07-10	19:51:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.191754	\N	2026-01-10 01:30:24.191899	2026-01-10 01:30:24.1919
271	1.2.276.0.26.1.1.1.2.2025.227.42519.89761	62029919-65e51911-cef1064f-6be58a9d-b0662249		067007	Tanti	1990-07-04	F	2025-07-10	18:48:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.196509	\N	2026-01-10 01:30:24.196651	2026-01-10 01:30:24.196651
216	1.2.276.0.26.1.1.1.2.2025.220.6062.2641733	2eb9fe91-2562c39e-8e146c0b-198e99e8-1b2b91b5		066568	Gayantri	\N	F	2025-07-03	08:41:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.981636	\N	2026-01-10 01:30:23.981875	2026-01-10 01:30:23.981876
218	1.2.276.0.26.1.1.1.2.2025.220.5410.4250071	4fa5ae46-aa74d1fc-d1ad6eb5-fbc8eba6-649127d9		067130	Satiwen	\N	F	2025-07-03	08:30:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.987315	\N	2026-01-10 01:30:23.987475	2026-01-10 01:30:23.987476
220	1.2.826.0.1.3680043.8.498.60952500175516322324910104358290182983	d7b8d3bb-4a53ef80-d9c7c196-6f1a2ede-31ef9539	PR202507030001	067130	SATIWEN^(KAMAR^:^AGD^BED^B,^AGLONEMA^D)	1950-03-05	F	2025-07-03	13:13:00	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:23.991818	\N	2026-01-10 01:30:23.991961	2026-01-10 01:30:23.991961
222	1.2.276.0.26.1.1.1.2.2025.221.47187.1802163	0743ca10-e3d42e0c-433b7f15-82f209b3-cda40eff		035542	ALKHOLISOH	\N	F	2025-07-04	20:06:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.010519	\N	2026-01-10 01:30:24.010701	2026-01-10 01:30:24.010701
224	1.2.276.0.26.1.1.1.2.2025.221.39394.6710717	20ed6db6-e6d0e65c-e83815f7-ac41c935-0fa4fc48		051085	LAELINATUL	\N	F	2025-07-04	17:56:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.01544	\N	2026-01-10 01:30:24.015583	2026-01-10 01:30:24.015583
226	1.2.276.0.26.1.1.1.2.2025.221.6866.147343	42388170-d44a9a04-ce9df0f7-5e32d739-df7e80a9		065133	Dhemonik	\N	F	2025-07-04	08:54:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.020244	\N	2026-01-10 01:30:24.020386	2026-01-10 01:30:24.020386
228	1.2.276.0.26.1.1.1.2.2025.221.5951.4314200	661cbf72-5a32d4ff-629d0dcb-bc0e4a92-a4468f31		065930	Waitem	\N	F	2025-07-04	08:39:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.025621	\N	2026-01-10 01:30:24.025798	2026-01-10 01:30:24.025799
230	1.2.276.0.26.1.1.1.2.2025.221.42740.3038829	6773abe4-d96ae897-53fcc914-d00870af-d93b8d2f		063810	SUNARTI	\N	F	2025-07-04	18:52:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.030687	\N	2026-01-10 01:30:24.030832	2026-01-10 01:30:24.030832
232	1.2.276.0.26.1.1.1.2.2025.224.35330.5859108	0a7d660e-5d1f40c4-7082404b-6d1405ae-2656ff64		067165	Wulan Windiasari	2008-08-05	F	2025-07-07	16:48:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.05497	\N	2026-01-10 01:30:24.055258	2026-01-10 01:30:24.055259
234	1.2.276.0.26.1.1.1.2.2025.224.42548.3227623	199f6f5d-ac809e24-60a8ca5c-28e3a6b2-633bca22		067140	Berliana	\N	F	2025-07-07	18:49:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.060664	\N	2026-01-10 01:30:24.060813	2026-01-10 01:30:24.060813
236	1.2.276.0.26.1.1.1.2.2025.224.40902.2684925	26ead01d-24362815-f8c35dd7-b68cad2d-759dc374		027617	Rin Maharani	\N	F	2025-07-07	18:21:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.066034	\N	2026-01-10 01:30:24.066248	2026-01-10 01:30:24.066248
238	1.2.276.0.26.1.1.1.2.2025.224.8446.2938846	2c2dc946-f248b749-122d8daa-b975fd42-5ad8b451		065791	Leila Febriani	\N	F	2025-07-07	09:20:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.071357	\N	2026-01-10 01:30:24.071501	2026-01-10 01:30:24.071501
240	1.2.276.0.26.1.1.1.2.2025.224.9411.5586590	31d84910-95f6e689-9776450a-b0291191-86a63fc5		041100	Yusminah	\N	F	2025-07-07	09:36:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.076481	\N	2026-01-10 01:30:24.076626	2026-01-10 01:30:24.076626
242	1.2.276.0.26.1.1.1.2.2025.224.3355.360265	599c30b1-795d3bbd-b0598b1a-4b79300f-d3770aac		067162	Sairoh	\N	F	2025-07-07	07:55:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.081686	\N	2026-01-10 01:30:24.081828	2026-01-10 01:30:24.081828
244	1.2.276.0.26.1.1.1.2.2025.224.39598.6602259	6af995d9-440d9311-5004f68d-02bfb303-ef4784aa		065915	Ulfa Nur Delima	1998-02-02	F	2025-07-07	17:59:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.086936	\N	2026-01-10 01:30:24.087141	2026-01-10 01:30:24.087142
246	1.2.276.0.26.1.1.1.2.2025.225.5250.7352410	05cc08ba-ac0b23b8-35958b50-9b2e55e9-56e1dfff		067172	Siti	\N	F	2025-07-08	08:27:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.10741	\N	2026-01-10 01:30:24.10757	2026-01-10 01:30:24.107571
248	1.2.276.0.26.1.1.1.2.2025.225.47141.5799745	1319005b-ee4cfd42-25617465-26010510-7beb4e3a		004858	MARATUN	\N	F	2025-07-08	20:05:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.11421	\N	2026-01-10 01:30:24.114527	2026-01-10 01:30:24.114527
250	1.2.276.0.26.1.1.1.2.2025.225.5788.4251176	3b68b83e-624bd1b8-1a00951d-a464a6ce-62498793		67173	Widi	\N	F	2025-07-08	08:36:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.120134	\N	2026-01-10 01:30:24.120284	2026-01-10 01:30:24.120285
252	1.2.276.0.26.1.1.1.2.2025.225.43137.5831233	44886dce-537a2c4e-8d69ffbb-5a226f73-cfc7dedc		066993	Anggiza	\N	F	2025-07-08	18:58:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.125031	\N	2026-01-10 01:30:24.125185	2026-01-10 01:30:24.125186
254	1.2.276.0.26.1.1.1.2.2025.225.46239.5435289	5581f8ed-1c9c009a-61c53422-b0a69125-9b6a066f		058145	DWI WAHYUNI	\N	F	2025-07-08	19:50:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.130084	\N	2026-01-10 01:30:24.130225	2026-01-10 01:30:24.130226
256	1.2.826.0.1.3680043.8.498.36621835160995382399142526848114674034	6bd800a3-e32e6b92-7023ec44-29df5731-6fb9dd5d	PR202507080001	067174	AZ^ZAHRA^NAVRATILOVA^SETIAWAN^(KAMAR^:^AGC2^BED^A,^AGLONEMA^C^2)	2020-03-02	F	2025-07-08	13:12:59	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.134938	\N	2026-01-10 01:30:24.135087	2026-01-10 01:30:24.135088
258	1.2.276.0.26.1.1.1.2.2025.226.41624.3923862	077a7785-8a6fc37d-c7985101-d0d77210-48aca536		067195	Widianingsih	\N	F	2025-07-09	18:33:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.152816	\N	2026-01-10 01:30:24.152976	2026-01-10 01:30:24.152977
260	1.2.276.0.26.1.1.1.2.2025.226.41092.3899292	2507550d-0714a6d5-df1a2f6b-57c8fb58-0879c210		025525	Warinten	\N	F	2025-07-09	18:24:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.157592	\N	2026-01-10 01:30:24.157733	2026-01-10 01:30:24.157733
262	1.2.276.0.26.1.1.1.2.2025.226.47779.5569474	4121d299-deec665f-76c2ecd1-832991c8-9b6fbf79		067197	Lusi Tri	\N	F	2025-07-09	20:16:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.162603	\N	2026-01-10 01:30:24.162746	2026-01-10 01:30:24.162747
264	1.2.276.0.26.1.1.1.2.2025.226.5787.1097603	6ea67a9b-9881d932-24b3af73-053a5c56-badbaaf1		067185	Della Pungki Novalin	\N	F	2025-07-09	08:36:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.167487	\N	2026-01-10 01:30:24.167644	2026-01-10 01:30:24.167644
266	1.2.276.0.26.1.1.1.2.2025.227.40650.308632	097beedb-753e1956-c178766c-b2f59859-517c6c2d		000232	Sumiyati	\N	F	2025-07-10	18:17:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.183287	\N	2026-01-10 01:30:24.183512	2026-01-10 01:30:24.183512
268	1.2.276.0.26.1.1.1.2.2025.227.40259.6814508	38a7066a-1f55f1ff-751f1615-691d93f3-1ab7b520		066934	Siti Nurismah	\N	F	2025-07-10	18:10:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.189263	\N	2026-01-10 01:30:24.189441	2026-01-10 01:30:24.189442
270	1.2.276.0.26.1.1.1.2.2025.227.38699.2281434	495bd6b3-11e11e48-f9042390-150f75e1-7529c627		067077	Nindia	\N	F	2025-07-10	17:44:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.194315	\N	2026-01-10 01:30:24.194458	2026-01-10 01:30:24.194458
272	1.2.826.0.1.3680043.8.498.12614988673520662282408745491184617765	9fae8e21-a8539d8a-42a61d74-5a157290-573539bc	PR202507100001	067192	SURIP^LESTARI^(KAMAR^:^K0000081,^CRHYSANT A 2)	1979-03-09	F	2025-07-10	13:12:59	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.198989	\N	2026-01-10 01:30:24.199143	2026-01-10 01:30:24.199143
274	1.2.276.0.26.1.1.1.2.2025.228.4724.1539356	0d261cb7-f3270cc0-cf39c2ef-1eea106c-bdc59a24		066736	Eling Tri W	\N	F	2025-07-11	08:18:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.216571	\N	2026-01-10 01:30:24.216736	2026-01-10 01:30:24.216736
276	1.2.276.0.26.1.1.1.2.2025.228.8525.4714138	146590b4-4d26222e-a213f762-4948f5ff-3f6a7c2f		066659	Naryati	\N	F	2025-07-11	09:22:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.221628	\N	2026-01-10 01:30:24.22177	2026-01-10 01:30:24.22177
278	1.2.276.0.26.1.1.1.2.2025.228.47005.98017	1f761039-cda0ee4f-451536fe-68e62d9c-da300707		066417	Monika	2001-06-03	F	2025-07-11	20:03:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.226632	\N	2026-01-10 01:30:24.226781	2026-01-10 01:30:24.226781
280	1.2.276.0.26.1.1.1.2.2025.228.45572.5992126	357fd9c6-932c250e-27827451-0d5a1274-f3421919		066248	Muna Inartika	\N	F	2025-07-11	19:39:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.23159	\N	2026-01-10 01:30:24.231734	2026-01-10 01:30:24.231734
282	1.2.826.0.1.3680043.8.498.98702533398682986311981206362644554272	702acc54-9f58108f-9ef86112-3a81f9bf-413ac1b4	PR202507110001	055457	MUHAMMAD^GHAISAN^ALBIFARDZAN^(POLI^:^KLINIK^ANAK)	2017-11-27	M	2025-07-11	13:12:59	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.236541	\N	2026-01-10 01:30:24.236685	2026-01-10 01:30:24.236685
284	1.2.276.0.26.1.1.1.2.2025.231.42415.1703494	02293593-6512b044-c2babc4c-406f96e3-67fc672d		066320	ESTI	\N	F	2025-07-14	18:46:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.260933	\N	2026-01-10 01:30:24.261105	2026-01-10 01:30:24.261105
273	1.2.276.0.26.1.1.1.2.2025.228.39458.6946106	01829359-0a29a789-8db48496-fe3d99a1-505632a3		035218	April	\N	F	2025-07-11	17:57:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.213704	\N	2026-01-10 01:30:24.213935	2026-01-10 01:30:24.213935
275	1.2.276.0.26.1.1.1.2.2025.228.43409.7634604	14041cbb-f385a27e-30150e8b-d81ca86c-a08cfb89		059177	Aisa Tri Rohmah	1998-04-21	F	2025-07-11	19:03:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.219069	\N	2026-01-10 01:30:24.219221	2026-01-10 01:30:24.219222
277	1.2.276.0.26.1.1.1.2.2025.228.36771.7765386	1e682f31-527f4b0d-8d007544-d91679ce-dc93748b		015043	Nur Atikah	\N	F	2025-07-11	17:12:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.224058	\N	2026-01-10 01:30:24.224221	2026-01-10 01:30:24.224221
279	1.2.276.0.26.1.1.1.2.2025.228.48725.5090825	32988834-e61c41ba-e18957f5-4d0b4cf3-5c8840e0		067222	Fitriana	\N	F	2025-07-11	20:32:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.229003	\N	2026-01-10 01:30:24.229163	2026-01-10 01:30:24.229163
281	1.2.276.0.26.1.1.1.2.2025.228.48451.4813420	6c6fc0f3-bda70fbf-2edc14ad-ed9b10b8-48e93b30		067221	Ayu	\N	F	2025-07-11	20:27:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.234026	\N	2026-01-10 01:30:24.234181	2026-01-10 01:30:24.234182
283	1.2.276.0.26.1.1.1.2.2025.231.40795.2185158	01a20d39-2070fcd5-d3af200c-80704d68-2c669be1		009528	Septi Riyani	\N	F	2025-07-14	18:19:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.257794	\N	2026-01-10 01:30:24.258052	2026-01-10 01:30:24.258052
285	1.2.276.0.26.1.1.1.2.2025.231.7380.7061436	11ace66c-70af8670-4ee99fdf-ae53f5d7-6bd814e9		067229	Cytra	\N	F	2025-07-14	09:03:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.263445	\N	2026-01-10 01:30:24.263587	2026-01-10 01:30:24.263587
287	1.2.276.0.26.1.1.1.2.2025.231.41980.6586029	1c6178c5-1b81840c-15a645fa-3128a37f-fe5bed65		067233	Umi Rohayati	\N	F	2025-07-14	18:39:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.268409	\N	2026-01-10 01:30:24.268553	2026-01-10 01:30:24.268554
289	1.2.276.0.26.1.1.1.2.2025.231.44282.6815051	280e1cc3-e84e0f41-0f41709b-46a0db64-e3257cc1		067234	Citra Rosadi	\N	F	2025-07-14	19:18:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.273757	\N	2026-01-10 01:30:24.27391	2026-01-10 01:30:24.273911
291	1.2.276.0.26.1.1.1.2.2025.231.47181.6122900	6090606a-b88c0941-6cadd570-d4a93a15-ced9aabb		067236	Ayuning Tyas	\N	F	2025-07-14	20:06:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.279461	\N	2026-01-10 01:30:24.279639	2026-01-10 01:30:24.279639
293	1.2.826.0.1.3680043.8.498.22360867987650750443661506193196656226	6577d620-18c2c256-fdeea377-1c92a76e-5e24a6e9	PR202507140002	067224	SUGIYONO^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	1984-03-05	M	2025-07-14	13:12:59	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.285247	\N	2026-01-10 01:30:24.285427	2026-01-10 01:30:24.285427
295	1.2.276.0.26.1.1.1.2.2025.231.26853.6387765	6bdf8a96-91a26970-c85ac1b4-94dad35a-c4bc6cec		067224	Tn Sugiyono	1984-03-05	M	2025-07-14	14:27:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.291762	\N	2026-01-10 01:30:24.291961	2026-01-10 01:30:24.291962
297	1.2.276.0.26.1.1.1.2.2025.232.48171.1011507	46d469c7-ca2a59bf-f6331bb9-2c9787e7-39c48d3e		063057	Mustafidah	\N	F	2025-07-15	20:22:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.30269	\N	2026-01-10 01:30:24.302892	2026-01-10 01:30:24.302892
299	1.2.276.0.26.1.1.1.2.2025.232.40169.2439039	5d91dc8e-abcd45c6-d38701da-12985e0d-aa352d3b		065226	Ririn Nisatulnita	\N	F	2025-07-15	18:09:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.307687	\N	2026-01-10 01:30:24.307834	2026-01-10 01:30:24.307835
301	1.2.276.0.26.1.1.1.2.2025.233.41577.7438080	1f6e1dd3-da87323c-4ef2d0a3-4eee0816-b9d16c64		063535	Septi	\N	F	2025-07-16	18:32:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.322617	\N	2026-01-10 01:30:24.322769	2026-01-10 01:30:24.322769
303	1.2.276.0.26.1.1.1.2.2025.233.40196.8132543	2d30824a-5a21176d-be2eda51-213acbfd-5ecbf249		067165	Wulan Windiasari	2008-08-05	F	2025-07-16	18:09:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.327313	\N	2026-01-10 01:30:24.327453	2026-01-10 01:30:24.327453
305	1.2.276.0.26.1.1.1.2.2025.233.25509.5537127	4fd269cc-83b6239a-98d0ae2e-6e8c386e-93631f4d		023108	Dika Septiana	1995-09-16	F	2025-07-16	14:05:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.331798	\N	2026-01-10 01:30:24.331937	2026-01-10 01:30:24.331938
307	1.2.276.0.26.1.1.1.2.2025.233.6104.146734	6e39a3ef-64938b43-477341cd-57cdda32-e4da9126		067021	Eka Fitria Nur Hasanah	1993-03-26	F	2025-07-16	08:41:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.336385	\N	2026-01-10 01:30:24.336524	2026-01-10 01:30:24.336525
309	1.2.276.0.26.1.1.1.2.2025.234.32116.548778	2131db51-25c0db34-46c2ce33-17a161b6-34963290		067257	Maiji	\N	F	2025-07-17	15:55:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.350928	\N	2026-01-10 01:30:24.351094	2026-01-10 01:30:24.351094
311	1.2.276.0.26.1.1.1.2.2025.234.47026.2748002	287a3cc5-0b4732d7-64512f3d-9f61e235-33977016		067261	Meyla	\N	F	2025-07-17	20:03:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.35553	\N	2026-01-10 01:30:24.35567	2026-01-10 01:30:24.355671
313	1.2.276.0.26.1.1.1.2.2025.234.41072.4677137	48d21446-143e34b0-b0d5dc2e-fcba9f7b-42b89574		067258	Ria Dwi Anggraeni	1999-01-04	F	2025-07-17	18:24:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.35997	\N	2026-01-10 01:30:24.360129	2026-01-10 01:30:24.360129
315	1.2.276.0.26.1.1.1.2.2025.235.40460.777125	38af504f-9f9a371f-4f0dc7ad-796ccfc0-129ddcb5		066203	Vena Kristiana	\N	F	2025-07-18	18:14:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.371388	\N	2026-01-10 01:30:24.371553	2026-01-10 01:30:24.371553
317	1.2.276.0.26.1.1.1.2.2025.235.36815.5435138	6fe1ce5d-43a7b5f2-78d7d6b5-3bf7e680-bc9cac6d		067176	TRIANA	\N	F	2025-07-18	17:13:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.375942	\N	2026-01-10 01:30:24.376088	2026-01-10 01:30:24.376088
319	1.2.826.0.1.3680043.8.498.73955039079263479771807304880643713534	daae89b7-f71205e6-31eb73a1-f9363ea3-687a3645	PR202507200001	067276	JASMIN^(KAMAR^:^K00000858,^AGLONEMA C 1)	1985-07-05	M	2025-07-20	13:12:58	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.386132	\N	2026-01-10 01:30:24.386403	2026-01-10 01:30:24.386404
321	1.2.276.0.26.1.1.1.2.2025.238.38711.3798331	14f9ac9b-c361c5c3-9c056194-8500b73f-53e163ae		054997	Romsiyem	1992-04-10	F	2025-07-21	17:45:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.409553	\N	2026-01-10 01:30:24.409772	2026-01-10 01:30:24.409773
323	1.2.276.0.26.1.1.1.2.2025.238.40932.1933076	2217b2c4-a67a36fa-9613a7a9-29218d2a-a3fe9ab7		061738	Siti Maesaroh	\N	F	2025-07-21	18:22:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.414616	\N	2026-01-10 01:30:24.414759	2026-01-10 01:30:24.414759
325	1.2.276.0.26.1.1.1.2.2025.238.9567.1020774	2f7a791a-bedbb6ba-02a42b06-69ab7e01-3bccec49		066068	Rasminah	\N	F	2025-07-21	09:39:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.41904	\N	2026-01-10 01:30:24.419204	2026-01-10 01:30:24.419204
327	1.2.276.0.26.1.1.1.2.2025.238.42031.4348641	39a16414-e67da889-459ffa90-544d0173-e7b6d87b		VP8806240-25-07-21-1	I	\N	F	2025-07-21	18:40:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.423501	\N	2026-01-10 01:30:24.423638	2026-01-10 01:30:24.423639
329	1.2.276.0.26.1.1.1.2.2025.238.7417.628179	4ac5da66-cd85b3d5-5d472613-4693daca-86157da5		001907	Yuli	\N	F	2025-07-21	09:03:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.428825	\N	2026-01-10 01:30:24.429032	2026-01-10 01:30:24.429032
331	1.2.276.0.26.1.1.1.2.2025.238.39405.915586	660316a2-cc90e010-7a85a09e-bf78e8c4-369e9493		058849	Dita Putri	1995-12-05	F	2025-07-21	17:56:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.433895	\N	2026-01-10 01:30:24.43404	2026-01-10 01:30:24.434041
333	1.2.276.0.26.1.1.1.2.2025.238.38651.457433	6c5432f6-8aa052af-daf61737-b97431d7-4daf64c2		064356	Kusdiana	2001-09-20	F	2025-07-21	17:44:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.438645	\N	2026-01-10 01:30:24.438784	2026-01-10 01:30:24.438784
335	1.2.276.0.26.1.1.1.2.2025.241.47335.3390508	098e7852-5656565c-52c7f7db-54e4565b-fe4b601c		061878	APRI YANI	1997-04-12	F	2025-07-24	20:08:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.466067	\N	2026-01-10 01:30:24.466357	2026-01-10 01:30:24.466357
337	1.2.276.0.26.1.1.1.2.2025.241.41274.618121	0cb03114-b467bdca-6f3ea01c-14583204-0f9bd262		063220	Anjely	\N	F	2025-07-24	18:27:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.472561	\N	2026-01-10 01:30:24.472787	2026-01-10 01:30:24.472788
339	1.2.276.0.26.1.1.1.2.2025.241.9850.4254813	15a402c0-ffc4d790-48cbc195-0bcca532-56253bcc		067021	Eka Fitria Nur Hasanah	1993-03-26	F	2025-07-24	09:44:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.478363	\N	2026-01-10 01:30:24.478555	2026-01-10 01:30:24.478556
341	1.2.276.0.26.1.1.1.2.2025.241.37484.1130026	255deff0-188e1a5b-f0b68a78-c86b6c36-3e12c1fb		067309	NURHALIMAH	\N	F	2025-07-24	17:24:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.48398	\N	2026-01-10 01:30:24.484131	2026-01-10 01:30:24.484132
286	1.2.276.0.26.1.1.1.2.2025.231.45340.4292239	147260cb-5f27aa81-2f773a2b-b36322d3-ef6ff37b		067007	Tanti	1990-07-04	F	2025-07-14	19:35:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.265819	\N	2026-01-10 01:30:24.265959	2026-01-10 01:30:24.26596
288	1.2.276.0.26.1.1.1.2.2025.231.7590.6977417	2628f83f-73cc939e-95479472-9933084b-a48da4da		067230	Lia	\N	F	2025-07-14	09:06:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.271055	\N	2026-01-10 01:30:24.271212	2026-01-10 01:30:24.271212
290	1.2.276.0.26.1.1.1.2.2025.231.7093.5484296	49886cad-99fbb951-9d7540c8-185f90aa-da0bdc90		065248	Ngismatul	\N	F	2025-07-14	08:58:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.276386	\N	2026-01-10 01:30:24.276549	2026-01-10 01:30:24.27655
292	1.2.276.0.26.1.1.1.2.2025.231.8119.4095916	60cfb47a-432553c6-d376f634-8bc93b74-698159c5		046914	Linawati	\N	F	2025-07-14	09:15:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.282317	\N	2026-01-10 01:30:24.282494	2026-01-10 01:30:24.282494
294	1.2.276.0.26.1.1.1.2.2025.231.43243.2126557	6a275e07-c2b33e12-b5e87737-b22d97b3-5b55a6ad		067020	Galuh Putri	1997-03-24	F	2025-07-14	19:00:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.288612	\N	2026-01-10 01:30:24.288803	2026-01-10 01:30:24.288803
296	1.2.276.0.26.1.1.1.2.2025.231.39995.5209053	6deaccce-666ec216-9c6c7fdc-b1e60ade-447fb182		067231	Ngadisem	\N	F	2025-07-14	18:06:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.294612	\N	2026-01-10 01:30:24.29477	2026-01-10 01:30:24.29477
298	1.2.826.0.1.3680043.8.498.69998316962917505589452980418258847581	4c4d31ab-0eb581d0-708b0b2b-6e829ba8-4d5887c7	PR202507150001	067240	HAEDAR^RIZKY^PUTRA^RIYANTO^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2017-03-17	M	2025-07-15	13:12:58	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.305184	\N	2026-01-10 01:30:24.305338	2026-01-10 01:30:24.305339
300	1.2.276.0.26.1.1.1.2.2025.233.6660.1991655	18a6a1ba-d6796560-0a331343-41a86924-9ebf7053		066816	Tian Tri	\N	F	2025-07-16	08:51:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.320112	\N	2026-01-10 01:30:24.320307	2026-01-10 01:30:24.320307
302	1.2.276.0.26.1.1.1.2.2025.233.41351.146948	2076e54a-d476f46d-6c1220db-874fb0a0-cd5526f5		063517	Ristiyaningsih	\N	F	2025-07-16	18:29:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.324946	\N	2026-01-10 01:30:24.325095	2026-01-10 01:30:24.325096
304	1.2.276.0.26.1.1.1.2.2025.233.40824.6193071	3fb4db5a-6f50beb1-ccb0b541-0b040450-617ddda9		065133	Dhemonik	\N	F	2025-07-16	18:20:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.329546	\N	2026-01-10 01:30:24.329692	2026-01-10 01:30:24.329692
306	1.2.276.0.26.1.1.1.2.2025.233.41156.5766990	66794dbd-ae745c0d-74931730-4975db22-98387963		047557	Maria Dwi P	\N	F	2025-07-16	18:25:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.334	\N	2026-01-10 01:30:24.334147	2026-01-10 01:30:24.334147
308	1.2.276.0.26.1.1.1.2.2025.234.7253.4718107	164f147b-62923611-eb131c41-eac4fe34-5d0edb6a		066736	Eling Tri W	\N	F	2025-07-17	09:00:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.348263	\N	2026-01-10 01:30:24.348505	2026-01-10 01:30:24.348505
310	1.2.826.0.1.3680043.8.498.41713109872413196766524077139059370727	283c4d81-31ba2ef4-f3e63c99-3da50f52-9aac59c2	PR202507170001	067252	MUHAMMAD^AL^GHIFARI^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2021-04-15	M	2025-07-17	13:12:58	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.353122	\N	2026-01-10 01:30:24.353264	2026-01-10 01:30:24.353264
312	1.2.276.0.26.1.1.1.2.2025.234.38195.5369789	31f0e83d-ec9fce28-2f974669-c131a8ea-410d9893		050954	RUBIYATIN	\N	F	2025-07-17	17:36:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.357724	\N	2026-01-10 01:30:24.357869	2026-01-10 01:30:24.35787
314	1.2.276.0.26.1.1.1.2.2025.235.37335.8289154	0cd0e9a8-4ea45792-d7566ebc-7296fb22-2da60fec		066762	Amelia	2003-07-08	F	2025-07-18	17:22:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.368606	\N	2026-01-10 01:30:24.368874	2026-01-10 01:30:24.368874
316	1.2.276.0.26.1.1.1.2.2025.235.6932.2471198	5cc77199-31b2497d-378afe9a-ed3b820c-59cc9c07		065032	Sulastri	\N	F	2025-07-18	08:55:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.373707	\N	2026-01-10 01:30:24.37385	2026-01-10 01:30:24.37385
318	1.2.276.0.26.1.1.1.2.2025.236.21345.3112715	6516a49b-2bd45815-8b32b524-93b40171-b336dd91		VP8806240-25-07-19-3		\N	F	2025-07-19	12:55:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.380812	\N	2026-01-10 01:30:24.380974	2026-01-10 01:30:24.380975
320	1.2.276.0.26.1.1.1.2.2025.238.9241.5402508	06b0312a-68dbbada-88ab090b-52274e3d-75ad4701		066191	Ida Febrianti	\N	F	2025-07-21	09:34:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.406367	\N	2026-01-10 01:30:24.406682	2026-01-10 01:30:24.406683
322	1.2.276.0.26.1.1.1.2.2025.238.38973.8277997	16ef2f2f-90241dda-71c87ce7-7fee5552-de478391		066982	WINDA	\N	F	2025-07-21	17:49:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.412061	\N	2026-01-10 01:30:24.412216	2026-01-10 01:30:24.412216
324	1.2.276.0.26.1.1.1.2.2025.238.34537.441755	2a2b9b75-728729c6-cf9f4dda-c25c834f-43d75026		052811	Vena Cahyo Wijayanti	\N	F	2025-07-21	16:35:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.41681	\N	2026-01-10 01:30:24.416952	2026-01-10 01:30:24.416952
326	1.2.276.0.26.1.1.1.2.2025.238.47456.7304173	3293459b-0e1c6553-8fbb2751-f501fde8-a9e28d45		066235	RINTA	\N	F	2025-07-21	20:10:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.421262	\N	2026-01-10 01:30:24.421401	2026-01-10 01:30:24.421401
328	1.2.276.0.26.1.1.1.2.2025.238.38049.1264712	3fd31abc-f4dbdd6f-f3ac1d36-a5fbd16e-529cf385		003135	Erni Wulandari	1984-09-19	F	2025-07-21	17:34:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.425826	\N	2026-01-10 01:30:24.426092	2026-01-10 01:30:24.426093
330	1.2.276.0.26.1.1.1.2.2025.238.4899.7405098	5f04985d-97d85db3-d24ec25f-38be1474-74d51e26		067161	Dela	\N	F	2025-07-21	08:21:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.43144	\N	2026-01-10 01:30:24.431604	2026-01-10 01:30:24.431604
332	1.2.276.0.26.1.1.1.2.2025.238.41177.7534663	66fe6e1c-074d6c7a-1b45d974-62c55c4b-eecf0563		067282	Atika Indriyani	\N	F	2025-07-21	18:26:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.436215	\N	2026-01-10 01:30:24.436355	2026-01-10 01:30:24.436355
334	1.2.276.0.26.1.1.1.2.2025.239.7040.5283639	635a9221-4798a14c-db33a641-01a9f8e8-7dcae604		066241	Kimah	\N	F	2025-07-22	08:57:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.444851	\N	2026-01-10 01:30:24.445096	2026-01-10 01:30:24.445097
336	1.2.276.0.26.1.1.1.2.2025.241.39037.2260919	0a911348-566091a6-c2397607-30b813a8-08a07cbe		034409	DWI DESTI	1992-12-27	F	2025-07-24	17:50:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.469309	\N	2026-01-10 01:30:24.469556	2026-01-10 01:30:24.469557
338	1.2.276.0.26.1.1.1.2.2025.241.40894.5963718	0d77ae05-bfa96892-147ae407-97d0fbd3-72bb1e45		062121	Nur Cahyati	\N	F	2025-07-24	18:21:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.475531	\N	2026-01-10 01:30:24.475692	2026-01-10 01:30:24.475692
340	1.2.276.0.26.1.1.1.2.2025.241.2781.5209379	1c03cc10-3e9567f1-96da2788-ad3281c8-ef643f06		053665	Yayu Dwi Aprilianti	2002-04-13	F	2025-07-24	07:46:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.481336	\N	2026-01-10 01:30:24.481526	2026-01-10 01:30:24.481526
342	1.2.276.0.26.1.1.1.2.2025.241.12304.7634287	2a543a1d-383cf078-2db135a4-83fa930a-add88d94		067304	SUMARMI	\N	F	2025-07-24	10:25:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.486526	\N	2026-01-10 01:30:24.48667	2026-01-10 01:30:24.48667
344	1.2.276.0.26.1.1.1.2.2025.241.5872.603809	3cf13956-3baae315-fafdf354-a0009062-b3dde3f6		067300	PUTRI FATIMAH A	\N	F	2025-07-24	08:37:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.491345	\N	2026-01-10 01:30:24.49149	2026-01-10 01:30:24.49149
346	1.2.276.0.26.1.1.1.2.2025.241.7548.1240365	4d78f226-0bc8cd50-a6ab0c21-513e50f0-ec3724db		039412	Dita Erza Kusuma	\N	F	2025-07-24	09:05:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.497425	\N	2026-01-10 01:30:24.497602	2026-01-10 01:30:24.497603
348	1.2.276.0.26.1.1.1.2.2025.241.3979.458369	7040de25-ac761fd4-336343af-da3011c9-25648f7d		053665	Yayu Dwi Aprilianti	2002-04-13	F	2025-07-24	08:06:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.502799	\N	2026-01-10 01:30:24.502948	2026-01-10 01:30:24.502949
350	1.2.276.0.26.1.1.1.2.2025.242.7496.5568442	0212b2d1-39ce3503-bed47db3-9219eabe-5cb2804b		058953	Enindia Selin	2000-01-31	F	2025-07-25	09:04:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.522394	\N	2026-01-10 01:30:24.522584	2026-01-10 01:30:24.522584
352	1.2.276.0.26.1.1.1.2.2025.242.7932.6421756	18fef1e1-f7a407bd-c0eccfa2-70cae945-53981b41		044190	Lita Fiana	\N	F	2025-07-25	09:12:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.527472	\N	2026-01-10 01:30:24.527617	2026-01-10 01:30:24.527617
354	1.2.276.0.26.1.1.1.2.2025.242.4371.1179627	31a94ebe-32a9a596-f0e97a1b-6a59ca7b-da04772e		026028	Fitria Rachmawati	1982-07-25	F	2025-07-25	08:12:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.532788	\N	2026-01-10 01:30:24.532969	2026-01-10 01:30:24.532969
343	1.2.276.0.26.1.1.1.2.2025.241.8627.3596076	32bba8ca-5204ed72-c5d7dff2-dd87e9d4-f1b62bf9		006488	Ririn	\N	F	2025-07-24	09:23:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.4889	\N	2026-01-10 01:30:24.489042	2026-01-10 01:30:24.489042
345	1.2.276.0.26.1.1.1.2.2025.241.41513.4910925	4783f350-ec4ea129-9a48b86f-cd1d380c-d68db321		041942	RATU VIAYU	1994-03-24	F	2025-07-24	18:31:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.494281	\N	2026-01-10 01:30:24.494554	2026-01-10 01:30:24.494554
347	1.2.276.0.26.1.1.1.2.2025.241.10733.8355339	6ff3aa27-5e9cef3a-52cc6a74-4766ea26-f311c0d6		066884	Dian Kuntari	\N	F	2025-07-24	09:58:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.500134	\N	2026-01-10 01:30:24.500293	2026-01-10 01:30:24.500293
349	1.2.276.0.26.1.1.1.2.2025.242.8955.6345972	013c3591-dc989284-0905b590-76606368-0272d209		065195	Ulfa	\N	F	2025-07-25	09:29:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.519221	\N	2026-01-10 01:30:24.519505	2026-01-10 01:30:24.519506
351	1.2.276.0.26.1.1.1.2.2025.242.39675.2785047	0e00ad49-fc25530e-f056c2d8-7c283104-8a8bd198		067310	KARLINdaINDRI	\N	F	2025-07-25	18:01:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.524989	\N	2026-01-10 01:30:24.525148	2026-01-10 01:30:24.525148
353	1.2.276.0.26.1.1.1.2.2025.242.48462.1342748	1b608f93-6a669220-57f13331-4b93def6-3616c6d7		063929	Asih Musriati	1989-03-29	F	2025-07-25	20:27:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.529866	\N	2026-01-10 01:30:24.530008	2026-01-10 01:30:24.530009
355	1.2.276.0.26.1.1.1.2.2025.242.48839.1621606	31b37436-b3c65078-d6168223-03d656d8-14eaa9bc		063323	YUSRI	\N	F	2025-07-25	20:33:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.535409	\N	2026-01-10 01:30:24.535606	2026-01-10 01:30:24.535606
357	1.2.276.0.26.1.1.1.2.2025.242.7050.1702738	57bdbff5-655faa84-ff763bd3-a92e1e93-34bf373d		065373	Septi Kurniasih	\N	F	2025-07-25	08:57:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.540549	\N	2026-01-10 01:30:24.540692	2026-01-10 01:30:24.540692
359	1.2.276.0.26.1.1.1.2.2025.242.6357.2878442	6e9eace5-ea21e3d6-ba062f4f-0aba8975-49bced48		062768	MA,RIFAH	\N	F	2025-07-25	08:45:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.545896	\N	2026-01-10 01:30:24.546105	2026-01-10 01:30:24.546105
361	1.2.276.0.26.1.1.1.2.2025.245.26558.841585	06076b59-60a956e9-255623a9-9ef20c70-1df4e11d		067293	Saliyem	1949-05-20	F	2025-07-28	14:22:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.566006	\N	2026-01-10 01:30:24.566189	2026-01-10 01:30:24.56619
363	1.2.276.0.26.1.1.1.2.2025.245.6535.6881264	27a08c40-9543d87c-eb79f884-43078a0e-2c7ee359		066621	Tri Yuhanda	1994-04-27	F	2025-07-28	08:48:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.571265	\N	2026-01-10 01:30:24.571411	2026-01-10 01:30:24.571412
365	1.2.276.0.26.1.1.1.2.2025.245.38979.2766773	31c5aab4-620b81c7-ac1524a8-51f83d1a-a25767a5		064364	Ana Febriani	\N	F	2025-07-28	17:49:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.577139	\N	2026-01-10 01:30:24.577385	2026-01-10 01:30:24.577386
367	1.2.276.0.26.1.1.1.2.2025.245.7732.4921236	3eb0641d-3d143a37-cb21ff9c-bd7e38d3-2215c543		067315	SANTI SAFITRI	2000-11-25	F	2025-07-28	09:08:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.583052	\N	2026-01-10 01:30:24.583272	2026-01-10 01:30:24.583272
369	1.2.826.0.1.3680043.8.498.94393084346308199676935725890685278849	a1a81b60-706509e4-653cf198-bfef4ce5-d98be2c5	PR202507280002	055265	ALMIRA^RUMAISHA^ZAHINA^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	2021-03-09	F	2025-07-28	13:12:58	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.588145	\N	2026-01-10 01:30:24.588291	2026-01-10 01:30:24.588291
371	1.2.276.0.26.1.1.1.2.2025.246.45400.7794483	5061fe63-4fcdc6ba-e97d7d14-a44aa591-f5ef97fc		050276	Mega Kelana	1998-03-24	F	2025-07-29	19:36:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.59903	\N	2026-01-10 01:30:24.59928	2026-01-10 01:30:24.59928
373	1.2.276.0.26.1.1.1.2.2025.247.13445.4578674	23634fcf-41bc498f-fd3c7b3a-81b7ac25-8fd8fd97		030617	Ita Nur	\N	F	2025-07-30	10:44:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.613357	\N	2026-01-10 01:30:24.613606	2026-01-10 01:30:24.613607
375	1.2.276.0.26.1.1.1.2.2025.247.44902.2514459	3c86d204-db60f6ff-0bf1d4fa-442cd495-d63c7710		039942	Dwi	\N	F	2025-07-30	19:28:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.619428	\N	2026-01-10 01:30:24.619641	2026-01-10 01:30:24.619642
377	1.2.276.0.26.1.1.1.2.2025.247.10063.1806287	451959e1-cd8616ea-9e44e25d-f9912c1f-92b7395a		067021	Eka Fitria Nur Hasanah	1993-03-26	F	2025-07-30	09:47:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.625955	\N	2026-01-10 01:30:24.626221	2026-01-10 01:30:24.626221
379	1.2.276.0.26.1.1.1.2.2025.248.5565.7011748	2bc91dc5-1833569f-2936ba1c-1544d016-e2118a30		065389	RISKA	\N	F	2025-07-31	08:32:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.639703	\N	2026-01-10 01:30:24.639989	2026-01-10 01:30:24.63999
381	1.2.276.0.26.1.1.1.2.2025.248.9222.4194012	46c4a9d5-c66a330e-42922ed1-61d57758-a7c43acc		063924	Elin Tiana Putri	\N	F	2025-07-31	09:33:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.645601	\N	2026-01-10 01:30:24.645748	2026-01-10 01:30:24.645749
383	1.2.826.0.1.3680043.8.498.54018865266728089200199778414569210832	9b58838b-ec43c96c-54c0da19-eca179a1-a140890c	PR202507310001	066333	SRI^HASTUTI^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	1962-11-09	F	2025-07-31	13:12:58	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.651793	\N	2026-01-10 01:30:24.651947	2026-01-10 01:30:24.651948
385	1.2.276.0.26.1.1.1.2.2025.249.38190.2833230	046dd60c-424634a9-3d1b16a8-53e78d5f-6449a42f		037460	Imas	\N	F	2025-08-01	17:36:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.667325	\N	2026-01-10 01:30:24.667606	2026-01-10 01:30:24.667607
388	1.2.276.0.26.1.1.1.2.2025.249.39433.5791514	5373451e-91823551-851f36b6-79297cb8-d1157fd2		056928	Irene Junita	\N	F	2025-08-01	17:57:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.680046	\N	2026-01-10 01:30:24.680219	2026-01-10 01:30:24.680219
390	1.2.276.0.26.1.1.1.2.2025.249.36814.7567626	5a774e5a-46466527-c7b37d2a-aff8ce62-3f3f7f7a		067357	Amal Kuwatun	\N	F	2025-08-01	17:13:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.685582	\N	2026-01-10 01:30:24.68573	2026-01-10 01:30:24.685731
392	1.2.826.0.1.3680043.8.498.81041806397015088633909583868530169222	5aef95a9-0beb151f-dff87ff3-9e5b5c52-664a57d4	PR202508020001	054868	KIARRA^AISHWA^GINANJAR^(KAMAR^:^CRB^BED^2,^CHRYSANT^B)	2018-06-11	F	2025-08-02	13:12:58	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.693845	\N	2026-01-10 01:30:24.694037	2026-01-10 01:30:24.694038
394	1.2.276.0.26.1.1.1.2.2025.252.9125.5438595	187cbee3-e7e2b781-3cddc3c3-be0de392-48009e5f		064086	ANGGUN	\N	F	2025-08-04	09:32:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.719095	\N	2026-01-10 01:30:24.719282	2026-01-10 01:30:24.719283
396	1.2.276.0.26.1.1.1.2.2025.252.45047.2638093	1e1df473-08c39fd6-fc239cc1-d9efd660-28adee48		004210	Fajri	\N	F	2025-08-04	19:30:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.72495	\N	2026-01-10 01:30:24.725182	2026-01-10 01:30:24.725183
398	1.2.826.0.1.3680043.8.498.15130646058904902306525420314656014819	2b25a1ab-08a8ba6e-58ad2ecb-e4970a8c-6f5c1fcc	PR202508040001	059069	ARSYA^RISQI^SYAHPUTRA^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2021-02-13	M	2025-08-04	13:12:57	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.730531	\N	2026-01-10 01:30:24.730682	2026-01-10 01:30:24.730682
400	1.2.276.0.26.1.1.1.2.2025.252.45251.4405826	3a1631b5-a8a6b7ca-715ed8c9-42b728af-d98b652b		062605	Hastuty	1981-05-05	F	2025-08-04	19:34:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.735915	\N	2026-01-10 01:30:24.736061	2026-01-10 01:30:24.736061
402	1.2.276.0.26.1.1.1.2.2025.252.46485.7364038	3fbee0a0-b037ef4a-24909f22-40f239c6-5ab88e72		076366	Luli	\N	F	2025-08-04	19:54:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.741508	\N	2026-01-10 01:30:24.741657	2026-01-10 01:30:24.741657
404	1.2.276.0.26.1.1.1.2.2025.252.6074.4045680	4c2ac692-53810a2a-95057b5a-d590e862-9c07335f		034409	DWI DESTI	1992-12-27	F	2025-08-04	08:41:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.747483	\N	2026-01-10 01:30:24.747685	2026-01-10 01:30:24.747685
406	1.2.276.0.26.1.1.1.2.2025.252.40115.3364317	5acee1e7-e17f43d7-0112894c-06c0db54-16d480db		067363	Radna Wati	1976-11-11	F	2025-08-04	18:08:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.752628	\N	2026-01-10 01:30:24.752784	2026-01-10 01:30:24.752785
408	1.2.276.0.26.1.1.1.2.2025.252.46920.1572850	6a0126cd-4370294e-167fb0aa-f13b4fc6-5b60e3cf		007538	Agis	\N	F	2025-08-04	20:02:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.757699	\N	2026-01-10 01:30:24.757857	2026-01-10 01:30:24.757857
410	1.2.276.0.26.1.1.1.2.2025.253.47951.5108512	0e16666d-c0286360-31c473c9-cb33fd6b-f2db7001		063057	Mustafidah	\N	F	2025-08-05	20:19:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.771881	\N	2026-01-10 01:30:24.772059	2026-01-10 01:30:24.772059
356	1.2.276.0.26.1.1.1.2.2025.242.47390.5795644	5433f852-523239b4-e33b30d8-65ae8e85-ea7d075e		064210	Ida	\N	F	2025-07-25	20:09:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.538061	\N	2026-01-10 01:30:24.538221	2026-01-10 01:30:24.538221
358	1.2.276.0.26.1.1.1.2.2025.242.37917.2752437	5ca36824-04eacfc8-4c23e654-3c9c4cb3-f917ca77		035810	Siti Khotimah	1984-08-08	F	2025-07-25	17:31:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.543056	\N	2026-01-10 01:30:24.543208	2026-01-10 01:30:24.543208
360	1.2.276.0.26.1.1.1.2.2025.245.40583.2161589	01143ae2-26bb07b9-bbbe0152-27a84f66-67ddaeb0		055322	Wulan Safitri	\N	F	2025-07-28	18:16:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.562881	\N	2026-01-10 01:30:24.563173	2026-01-10 01:30:24.563174
362	1.2.276.0.26.1.1.1.2.2025.245.4822.3781788	1fc243d6-47aeb781-ab1d8af7-ccb73c1c-29330237		123456	Desi	\N	F	2025-07-28	08:20:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.568854	\N	2026-01-10 01:30:24.569003	2026-01-10 01:30:24.569003
364	1.2.276.0.26.1.1.1.2.2025.245.6211.1168469	27c6dd02-038b17a8-685f1ebf-515b8f43-bda13795		066197	Suparti	\N	F	2025-07-28	08:43:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.574071	\N	2026-01-10 01:30:24.57433	2026-01-10 01:30:24.574331
366	1.2.276.0.26.1.1.1.2.2025.245.46028.6676274	34117233-ec644a3b-ea6472aa-1ec1c4a9-56af5b57		024756	Ayu Nirmala	\N	F	2025-07-28	19:47:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.580017	\N	2026-01-10 01:30:24.580191	2026-01-10 01:30:24.580192
368	1.2.276.0.26.1.1.1.2.2025.245.38214.8019958	6ff63875-ba45ec0d-624ceaa1-8b5cab43-63d022fd		067257	Maiji	\N	F	2025-07-28	17:36:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.58573	\N	2026-01-10 01:30:24.585881	2026-01-10 01:30:24.585881
370	1.2.276.0.26.1.1.1.2.2025.246.6780.6315671	07f3c497-6c7ff384-e14bd618-fea71d24-3a60be17		063545	Siti Marátun	\N	F	2025-07-29	08:53:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.59573	\N	2026-01-10 01:30:24.596003	2026-01-10 01:30:24.596004
372	1.2.276.0.26.1.1.1.2.2025.246.38429.4062340	59de0764-d9601c84-47d5eeeb-79489819-9a6ab21f		034980	Susi	\N	F	2025-07-29	17:40:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.601843	\N	2026-01-10 01:30:24.602001	2026-01-10 01:30:24.602002
374	1.2.276.0.26.1.1.1.2.2025.247.26548.1081144	37891991-0b4cf2cd-dfce7042-29807708-bca2ce74		066333	Sri Hastuti	1962-11-09	F	2025-07-30	14:22:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.61629	\N	2026-01-10 01:30:24.616481	2026-01-10 01:30:24.616481
376	1.2.276.0.26.1.1.1.2.2025.247.7419.130851	4383c10b-c5a3328b-42afe53d-7eaabf54-d74a3508		025526	Helena	\N	F	2025-07-30	09:03:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.622965	\N	2026-01-10 01:30:24.623144	2026-01-10 01:30:24.623145
378	1.2.276.0.26.1.1.1.2.2025.247.33938.6544171	51c3979e-3a007730-636ed66f-c8bc4b54-a6e26720		060296	Sawiyati	\N	F	2025-07-30	16:25:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.628719	\N	2026-01-10 01:30:24.628866	2026-01-10 01:30:24.628866
380	1.2.276.0.26.1.1.1.2.2025.248.45823.3266368	2ed01cbe-b322d9a8-485c0473-7c1a543a-07b00f99		035542	ALKHOLISOH	\N	F	2025-07-31	19:43:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.642935	\N	2026-01-10 01:30:24.643118	2026-01-10 01:30:24.643118
382	1.2.276.0.26.1.1.1.2.2025.248.45461.1113772	53ff9826-52201d96-c5e28933-7eaa34f3-fce957b8		045526	Dini Sandita	1996-10-15	F	2025-07-31	19:37:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.648789	\N	2026-01-10 01:30:24.649064	2026-01-10 01:30:24.649065
384	1.2.826.0.1.3680043.8.498.34661890744910829919955940071536916114	cc490592-22e1a7c8-871310af-7a2c28d7-3ce75591	PR202507310002	067347	FARA^DELLA^ANINDIA^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	2003-09-14	F	2025-07-31	13:12:58	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.654566	\N	2026-01-10 01:30:24.654712	2026-01-10 01:30:24.654712
386	1.2.826.0.1.3680043.8.498.66022456268724750520598554214974804539	1fe51487-1fc6ef18-02c66c8f-3f2100ec-479a2c78	PR202508010001	067353	RAHMAWATI^DWI^ARINI^(POLI^:^UNIT^IGD)	1993-10-30	F	2025-08-01	13:12:58	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:24.67033	2026-01-10 01:30:24.674182	2026-01-10 01:30:24.670515	2026-01-10 01:30:24.674507
387	1.2.276.0.26.1.1.1.2.2025.249.37535.6004511	2525c39c-dcfa689d-cc105f84-e63f5168-d842161a		035542	ALKHOLISOH	\N	F	2025-08-01	17:25:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.677288	\N	2026-01-10 01:30:24.677441	2026-01-10 01:30:24.677442
389	1.2.276.0.26.1.1.1.2.2025.249.8198.7042854	56326fec-14062968-70a53af6-4a9f5c27-08a0429f		056083	Lydia Ariella Christiant	1995-08-07	F	2025-08-01	09:16:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.68281	\N	2026-01-10 01:30:24.683002	2026-01-10 01:30:24.683002
391	1.2.276.0.26.1.1.1.2.2025.249.39992.8047383	6956cd98-eaa8f6d3-78e3537f-52de3d67-ed1de31e		018382	Kaminem	\N	F	2025-08-01	18:06:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.687958	\N	2026-01-10 01:30:24.688103	2026-01-10 01:30:24.688103
393	1.2.276.0.26.1.1.1.2.2025.252.40678.6324219	0942a0e6-c120211c-75b8e6d1-7f24857d-4922991a		067111	Romiati	\N	F	2025-08-04	18:17:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.715913	\N	2026-01-10 01:30:24.716205	2026-01-10 01:30:24.716206
395	1.2.276.0.26.1.1.1.2.2025.252.9736.6192591	1dc6b96c-3a9b5e23-a1300459-90581b64-9abdc940		065373	Septi Kurniasih	\N	F	2025-08-04	09:42:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.721824	\N	2026-01-10 01:30:24.722005	2026-01-10 01:30:24.722005
397	1.2.276.0.26.1.1.1.2.2025.252.39428.5792890	1f0396fc-cc80b1a1-6188fd2a-fddd17cd-494871fd		067310	KARLINdaINDRI	\N	F	2025-08-04	17:57:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.727715	\N	2026-01-10 01:30:24.727885	2026-01-10 01:30:24.727885
399	1.2.276.0.26.1.1.1.2.2025.252.1814.717589	38f354e4-de658dce-87952b21-bd9248ad-89511960		53665	Yayu	\N	F	2025-08-04	07:30:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.733329	\N	2026-01-10 01:30:24.733485	2026-01-10 01:30:24.733485
401	1.2.276.0.26.1.1.1.2.2025.252.40934.2379725	3bb42f52-3b5c6db6-a4f83475-ca99b79c-365ac882		029187	Nur Sulistyowati	\N	F	2025-08-04	18:22:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.738351	\N	2026-01-10 01:30:24.7385	2026-01-10 01:30:24.7385
403	1.2.276.0.26.1.1.1.2.2025.252.4927.1438611	436c2754-3fdc86a8-48a7e234-6805dc0a-44e34d68		056083	Lydia Ariella Christiant	1995-08-07	F	2025-08-04	08:22:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.744571	\N	2026-01-10 01:30:24.74473	2026-01-10 01:30:24.74473
405	1.2.276.0.26.1.1.1.2.2025.252.47995.4241136	561a7c56-5287dad1-80374d26-892716c1-63b013f2		065390	ULLY	\N	F	2025-08-04	20:19:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.750103	\N	2026-01-10 01:30:24.75028	2026-01-10 01:30:24.750281
407	1.2.276.0.26.1.1.1.2.2025.252.40305.7303011	62f31f44-aa801002-0c759f4d-8addf0f5-7fdd168d		063957	Ika Asri	1988-01-05	F	2025-08-04	18:11:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.755268	\N	2026-01-10 01:30:24.755422	2026-01-10 01:30:24.755423
409	1.2.276.0.26.1.1.1.2.2025.253.8307.834228	03de7f03-5a2e02e6-0a02b023-79583b7a-768587fd		064793	Yanti	\N	F	2025-08-05	09:18:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.768845	\N	2026-01-10 01:30:24.769134	2026-01-10 01:30:24.769135
411	1.2.276.0.26.1.1.1.2.2025.253.38803.491053	232569b5-e180c534-d7a08d80-e2e2f4b1-26355c2d		022909	Agustin	\N	F	2025-08-05	17:46:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.774496	\N	2026-01-10 01:30:24.774652	2026-01-10 01:30:24.774653
413	1.2.276.0.26.1.1.1.2.2025.253.40819.6258479	4d289cc9-0a1e3653-05ebd01c-0cce5376-4e6102ed		015277	SULASTRI	\N	F	2025-08-05	18:20:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.779763	\N	2026-01-10 01:30:24.779921	2026-01-10 01:30:24.779922
415	1.2.276.0.26.1.1.1.2.2025.254.45107.6863376	2be51523-2643ba4d-0649fd22-41a733de-8320ba97		063561	NYAI SUHARYANI	\N	F	2025-08-06	19:31:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.791696	\N	2026-01-10 01:30:24.791976	2026-01-10 01:30:24.791977
417	1.2.276.0.26.1.1.1.2.2025.254.36766.4579221	347c8689-e7a8c9dd-18e51f70-0d14c351-c565ef06		050339	Hartini	1997-07-25	F	2025-08-06	17:12:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.79724	\N	2026-01-10 01:30:24.797387	2026-01-10 01:30:24.797388
419	1.2.276.0.26.1.1.1.2.2025.255.37973.6616166	19f28f14-40822890-6cdf2846-af985167-7f20aafd		062575	Pujiatun	1997-01-14	F	2025-08-07	17:32:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.811958	\N	2026-01-10 01:30:24.812239	2026-01-10 01:30:24.812239
421	1.2.276.0.26.1.1.1.2.2025.255.39794.5963568	3d31795e-5523a5b3-5293d9fc-f2d9067a-9a0c53c1		047705	Siti Karina	\N	F	2025-08-07	18:03:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.817465	\N	2026-01-10 01:30:24.817615	2026-01-10 01:30:24.817615
423	1.2.276.0.26.1.1.1.2.2025.255.33868.5470096	4b04373e-93925e58-f26c2337-15d85fbb-ab66be41		067366	Luli	\N	F	2025-08-07	16:24:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.822271	\N	2026-01-10 01:30:24.822419	2026-01-10 01:30:24.82242
412	1.2.276.0.26.1.1.1.2.2025.253.7467.5307470	27568f88-50f6bd3a-7fea5a5f-cbeb1eda-e7bfd690		066736	Eling Tri W	\N	F	2025-08-05	09:04:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.777035	\N	2026-01-10 01:30:24.777193	2026-01-10 01:30:24.777194
414	1.2.276.0.26.1.1.1.2.2025.253.4049.7143058	6ffa485b-805598ca-595f4912-b498f7be-f00c9102		067367	Siti Nurjanah	\N	F	2025-08-05	08:07:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.78222	\N	2026-01-10 01:30:24.782372	2026-01-10 01:30:24.782373
416	1.2.276.0.26.1.1.1.2.2025.254.7905.3915389	2eab897a-d2fea821-863e9779-2b7cb8a4-18681c90		065791	Leila Febriani	\N	F	2025-08-06	09:11:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.794559	\N	2026-01-10 01:30:24.794735	2026-01-10 01:30:24.794736
418	1.2.276.0.26.1.1.1.2.2025.254.4355.3211096	6df38cc2-2e3e0268-e594af0f-97b4d4cc-6418bc33		003050	Diah	\N	F	2025-08-06	08:12:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.799436	\N	2026-01-10 01:30:24.799581	2026-01-10 01:30:24.799581
420	1.2.276.0.26.1.1.1.2.2025.255.40408.322543	3abc6b0e-d5f91546-2e2b79ba-921f5d34-8e786241		00050148	Syifa	\N	F	2025-08-07	18:13:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.815019	\N	2026-01-10 01:30:24.815191	2026-01-10 01:30:24.815191
422	1.2.276.0.26.1.1.1.2.2025.255.7561.5301536	490cfd2d-53926c37-5430abff-99f404d8-b2c97ebf		025526	Helena	\N	F	2025-08-07	09:06:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.819838	\N	2026-01-10 01:30:24.819987	2026-01-10 01:30:24.819987
424	1.2.276.0.26.1.1.1.2.2025.255.7256.3865130	4b723222-5879456b-7003fc8e-3f0b250c-8b97963b		039412	Dita Erza Kusuma	\N	F	2025-08-07	09:00:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.824707	\N	2026-01-10 01:30:24.824855	2026-01-10 01:30:24.824855
426	1.2.276.0.26.1.1.1.2.2025.255.39106.6938436	67e5e56e-6591bb9e-80e01a03-d35124d1-c6ceadb1		067290	HENY MEYLIA	1988-05-27	F	2025-08-07	17:51:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.829716	\N	2026-01-10 01:30:24.82987	2026-01-10 01:30:24.82987
428	1.2.276.0.26.1.1.1.2.2025.256.45098.421516	11606c0f-0879287f-ca070305-18488285-eee85a81		063323	YUSRI	\N	F	2025-08-08	19:31:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.84938	\N	2026-01-10 01:30:24.849631	2026-01-10 01:30:24.849632
430	1.2.276.0.26.1.1.1.2.2025.256.9632.972742	43d3fce8-659c1a18-0a63e3c2-9e76de09-550f491e		066568	Gayantri	\N	F	2025-08-08	09:40:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.8545	\N	2026-01-10 01:30:24.854652	2026-01-10 01:30:24.854652
432	1.2.276.0.26.1.1.1.2.2025.256.45689.531530	4d3211ae-f31358c5-fe626857-a5e09e00-b9602955		018472	Puji Hartati	\N	F	2025-08-08	19:41:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.859171	\N	2026-01-10 01:30:24.859313	2026-01-10 01:30:24.859313
434	1.2.276.0.26.1.1.1.2.2025.256.45333.7659480	564a9a9f-53783e37-6f828370-373a993d-738c7ed0		067140	Berliana	\N	F	2025-08-08	19:35:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.863978	\N	2026-01-10 01:30:24.864126	2026-01-10 01:30:24.864126
436	1.2.276.0.26.1.1.1.2.2025.256.43806.1136444	6c7b3029-43f947b3-6654b0c0-b3ed78b3-977a86a9		067389	Rohati Aulia	1996-06-04	F	2025-08-08	19:10:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.868493	\N	2026-01-10 01:30:24.868633	2026-01-10 01:30:24.868633
438	1.2.826.0.1.3680043.8.498.83614714593244547289815299430291690486	b5153c82-b4fcacc5-45701839-bff7d835-5193dbcb	PR202508080002	067383	KHOLIF^MUMTAZ^ALI^(POLI^:^KLINIK^ANAK)	2015-02-17	M	2025-08-08	13:12:57	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:24.873614	2026-01-10 01:30:24.875807	2026-01-10 01:30:24.873755	2026-01-10 01:30:24.876034
439	1.2.276.0.26.1.1.1.2.2025.259.8736.2882594	2a65890f-162ecf0f-cd4e6f6c-e454ce7d-6975d3ab		040554	Indria Pradesti	\N	F	2025-08-11	09:25:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.897621	\N	2026-01-10 01:30:24.897857	2026-01-10 01:30:24.897858
441	1.2.276.0.26.1.1.1.2.2025.259.45841.12182	336165db-fc0ad0e4-2d54806a-2380d9d0-8f44f7ca		067365	Ponirah	\N	F	2025-08-11	19:44:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.902689	\N	2026-01-10 01:30:24.902834	2026-01-10 01:30:24.902834
443	1.2.276.0.26.1.1.1.2.2025.259.40019.8223794	3d432e4a-9499a794-87af6a13-612ebfa8-993048ad		067405	Nofa	\N	F	2025-08-11	18:06:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.907348	\N	2026-01-10 01:30:24.907509	2026-01-10 01:30:24.907509
445	1.2.276.0.26.1.1.1.2.2025.259.26612.2926098	48877d57-0ea8aaa9-81a2d427-cdd59588-9a96e5bb		067377	An.nesha Fadiyah Aurelia	2012-01-27	F	2025-08-11	14:23:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.912524	\N	2026-01-10 01:30:24.912682	2026-01-10 01:30:24.912683
447	1.2.276.0.26.1.1.1.2.2025.259.5622.5709691	563c6512-c41cf10f-5f54565a-b87938ab-5e9d3dd3		067390	Ristiana Inggah	\N	F	2025-08-11	08:33:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.916954	\N	2026-01-10 01:30:24.917097	2026-01-10 01:30:24.917097
449	1.2.826.0.1.3680043.8.498.33394339495434929265043825530143571967	5d46e7bd-92a95194-34cbfb98-6cc7b697-a9b0f08c	PR202508110001	051430	HANNAN^DZAKI^RAMADHAN^(KAMAR^:^AGC7^BED^A,^AGLONEMA C 7)	2014-07-13	M	2025-08-11	13:12:57	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.921733	\N	2026-01-10 01:30:24.921873	2026-01-10 01:30:24.921873
451	1.2.826.0.1.3680043.8.498.23744455610382313036420018380604332585	94911b9d-7d3e14fd-0126a042-2ac8a65f-8ef91ce6	PR202508110006	017047	BAYANG^FINGARIMBI^KUSUMAWATI^(KAMAR^:^CRB^BED^3,^CHRYSANT^B)	1986-08-18	F	2025-08-11	13:12:57	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.92647	\N	2026-01-10 01:30:24.926609	2026-01-10 01:30:24.926609
454	1.2.276.0.26.1.1.1.2.2025.260.44069.2882759	056d824d-db803a38-fa78e774-8f04c017-2dac3b72		066001	Laila	\N	F	2025-08-12	19:14:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.94854	\N	2026-01-10 01:30:24.948695	2026-01-10 01:30:24.948696
456	1.2.276.0.26.1.1.1.2.2025.260.44548.6936441	4634c90a-82676c0e-b229ecc9-1ab4636b-5fb4d6d7		067417	Arnasih	\N	F	2025-08-12	19:22:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.953346	\N	2026-01-10 01:30:24.953489	2026-01-10 01:30:24.953489
458	1.2.276.0.26.1.1.1.2.2025.260.41113.1998241	4f9ffd58-b3c33f02-ebce13db-b5c8e59c-52e50b3c		054997	Romsiyem	1992-04-10	F	2025-08-12	18:25:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.95827	\N	2026-01-10 01:30:24.958426	2026-01-10 01:30:24.958427
460	1.2.276.0.26.1.1.1.2.2025.261.40989.2685132	119cfae8-c83706a5-c5062b6c-ace4a4f5-7e28019e		067201	Arum	\N	F	2025-08-13	18:23:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.970926	\N	2026-01-10 01:30:24.971131	2026-01-10 01:30:24.971131
462	1.2.826.0.1.3680043.8.498.68684886170978958486498489798916572592	23af73e5-f69115c7-a5f9a739-ff38f76a-a9d0b0cc	PR202508130001	067415	ADITYA^BAYU^PAMUNGKAS^(KAMAR^:^AGC5^ISO^A,^AGLONEMA C 5)	2005-03-29	M	2025-08-13	13:12:56	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.976114	\N	2026-01-10 01:30:24.976256	2026-01-10 01:30:24.976256
464	1.2.276.0.26.1.1.1.2.2025.261.39173.7712575	5bd2f0dd-bd626d76-a741e035-3dcd93ff-38212b00		060678	SEPTYARINI	\N	F	2025-08-13	17:52:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.981265	\N	2026-01-10 01:30:24.98141	2026-01-10 01:30:24.981411
466	1.2.276.0.26.1.1.1.2.2025.262.46796.848709	23e31788-b6956731-cd814dd6-a0f2663f-139db226		0002768	Retno	\N	F	2025-08-14	19:59:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.994306	\N	2026-01-10 01:30:24.994462	2026-01-10 01:30:24.994463
468	1.2.826.0.1.3680043.8.498.48349200206356049120551619539914723888	42ca2076-1cf024d5-0072cb73-b8d91b10-7e993e30	PR202508140001	067423	EL^KHALIL^NARESWARA^OZIL^^(KAMAR^:^CRA^BED^1,^CHRYSANT^A)	2024-03-26	M	2025-08-14	13:12:56	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.998812	\N	2026-01-10 01:30:24.998951	2026-01-10 01:30:24.998952
470	1.2.276.0.26.1.1.1.2.2025.262.4547.7961556	603b7967-0e36b54d-4e474f20-9dbcd458-8d393f7d		067161	Dela	\N	F	2025-08-14	08:15:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.003694	\N	2026-01-10 01:30:25.003836	2026-01-10 01:30:25.003836
472	1.2.276.0.26.1.1.1.2.2025.263.47211.7101537	08736fae-e4f5341d-35a802bb-40076751-961487ca		066417	Monika	2001-06-03	F	2025-08-15	20:06:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.023616	\N	2026-01-10 01:30:25.023783	2026-01-10 01:30:25.023784
474	1.2.276.0.26.1.1.1.2.2025.263.37242.1015740	20c64da9-7a8c3870-e75c0882-ec75cabc-009aa52c		064059	Iin Lestari	\N	F	2025-08-15	17:20:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.028752	\N	2026-01-10 01:30:25.028894	2026-01-10 01:30:25.028894
477	1.2.276.0.26.1.1.1.2.2025.263.36686.4879888	3e6eeaf0-7ea04acf-e8a1549c-b45c7a96-02745008		066944	Anisa Setyowati	\N	F	2025-08-15	17:11:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.039126	\N	2026-01-10 01:30:25.039303	2026-01-10 01:30:25.039303
479	1.2.276.0.26.1.1.1.2.2025.263.40209.6074072	5c4211b0-bab9a246-02cfbfc2-65efcbcd-b3b9ef4e		066180	Rina	\N	F	2025-08-15	18:10:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.044327	\N	2026-01-10 01:30:25.044475	2026-01-10 01:30:25.044476
425	1.2.276.0.26.1.1.1.2.2025.255.10046.5602654	57b2e341-53ec6126-048b08e4-8c22cb0a-ddff4bc0		067315	SANTI SAFITRI	2000-11-25	F	2025-08-07	09:47:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.827125	\N	2026-01-10 01:30:24.827275	2026-01-10 01:30:24.827275
427	1.2.276.0.26.1.1.1.2.2025.256.46209.4623265	0f66c5de-3bf25de4-b385986b-82606551-ba074a19		066856	Lintang	\N	F	2025-08-08	19:50:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.846211	\N	2026-01-10 01:30:24.846428	2026-01-10 01:30:24.846429
429	1.2.276.0.26.1.1.1.2.2025.256.47667.8011062	2a87fc46-bd5462cf-36026c69-fedf399e-ddcc9237		067391	Wida Fitriana	\N	F	2025-08-08	20:14:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.852139	\N	2026-01-10 01:30:24.852284	2026-01-10 01:30:24.852284
431	1.2.276.0.26.1.1.1.2.2025.256.46985.49139	473631f4-c5f3d799-0a13dfe5-39123820-17dd35ef		066752	Mira Sri	1992-04-21	F	2025-08-08	20:03:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.856796	\N	2026-01-10 01:30:24.856938	2026-01-10 01:30:24.856939
433	1.2.276.0.26.1.1.1.2.2025.256.8882.678209	524ac83c-d27717fd-c058006b-b8af4e16-f96e019b		030617	Ita Nur	\N	F	2025-08-08	09:28:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.861443	\N	2026-01-10 01:30:24.861584	2026-01-10 01:30:24.861584
435	1.2.276.0.26.1.1.1.2.2025.256.44137.2587624	6751d714-5b560f9b-acb1c488-1c331ac4-b9ac6370		034187	Anis Supriani	2001-03-25	F	2025-08-08	19:15:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.866304	\N	2026-01-10 01:30:24.866445	2026-01-10 01:30:24.866445
437	1.2.826.0.1.3680043.8.498.10752202264784557145063565331370057252	7765e8ca-a14b916f-7d7d49fd-b14dfd4e-88b8dc13	PR202508080001	058473	AQILLA^FARIZA^MUFIA^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2017-09-09	F	2025-08-08	13:12:57	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.870953	\N	2026-01-10 01:30:24.8711	2026-01-10 01:30:24.871101
440	1.2.276.0.26.1.1.1.2.2025.259.11115.3897158	2d8e64f6-37551ed8-0097bafa-5d7c2300-6b117cdd		053100	Siti Khotimah	\N	F	2025-08-11	10:05:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.900388	\N	2026-01-10 01:30:24.900562	2026-01-10 01:30:24.900562
442	1.2.276.0.26.1.1.1.2.2025.259.11659.6725436	364098f6-ea2191a5-23a33516-185fe5d8-c7b10066		066280	Monika Permata Sari	\N	F	2025-08-11	10:14:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.904899	\N	2026-01-10 01:30:24.905041	2026-01-10 01:30:24.905041
444	1.2.276.0.26.1.1.1.2.2025.259.42739.4603892	3f2bbda6-c7e7ea09-57eb03dd-c97b50fd-cc15221f		063798	JUMIYATI	\N	F	2025-08-11	18:52:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.909947	\N	2026-01-10 01:30:24.910134	2026-01-10 01:30:24.910135
446	1.2.276.0.26.1.1.1.2.2025.259.38743.7339778	4e5aa7b2-281653c3-99e2cbe9-d6e78f33-7f5e282b		025525	Warinten	\N	F	2025-08-11	17:45:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.91475	\N	2026-01-10 01:30:24.91489	2026-01-10 01:30:24.914891
448	1.2.826.0.1.3680043.8.498.42304212058940044973007573375797799952	5a54571a-92f9d7a6-eb41cf32-cb27e215-3d54e5de	PR202508110002	067401	ALETHA^SARAH^SIMAREMARE^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2020-09-27	F	2025-08-11	13:12:57	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.919183	\N	2026-01-10 01:30:24.919324	2026-01-10 01:30:24.919324
450	1.2.826.0.1.3680043.8.498.18723120122165326218488223191250864333	641c2ad0-36b135f7-a598f15a-cd228d27-adcda9a4	PR202508110003	042180	RAZQA^FARIS^AMRAN^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	2020-03-21	M	2025-08-11	13:12:57	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.924123	\N	2026-01-10 01:30:24.924262	2026-01-10 01:30:24.924263
452	1.2.826.0.1.3680043.8.498.62734249784417050919317599512337610091	d8aa80a3-1d9f32fc-3027da4f-a2d79c9d-49f7c866	PR202508110004	055876	MUHAMMAD^ALHAFIZH^IRSYAD^ATMAJA^(POLI^:^KLINIK^ANAK)	2019-05-14	M	2025-08-11	13:12:57	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:24.92935	2026-01-10 01:30:24.932127	2026-01-10 01:30:24.929501	2026-01-10 01:30:24.932454
453	1.2.826.0.1.3680043.8.498.13236889320144470616787035683771383172	0332a1d8-17972a06-37d23043-1c2aa123-89a621ea	PR202508120001	067410	FAVIAN^EL^KARIM^HASDRIYANTO^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	2015-08-15	M	2025-08-12	13:12:56	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.945407	\N	2026-01-10 01:30:24.945616	2026-01-10 01:30:24.945616
455	1.2.276.0.26.1.1.1.2.2025.260.46707.5349198	1f9a16e6-fdf3eb19-ce722715-3dd7acc6-8effee85		056498	Desi	\N	F	2025-08-12	19:58:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.950926	\N	2026-01-10 01:30:24.951079	2026-01-10 01:30:24.95108
457	1.2.276.0.26.1.1.1.2.2025.260.40876.2928366	4c43e718-558b8641-da5be216-a435658f-cd6ecf28		067414	Sitatunisia	\N	F	2025-08-12	18:21:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.955755	\N	2026-01-10 01:30:24.955903	2026-01-10 01:30:24.955904
459	1.2.276.0.26.1.1.1.2.2025.260.35428.5766445	59e36c8b-a3ff99f9-c3803ac3-a0a25db2-4f8d03c9		052022	Very	\N	F	2025-08-12	16:50:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.960897	\N	2026-01-10 01:30:24.961042	2026-01-10 01:30:24.961043
461	1.2.276.0.26.1.1.1.2.2025.261.7230.4386793	1875513c-831a122a-d09463cf-e084ca73-cd34c202		018943	Rizki	\N	F	2025-08-13	09:00:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.973662	\N	2026-01-10 01:30:24.973814	2026-01-10 01:30:24.973815
463	1.2.276.0.26.1.1.1.2.2025.261.39871.4210521	40f67a64-290415e2-e5fb14c7-3f342197-1028436f		066827	Tuti Ulfah	\N	F	2025-08-13	18:04:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.978716	\N	2026-01-10 01:30:24.978856	2026-01-10 01:30:24.978857
465	1.2.276.0.26.1.1.1.2.2025.262.5463.1865589	0aab6506-ae338e21-25c9f007-acaa5737-0322db17		039942	Dwi	\N	F	2025-08-14	08:31:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.991815	\N	2026-01-10 01:30:24.992023	2026-01-10 01:30:24.992024
467	1.2.276.0.26.1.1.1.2.2025.262.39309.3309524	2f2794f8-fec10406-58d722ab-cb1638a3-4a193136		067348	Isnaini	\N	F	2025-08-14	17:55:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:24.996598	\N	2026-01-10 01:30:24.996741	2026-01-10 01:30:24.996741
469	1.2.276.0.26.1.1.1.2.2025.262.39848.5333961	468579c0-8599e001-30558c80-600ed8d1-624096c1		067041	Lintang Audina	\N	F	2025-08-14	18:04:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.001281	\N	2026-01-10 01:30:25.001423	2026-01-10 01:30:25.001423
471	1.2.276.0.26.1.1.1.2.2025.263.34392.3806533	01bb4b9b-436e2e0f-cac4020f-863089fe-3cdc9dab		053504	Sri Purwati	\N	F	2025-08-15	16:33:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.020344	\N	2026-01-10 01:30:25.020618	2026-01-10 01:30:25.020618
473	1.2.276.0.26.1.1.1.2.2025.263.8516.3044174	166af1ca-aa2fe026-839d6da9-e24b9a0f-56a9b058		067244	Ghaitsa	\N	F	2025-08-15	09:21:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.026219	\N	2026-01-10 01:30:25.026362	2026-01-10 01:30:25.026362
475	1.2.826.0.1.3680043.8.498.53427298755899726076266892152911492883	275a56d2-492910ab-26b99f8b-78b5eb1e-1aac2fd1	PR202508150001	067439	CHARLES^OKTRI^MUZIZAT^(POLI^:^UNIT^IGD)	1989-10-10	M	2025-08-15	13:12:56	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:25.03108	2026-01-10 01:30:25.033389	2026-01-10 01:30:25.031225	2026-01-10 01:30:25.033621
476	1.2.276.0.26.1.1.1.2.2025.263.39567.1535814	36e43676-87c4cb50-11604a51-1f51f9b4-200d0141		059161	Sanisem	\N	F	2025-08-15	17:59:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.036423	\N	2026-01-10 01:30:25.036575	2026-01-10 01:30:25.036576
478	1.2.276.0.26.1.1.1.2.2025.263.6053.5585920	573f5155-90e5e9e7-fad77b81-1f1a9e98-621fc756		066962	Julia	\N	F	2025-08-15	08:40:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.041905	\N	2026-01-10 01:30:25.042055	2026-01-10 01:30:25.042055
480	1.2.276.0.26.1.1.1.2.2025.263.8910.7395287	5cbc6d8e-0124b127-911dee2d-ccccfa1a-7afac295		040554	Indria Pradesti	\N	F	2025-08-15	09:28:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.047059	\N	2026-01-10 01:30:25.047209	2026-01-10 01:30:25.04721
484	1.2.276.0.26.1.1.1.2.2025.266.41550.2159505	264a1b80-74c5d641-44f62644-e3643efd-68c37b96		066649	Lusiana	\N	F	2025-08-18	18:32:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.078864	\N	2026-01-10 01:30:25.079061	2026-01-10 01:30:25.079062
486	1.2.276.0.26.1.1.1.2.2025.266.39854.5386195	47cd81e5-12d3120f-fe765dfe-f8afa359-1860a977		003593	Parwati	1993-04-18	F	2025-08-18	18:04:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.083866	\N	2026-01-10 01:30:25.084005	2026-01-10 01:30:25.084006
488	1.2.276.0.26.1.1.1.2.2025.266.40830.8319464	685b8366-e2bbf1d4-6a33ed9d-71fb0130-4f0c15b0		067366	Luli	\N	F	2025-08-18	18:20:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.088334	\N	2026-01-10 01:30:25.088477	2026-01-10 01:30:25.088478
490	1.2.276.0.26.1.1.1.2.2025.266.41834.7257681	6ce6e741-b3784d14-d83f1f23-b9578567-fa991d39		066248	Muna Inartika	\N	F	2025-08-18	18:37:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.093043	\N	2026-01-10 01:30:25.093195	2026-01-10 01:30:25.093195
494	1.2.276.0.26.1.1.1.2.2025.267.7798.6552804	0c7e091b-c8d64cf1-28fc0e01-796b3f1d-8f752ba6		007563	Titin	\N	F	2025-08-19	09:09:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.16885	\N	2026-01-10 01:30:25.169	2026-01-10 01:30:25.169001
481	1.2.826.0.1.3680043.8.498.12014296136098984715811778836754097621	8d2ad018-d79f0d4f-3d0a10e6-cb2ece10-281e555f	PR202508150001	067439	CHARLES^OKTRI^MUZIZAT^(POLI^:^UNIT^IGD)	1989-10-10	M	2025-08-15	13:12:56	Radiology Image Import		1	0		MATCHED	AUTO	1	2026-01-10 01:30:25.04948	2026-01-10 01:30:25.052285	2026-01-10 01:30:25.049628	2026-01-10 01:30:25.052487
482	1.2.826.0.1.3680043.8.498.36616448305526214824176884339555430596	70b6d003-8322181d-51cea72c-a14e7575-06c7ccee	PR202508160001	047280	H.MUDJADI^DJAJADINATA,^SE.MBA^(KAMAR^:^CRB^BED^3,^CHRYSANT^B)	1941-09-02	M	2025-08-16	13:12:56	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:25.058628	2026-01-10 01:30:25.061186	2026-01-10 01:30:25.05886	2026-01-10 01:30:25.061401
483	1.2.826.0.1.3680043.8.498.13124505518495484974530957004609597460	28d17343-a40df2b3-c2561209-1a7028a6-43f3524d	PR202508170001	067446	ABHINARA^REIGA^CHAERULLOH^(KAMAR^:^K00000858,^AGLONEMA C 1)	2025-05-26	M	2025-08-17	13:12:55	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.067154	\N	2026-01-10 01:30:25.067337	2026-01-10 01:30:25.067338
485	1.2.276.0.26.1.1.1.2.2025.266.7659.1562912	43b3e352-3832896c-ca39029d-4db4f1ab-0d7c0fa7		054029	Indriani Marcella	2003-03-23	F	2025-08-18	09:07:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.081598	\N	2026-01-10 01:30:25.081753	2026-01-10 01:30:25.081753
487	1.2.276.0.26.1.1.1.2.2025.266.6759.1605403	5da9c1fe-aa4206e7-893551a3-9490e4ea-a1b715fd		040512	Susi	\N	F	2025-08-18	08:52:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.086086	\N	2026-01-10 01:30:25.086232	2026-01-10 01:30:25.086233
489	1.2.276.0.26.1.1.1.2.2025.266.42231.515847	6bb8eced-cac8426b-a16792ea-86dbb104-2a90cc67		039942	Dwi	\N	F	2025-08-18	18:43:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.090571	\N	2026-01-10 01:30:25.090712	2026-01-10 01:30:25.090713
491	1.2.826.0.1.3680043.8.498.13041663145767324516816828168813309877	01d08767-e1faaa6f-1c98e1c7-82be0bda-202105c1	PR202508190003	067366	LULI^AFIANINGSIH^(KAMAR^:^AGD^BED^A,^AGLONEMA^D)	1996-05-14	F	2025-08-19	13:12:55	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.109702	\N	2026-01-10 01:30:25.110004	2026-01-10 01:30:25.110005
492	1.2.276.0.26.1.1.1.2.2025.267.47421.7549123	040b2067-82eeaa0c-cd515942-b95d4674-565a12ca	USG202508190040	055563	Devi Anggun	1995-12-26	F	2025-08-19	20:10:21			1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:25.113434	2026-01-10 01:30:25.115915	2026-01-10 01:30:25.113632	2026-01-10 01:30:25.162051
493	1.2.276.0.26.1.1.1.2.2025.267.4988.6696932	08872e10-3b5c624b-8b9b47d7-e96408ff-ba2872bf		050954	RUBIYATIN	\N	F	2025-08-19	08:23:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.166035	\N	2026-01-10 01:30:25.166245	2026-01-10 01:30:25.166245
495	1.2.276.0.26.1.1.1.2.2025.267.8162.1263129	1639bb69-ad78ac9f-db89ae24-326e9f34-b925ae4b		004325	Siti Asiah	\N	F	2025-08-19	09:16:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.171542	\N	2026-01-10 01:30:25.171689	2026-01-10 01:30:25.171689
497	1.2.276.0.26.1.1.1.2.2025.267.42441.2408393	1b2b9040-88d17199-52db46dc-cba7651c-f2b8aa21		066320	ESTI	\N	F	2025-08-19	18:47:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.176706	\N	2026-01-10 01:30:25.17691	2026-01-10 01:30:25.176911
499	1.2.826.0.1.3680043.8.498.25195897699677234576580883778511993880	40b3ee42-d739a822-6fe73e60-63298a4c-0a08d50c	PR202508190002	065860	FAHIRA^AL^KHAIRU^(POLI^:^KLINIK^ANAK)	2019-03-27	F	2025-08-19	13:12:55	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:25.182125	2026-01-10 01:30:25.184403	2026-01-10 01:30:25.182271	2026-01-10 01:30:25.184637
500	1.2.276.0.26.1.1.1.2.2025.267.34060.883338	4159afda-371b1350-f7c37d7f-feaf8f01-6be59c24		067462	Eka Rahmawati	\N	F	2025-08-19	16:27:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.187463	\N	2026-01-10 01:30:25.187611	2026-01-10 01:30:25.187611
502	1.2.826.0.1.3680043.8.498.85797516815047511508327828084630075031	8ed1f78d-5e5e34a2-e7f74987-88bc7ab9-4236d245	PR202508190004	065173	SITI^MUNAWAROH^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	1994-03-14	F	2025-08-19	13:12:55	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.192545	\N	2026-01-10 01:30:25.192695	2026-01-10 01:30:25.192695
504	1.2.826.0.1.3680043.8.498.30694305310344923125034257156088801109	1d9c128b-91341e76-528e1153-ca48bc62-315086d6	PR202508200002	064963	JUNA^ARSYAD^FIRDAUS^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2024-06-09	M	2025-08-20	13:12:55	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.211858	\N	2026-01-10 01:30:25.212089	2026-01-10 01:30:25.21209
506	1.2.276.0.26.1.1.1.2.2025.268.28275.6257953	2a24cf5d-06d9bb25-bc7ff301-f144a4fd-d76277a4		058337	Susendrati	1956-12-20	F	2025-08-20	14:51:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.217885	\N	2026-01-10 01:30:25.218179	2026-01-10 01:30:25.21818
508	1.2.826.0.1.3680043.8.498.23862214743950711799266364593811081255	3f565f81-916dff5b-1f20f6c3-5c0bce79-6e9dae28	PR202508200004	063600	SULAIMAN^ALBIRRU^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2021-12-07	M	2025-08-20	13:12:55	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.223389	\N	2026-01-10 01:30:25.223548	2026-01-10 01:30:25.223548
510	1.2.276.0.26.1.1.1.2.2025.268.9960.3571180	6ba5532d-84dd9157-29eb167c-88c526d7-92bee517		032080	Agil Nila Nur Fafiah	\N	F	2025-08-20	09:46:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.229082	\N	2026-01-10 01:30:25.229228	2026-01-10 01:30:25.229229
512	1.2.826.0.1.3680043.8.498.87671243006353302801068093124091763713	6e75db3b-82207c59-c8becf09-3b470b92-68120ff4	PR202508200001	067406	ARKA^GIBRAN^KHALIF^(KAMAR^:^K00000858,^AGLONEMA C 1)	2024-09-20	M	2025-08-20	13:12:55	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.233689	\N	2026-01-10 01:30:25.233843	2026-01-10 01:30:25.233844
514	1.2.276.0.26.1.1.1.2.2025.269.8210.8353775	2c8f125c-cb17759b-05e477d7-5ee3cac5-cf8fc539		044190	Lita Fiana	\N	F	2025-08-21	09:16:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.248372	\N	2026-01-10 01:30:25.248551	2026-01-10 01:30:25.248551
516	1.2.276.0.26.1.1.1.2.2025.269.40834.96190	40d2f326-22a7b6e6-478e41c9-8af9ade1-140f15f8		030691	Fitria	\N	F	2025-08-21	18:20:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.253008	\N	2026-01-10 01:30:25.253163	2026-01-10 01:30:25.253163
518	1.2.276.0.26.1.1.1.2.2025.269.40060.786158	6d36fdc8-ac5c8e9b-b153a263-31660512-5c07178b		016829	Siti Munawaroh	\N	F	2025-08-21	18:07:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.257846	\N	2026-01-10 01:30:25.257996	2026-01-10 01:30:25.257997
520	1.2.276.0.26.1.1.1.2.2025.270.45844.2473820	1c5f9c12-5113f38b-c9f0c337-367bef98-ac8066cd		039631	SEFTINA	\N	F	2025-08-22	19:44:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.275119	\N	2026-01-10 01:30:25.275301	2026-01-10 01:30:25.275301
522	1.2.276.0.26.1.1.1.2.2025.270.6231.4080605	4bb1af94-ee5b8a21-0573104b-ce961520-612b9d2c		067491	Anisa	\N	F	2025-08-22	08:43:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.280925	\N	2026-01-10 01:30:25.281229	2026-01-10 01:30:25.28123
524	1.2.826.0.1.3680043.8.498.97518566686265050655715667653276020948	a7d2cd66-0948aeec-23701d22-a4388c94-cc8cb48e	PR202508220003	067471	ROKAYAH^(KAMAR^:^ROSE1^BED^A,^ROSEMARY^1)	1971-04-24	F	2025-08-22	13:12:54	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.286462	\N	2026-01-10 01:30:25.286698	2026-01-10 01:30:25.286699
526	1.2.826.0.1.3680043.8.498.84290916808866160942888041688844754458	d6f71c24-40670595-4bad92f5-e9ce62ca-7d8e5271	PR202508220002	062956	GHIFARI^ALFARIZQI^(KAMAR^:^CRA^BED^1,^CHRYSANT^A)	2024-05-02	M	2025-08-22	13:12:54	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.292359	\N	2026-01-10 01:30:25.292506	2026-01-10 01:30:25.292507
528	1.2.826.0.1.3680043.8.498.37619905584664345411638587662963125236	0ac528a9-5aeae8bc-b56fc324-826cf53d-c32c3c8f	PR202508230002	067502	HAIDAR^AL^FAKHRI^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2021-01-05	M	2025-08-23	13:12:54	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.302235	\N	2026-01-10 01:30:25.302453	2026-01-10 01:30:25.302454
530	1.2.276.0.26.1.1.1.2.2025.273.8204.4226650	07e81d05-531d89e6-9e49e479-3d94974d-beb91ee8		061962	Samini	\N	F	2025-08-25	09:16:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.320192	\N	2026-01-10 01:30:25.320478	2026-01-10 01:30:25.320479
532	1.2.276.0.26.1.1.1.2.2025.273.8570.1146544	16d73bf3-b3e4e782-e034e5e7-b53e8092-b5977738		066746	Marni	\N	F	2025-08-25	09:22:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.326246	\N	2026-01-10 01:30:25.326396	2026-01-10 01:30:25.326396
534	1.2.276.0.26.1.1.1.2.2025.273.40690.2850087	4169a287-0f5a628b-a578f92f-ce7eadaf-6f20ef40		066982	WINDA	\N	F	2025-08-25	18:18:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.331802	\N	2026-01-10 01:30:25.331992	2026-01-10 01:30:25.331993
536	1.2.276.0.26.1.1.1.2.2025.273.9340.3964818	5ff310cc-d97c4a32-6b3b9655-6332fcb0-4acdb490		019768	Reni	\N	F	2025-08-25	09:35:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.33694	\N	2026-01-10 01:30:25.337092	2026-01-10 01:30:25.337093
496	1.2.276.0.26.1.1.1.2.2025.267.39546.4947850	169c6929-4e234caf-23a3e275-eb5d5b4a-b2082ff2		008845	Olidira Saputri	1992-04-26	F	2025-08-19	17:59:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.173942	\N	2026-01-10 01:30:25.17412	2026-01-10 01:30:25.17412
498	1.2.276.0.26.1.1.1.2.2025.267.44298.2734916	3fb112ce-6db85bad-420d2d73-3048c26c-fb2daff9		066762	Amelia	2003-07-08	F	2025-08-19	19:18:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.179421	\N	2026-01-10 01:30:25.179578	2026-01-10 01:30:25.179579
501	1.2.276.0.26.1.1.1.2.2025.267.41904.4111983	625da6d4-d0c66f35-d8bc02ad-1ef84c8b-3b15c657		067363	Radna Wati	1976-11-11	F	2025-08-19	18:38:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.189932	\N	2026-01-10 01:30:25.190088	2026-01-10 01:30:25.190088
503	1.2.276.0.26.1.1.1.2.2025.268.39304.8245006	0e390e16-1d132b44-0ee7e106-1ff10e99-f90c54ac		023901	Sri Kuntari	\N	F	2025-08-20	17:55:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.208719	\N	2026-01-10 01:30:25.209073	2026-01-10 01:30:25.209074
505	1.2.276.0.26.1.1.1.2.2025.268.34103.5668704	1fce2408-c361bd57-7843af07-cfca13d8-83fb2b65		038132	Sopiah	1996-08-12	F	2025-08-20	16:28:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.215011	\N	2026-01-10 01:30:25.215214	2026-01-10 01:30:25.215215
507	1.2.276.0.26.1.1.1.2.2025.268.41771.6796342	3f4da0ec-e3b4874e-afa4505a-2abc53e5-7b4e8588		060022	Mardhiyati	\N	F	2025-08-20	18:36:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.220859	\N	2026-01-10 01:30:25.221062	2026-01-10 01:30:25.221063
509	1.2.826.0.1.3680043.8.498.11665956622908638360554056214783274079	668dbfae-1cd4a5d0-446a63ad-88502a2c-931b3055	PR202508200005	067463	SUPARNO^(KAMAR^:^AGB^BED^3,^AGLONEMA^B)	1955-08-21	M	2025-08-20	13:12:55	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.226602	\N	2026-01-10 01:30:25.226749	2026-01-10 01:30:25.22675
511	1.2.276.0.26.1.1.1.2.2025.268.45800.32621	6e4ddecd-6f085ee1-622def44-91c9e3e9-46386a29		067475	Fransiska Tri	1986-06-22	F	2025-08-20	19:43:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.231396	\N	2026-01-10 01:30:25.23154	2026-01-10 01:30:25.23154
513	1.2.276.0.26.1.1.1.2.2025.269.5960.5336008	1dacb528-5b28249b-6acc7018-9f28ca9a-5bf71689		034980	Susi	\N	F	2025-08-21	08:39:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.245479	\N	2026-01-10 01:30:25.24576	2026-01-10 01:30:25.245761
515	1.2.276.0.26.1.1.1.2.2025.269.7579.1137465	30da5834-56ed5221-24379211-7906fbeb-0a88ef07		067478	Diyah	\N	F	2025-08-21	09:06:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.250657	\N	2026-01-10 01:30:25.250804	2026-01-10 01:30:25.250805
517	1.2.276.0.26.1.1.1.2.2025.269.36147.548036	459a8afa-9a39a205-c4525861-68eced73-66250622		067484	Fani S	\N	F	2025-08-21	17:02:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.255474	\N	2026-01-10 01:30:25.255618	2026-01-10 01:30:25.255618
519	1.2.276.0.26.1.1.1.2.2025.270.5096.6487511	1955612d-dadcf90a-c204dbbf-905361d0-1d18296b		067290	HENY MEYLIA	1988-05-27	F	2025-08-22	08:24:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.272128	\N	2026-01-10 01:30:25.272408	2026-01-10 01:30:25.272409
521	1.2.276.0.26.1.1.1.2.2025.270.11440.195527	3c128470-ae376941-3f0d6db5-b4c346c3-7e4324d3		061792	Nabila	\N	F	2025-08-22	10:10:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.277859	\N	2026-01-10 01:30:25.278055	2026-01-10 01:30:25.278056
523	1.2.276.0.26.1.1.1.2.2025.270.38485.778045	6917e6a1-03449909-696def19-632683dd-465b763b		061738	Siti Maesaroh	\N	F	2025-08-22	17:41:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.283738	\N	2026-01-10 01:30:25.283884	2026-01-10 01:30:25.283885
525	1.2.826.0.1.3680043.8.498.10277933446707952000477540926529606724	b799d8c3-78e3d95f-7a7aa91e-0c8804ae-c28d40d5	PR202508220001	062957	GHAFFI^ALFARIZQI^(KAMAR^:^K0000081,^CRHYSANT A 2)	2024-05-02	M	2025-08-22	13:12:54	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.289474	\N	2026-01-10 01:30:25.289647	2026-01-10 01:30:25.289647
527	1.2.826.0.1.3680043.8.498.36178628033086649283502368086821199167	f06bb1f3-84f53348-01affe05-16652d22-5db197c8	PR202508220004	066898	KAIZAN^ALFAREZKY^NUGROHO^(KAMAR^:^AGC2^BED^A,^AGLONEMA^C^2)	2025-06-05	M	2025-08-22	13:12:54	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.295114	\N	2026-01-10 01:30:25.295255	2026-01-10 01:30:25.295256
529	1.2.826.0.1.3680043.8.498.12839768752541136309400902992166484117	255ee881-09533c8d-f531d07f-2c74c42a-d93628ce	PR202508230001	052026	NOVELLA^FEISYA^MEITIKO^(KAMAR^:^CRB^BED^2,^CHRYSANT^B)	2016-11-11	F	2025-08-23	13:12:54	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.305419	\N	2026-01-10 01:30:25.305588	2026-01-10 01:30:25.305589
531	1.2.826.0.1.3680043.8.498.89261508245855119128237664417934398548	13a669fb-9fb46c69-c5e925b5-fa7dd1b7-ac81e91b	PR202508250001	067504	KHAYRA^AMILA^RUMMI^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	2022-08-17	F	2025-08-25	13:12:54	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.323283	\N	2026-01-10 01:30:25.323461	2026-01-10 01:30:25.323461
533	1.2.276.0.26.1.1.1.2.2025.273.43298.2706337	20b643f2-29ac0027-f9e00e15-abada73a-b4044f8f		55487	Marsini	\N	F	2025-08-25	19:01:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.328913	\N	2026-01-10 01:30:25.329113	2026-01-10 01:30:25.329114
535	1.2.276.0.26.1.1.1.2.2025.273.3779.2078696	50db3d01-b1b113fd-05364b10-49791385-03009ab1		060789	Nina	\N	F	2025-08-25	08:02:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.334479	\N	2026-01-10 01:30:25.334628	2026-01-10 01:30:25.334628
537	1.2.276.0.26.1.1.1.2.2025.273.4848.779790	6258595b-a723b7c6-6ee10060-63d0c56c-0d041e0c		067491	Anisa	\N	F	2025-08-25	08:20:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.339601	\N	2026-01-10 01:30:25.33979	2026-01-10 01:30:25.33979
539	1.2.276.0.26.1.1.1.2.2025.274.40108.5242595	4254b983-4296eca3-d9f9176d-224e00ae-3c430025		067417	Arnasih	\N	F	2025-08-26	18:08:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.351219	\N	2026-01-10 01:30:25.351454	2026-01-10 01:30:25.351455
541	1.2.276.0.26.1.1.1.2.2025.275.7912.1965972	0fa505b1-f3cf679c-91f54e9f-e23f3258-f05acaec		067534	Triyan Tri Lestari	\N	F	2025-08-27	09:11:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.36778	\N	2026-01-10 01:30:25.368063	2026-01-10 01:30:25.368064
543	1.2.276.0.26.1.1.1.2.2025.275.43469.6749938	51392021-43da45a4-8262c9f0-40e7f5f3-98e87177		063929	Asih Musriati	1989-03-29	F	2025-08-27	19:04:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.373966	\N	2026-01-10 01:30:25.374215	2026-01-10 01:30:25.374216
545	1.2.276.0.26.1.1.1.2.2025.275.36900.292685	61345301-dd5422a9-e3f464f9-08999249-efe3f591		038859	Riyan	\N	F	2025-08-27	17:15:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.380201	\N	2026-01-10 01:30:25.38037	2026-01-10 01:30:25.380371
547	1.2.276.0.26.1.1.1.2.2025.275.6091.6790969	6f797ceb-976a3c71-06e6a32a-55e439fc-6569cb1c		067533	Rosita Ismaniar	\N	F	2025-08-27	08:41:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.385004	\N	2026-01-10 01:30:25.38517	2026-01-10 01:30:25.385171
549	1.2.276.0.26.1.1.1.2.2025.276.9265.6356301	0795fea6-1b10323e-c030c525-f5f30715-a6d2aee2		060032	Dewi	\N	F	2025-08-28	09:34:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.402543	\N	2026-01-10 01:30:25.402827	2026-01-10 01:30:25.402828
551	1.2.276.0.26.1.1.1.2.2025.276.9131.3497777	44d79f04-d88e6a07-28455a38-13da6207-c41720b1		032751	Neni	\N	F	2025-08-28	09:32:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.407966	\N	2026-01-10 01:30:25.40814	2026-01-10 01:30:25.408141
553	1.2.276.0.26.1.1.1.2.2025.276.46840.6913701	526abdf2-5648958c-2a077c51-462f0ca8-654d2ea3		067562	Satiyem	\N	F	2025-08-28	20:00:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.413651	\N	2026-01-10 01:30:25.413883	2026-01-10 01:30:25.413884
555	1.2.826.0.1.3680043.8.498.63556706326317611625210038432954401101	9dbfb0fd-90cad9f8-37bcdb63-d4a8ec45-126fd62f	PR202508280003	067545	ASHEEQA^SHABIRA^NUGRAHA^(KAMAR^:^CRA^BED^2,^CHRYSANT^A)	2023-12-01	F	2025-08-28	13:12:53	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.419733	\N	2026-01-10 01:30:25.419902	2026-01-10 01:30:25.419902
557	1.2.826.0.1.3680043.8.498.43751004673308735978010862933316355367	e137b4e9-799e0552-978754f1-4a9da1ae-4b38ea82	PR202508280004	067521	ZAYYAN^ARKANA^(KAMAR^:^K00000858,^AGLONEMA C 1)	2025-06-21	M	2025-08-28	13:12:53	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.425356	\N	2026-01-10 01:30:25.42555	2026-01-10 01:30:25.42555
559	1.2.276.0.26.1.1.1.2.2025.277.37399.6586131	12737dbe-d5a0f16d-598b125c-cde66d76-db12fa31		063535	Septi	\N	F	2025-08-29	17:23:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.444517	\N	2026-01-10 01:30:25.444763	2026-01-10 01:30:25.444764
561	1.2.826.0.1.3680043.8.498.47009929135731741153605769314555687009	2a199606-03c46d97-63cfe5e9-d4cf1182-1f7bbeb1	PR202508290001	067097	LUFYA^FADIA^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2024-02-16	F	2025-08-29	13:12:53	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.449995	\N	2026-01-10 01:30:25.450147	2026-01-10 01:30:25.450148
538	1.2.276.0.26.1.1.1.2.2025.274.6850.1801386	22ca87e8-f87e1b27-8d5f4865-08610707-9acbb943		015577	Dewi	\N	F	2025-08-26	08:54:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.348215	\N	2026-01-10 01:30:25.348453	2026-01-10 01:30:25.348453
540	1.2.276.0.26.1.1.1.2.2025.274.47586.1736538	5965016c-051da04e-91d1f5e5-b6eef70e-cb97b63c		026968	WIWI	\N	F	2025-08-26	20:13:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.353823	\N	2026-01-10 01:30:25.353995	2026-01-10 01:30:25.353995
542	1.2.826.0.1.3680043.8.498.63133484912076145955840111757630732034	10f8c1a2-262495c1-3bd86d05-9f0a1202-02168cfa	PR202508270001	067526	ARSHAKA^PUTRA^WAHYU^HAFIZAN^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2025-06-13	M	2025-08-27	13:12:54	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.370662	\N	2026-01-10 01:30:25.370862	2026-01-10 01:30:25.370863
544	1.2.276.0.26.1.1.1.2.2025.275.41289.947662	5195de97-8a1e014e-8eecc289-c0ae152c-e2a06b9e		067540	Kuswati	1987-12-29	F	2025-08-27	18:28:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.377195	\N	2026-01-10 01:30:25.377442	2026-01-10 01:30:25.377443
546	1.2.276.0.26.1.1.1.2.2025.275.3376.5603198	639f80bc-f151e266-c395f80d-7ea8c7f0-46aea9b6		066701	Vinka	\N	F	2025-08-27	07:56:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.382744	\N	2026-01-10 01:30:25.382893	2026-01-10 01:30:25.382893
548	1.2.276.0.26.1.1.1.2.2025.275.38051.7732552	70adc8b3-d505cd15-2c3f6673-688ed4b3-affbc55e		067539	Istiqomatuu0fiah	\N	F	2025-08-27	17:34:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.387251	\N	2026-01-10 01:30:25.387393	2026-01-10 01:30:25.387393
550	1.2.276.0.26.1.1.1.2.2025.276.38649.1928624	268cb479-a1a2a3ac-b7b00ada-07dd526e-c23c3b43		066944	Anisa Setyowati	\N	F	2025-08-28	17:44:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.405451	\N	2026-01-10 01:30:25.405625	2026-01-10 01:30:25.405626
552	1.2.276.0.26.1.1.1.2.2025.276.46006.6782772	49121409-51e25ec2-a0cc97e6-8a55f2df-f05d6cf3		045526	Dini Sandita	1996-10-15	F	2025-08-28	19:46:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.410799	\N	2026-01-10 01:30:25.41102	2026-01-10 01:30:25.411021
554	1.2.276.0.26.1.1.1.2.2025.276.6679.3923356	57ef6c17-f42a1960-a9de7395-94fbade5-bf1d43fa		066621	Tri Yuhanda	1994-04-27	F	2025-08-28	08:51:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.416715	\N	2026-01-10 01:30:25.416944	2026-01-10 01:30:25.416945
556	1.2.826.0.1.3680043.8.498.17141594580147682389772067843915548829	c96aded5-22286a26-bd60d80f-4ae3f6fd-103f9f8c	PR202508280002	067542	DEXA^QUINTARA^JUNI^(KAMAR^:^CRA^BED^1,^CHRYSANT^A)	2020-06-01	F	2025-08-28	13:12:53	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.4226	\N	2026-01-10 01:30:25.422749	2026-01-10 01:30:25.42275
558	1.2.276.0.26.1.1.1.2.2025.277.41595.1781313	118809d4-0926d4fa-af956c98-1a02ee67-e2c8dd9a		055322	Wulan Safitri	\N	F	2025-08-29	18:33:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.440922	\N	2026-01-10 01:30:25.441212	2026-01-10 01:30:25.441213
560	1.2.276.0.26.1.1.1.2.2025.277.40229.7339575	1ea9a168-224d20ba-813e0446-fed12b7b-2928fa1d		038132	Sopiah	1996-08-12	F	2025-08-29	18:10:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.447409	\N	2026-01-10 01:30:25.447585	2026-01-10 01:30:25.447585
562	1.2.276.0.26.1.1.1.2.2025.277.41240.2423987	2a2e75dc-d955d08f-5df87d1f-1b3bc1c3-e79d1b1f		061583	Nurhayati	1996-03-08	F	2025-08-29	18:27:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.452627	\N	2026-01-10 01:30:25.45277	2026-01-10 01:30:25.452771
564	1.2.276.0.26.1.1.1.2.2025.277.35179.1736540	3557ded6-a3333060-dca805e2-a55d591c-dfd2d38d		010040	Wahyu Apriyani	\N	F	2025-08-29	16:46:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.457875	\N	2026-01-10 01:30:25.458088	2026-01-10 01:30:25.458089
566	1.2.276.0.26.1.1.1.2.2025.277.12677.6239661	6cf4bec5-1678e1d1-73dff635-bc825823-77bd0a52		059046	Widi	\N	F	2025-08-29	10:31:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.46404	\N	2026-01-10 01:30:25.464231	2026-01-10 01:30:25.464231
568	1.2.826.0.1.3680043.8.498.10582392330096472538485844576023532920	31eb94e9-3e28e0fd-76fd1625-a9c1bcd6-d7e8235f	PR202508310001	056601	FIRGINA^SYAKURA^RAMADHANI^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2002-12-01	F	2025-08-31	13:12:53	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.473267	\N	2026-01-10 01:30:25.473493	2026-01-10 01:30:25.473493
570	1.2.276.0.26.1.1.1.2.2025.280.11786.5452740	13c4806a-1a7c8775-e821c3f9-3292665a-bae46ad2		057349	Rini Lestari	\N	F	2025-09-01	10:16:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.500489	\N	2026-01-10 01:30:25.500713	2026-01-10 01:30:25.500714
572	1.2.276.0.26.1.1.1.2.2025.280.8222.65302	220841ff-ec8403a1-ffe06da4-df9e68e2-ba76497e		051173	Khusnul	\N	F	2025-09-01	09:17:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.505785	\N	2026-01-10 01:30:25.505927	2026-01-10 01:30:25.505927
574	1.2.276.0.26.1.1.1.2.2025.280.8672.1800983	3458db44-38b3662a-c802cdd3-695604ec-594cae32		066746	Marni	\N	F	2025-09-01	09:24:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.511785	\N	2026-01-10 01:30:25.511953	2026-01-10 01:30:25.511953
576	1.2.276.0.26.1.1.1.2.2025.280.40214.3954542	518c2db3-5550da13-ef3c0a2e-ce79dea5-cea87f63		067581	Lesty Meitika	1993-09-29	F	2025-09-01	18:10:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.517482	\N	2026-01-10 01:30:25.517648	2026-01-10 01:30:25.517649
578	1.2.276.0.26.1.1.1.2.2025.280.46634.581587	5c9f7dff-e522038b-8effd439-6179facc-d567bc8b		067584	KIKI AMELIA	\N	F	2025-09-01	19:57:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.523488	\N	2026-01-10 01:30:25.523665	2026-01-10 01:30:25.523666
580	1.2.276.0.26.1.1.1.2.2025.280.10969.2489637	65298b89-695183d7-a910cc6e-3ba51470-a4ee7def		067577	Gladis	\N	F	2025-09-01	10:02:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.529166	\N	2026-01-10 01:30:25.529357	2026-01-10 01:30:25.529358
582	1.2.276.0.26.1.1.1.2.2025.280.10379.6709159	6f1e400e-34d104aa-60eb21bd-d9a4fb0b-4b34aa48		056057	Aryani	\N	F	2025-09-01	09:52:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.534262	\N	2026-01-10 01:30:25.534526	2026-01-10 01:30:25.534526
584	1.2.826.0.1.3680043.8.498.51639951770263906279722178130531153806	fe9240d8-86179052-5b355a76-010cd1d4-213c3aaa	PR202509010001	018876	ENDANG^KUSMAWATI^(KAMAR^:^CRB^BED^3,^CHRYSANT^B)	1967-04-01	F	2025-09-01	13:12:52	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.540267	\N	2026-01-10 01:30:25.540451	2026-01-10 01:30:25.540451
586	1.2.276.0.26.1.1.1.2.2025.281.7379.470795	006851c4-f5bbf955-2c34da69-b8e7ab04-75cc7981		003593	Parwati	1993-04-18	F	2025-09-02	09:02:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.559816	\N	2026-01-10 01:30:25.560108	2026-01-10 01:30:25.560109
588	1.2.276.0.26.1.1.1.2.2025.281.6799.5799869	30e96049-e6c8f068-a0f070e7-d56281d2-d5047c88		067490	Tri Septyaningsih	\N	F	2025-09-02	08:53:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.565806	\N	2026-01-10 01:30:25.565952	2026-01-10 01:30:25.565952
590	1.2.276.0.26.1.1.1.2.2025.281.43840.6025484	453080fb-3d9ca97a-df8c6bb1-f2c64f44-6d900355		067261	Meyla	\N	F	2025-09-02	19:10:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.571254	\N	2026-01-10 01:30:25.571407	2026-01-10 01:30:25.571408
592	1.2.276.0.26.1.1.1.2.2025.281.6953.3389883	4af2a437-af96ea5a-b32b2918-26a080de-bbd15208		066816	Tian Tri	\N	F	2025-09-02	08:55:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.576344	\N	2026-01-10 01:30:25.576543	2026-01-10 01:30:25.576543
594	1.2.276.0.26.1.1.1.2.2025.281.37746.7564048	5e0c014d-7851b25f-b0070761-faca5623-511174c1		067593	Nurul Kholifah	2003-12-28	F	2025-09-02	17:29:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.581595	\N	2026-01-10 01:30:25.581748	2026-01-10 01:30:25.581748
596	1.2.826.0.1.3680043.8.498.13006951699054404473627243207755924319	fe2467cb-19c48f74-931cdae3-5a99e01b-bb08cfa5	PR202509020004	043354	ENDANG^YULIATI^KARTININGSIH^(KAMAR^:^AGC5^ISO^A,^AGLONEMA C 5)	1963-07-04	F	2025-09-02	13:12:52	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.586921	\N	2026-01-10 01:30:25.587071	2026-01-10 01:30:25.587072
598	1.2.276.0.26.1.1.1.2.2025.282.41036.6010416	47810fe5-98cb30ea-3eaef8e6-e3cf373f-cf6a2cc9		067610	Nina	\N	F	2025-09-03	18:23:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.602157	\N	2026-01-10 01:30:25.602333	2026-01-10 01:30:25.602334
600	1.2.276.0.26.1.1.1.2.2025.282.7952.4414395	53366e5d-b7e17db3-51324b79-edf8cd4d-c88af6a7		041424	Rezzita	\N	F	2025-09-03	09:12:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.6072	\N	2026-01-10 01:30:25.607347	2026-01-10 01:30:25.607348
602	1.2.276.0.26.1.1.1.2.2025.282.46013.5251465	5e6b99d3-242110d5-1e40c3b5-af35f146-9210b7e7		055124	TRI MUKTI	1996-08-19	F	2025-09-03	19:46:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.612634	\N	2026-01-10 01:30:25.612796	2026-01-10 01:30:25.612796
604	1.2.276.0.26.1.1.1.2.2025.283.46320.6618368	0af918e3-7c9fa5db-b4b4b8c2-df2f6fd2-f17704ff		067222	Fitriana	\N	F	2025-09-04	19:52:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.630814	\N	2026-01-10 01:30:25.631003	2026-01-10 01:30:25.631003
563	1.2.276.0.26.1.1.1.2.2025.277.6790.7306964	2a845202-b23bf365-f25a9fec-c5b56b1d-20e9b476		066019	Ade Nurul Fitriatun	\N	F	2025-08-29	08:53:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.455188	\N	2026-01-10 01:30:25.455342	2026-01-10 01:30:25.455342
565	1.2.826.0.1.3680043.8.498.16915211750038741320436567747140695894	696206bb-c3c9fc9a-566ee7f7-3e257a7d-df4bbf19	PR202508290003	067569	BAYI^NYONYA^DINI^SANDITA^AJI^(KAMAR^:^VUP.01,^INKUBATOR^&^^RANAP^BAYI^SAKIT)	2025-08-29	M	2025-08-29	13:12:53	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.460727	\N	2026-01-10 01:30:25.460941	2026-01-10 01:30:25.460942
567	1.2.826.0.1.3680043.8.498.81320856289308525654416850546471642468	9cc5c010-ae683466-87eacffc-44aee369-52d09434	PR202508290002	002029	OLIVIA^PUTRI^(KAMAR^:^AGD^BED^C,^AGLONEMA^D)	2015-11-17	F	2025-08-29	13:12:53	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.466488	\N	2026-01-10 01:30:25.466696	2026-01-10 01:30:25.466696
569	1.2.276.0.26.1.1.1.2.2025.280.346.3886691	12659e4a-bc1b4ab6-8292eafd-928e639a-6bdd9908		067574	Puput	\N	F	2025-09-01	07:05:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.497397	\N	2026-01-10 01:30:25.497684	2026-01-10 01:30:25.497685
571	1.2.276.0.26.1.1.1.2.2025.280.5536.6945531	189a5ab7-727762fb-5e8e307f-fc518080-0d2ddf4a		016782	Ana Rostiana	\N	F	2025-09-01	08:32:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.503361	\N	2026-01-10 01:30:25.503517	2026-01-10 01:30:25.503518
573	1.2.276.0.26.1.1.1.2.2025.280.41599.4422858	2d7b6465-50dded51-6134ad57-08574d15-b3caf0e3		067583	Cynthya	\N	F	2025-09-01	18:33:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.508836	\N	2026-01-10 01:30:25.50904	2026-01-10 01:30:25.509041
575	1.2.276.0.26.1.1.1.2.2025.280.45566.2943469	495889d9-4491b33e-2e633e7a-0b8a6c5b-89d55fc5		066871	PONI	\N	F	2025-09-01	19:39:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.514893	\N	2026-01-10 01:30:25.515069	2026-01-10 01:30:25.51507
577	1.2.276.0.26.1.1.1.2.2025.280.9791.7306026	5645eb4c-659ea84f-9a034607-ae00b585-fb696a1f		066659	Naryati	\N	F	2025-09-01	09:43:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.520786	\N	2026-01-10 01:30:25.521045	2026-01-10 01:30:25.521046
579	1.2.276.0.26.1.1.1.2.2025.280.47776.3546073	63dafcc0-3f0056b8-703706d3-23599fbe-94e383e7		035542	ALKHOLISOH	\N	F	2025-09-01	20:16:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.52627	\N	2026-01-10 01:30:25.526503	2026-01-10 01:30:25.526504
581	1.2.276.0.26.1.1.1.2.2025.280.40525.1632126	6d9ed311-76f60e08-fc72409b-5b204ab2-276b14e6		066305	Sinta Ita Mala	\N	F	2025-09-01	18:15:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.531741	\N	2026-01-10 01:30:25.531899	2026-01-10 01:30:25.531899
583	1.2.276.0.26.1.1.1.2.2025.280.46879.1529908	6f632d5c-0cda898f-04f7bd9a-3dc65bb6-3b898eb7		035624	Rita	\N	F	2025-09-01	20:01:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.53724	\N	2026-01-10 01:30:25.537392	2026-01-10 01:30:25.537392
585	1.2.826.0.1.3680043.8.498.10010409974347956206997163287001395483	ff3de850-d14431cd-f8f2229e-3143e1ef-fa2427f4	PR202509010004	062034	ELSHAKA^RAEES^NALA^(KAMAR^:^AGC2^BED^A,^AGLONEMA^C^2)	2024-03-11	M	2025-09-01	13:12:52	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.543245	\N	2026-01-10 01:30:25.54346	2026-01-10 01:30:25.54346
587	1.2.276.0.26.1.1.1.2.2025.281.38031.4382548	01727f25-243b18a8-1832e824-170d1398-df7a8c49		067491	Anisa	\N	F	2025-09-02	17:33:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.562883	\N	2026-01-10 01:30:25.563074	2026-01-10 01:30:25.56308
589	1.2.826.0.1.3680043.8.498.81375396024478975094829467830688081282	4173f3c8-ae80fe78-4fb51035-a308fb17-d08d1349	PR202509020003	067578	MUHAMMAD^HERJUNANTA^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2018-10-02	M	2025-09-02	13:12:52	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.568435	\N	2026-01-10 01:30:25.568585	2026-01-10 01:30:25.568585
591	1.2.276.0.26.1.1.1.2.2025.281.45445.5101997	4add0d1d-ae58b288-0d501a3d-89b6e03d-8c31a93c		063057	Mustafidah	\N	F	2025-09-02	19:37:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.5738	\N	2026-01-10 01:30:25.573943	2026-01-10 01:30:25.573943
593	1.2.276.0.26.1.1.1.2.2025.281.33168.6782392	58b2dfd3-27affd94-3977f93e-d7f6d2db-7e0e1247		064438	NANI	\N	F	2025-09-02	16:12:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.578976	\N	2026-01-10 01:30:25.579152	2026-01-10 01:30:25.579152
595	1.2.826.0.1.3680043.8.498.12771851951464822203627023883216136661	e408e1b8-1d0bb0fc-cae4438c-c7a4a424-e973e187	PR202509020002	030061	ATHIFA^NAYLA^PUTRI^ADELINA^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	2015-09-25	F	2025-09-02	13:12:52	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.584245	\N	2026-01-10 01:30:25.584392	2026-01-10 01:30:25.584393
597	1.2.826.0.1.3680043.8.498.84526758894550143651602011696292944581	3decd3f0-3ef31cb7-7748babe-56e58041-49c220ba	PR202509030001	055271	DEVIN^ADHYA^FAQIH^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2023-01-31	M	2025-09-03	13:12:52	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.598863	\N	2026-01-10 01:30:25.599135	2026-01-10 01:30:25.599136
599	1.2.276.0.26.1.1.1.2.2025.282.37748.2274918	49d95216-ee294c04-ddcee9a7-b3059b00-02796b6b		011950	Ratna	\N	F	2025-09-03	17:29:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.604752	\N	2026-01-10 01:30:25.604898	2026-01-10 01:30:25.604898
601	1.2.276.0.26.1.1.1.2.2025.282.5382.7227993	5dabeaff-cf1db61b-2cd4afc6-e08aa172-056946e5		066602	Suzan	\N	F	2025-09-03	08:29:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.60993	\N	2026-01-10 01:30:25.610139	2026-01-10 01:30:25.61014
603	1.2.826.0.1.3680043.8.498.39507200781855329992837040618497120546	003ba462-fef76c33-654cb17b-151425d0-5106a633	PR202509040003	067498	RUSYD^IZYAN^ALFARIZI^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2024-09-09	M	2025-09-04	13:12:51	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.627371	\N	2026-01-10 01:30:25.627649	2026-01-10 01:30:25.627649
605	1.2.826.0.1.3680043.8.498.13347027902341927828059289884297427237	1761c141-5d87ba4f-84bf0775-fb2a0ddc-b89f6b0e	PR202509040004	059519	AUREL^SITI^KHADIJAH^(KAMAR^:^AGC6^BED^A,^AGLONEMA C 6)	2023-09-22	F	2025-09-04	13:12:51	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.633478	\N	2026-01-10 01:30:25.633623	2026-01-10 01:30:25.633623
607	1.2.826.0.1.3680043.8.498.28761518466473750969229260649966403579	3eab036c-f6574aa9-4a6f7f3a-3ce5536c-6becd951	PR202509040002	067612	JOHAN^MAHARDHIKA^EFENDI^^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	2023-08-25	M	2025-09-04	13:12:52	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.63881	\N	2026-01-10 01:30:25.638952	2026-01-10 01:30:25.638952
609	1.2.276.0.26.1.1.1.2.2025.283.8046.915378	5d591f52-3b808cda-9f51156a-3a2e68fd-bcc0ad77		067140	Berliana	\N	F	2025-09-04	09:14:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.644551	\N	2026-01-10 01:30:25.644715	2026-01-10 01:30:25.644716
611	1.2.276.0.26.1.1.1.2.2025.283.39220.5248849	6be3750c-fa74465f-18e70143-a24ef3f0-0589e2db		067484	Fani S	\N	F	2025-09-04	17:53:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.65009	\N	2026-01-10 01:30:25.650236	2026-01-10 01:30:25.650236
613	1.2.276.0.26.1.1.1.2.2025.284.6700.7453529	31b941ac-5b8f6278-ad378ef3-34e32e4a-dd8b58a8		067045	Nimas Zulfi Salsabila	\N	F	2025-09-05	08:51:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.664243	\N	2026-01-10 01:30:25.664408	2026-01-10 01:30:25.664408
615	1.2.276.0.26.1.1.1.2.2025.284.52610.2227946	47af8044-b1de346d-c1119b71-3f0c6942-97efc26f		066602	Suzan	\N	F	2025-09-05	21:36:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.669826	\N	2026-01-10 01:30:25.669968	2026-01-10 01:30:25.669968
617	1.2.276.0.26.1.1.1.2.2025.284.4404.5715603	597fecb8-2b98c67d-1243bf29-5e891f9b-c798d1ac		059814	Lie Li Na	\N	F	2025-09-05	08:13:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.674732	\N	2026-01-10 01:30:25.674894	2026-01-10 01:30:25.674895
619	1.2.276.0.26.1.1.1.2.2025.287.10522.7846726	0db7ca10-1f3a17ae-91971011-c6ead2de-88b0d148		067641	Sri Wahyuni	\N	F	2025-09-08	09:55:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.699358	\N	2026-01-10 01:30:25.699576	2026-01-10 01:30:25.699576
621	1.2.276.0.26.1.1.1.2.2025.287.9329.2059850	16bfc944-5eb45975-65706afb-aa008dd3-c013dae9		064793	Yanti	\N	F	2025-09-08	09:35:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.704535	\N	2026-01-10 01:30:25.704681	2026-01-10 01:30:25.704681
623	1.2.276.0.26.1.1.1.2.2025.287.5363.917264	1a77590d-b02c1fed-420af4c9-c0118e37-cfa89b60		065950	Valentina Kusumawardani	2005-02-22	F	2025-09-08	08:29:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.709404	\N	2026-01-10 01:30:25.709558	2026-01-10 01:30:25.709558
625	1.2.276.0.26.1.1.1.2.2025.287.8140.8281873	26df574f-d77db14c-b32934b1-dab2f45c-876e6abb		066617	Mia	\N	F	2025-09-08	09:15:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.714726	\N	2026-01-10 01:30:25.714877	2026-01-10 01:30:25.714877
606	1.2.276.0.26.1.1.1.2.2025.283.43988.93988	254844d9-10835479-a5ce3410-f75086d7-bbe5e4b0		066280	Monika Permata Sari	\N	F	2025-09-04	19:13:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.636158	\N	2026-01-10 01:30:25.636308	2026-01-10 01:30:25.636309
608	1.2.276.0.26.1.1.1.2.2025.283.2618.2890732	48c63ef8-7ea2b271-a85e507d-1f0a3897-f8d794b8		067300	PUTRI FATIMAH A	\N	F	2025-09-04	07:43:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.641619	\N	2026-01-10 01:30:25.641782	2026-01-10 01:30:25.641783
610	1.2.276.0.26.1.1.1.2.2025.283.7160.606003	6333c30c-b16a13d9-7c93e628-788870ac-7a4d5002		059828	Ernawati	\N	F	2025-09-04	08:59:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.647511	\N	2026-01-10 01:30:25.647675	2026-01-10 01:30:25.647676
612	1.2.276.0.26.1.1.1.2.2025.284.5407.5461674	2f500dca-b449700f-2f7e8dde-172bb2e8-b99c4ed7		066976	Vety	\N	F	2025-09-05	08:30:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.661142	\N	2026-01-10 01:30:25.661382	2026-01-10 01:30:25.661383
614	1.2.826.0.1.3680043.8.498.95482698505966343027782560889445594013	3a051328-d79dc135-ec259242-b4de3679-e469beba	PR202509050001	067605	HARI^ADHANDI^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2000-03-16	M	2025-09-05	13:12:51	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.666955	\N	2026-01-10 01:30:25.667106	2026-01-10 01:30:25.667106
616	1.2.276.0.26.1.1.1.2.2025.284.7466.5569175	47e3032b-d7361d8a-a36947d2-b5e73587-0eae97ae		064059	Iin Lestari	\N	F	2025-09-05	09:04:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.672261	\N	2026-01-10 01:30:25.67241	2026-01-10 01:30:25.67241
618	1.2.276.0.26.1.1.1.2.2025.287.44937.4251587	0424ce2b-f35a7969-4a94e473-c6b02356-38a535cc		018627	Nimatul Choeriyah	\N	F	2025-09-08	19:28:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.696045	\N	2026-01-10 01:30:25.696338	2026-01-10 01:30:25.696338
620	1.2.276.0.26.1.1.1.2.2025.287.41564.294904	13d2ade8-4291442a-cecb6019-27549026-67250d86		023147	MELINDA	\N	F	2025-09-08	18:32:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.702002	\N	2026-01-10 01:30:25.702173	2026-01-10 01:30:25.702173
622	1.2.276.0.26.1.1.1.2.2025.287.5975.5621642	1a115390-2962ee19-cb5903d4-b1dde097-e9d8c50c		067649	Yudha	\N	F	2025-09-08	08:39:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.706917	\N	2026-01-10 01:30:25.70707	2026-01-10 01:30:25.707071
624	1.2.276.0.26.1.1.1.2.2025.287.8802.1112992	20702043-be85654d-7f828589-9e5a2dfe-36af3e1e		067516	Maelia	\N	F	2025-09-08	09:26:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.711976	\N	2026-01-10 01:30:25.712141	2026-01-10 01:30:25.712141
626	1.2.826.0.1.3680043.8.498.57066979177525962038062933176752025620	49c48c84-efa648fc-d0ef1327-c3b3f51e-5397b9f7	PR202509080002	024318	MARIA^GORETI^SULIYEM^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	1968-10-13	F	2025-09-08	13:12:51	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.717246	\N	2026-01-10 01:30:25.717397	2026-01-10 01:30:25.717397
628	1.2.276.0.26.1.1.1.2.2025.287.9648.6304750	674ab377-d41903d5-6a72c6b4-46b55951-cf8beb83		067523	KHUSNUL CHOTIMAH	\N	F	2025-09-08	09:40:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.722517	\N	2026-01-10 01:30:25.722667	2026-01-10 01:30:25.722668
630	1.2.826.0.1.3680043.8.498.22388769215690712234738848749208719098	b68866cf-6e70a4f7-9c21cc46-8c09857a-51f36f2f	PR202509080004	060877	KEISHA^PUTRI^RAMADHANI^(KAMAR^:^AGD^BED^D,^AGLONEMA^D)	2020-05-10	F	2025-09-08	13:12:51	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.728806	\N	2026-01-10 01:30:25.729067	2026-01-10 01:30:25.729068
632	1.2.276.0.26.1.1.1.2.2025.288.41357.5486392	130f571e-1c4d5373-49b1a3fb-6a95981b-91253db7		061208	Mahmudah	1979-03-15	F	2025-09-09	18:29:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.745312	\N	2026-01-10 01:30:25.745601	2026-01-10 01:30:25.745601
634	1.2.276.0.26.1.1.1.2.2025.288.37903.5733827	2bed00a1-4e3a219a-df73dfd0-72421eff-d0b4862d		067345	Nur Tina	\N	F	2025-09-09	17:31:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.75125	\N	2026-01-10 01:30:25.751395	2026-01-10 01:30:25.751396
636	1.2.276.0.26.1.1.1.2.2025.288.6203.3405611	2efe3df1-6bc5493d-1401118f-6964e3cd-3dc88685		066750	Putri Dwi	2004-04-12	F	2025-09-09	08:43:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.756194	\N	2026-01-10 01:30:25.756335	2026-01-10 01:30:25.756336
638	1.2.276.0.26.1.1.1.2.2025.288.40695.1582297	55dc0cbf-0475c57e-50e23a11-8d09705c-7f8ca6ff		066001	Laila	\N	F	2025-09-09	18:18:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.761969	\N	2026-01-10 01:30:25.762163	2026-01-10 01:30:25.762164
640	1.2.276.0.26.1.1.1.2.2025.289.41255.6902542	0ba471f7-20fe6eb7-aa5239c9-c9de1820-55170cbb		066119	Selly	\N	F	2025-09-10	18:27:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.777961	\N	2026-01-10 01:30:25.778213	2026-01-10 01:30:25.778214
642	1.2.826.0.1.3680043.8.498.28908879720887375949201248346727810720	299d9c3b-513cd472-f84e97bd-fc82ceaa-b78c3246	PR202509100001	057537	SANIS^(KAMAR^:^CRA^BED^1,^CHRYSANT^A)	1962-11-27	F	2025-09-10	13:12:51	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.783555	\N	2026-01-10 01:30:25.783699	2026-01-10 01:30:25.7837
644	1.2.276.0.26.1.1.1.2.2025.289.7938.3681882	4c030dde-028b7d75-a2631b17-5bb69788-2a00eb92		067300	PUTRI FATIMAH A	\N	F	2025-09-10	09:12:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.789095	\N	2026-01-10 01:30:25.789246	2026-01-10 01:30:25.789247
646	1.2.276.0.26.1.1.1.2.2025.290.8763.4462465	065ab1d3-6e333c1c-6510544e-4489e1ec-0b8ad1ea		067549	Nur Mustanginah	\N	F	2025-09-11	09:26:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.805667	\N	2026-01-10 01:30:25.805941	2026-01-10 01:30:25.805942
648	1.2.826.0.1.3680043.8.498.97440616424185676172318610082942780030	2142e4c5-aeb88b27-765812f5-b7e6bd56-6666cef8	PR202509110002	050466	RAFFASYA^QIYAS^IRAWAN^(KAMAR^:^AGC5^ISO^A,^AGLONEMA C 5)	2020-06-18	M	2025-09-11	13:12:50	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.811922	\N	2026-01-10 01:30:25.812155	2026-01-10 01:30:25.812155
650	1.2.276.0.26.1.1.1.2.2025.290.37774.4357481	32bc9239-71215e2a-49a34e7a-b5a3e782-7cca3a17		067687	Esa	1996-05-17	F	2025-09-11	17:29:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.817679	\N	2026-01-10 01:30:25.817824	2026-01-10 01:30:25.817824
652	1.2.276.0.26.1.1.1.2.2025.290.33106.6307814	5be4e6e5-e990fcce-6f2676c4-af662132-d0517047		023313	Lucky Andiyan	1991-09-18	F	2025-09-11	16:11:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.823351	\N	2026-01-10 01:30:25.823496	2026-01-10 01:30:25.823497
654	1.2.276.0.26.1.1.1.2.2025.291.5162.1785403	23b2a671-4dcb6934-ea3cf7be-9145cb86-6874aa72		066854	Widhiatul	\N	F	2025-09-12	08:26:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.842462	\N	2026-01-10 01:30:25.842849	2026-01-10 01:30:25.84285
656	1.2.276.0.26.1.1.1.2.2025.291.4932.376468	367c1875-33f62b3b-2449d0f9-589f70cd-f8826702		060153	Suratmi	\N	F	2025-09-12	08:22:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.849245	\N	2026-01-10 01:30:25.84943	2026-01-10 01:30:25.849431
658	1.2.276.0.26.1.1.1.2.2025.291.39243.2354866	53625dab-629e31ca-ac46198e-b48d6728-ff8b54bc		066360	Wiwin Widya	1997-04-01	F	2025-09-12	17:54:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.854507	\N	2026-01-10 01:30:25.854654	2026-01-10 01:30:25.854654
660	1.2.276.0.26.1.1.1.2.2025.291.42408.5666716	5fd190ec-6115c35d-0d5a2924-0c25119e-526207ef		066691	Tutung	\N	F	2025-09-12	18:46:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.860581	\N	2026-01-10 01:30:25.860843	2026-01-10 01:30:25.860844
662	1.2.276.0.26.1.1.1.2.2025.291.43040.1261348	6bbdcd61-f28334c9-728b88c6-1228af9b-7ee6cc56		067698	FENESA	\N	F	2025-09-12	18:57:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.86669	\N	2026-01-10 01:30:25.866899	2026-01-10 01:30:25.866899
664	1.2.826.0.1.3680043.8.498.11814324919036957839897179418197025184	0e988f00-0bb81794-8b8dc488-8b9c4079-0e67bc71	PR202509130002	067702	YULIANA^NADHIRA^SAPUTRI^(KAMAR^:^AGC2^BED^A,^AGLONEMA^C^2)	2022-02-19	F	2025-09-13	13:12:50	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.879123	\N	2026-01-10 01:30:25.879402	2026-01-10 01:30:25.879403
666	1.2.826.0.1.3680043.8.498.93418465599085323345186687614167124715	1e08ef23-b9472790-74000002-fd581df7-f97716fe	PR202509130003	067701	HENDRO^SETYA^WIDODO^(KAMAR^:^ROSE6^BED^A,^ROSEMARY^6)	1980-12-08	M	2025-09-13	13:12:50	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.885887	\N	2026-01-10 01:30:25.886067	2026-01-10 01:30:25.886068
668	1.2.826.0.1.3680043.8.498.12447246787714847664099154606390634875	32f144b8-05240fd8-ac8ab39a-d0bb2231-367d9919	PR202509140002	067709	SAYID^ALFADHIL^(POLI^:^UNIT^IGD)	2010-06-22	M	2025-09-14	13:12:50	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.897683	\N	2026-01-10 01:30:25.897984	2026-01-10 01:30:25.897985
670	1.2.276.0.26.1.1.1.2.2025.294.7427.24406	13c6f5db-c6152517-b45a9bee-bba40057-6c9a2c87		066602	Suzan	\N	F	2025-09-15	09:03:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.921332	\N	2026-01-10 01:30:25.921621	2026-01-10 01:30:25.921622
627	1.2.276.0.26.1.1.1.2.2025.287.48320.2047356	5b9d8fb5-76ef902f-c15a7ec3-329c6b72-40483ac1		049077	Estria	1990-10-28	F	2025-09-08	20:25:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.720108	\N	2026-01-10 01:30:25.720253	2026-01-10 01:30:25.720253
629	1.2.826.0.1.3680043.8.498.66082999689598849820281847944833304844	b2823be4-da511ac7-6ac9e17f-86d3fb55-d67303b5	PR202509080001	067645	NOVIAN^WIJOYO^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2021-11-26	M	2025-09-08	13:12:51	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.725215	\N	2026-01-10 01:30:25.725415	2026-01-10 01:30:25.725416
631	1.2.826.0.1.3680043.8.498.62758163543739874863271104458369100902	da4e911c-cd091fed-292009b9-29dc7e0d-52131b8c	PR202509080005	067654	KEVIN^RISKY^NURJUNIANTO^(KAMAR^:^AGC6^BED^A,^AGLONEMA C 6)	2015-06-09	M	2025-09-08	13:12:51	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.732296	\N	2026-01-10 01:30:25.732512	2026-01-10 01:30:25.732512
633	1.2.276.0.26.1.1.1.2.2025.288.42844.916253	155b0f68-cb557db2-dbcfd00a-bc65139b-013eb125		065262	SAKDIAH	\N	F	2025-09-09	18:54:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.748675	\N	2026-01-10 01:30:25.748845	2026-01-10 01:30:25.748845
635	1.2.276.0.26.1.1.1.2.2025.288.42146.3342219	2de9efab-43075b8d-c3ad0ee3-e3b290ea-198328d1		067125	AMALIA	\N	F	2025-09-09	18:42:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.753722	\N	2026-01-10 01:30:25.753873	2026-01-10 01:30:25.753874
637	1.2.276.0.26.1.1.1.2.2025.288.4551.5482321	49c90d8a-60faf94d-6b409dd5-992b241b-5a8be213		067663	Dwi Fatul Habibah	\N	F	2025-09-09	08:15:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.758756	\N	2026-01-10 01:30:25.758973	2026-01-10 01:30:25.758973
639	1.2.276.0.26.1.1.1.2.2025.289.28276.980760	08c2fc35-8d9ce93c-456c7789-2bea1579-1767c5d5		064066	DESTAZHIA MAHARANI	2010-12-26	F	2025-09-10	14:51:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.774456	\N	2026-01-10 01:30:25.774723	2026-01-10 01:30:25.774723
641	1.2.276.0.26.1.1.1.2.2025.289.39686.7269552	1cbd502f-f26d6681-ccd9d897-b9eaeb1d-b5ff6bc0		067677	WAHYUNI	\N	F	2025-09-10	18:01:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.781024	\N	2026-01-10 01:30:25.781182	2026-01-10 01:30:25.781183
643	1.2.276.0.26.1.1.1.2.2025.289.39298.5308380	49c48b96-ebd41de3-0fa6ffc4-2ddbedf0-4979a694		050498	SOFIA	\N	F	2025-09-10	17:54:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.786447	\N	2026-01-10 01:30:25.786608	2026-01-10 01:30:25.786608
645	1.2.276.0.26.1.1.1.2.2025.289.6382.556706	71011d2e-e2718859-863583d4-2ddf768b-296aafa3		067185	Della Pungki Novalin	\N	F	2025-09-10	08:46:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.791744	\N	2026-01-10 01:30:25.7919	2026-01-10 01:30:25.7919
647	1.2.276.0.26.1.1.1.2.2025.290.40053.3585581	123c4548-caf52041-862465ea-2b87017a-fa276843		067485	Sobarina	\N	F	2025-09-11	18:07:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.808752	\N	2026-01-10 01:30:25.808981	2026-01-10 01:30:25.808982
649	1.2.276.0.26.1.1.1.2.2025.290.42207.3047412	32018fa1-77690c11-92ded62c-00d1695a-15473e01		067540	Kuswati	1987-12-29	F	2025-09-11	18:43:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.814939	\N	2026-01-10 01:30:25.815103	2026-01-10 01:30:25.815104
651	1.2.826.0.1.3680043.8.498.10030226968662962338059625364243434591	579c4afd-4276fc2d-aaead40b-5ad9dd15-8a8f0fd7	PR202509110001	067682	MUSA^TSAAQIB^PRISHAYURA^(KAMAR^:^K0000087,^CRHYSANT A 1)	2024-11-07	M	2025-09-11	13:12:51	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.820365	\N	2026-01-10 01:30:25.820508	2026-01-10 01:30:25.820508
653	1.2.276.0.26.1.1.1.2.2025.290.38303.5160800	5d6d9dc4-e815dec5-717ed0bc-552936e6-a2847e75		067688	Meili	\N	F	2025-09-11	17:38:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.826259	\N	2026-01-10 01:30:25.826531	2026-01-10 01:30:25.826532
655	1.2.276.0.26.1.1.1.2.2025.291.4144.2948552	2bb40f23-3d98294a-07955255-1d28b9ca-ace90073		066019	Ade Nurul Fitriatun	\N	F	2025-09-12	08:09:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.846121	\N	2026-01-10 01:30:25.846354	2026-01-10 01:30:25.846355
657	1.2.276.0.26.1.1.1.2.2025.291.36114.1564408	4f6d2016-91b66285-ed99e59b-37c57479-70df2668		067696	Khusnul	\N	F	2025-09-12	17:01:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.851822	\N	2026-01-10 01:30:25.851979	2026-01-10 01:30:25.851979
659	1.2.826.0.1.3680043.8.498.31463633852442152029941667799608179796	5e698460-095aba4d-c5f6ee5b-b2045f6e-8f981d72	PR202509120002	067685	ALEENA^KIMORA^AUFABELL^(KAMAR^:^AGC2^BED^B,^AGLONEMA^C^2)	2025-02-22	F	2025-09-12	13:12:50	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.85702	\N	2026-01-10 01:30:25.857284	2026-01-10 01:30:25.857286
661	1.2.276.0.26.1.1.1.2.2025.291.41344.6074353	6a759a3a-359a9720-7372b096-2c4e77b8-c01e7c15		064603	DEVI EKA	\N	F	2025-09-12	18:29:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.863709	\N	2026-01-10 01:30:25.863948	2026-01-10 01:30:25.863949
663	1.2.826.0.1.3680043.8.498.82875000081822335355278530105327297732	75c5f477-dedfcbe6-d5a6745b-ac420613-700bac1d	PR202509120001	050785	ALBANI^BRILIAN^SALMANAN^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	2022-02-17	M	2025-09-12	13:12:50	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.869841	\N	2026-01-10 01:30:25.870026	2026-01-10 01:30:25.870026
665	1.2.826.0.1.3680043.8.498.89811819899534610023236200046663203024	15f1cefe-0e5b642f-a8124726-65e47a97-e6194eff	PR202509130001	067695	DAVIRA^AYUNINDYA^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2019-11-19	F	2025-09-13	13:12:50	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.882717	\N	2026-01-10 01:30:25.882973	2026-01-10 01:30:25.882973
667	1.2.826.0.1.3680043.8.498.12064351720598221661036029064085887294	0e4a0cd9-1edbcb3c-344dbcd5-b59b2db0-99b2d34d	PR202509140002	067709	SAYID^ALFADHIL^(POLI^:^UNIT^IGD)	2010-06-22	M	2025-09-14	13:12:49	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.894039	\N	2026-01-10 01:30:25.894311	2026-01-10 01:30:25.894312
669	1.2.826.0.1.3680043.8.498.11910869600313874945534536524371721831	7c837e5c-30cb843e-8c17567e-556e43f3-74ad0d02	PR202509140001	067708	ABIYYU^RAYYAN^MUJIONO^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2019-11-21	M	2025-09-14	13:12:50	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.901058	\N	2026-01-10 01:30:25.90126	2026-01-10 01:30:25.901261
671	1.2.276.0.26.1.1.1.2.2025.294.8959.8159223	15e0cf54-ba872ce4-50d71c73-d493dc72-7a1922e8		067715	Rizki	\N	F	2025-09-15	09:29:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.92472	\N	2026-01-10 01:30:25.925042	2026-01-10 01:30:25.925043
673	1.2.826.0.1.3680043.8.498.99674155962318502434380122734608050431	2873f067-82893773-1002e32a-f0e4b192-8d26c445	PR202509150001	066164	ASHEEQA^NAUMIRA^HABIBAH^(KAMAR^:^AGB^BED^8,^AGLONEMA^B)	2024-08-17	F	2025-09-15	13:12:49	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.930635	\N	2026-01-10 01:30:25.930856	2026-01-10 01:30:25.930857
675	1.2.276.0.26.1.1.1.2.2025.294.42200.5167207	44097187-57e124e8-0eeaa729-f893bac6-80ec9541		066280	Monika Permata Sari	\N	F	2025-09-15	18:43:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.937146	\N	2026-01-10 01:30:25.937335	2026-01-10 01:30:25.937335
677	1.2.276.0.26.1.1.1.2.2025.294.45038.2620299	4723e92c-96f59be3-3a4ca1ef-04985724-577efb30		022909	Agustin	\N	F	2025-09-15	19:30:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.943618	\N	2026-01-10 01:30:25.943895	2026-01-10 01:30:25.943896
679	1.2.276.0.26.1.1.1.2.2025.294.9475.6675622	4f55fc1f-27665110-43206aa0-3a5f1811-37ec7842		066962	Julia	\N	F	2025-09-15	09:37:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.949139	\N	2026-01-10 01:30:25.9493	2026-01-10 01:30:25.9493
681	1.2.276.0.26.1.1.1.2.2025.294.7779.4766502	68875050-09beba2b-1051cf61-3de3c7c6-d14206e8		067474	Suarvi	\N	F	2025-09-15	09:09:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.953748	\N	2026-01-10 01:30:25.953898	2026-01-10 01:30:25.953899
683	1.2.276.0.26.1.1.1.2.2025.295.46138.6138027	09296e8b-72b36b57-77ad4a68-6e5c8e4b-b1910d3c		067738	Ikanawati Dewi I	\N	F	2025-09-16	19:48:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.97568	\N	2026-01-10 01:30:25.975972	2026-01-10 01:30:25.975973
685	1.2.276.0.26.1.1.1.2.2025.295.44676.1703702	0fa90e24-c7d6dfaa-587739e5-85b13e15-bae330cc		067737	Desi	\N	F	2025-09-16	19:24:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.981325	\N	2026-01-10 01:30:25.981537	2026-01-10 01:30:25.981538
687	1.2.826.0.1.3680043.8.498.62020515593480890552433727228215408506	168cd61f-fd623b2f-64e4e6f9-305a345b-3bf11765	PR202509160003	067734	NAFHIZA^ARSILA^LATIEFAH^(KAMAR^:^AGC2^BED^A,^AGLONEMA^C^2)	2018-03-14	F	2025-09-16	13:12:49	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.987128	\N	2026-01-10 01:30:25.987305	2026-01-10 01:30:25.987306
672	1.2.276.0.26.1.1.1.2.2025.294.6576.1571651	17915751-87dd12b2-9537c1fd-ee743a1c-a3304fac		066659	Naryati	\N	F	2025-09-15	08:49:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.927649	\N	2026-01-10 01:30:25.927848	2026-01-10 01:30:25.927849
674	1.2.276.0.26.1.1.1.2.2025.294.46589.3759046	3860ece2-e4373eb4-6a1973b4-2b999662-66c51b7b		066827	Tuti Ulfah	\N	F	2025-09-15	19:56:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.933788	\N	2026-01-10 01:30:25.933976	2026-01-10 01:30:25.933977
676	1.2.276.0.26.1.1.1.2.2025.294.10144.6586128	470a8c68-42c765b0-7016be61-c02fcfce-4d71c08d		023058	Sudarsih	\N	F	2025-09-15	09:49:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.940081	\N	2026-01-10 01:30:25.940249	2026-01-10 01:30:25.94025
678	1.2.276.0.26.1.1.1.2.2025.294.44243.1987735	4cb5c812-8d905d59-057117ed-980d58be-9bdfb09d		067468	Farida Lin Sururoh	\N	F	2025-09-15	19:17:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.946678	\N	2026-01-10 01:30:25.946891	2026-01-10 01:30:25.946892
680	1.2.276.0.26.1.1.1.2.2025.294.8311.450486	5d95ef3b-f88822ab-0cdf7670-bcbed0d1-e78b4e01		037923	NENI	\N	F	2025-09-15	09:18:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.951421	\N	2026-01-10 01:30:25.951568	2026-01-10 01:30:25.951568
682	1.2.826.0.1.3680043.8.498.11121611051197644084980898270401059146	d4590a2a-718bbae9-7c8f6e86-640a925b-d6b3e160	PR202509150003	067720	TANISHA^ADZKIYA^SHANUM^(KAMAR^:^ROSE3^BED^A,^ROSEMARY^3)	2021-12-23	F	2025-09-15	13:12:49	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.956246	\N	2026-01-10 01:30:25.95639	2026-01-10 01:30:25.956391
684	1.2.276.0.26.1.1.1.2.2025.295.40025.5078903	0ee7ef32-9796ee2f-f9dcf377-6a829594-2626d1f0		067736	Tati Sulastri	\N	F	2025-09-16	18:07:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.978689	\N	2026-01-10 01:30:25.978902	2026-01-10 01:30:25.978903
686	1.2.276.0.26.1.1.1.2.2025.295.3770.7173912	15bf62a6-66b495e2-5aa6587b-890a5ae9-0a869efa		035810	Siti Khotimah	1984-08-08	F	2025-09-16	08:02:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.984425	\N	2026-01-10 01:30:25.984637	2026-01-10 01:30:25.984638
688	1.2.276.0.26.1.1.1.2.2025.295.9825.654300	1aec847d-0ee83ab3-a3a38ccf-db01acf0-82875ff0		064059	Iin Lestari	\N	F	2025-09-16	09:43:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.990086	\N	2026-01-10 01:30:25.99024	2026-01-10 01:30:25.99024
690	1.2.276.0.26.1.1.1.2.2025.295.38629.2421910	3151ffbe-b08e99dc-7b3b4e86-6e8679c6-6cd7665f		042990	Suliyati	\N	F	2025-09-16	17:43:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.995068	\N	2026-01-10 01:30:25.995257	2026-01-10 01:30:25.995258
692	1.2.276.0.26.1.1.1.2.2025.295.38903.4849364	4c88f2ef-26f687b8-a2275689-4ffedbbb-f4d3a898		055369	Eni Kurniasih	\N	F	2025-09-16	17:48:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.000303	\N	2026-01-10 01:30:26.00046	2026-01-10 01:30:26.000461
694	1.2.826.0.1.3680043.8.498.80477072422933142621472556662070720267	7eb68ff1-48300f4e-065faaa8-47878638-c683dde0	PR202509160001	067716	GEZA^ABIYA^NURCAHYO^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2021-11-21	M	2025-09-16	13:12:49	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.005749	\N	2026-01-10 01:30:26.005917	2026-01-10 01:30:26.005918
696	1.2.276.0.26.1.1.1.2.2025.296.45925.638968	2b4e0e72-2fc24dac-14caa41e-12bf28e7-8ff4a3df		067611	Nida	\N	F	2025-09-17	19:45:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.017092	\N	2026-01-10 01:30:26.017346	2026-01-10 01:30:26.017347
698	1.2.276.0.26.1.1.1.2.2025.296.41929.388987	5e96a932-2aa96c76-6fe97b7d-5f5b2408-6e3b0105		067752	Sumirah	\N	F	2025-09-17	18:38:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.02263	\N	2026-01-10 01:30:26.02285	2026-01-10 01:30:26.022851
700	1.2.276.0.26.1.1.1.2.2025.297.6534.490940	163327f4-b98e6579-9d5b9276-9d4199aa-e8e0e177		067650	Friska	\N	F	2025-09-18	08:48:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.03493	\N	2026-01-10 01:30:26.035219	2026-01-10 01:30:26.035219
702	1.2.276.0.26.1.1.1.2.2025.297.9588.768768	3c0eec49-ff0becbd-241d6734-76c2ef87-cbdb0b5a		066180	Rina	\N	F	2025-09-18	09:39:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.040661	\N	2026-01-10 01:30:26.040813	2026-01-10 01:30:26.040814
704	1.2.276.0.26.1.1.1.2.2025.298.35751.8365017	0247d71f-1ac4732a-f10efaa8-9995a9d3-ceb66cdc		067770	Devi Setia	\N	F	2025-09-19	16:55:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.054332	\N	2026-01-10 01:30:26.054574	2026-01-10 01:30:26.054575
706	1.2.276.0.26.1.1.1.2.2025.298.10439.784233	447a6f67-39b5e7d7-feef1725-eb86afc3-b49dd8ba		023185	Suwarni	\N	F	2025-09-19	09:53:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.060227	\N	2026-01-10 01:30:26.06038	2026-01-10 01:30:26.06038
708	1.2.826.0.1.3680043.8.498.81800075038087294291715681469128381701	81e60500-c0151248-9998a8a3-e01d7044-6fba9b9e	PR202509190001	067768	MAHERZA^ZAIN^ABRIZAM^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2025-03-25	M	2025-09-19	13:12:48	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.066612	\N	2026-01-10 01:30:26.06687	2026-01-10 01:30:26.066871
710	1.2.826.0.1.3680043.8.498.54768067956302120275970711655983086578	b9fd06a8-2b0793ed-1444db50-0a0631e2-a1cfc22e	PR202509210001	067775	NABILA^ARINDRA^PUTRI^(KAMAR^:^CRA^BED^1,^CHRYSANT^A)	2021-08-21	F	2025-09-21	13:12:48	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.07895	\N	2026-01-10 01:30:26.079171	2026-01-10 01:30:26.079171
712	1.2.276.0.26.1.1.1.2.2025.301.43423.847816	437b5b00-cc12e6d9-ceff9b7b-3590504e-733cb7be		066762	Amelia	2003-07-08	F	2025-09-22	19:03:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.095097	\N	2026-01-10 01:30:26.095284	2026-01-10 01:30:26.095285
714	1.2.826.0.1.3680043.8.498.46013852686396506630702861855478584285	95875500-e9779912-bbbd9c9c-86042799-5632bc7b	PR202509220004	064057	FEBRYAN^KHAAZIN^PRANAJA^(KAMAR^:^AGC6^BED^B,^AGLONEMA C 6)	2023-02-21	M	2025-09-22	13:12:48	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.100644	\N	2026-01-10 01:30:26.100839	2026-01-10 01:30:26.100839
716	1.2.826.0.1.3680043.8.498.69724674618705078002419387006549853110	d7dce8c6-90f110a7-aa7a3345-385cc42a-f71b25c0	PR202509220003	067785	MUHAMMAD^OZIEL^AL^AKHTAR^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2023-11-10	M	2025-09-22	13:12:48	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.106621	\N	2026-01-10 01:30:26.106786	2026-01-10 01:30:26.106786
718	1.2.276.0.26.1.1.1.2.2025.302.45845.6920010	126df680-78aa877b-617975cf-a0df9b7a-59744ceb		067221	Ayu	\N	F	2025-09-23	19:44:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.122685	\N	2026-01-10 01:30:26.122976	2026-01-10 01:30:26.122977
720	1.2.276.0.26.1.1.1.2.2025.302.41605.1638318	5405fda3-69a26870-e19e3dd0-a80626bb-2c9fa2f2		066442	Alif	\N	F	2025-09-23	18:33:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.128927	\N	2026-01-10 01:30:26.129134	2026-01-10 01:30:26.129135
722	1.2.276.0.26.1.1.1.2.2025.302.41446.4669303	63d26600-62367d82-48d41539-cadf62eb-70f425fe		061738	Siti Maesaroh	\N	F	2025-09-23	18:30:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.134251	\N	2026-01-10 01:30:26.134399	2026-01-10 01:30:26.1344
724	1.2.826.0.1.3680043.8.498.95445383870247985065180384655241559729	c4790b2d-81990c8b-e0fd03e7-29f4a464-302bf92c	PR202509230002	062246	FARAH^SHAKILA^INAYA^(KAMAR^:^AGC7^BED^B,^AGLONEMA C 7)	2023-12-01	F	2025-09-23	13:12:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.139531	\N	2026-01-10 01:30:26.139695	2026-01-10 01:30:26.139695
726	1.2.276.0.26.1.1.1.2.2025.303.39384.6731306	08850193-98be2d48-a1747363-15813fd1-5088f597		067722	Wesly Dea	\N	F	2025-09-24	17:56:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.155915	\N	2026-01-10 01:30:26.156099	2026-01-10 01:30:26.1561
728	1.2.276.0.26.1.1.1.2.2025.303.38273.2647780	44ea28f0-6e07ab19-e7ad8201-ed31f7cb-9442b0c4		067493	Septi Damaiyanti	1999-09-19	F	2025-09-24	17:37:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.161411	\N	2026-01-10 01:30:26.16157	2026-01-10 01:30:26.16157
730	1.2.276.0.26.1.1.1.2.2025.303.44404.2469838	51c593df-cce50532-e90269b8-ee10c629-cb275bca		063561	NYAI SUHARYANI	\N	F	2025-09-24	19:20:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.166977	\N	2026-01-10 01:30:26.167157	2026-01-10 01:30:26.167158
732	1.2.276.0.26.1.1.1.2.2025.304.43307.5595100	0f5bd7f3-2a58f8b0-907d2465-f82a8089-3dd80e5d		066397	Susi Yuningsih	\N	F	2025-09-25	19:01:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.187596	\N	2026-01-10 01:30:26.187877	2026-01-10 01:30:26.187878
734	1.2.276.0.26.1.1.1.2.2025.304.40752.5525365	2422f430-6d1b1b01-7a200244-315911a6-0877ad7f		054574	Esti Rahayu	1987-11-01	F	2025-09-25	18:19:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.193487	\N	2026-01-10 01:30:26.193675	2026-01-10 01:30:26.193675
736	1.2.276.0.26.1.1.1.2.2025.304.9594.3866568	282a004a-03850fa0-06962d2b-b5925d3f-0331815c		066982	WINDA	\N	F	2025-09-25	09:39:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.199108	\N	2026-01-10 01:30:26.199263	2026-01-10 01:30:26.199263
689	1.2.276.0.26.1.1.1.2.2025.295.46658.3176117	2f1144f0-2f9eb2c9-eab05eb4-59205196-8317431a		052947	Fitri Krismiyati	1999-01-24	F	2025-09-16	19:57:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.992478	\N	2026-01-10 01:30:25.992642	2026-01-10 01:30:25.992642
691	1.2.276.0.26.1.1.1.2.2025.295.45846.2225468	3e893f30-41c339c0-6a9fae03-b4d55659-9c9034a5		054691	Ika Setya Ningrum	\N	F	2025-09-16	19:44:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:25.997653	\N	2026-01-10 01:30:25.997803	2026-01-10 01:30:25.997804
693	1.2.276.0.26.1.1.1.2.2025.295.7138.5811284	645220f6-637adb01-7b9956cc-bc5c7ee7-7f905fea		067668	Ragil	\N	F	2025-09-16	08:58:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.003175	\N	2026-01-10 01:30:26.003401	2026-01-10 01:30:26.003402
695	1.2.826.0.1.3680043.8.498.27698731289860683031146298687494460530	a4fd2bf4-06d3a5a0-8d164e83-cdef0311-38214d9b	PR202509160004	067713	FAIZ^RIFQII^HAKIM^(KAMAR^:^CRA^BED^1,^CHRYSANT^A)	2015-01-10	M	2025-09-16	13:12:49	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.008315	\N	2026-01-10 01:30:26.008475	2026-01-10 01:30:26.008475
697	1.2.276.0.26.1.1.1.2.2025.296.5958.521130	4a9b4be9-044440ac-3010ae04-2337f852-d516a817		067744	Grachia	\N	F	2025-09-17	08:39:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.020083	\N	2026-01-10 01:30:26.020261	2026-01-10 01:30:26.020262
699	1.2.276.0.26.1.1.1.2.2025.296.14331.3824753	685b4b35-166f826f-13ec5fe4-04178baa-93c71e11		067744	Grachia	\N	F	2025-09-17	10:58:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.02546	\N	2026-01-10 01:30:26.025645	2026-01-10 01:30:26.025645
701	1.2.826.0.1.3680043.8.498.93995534135725878580411213421482440008	1a47ff2c-95cd6f32-443f5392-e91c43f6-f7a60712	PR202509180001	067748	AMATILLAH^HILYAH^ZAIN^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	2017-02-01	F	2025-09-18	13:12:49	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.037971	\N	2026-01-10 01:30:26.038156	2026-01-10 01:30:26.038157
703	1.2.276.0.26.1.1.1.2.2025.297.7481.3931819	614e5c86-834540c0-6d5366c6-9954cb9e-b84b0d1d		067017	Murtilah	\N	F	2025-09-18	09:04:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.043915	\N	2026-01-10 01:30:26.044136	2026-01-10 01:30:26.044136
705	1.2.276.0.26.1.1.1.2.2025.298.9681.3358117	2b299591-1befbec3-f144c85f-fd42d462-c92f0e8a		067462	Eka Rahmawati	\N	F	2025-09-19	09:41:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.057399	\N	2026-01-10 01:30:26.057577	2026-01-10 01:30:26.057577
707	1.2.276.0.26.1.1.1.2.2025.298.10081.5422992	462737a4-47978863-75fa2b25-7deccb27-1f1bd981		019768	Reni	\N	F	2025-09-19	09:48:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.063111	\N	2026-01-10 01:30:26.06333	2026-01-10 01:30:26.063331
709	1.2.826.0.1.3680043.8.498.11298599078889450398829716859803499914	b79609a5-bed9ce78-e63bcf10-d8d16bcd-58cb22b1	PR202509210002	067778	ARSENIO^GIBRAN^RAFAZA^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2018-05-27	M	2025-09-21	13:12:48	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.075745	\N	2026-01-10 01:30:26.076017	2026-01-10 01:30:26.076018
711	1.2.276.0.26.1.1.1.2.2025.301.46204.6324120	067627f9-233359bf-98f99a22-519543a2-c4957351		029476	Dias Indah Cahyani	\N	F	2025-09-22	19:50:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.091835	\N	2026-01-10 01:30:26.092122	2026-01-10 01:30:26.092122
713	1.2.276.0.26.1.1.1.2.2025.301.8024.2916322	5a6c0be6-fd7a6ee6-165586f6-f0c905db-d3d33338		054976	SUNARTI	\N	F	2025-09-22	09:13:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.097962	\N	2026-01-10 01:30:26.098125	2026-01-10 01:30:26.098126
715	1.2.826.0.1.3680043.8.498.54825131221049963078265551251675968154	bbb23c37-b4073822-a1cfbd75-adca5f5c-c0379c94	PR202509220001	067782	ZAHRA^MIFTAHURRAHMAH^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	2011-01-20	F	2025-09-22	13:12:48	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.103753	\N	2026-01-10 01:30:26.103959	2026-01-10 01:30:26.103959
717	1.2.826.0.1.3680043.8.498.10353248907544586262511848618951468265	e1ec41be-3f1b9e4c-1e9711db-e26819c1-9399d954	PR202509220002	066903	RAFKA^IBRAHIM^ALFARIZKI^(KAMAR^:^CRB^BED^3,^CHRYSANT^B)	2020-07-23	M	2025-09-22	13:12:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.109758	\N	2026-01-10 01:30:26.109923	2026-01-10 01:30:26.109923
719	1.2.826.0.1.3680043.8.498.53602076564359765191387356373407515638	3d761f07-4259251a-6fc86fc0-3f3e14cd-fd5dbf4f	PR202509230001	064622	SARI^ASTUTI,^SPD^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	1970-01-11	F	2025-09-23	13:12:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.125873	\N	2026-01-10 01:30:26.126123	2026-01-10 01:30:26.126124
721	1.2.276.0.26.1.1.1.2.2025.302.42227.4596570	61e84d2b-32f559c4-8096dbd5-1c35e586-fc3b2bf6		052950	Siti Rovikoh	\N	F	2025-09-23	18:43:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.131649	\N	2026-01-10 01:30:26.131805	2026-01-10 01:30:26.131805
723	1.2.276.0.26.1.1.1.2.2025.302.5521.1743879	66e9ac52-b6116dbe-16e91855-a21785a6-7f16652e		064557	Risti Umi	1999-06-05	F	2025-09-23	08:32:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.136731	\N	2026-01-10 01:30:26.136907	2026-01-10 01:30:26.136908
725	1.2.276.0.26.1.1.1.2.2025.303.6626.8191799	0876549b-7f5a0b73-8d78e258-e11b0c46-74f24a6b		044190	Lita Fiana	\N	F	2025-09-24	08:50:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.152859	\N	2026-01-10 01:30:26.153154	2026-01-10 01:30:26.153154
727	1.2.276.0.26.1.1.1.2.2025.303.5366.6258344	21876e61-5677bf2e-0c57794d-fd483094-1c090961		064952	Linda	\N	F	2025-09-24	08:29:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.158684	\N	2026-01-10 01:30:26.15885	2026-01-10 01:30:26.158851
729	1.2.276.0.26.1.1.1.2.2025.303.38923.2881314	47c580f5-1fd1e207-d88413aa-254a8c58-3d60c0a3		067484	Fani S	\N	F	2025-09-24	17:48:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.1641	\N	2026-01-10 01:30:26.164336	2026-01-10 01:30:26.164337
731	1.2.826.0.1.3680043.8.498.70460090126505044846217102082197571587	66aa5cb5-af60e440-1b198609-e5e45e9c-edcd4493	PR202509240001	067803	DANANTA^MANNAF^GUNAWAN^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	2023-04-16	M	2025-09-24	13:12:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.169535	\N	2026-01-10 01:30:26.169695	2026-01-10 01:30:26.169695
733	1.2.276.0.26.1.1.1.2.2025.304.9267.3859682	0ff0bf5f-20473df3-c67e9190-349da823-32ba1819		067394	Qurota Ayuni	\N	F	2025-09-25	09:34:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.19083	\N	2026-01-10 01:30:26.191021	2026-01-10 01:30:26.191022
735	1.2.276.0.26.1.1.1.2.2025.304.8021.1932773	24843403-d3e39796-ddf4b683-9cdaea5a-43276e15		052522	Reva Tiar	2005-10-12	F	2025-09-25	09:13:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.196133	\N	2026-01-10 01:30:26.196293	2026-01-10 01:30:26.196293
737	1.2.276.0.26.1.1.1.2.2025.304.2675.2351837	3a7bb408-2111bfdd-1a3bb362-bd14887e-053614ad		90	Putri Dwi	\N	F	2025-09-25	07:44:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.202475	\N	2026-01-10 01:30:26.202746	2026-01-10 01:30:26.202748
739	1.2.276.0.26.1.1.1.2.2025.304.43075.7400381	4e898a3a-415d4b2b-f45aebbd-81cf1dc7-77e78e0d		067282	Atika Indriyani	\N	F	2025-09-25	18:57:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.209482	\N	2026-01-10 01:30:26.209726	2026-01-10 01:30:26.209727
741	1.2.826.0.1.3680043.8.498.43477692942097197647568299407488305818	67cddeb7-4f48c37b-28135b04-7d74aeaa-5e4f8bdd	PR202509250001	058413	YADA^BARAKHEL^SUPRIONO^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	2023-07-25	M	2025-09-25	13:12:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.215496	\N	2026-01-10 01:30:26.215653	2026-01-10 01:30:26.215653
743	1.2.826.0.1.3680043.8.498.18298533275630668598720698343694040914	7472cd59-2319dc44-8b26f435-4acfabd5-f659ac1e	PR202509250002	067397	BY^NY^PUTRI^DWI^FATMAWATI^(POLI^:^UNIT^IGD)	2025-09-25	F	2025-09-25	13:12:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.220736	\N	2026-01-10 01:30:26.220884	2026-01-10 01:30:26.220884
745	1.2.276.0.26.1.1.1.2.2025.305.43535.293410	03bbceb5-4590ed47-f5d78edb-4ee642b7-44efda9c		018472	Puji Hartati	\N	F	2025-09-26	19:05:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.238754	\N	2026-01-10 01:30:26.23899	2026-01-10 01:30:26.238991
747	1.2.276.0.26.1.1.1.2.2025.305.9604.3567541	1c3d03a5-b0b846c9-57179f84-19f7de16-f13f2789		066746	Marni	\N	F	2025-09-26	09:40:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.244493	\N	2026-01-10 01:30:26.24468	2026-01-10 01:30:26.244681
749	1.2.276.0.26.1.1.1.2.2025.305.44064.1567711	28f1c1a6-2b1fec6c-e7136a84-d709427b-e10d899d		061878	APRI YANI	1997-04-12	F	2025-09-26	19:14:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.249373	\N	2026-01-10 01:30:26.249519	2026-01-10 01:30:26.24952
751	1.2.276.0.26.1.1.1.2.2025.305.40290.6516672	4ef64d9b-b00569ea-e52a4ec5-2dc3c360-c7c87e9e		013110	Siti Muslichan	\N	F	2025-09-26	18:11:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.253835	\N	2026-01-10 01:30:26.253975	2026-01-10 01:30:26.253976
738	1.2.276.0.26.1.1.1.2.2025.304.6290.453509	46485ad7-0db9ec28-ef791625-39c8aab8-f5ebf5fa		066659	Naryati	\N	F	2025-09-25	08:44:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.206007	\N	2026-01-10 01:30:26.206259	2026-01-10 01:30:26.20626
740	1.2.276.0.26.1.1.1.2.2025.304.9977.7515928	618901f0-e95aeb54-d7d3dbed-c7ca92c6-eaf771ea		067245	Yuliana	\N	F	2025-09-25	09:46:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.212837	\N	2026-01-10 01:30:26.213037	2026-01-10 01:30:26.213037
742	1.2.276.0.26.1.1.1.2.2025.304.47280.1375728	6dd56154-482c13fc-84539be8-a46b4a74-683af3fe		067796	Masruroh	\N	F	2025-09-25	20:08:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.218241	\N	2026-01-10 01:30:26.2184	2026-01-10 01:30:26.2184
744	1.2.276.0.26.1.1.1.2.2025.305.8613.6717086	01791b30-232bce41-3161b012-40b1d8d2-175119e6		015245	Efi Afiyani	\N	F	2025-09-26	09:23:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.235643	\N	2026-01-10 01:30:26.23593	2026-01-10 01:30:26.235931
746	1.2.276.0.26.1.1.1.2.2025.305.43412.2408443	0a844d8d-f4f6251d-b45da347-9cad89cf-2e936f01		061962	Samini	\N	F	2025-09-26	19:03:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.241642	\N	2026-01-10 01:30:26.241875	2026-01-10 01:30:26.241876
748	1.2.276.0.26.1.1.1.2.2025.305.8914.5501776	24c4c1d4-012495ab-8fc1a140-bdf53b76-77953f28		067698	FENESA	\N	F	2025-09-26	09:28:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.247126	\N	2026-01-10 01:30:26.247287	2026-01-10 01:30:26.247287
750	1.2.276.0.26.1.1.1.2.2025.305.8026.3188412	429fd074-343b4ff0-ba878287-efc7fc57-9249e735		066854	Widhiatul	\N	F	2025-09-26	09:13:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.251605	\N	2026-01-10 01:30:26.251747	2026-01-10 01:30:26.251747
752	1.2.276.0.26.1.1.1.2.2025.305.41996.6160273	5f6eb91c-73341077-adfbb32d-06c9c240-18545ae2		018472	Puji Hartati	\N	F	2025-09-26	18:39:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.256112	\N	2026-01-10 01:30:26.256254	2026-01-10 01:30:26.256254
754	1.2.826.0.1.3680043.8.498.76593829746001812952052069882226615385	87b1587d-19903a36-65c73485-61b60e4b-ac30f0d0	PR202509270001	067821	DEWA^VARENDRA^SOBENA^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2024-06-24	M	2025-09-27	13:12:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.267556	\N	2026-01-10 01:30:26.26773	2026-01-10 01:30:26.26773
756	1.2.826.0.1.3680043.8.498.28815892409109840009998651704792760777	5038658f-e5afd3b5-5a087330-1d7f7c00-401cd947	PR202509280004	032473	QAIREEN^AZZALEA^KHAIRUNISSA^(KAMAR^:^AGC2^BED^B,^AGLONEMA^C^2)	2013-11-10	F	2025-09-28	13:12:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.278063	\N	2026-01-10 01:30:26.278323	2026-01-10 01:30:26.278323
758	1.2.826.0.1.3680043.8.498.13367533961491258844723009044563645441	95dd7c43-697d22c2-68b969ed-544b91ed-9d583347	PR202509280005	060834	FANDI^MUJI^UTOMO^(KAMAR^:^ISO^A,^AGLONEMA C 5)	2018-12-23	M	2025-09-28	13:12:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.284449	\N	2026-01-10 01:30:26.284602	2026-01-10 01:30:26.284603
760	1.2.276.0.26.1.1.1.2.2025.308.40954.5660610	12f376d3-94e48382-a374a79a-b481fa03-0dea5095		057517	Eka	\N	F	2025-09-29	18:22:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.309107	\N	2026-01-10 01:30:26.309331	2026-01-10 01:30:26.309332
762	1.2.276.0.26.1.1.1.2.2025.308.46881.6618410	16716b22-5b357d6c-26f7fe36-751aecc3-40701ac4		057309	Devi Inganatul	\N	F	2025-09-29	20:01:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.314648	\N	2026-01-10 01:30:26.314802	2026-01-10 01:30:26.314803
764	1.2.276.0.26.1.1.1.2.2025.308.6869.7896037	2821a3ad-efc7360c-aacf2369-00201f8c-124ee7d3		066197	Suparti	\N	F	2025-09-29	08:54:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.319941	\N	2026-01-10 01:30:26.320106	2026-01-10 01:30:26.320106
766	1.2.276.0.26.1.1.1.2.2025.308.35907.7528262	2fc05bc1-e8d49402-b7f228ee-cfafbb86-058c5c0b		064185	Sadiyah	\N	F	2025-09-29	16:58:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.325218	\N	2026-01-10 01:30:26.325398	2026-01-10 01:30:26.325398
768	1.2.826.0.1.3680043.8.498.15612619178495580780858933203496026385	32acee7f-ade68dc9-32b8b8af-a3b5e0f3-f16a4172	PR202509290005	067834	SYAFAZEA^ARIKA^ELSHANUM^(KAMAR^:^CRA^BED^2,^CHRYSANT^A)	2022-04-22	F	2025-09-29	13:12:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.330719	\N	2026-01-10 01:30:26.330893	2026-01-10 01:30:26.330893
770	1.2.276.0.26.1.1.1.2.2025.308.7502.7696128	3bbd7c73-dbbcd878-f389c64e-3f341f09-a5443e03		067534	Triyan Tri Lestari	\N	F	2025-09-29	09:05:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.336204	\N	2026-01-10 01:30:26.336357	2026-01-10 01:30:26.336357
772	1.2.276.0.26.1.1.1.2.2025.308.39797.651059	5c27c800-ef5f8bdc-02e7ae95-94d0af71-35b9d3e7		066180	Rina	\N	F	2025-09-29	18:03:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.341525	\N	2026-01-10 01:30:26.341695	2026-01-10 01:30:26.341696
774	1.2.826.0.1.3680043.8.498.97075246955961517657275704520834738866	67a29705-70869eda-0455e068-34885f34-4dcb0669	PR202509290006	056425	RAZQYA^ARSYILA^KHAIRUNNISA^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2022-05-06	F	2025-09-29	13:12:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.3474	\N	2026-01-10 01:30:26.347579	2026-01-10 01:30:26.347579
776	1.2.276.0.26.1.1.1.2.2025.309.39266.7991150	01efe9de-ce86aab0-02fba268-114ae6a0-1e61f4af		063535	Septi	\N	F	2025-09-30	17:54:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.366893	\N	2026-01-10 01:30:26.367312	2026-01-10 01:30:26.367313
778	1.2.276.0.26.1.1.1.2.2025.309.48880.5110623	1364e8ed-296599ab-ace40bc1-c13895c3-825edb00		066417	Monika	2001-06-03	F	2025-09-30	20:34:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.372864	\N	2026-01-10 01:30:26.373019	2026-01-10 01:30:26.37302
780	1.2.276.0.26.1.1.1.2.2025.309.38580.375084	1a8093a4-e2acabce-58b222de-2e844734-ce5b8dee		067850	Warih Tantini	\N	F	2025-09-30	17:43:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.378838	\N	2026-01-10 01:30:26.379025	2026-01-10 01:30:26.379026
782	1.2.276.0.26.1.1.1.2.2025.309.50044.4554428	46cfa587-52c85990-3e26dddb-d2964cf2-92cc37a0		041424	Rezzita	\N	F	2025-09-30	20:54:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.384002	\N	2026-01-10 01:30:26.384158	2026-01-10 01:30:26.384159
784	1.2.826.0.1.3680043.8.498.47610954582088854909081675122564961344	ca6688d0-0225d4d4-4d047d6c-acab9005-67e63145	PR202509300001	067842	LYONA^LALINKA^LUKMAN^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2024-01-10	F	2025-09-30	13:12:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.389216	\N	2026-01-10 01:30:26.389366	2026-01-10 01:30:26.389366
786	1.2.276.0.26.1.1.1.2.2025.311.40194.3026547	18acb117-5331d379-ee1245a9-c2e7c6e9-021d37ce		067813	Lia Susanti	1996-04-18	F	2025-10-01	18:09:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.407343	\N	2026-01-10 01:30:26.407617	2026-01-10 01:30:26.407618
788	1.2.276.0.26.1.1.1.2.2025.311.38108.4914450	2871d92f-83518b2c-cb927f74-13b9e3f3-0cd32ba4		067309	NURHALIMAH	\N	F	2025-10-01	17:35:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.41366	\N	2026-01-10 01:30:26.413865	2026-01-10 01:30:26.413866
790	1.2.276.0.26.1.1.1.2.2025.311.7282.645621	3d5a93f2-d42fe2f6-3e85e6c8-084103ef-fa5a5e07		050879	Krisna Mega	\N	F	2025-10-01	09:01:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.418815	\N	2026-01-10 01:30:26.418967	2026-01-10 01:30:26.418967
792	1.2.826.0.1.3680043.8.498.54561846531700247561355280067781376430	51835985-ad322248-b4685dba-33c4e374-8d1f36f2	PR202510010001	067851	DZAKI^FATHUR^ROHMAN^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2024-10-15	M	2025-10-01	13:12:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.423869	\N	2026-01-10 01:30:26.424017	2026-01-10 01:30:26.424018
794	1.2.276.0.26.1.1.1.2.2025.311.8460.589698	64509422-6bb15710-f0158119-b22e227e-15433733		067859	Hanna Munif	\N	F	2025-10-01	09:21:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.429523	\N	2026-01-10 01:30:26.429697	2026-01-10 01:30:26.429698
796	1.2.276.0.26.1.1.1.2.2025.312.38131.8286769	00cde4e7-8835df6b-03dc9006-a178da76-3cf44e54		067878	Munika	\N	F	2025-10-02	17:35:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.450152	\N	2026-01-10 01:30:26.45044	2026-01-10 01:30:26.45044
798	1.2.276.0.26.1.1.1.2.2025.312.42181.8322537	0fb89b44-a1a4328d-4c3c3147-6c4dcae1-753a8f27		067540	Kuswati	1987-12-29	F	2025-10-02	18:43:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.455904	\N	2026-01-10 01:30:26.456052	2026-01-10 01:30:26.456052
800	1.2.276.0.26.1.1.1.2.2025.312.8937.4976061	1f3fe24b-8cc47734-ad94fd6f-08e01c3f-422f0926		067122	AZARIA	\N	F	2025-10-02	09:28:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.461687	\N	2026-01-10 01:30:26.461902	2026-01-10 01:30:26.461902
802	1.2.276.0.26.1.1.1.2.2025.312.37175.4630350	36816f46-eabc240b-c038f852-97939698-ca4fa93f		064708	Kuni Malikah	\N	F	2025-10-02	17:19:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.467178	\N	2026-01-10 01:30:26.467328	2026-01-10 01:30:26.467328
753	1.2.826.0.1.3680043.8.498.95934641432938466274027819391419503425	5b4ce996-fc5b695f-7f6b7405-6d7441a9-ab426aa8	PR202509270002	067828	BAYI^NYONYA^TUTI^FITRIYAH^(KAMAR^:^K00000858,^AGLONEMA C 1)	2025-05-01	F	2025-09-27	13:12:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.264185	\N	2026-01-10 01:30:26.264447	2026-01-10 01:30:26.264448
755	1.2.826.0.1.3680043.8.498.52394647017570762409617387434343612114	892dd69e-5e795abb-ee1aaf94-55bcbd15-062e3125	PR202509270003	037126	AISYAH^BINAR^KIRANA^(KAMAR^:^AGB^BED^3,^AGLONEMA^B)	2019-03-20	F	2025-09-27	13:12:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.270599	\N	2026-01-10 01:30:26.270746	2026-01-10 01:30:26.270747
757	1.2.826.0.1.3680043.8.498.70851702463884131348403088800347884105	712e802a-16df69d2-a10c87a3-2aeefe79-f85f92cd	PR202509280006	067829	VINCENT^ELBARRA^KAIVANDRA^(KAMAR^:^K00000858,^AGLONEMA C 1)	2025-03-31	M	2025-09-28	13:12:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.281449	\N	2026-01-10 01:30:26.281636	2026-01-10 01:30:26.281636
759	1.2.276.0.26.1.1.1.2.2025.308.41092.3570695	10578d7d-56f40c6d-6d6343b4-e0e37b92-1ea28cc8		060181	Febriyanti	2001-02-21	F	2025-09-29	18:24:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.306155	\N	2026-01-10 01:30:26.306431	2026-01-10 01:30:26.306431
761	1.2.276.0.26.1.1.1.2.2025.308.38298.401038	15d23b8f-a9709177-434f30c6-badf4671-f02c32e2		066360	Wiwin Widya	1997-04-01	F	2025-09-29	17:38:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.312036	\N	2026-01-10 01:30:26.312204	2026-01-10 01:30:26.312204
763	1.2.276.0.26.1.1.1.2.2025.308.38683.6778206	24c7516d-48a55c52-c40449c1-55cd7e2b-2894799a		067696	Khusnul	\N	F	2025-09-29	17:44:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.317561	\N	2026-01-10 01:30:26.317709	2026-01-10 01:30:26.31771
765	1.2.276.0.26.1.1.1.2.2025.308.46463.3586485	2c940c99-79a3f012-48d09944-0d6a65f6-1b64c7de		059046	Widi	\N	F	2025-09-29	19:54:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.322569	\N	2026-01-10 01:30:26.322717	2026-01-10 01:30:26.322718
767	1.2.276.0.26.1.1.1.2.2025.308.4245.2847712	329774a5-a54167e1-8e52f0b4-043521b5-24abd392		046914	Linawati	\N	F	2025-09-29	08:10:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.328015	\N	2026-01-10 01:30:26.328213	2026-01-10 01:30:26.328214
769	1.2.276.0.26.1.1.1.2.2025.308.39353.884593	37b0cf19-d33c0f6c-28ca89dd-0a6bd1cb-37bb00dc		058219	Siska Miranda Sari	\N	F	2025-09-29	17:55:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.333764	\N	2026-01-10 01:30:26.333912	2026-01-10 01:30:26.333912
771	1.2.276.0.26.1.1.1.2.2025.308.46657.4908869	50ba1679-53a30827-4aaf67a4-31cb7a6e-df05dd51		067843	Wita Anggraeni	2002-12-22	F	2025-09-29	19:57:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.338839	\N	2026-01-10 01:30:26.338984	2026-01-10 01:30:26.338985
773	1.2.276.0.26.1.1.1.2.2025.308.8181.6986078	65710b6a-8da2e59f-df61d03a-94f3251f-f0ca5617		063929	Asih Musriati	1989-03-29	F	2025-09-29	09:16:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.344436	\N	2026-01-10 01:30:26.344648	2026-01-10 01:30:26.344649
775	1.2.826.0.1.3680043.8.498.30708340481460291585430450592401854581	7370fdb7-756bda28-a36a6838-0920640d-0d78167b	PR202509290004	039149	KHANZA^ZEA^ZUNAIRA^(KAMAR^:^K0000087,^CRHYSANT A 1)	2019-08-02	F	2025-09-29	13:12:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.35071	\N	2026-01-10 01:30:26.350866	2026-01-10 01:30:26.350866
777	1.2.276.0.26.1.1.1.2.2025.309.39854.4767603	11ac7564-f4c879af-66e14948-5d870990-70b0339c		055322	Wulan Safitri	\N	F	2025-09-30	18:04:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.370169	\N	2026-01-10 01:30:26.37038	2026-01-10 01:30:26.370381
779	1.2.276.0.26.1.1.1.2.2025.309.3409.2981414	150b4165-f25831ab-6bb551ef-4bd62ad6-9ae1b21c		063069	Winda Fitriana	\N	F	2025-09-30	07:56:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.375996	\N	2026-01-10 01:30:26.376211	2026-01-10 01:30:26.376212
781	1.2.276.0.26.1.1.1.2.2025.309.44134.1365789	24d1f02d-d278d917-ef3267c1-03a54cd1-d46a4a9d		54691	Ika Setyaningrum	1998-07-01	F	2025-09-30	19:15:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.381526	\N	2026-01-10 01:30:26.381684	2026-01-10 01:30:26.381685
783	1.2.276.0.26.1.1.1.2.2025.309.3267.7993245	5e8deff2-7364cfef-b905a68c-41feaf58-bdeaca60		059743	Ade Lina	\N	F	2025-09-30	07:54:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.38665	\N	2026-01-10 01:30:26.386797	2026-01-10 01:30:26.386797
785	1.2.826.0.1.3680043.8.498.11586146978357247568860172458309007288	d66128d3-d9ee0f66-2082b677-6d37581e-3e55fc14	PR202509300002	067848	FAEYZA^OKTA^RAFIZQI^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2023-10-10	M	2025-09-30	13:12:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.392126	\N	2026-01-10 01:30:26.392312	2026-01-10 01:30:26.392312
787	1.2.276.0.26.1.1.1.2.2025.311.44361.1103455	1c499e63-2e670ea9-c9e4e6a6-7b07f24e-1c6f72da		055564	Iis Kurniasih	1984-01-16	F	2025-10-01	19:19:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.41069	\N	2026-01-10 01:30:26.410936	2026-01-10 01:30:26.410937
789	1.2.276.0.26.1.1.1.2.2025.311.45610.2456737	2d859ffb-2e81ef1d-913c26d8-c9c3ae73-b699497f		062032	Rahma	\N	F	2025-10-01	19:40:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.416313	\N	2026-01-10 01:30:26.41647	2026-01-10 01:30:26.41647
791	1.2.276.0.26.1.1.1.2.2025.311.3456.737184	4c3757f5-416fced3-56f579e6-35b5eccf-2715ad01		067857	Maryani	\N	F	2025-10-01	07:57:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.421497	\N	2026-01-10 01:30:26.421643	2026-01-10 01:30:26.421643
793	1.2.276.0.26.1.1.1.2.2025.311.40497.5767124	59395c81-b14d5305-9e6780b1-88db5b73-35628bb6		067609	Sindih	\N	F	2025-10-01	18:14:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.426869	\N	2026-01-10 01:30:26.427083	2026-01-10 01:30:26.427084
795	1.2.826.0.1.3680043.8.498.35150080128722056736623566660226903326	e593e023-0a56694b-647f2291-836cc8d0-c25c8fda	PR202510010002	067259	KEN^ZUBAYR^SHIDQI^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2020-06-05	M	2025-10-01	13:12:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.432197	\N	2026-01-10 01:30:26.432352	2026-01-10 01:30:26.432353
797	1.2.276.0.26.1.1.1.2.2025.312.7289.7520037	02783e48-c25c0c36-82d88d29-2c501682-ce70790c		063924	Elin Tiana Putri	\N	F	2025-10-02	09:01:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.453379	\N	2026-01-10 01:30:26.453565	2026-01-10 01:30:26.453565
799	1.2.276.0.26.1.1.1.2.2025.312.9569.229076	10df1460-2e8b7f37-e82d3c70-caaa9feb-ab9f7289		062015	Yusa Nurul Pratiwi	\N	F	2025-10-02	09:39:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.45865	\N	2026-01-10 01:30:26.458814	2026-01-10 01:30:26.458814
801	1.2.276.0.26.1.1.1.2.2025.312.36394.1960208	21674337-bfb4693a-fd24b84f-6ddcc047-c912c64a		066280	Monika Permata Sari	\N	F	2025-10-02	17:06:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.464724	\N	2026-01-10 01:30:26.464884	2026-01-10 01:30:26.464884
803	1.2.276.0.26.1.1.1.2.2025.312.38391.5887924	4409278f-582ae9a3-1a7e4362-c8d5a693-ce0410e6		066320	ESTI	\N	F	2025-10-02	17:39:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.469852	\N	2026-01-10 01:30:26.469994	2026-01-10 01:30:26.469994
805	1.2.276.0.26.1.1.1.2.2025.312.46220.1173129	635ca184-64af78b2-cb933d03-b4b4598c-513a72cc		066910	Sri Wahyuti	\N	F	2025-10-02	19:50:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.475613	\N	2026-01-10 01:30:26.475821	2026-01-10 01:30:26.475822
807	1.2.826.0.1.3680043.8.498.19656256344887070884201803624921040433	f2c7fb02-dc427d3d-5dd776cc-808566f6-dc1f56da	PR202510020004	067866	HERIS^SUGIANTO^(KAMAR^:^AGC6^BED^B,^AGLONEMA C 6)	1965-01-01	M	2025-10-02	13:12:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.481841	\N	2026-01-10 01:30:26.482008	2026-01-10 01:30:26.482008
809	1.2.276.0.26.1.1.1.2.2025.313.11296.7140706	085309a2-0a25ee1b-c652312e-c79a948b-6f3f0dd5		067813	Lia Susanti	1996-04-18	F	2025-10-03	10:08:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.502119	\N	2026-01-10 01:30:26.502289	2026-01-10 01:30:26.502289
811	1.2.276.0.26.1.1.1.2.2025.313.5494.262119	0fcc01dc-ce8f9eba-19b565c2-c9a6995f-ecc02574		052281	Wiwit Kriswanti	\N	F	2025-10-03	08:31:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.507265	\N	2026-01-10 01:30:26.507408	2026-01-10 01:30:26.507409
813	1.2.826.0.1.3680043.8.498.12638511700966599140925174957942348516	1f416c8a-bc1650cb-23e4bb85-e7f9aa60-d71e4b5a	PR202510030003	067875	BERLIAN^PUTRI^ESFANDIAN^(KAMAR^:^AGB^BED^3,^AGLONEMA^B)	2015-11-08	F	2025-10-03	13:12:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.512772	\N	2026-01-10 01:30:26.51294	2026-01-10 01:30:26.512941
815	1.2.826.0.1.3680043.8.498.51579201847673516922987662344363285809	43c48400-cc9a1eb6-72704d4f-389e3aba-2053955f	PR202510030001	059506	ANNISA^NIRMALA^MAHESWARI^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2020-04-29	F	2025-10-03	13:12:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.519012	\N	2026-01-10 01:30:26.51917	2026-01-10 01:30:26.51917
804	1.2.826.0.1.3680043.8.498.48992935682818154959743715238648461774	4edb88c9-8d165662-c88f7f0e-1e1d63db-9814eee2	PR202510020003	067861	JULEHA^AFRILIA^WIJAYANTI^(KAMAR^:^ROSE4^BED^B,^ROSEMARY^4)	2010-04-09	F	2025-10-02	13:12:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.472343	\N	2026-01-10 01:30:26.472491	2026-01-10 01:30:26.472492
806	1.2.826.0.1.3680043.8.498.90383361803520721700236129757562610291	9650eb78-f898f0ba-27bee3c6-b57b391f-ee558723	PR202510020001	056803	ARKANA^ABZI^DENANDRA^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	2023-04-27	M	2025-10-02	13:12:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.47867	\N	2026-01-10 01:30:26.478857	2026-01-10 01:30:26.478857
808	1.2.276.0.26.1.1.1.2.2025.313.39452.8242578	0750c712-590363f9-ffb1855a-d55300b3-fb279535		040141	Febrina	\N	F	2025-10-03	17:57:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.498799	\N	2026-01-10 01:30:26.499092	2026-01-10 01:30:26.499092
810	1.2.276.0.26.1.1.1.2.2025.313.38159.5699939	09e41262-2c371e0f-42c52b43-6d072116-60d406f9		067470	Nurul	\N	F	2025-10-03	17:35:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.504587	\N	2026-01-10 01:30:26.504736	2026-01-10 01:30:26.504736
812	1.2.276.0.26.1.1.1.2.2025.313.34581.7577485	1710184c-e9b80fd5-85fcb2f3-80cb3eeb-2fdb41c3		044862	Hadinah	1966-08-21	F	2025-10-03	16:36:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.509803	\N	2026-01-10 01:30:26.510013	2026-01-10 01:30:26.510013
814	1.2.826.0.1.3680043.8.498.11610790764639863446372700184523061074	348ce607-cf0b632b-d0062e6f-ccfbc5ba-99b0f825	PR202510030004	067881	AMAT^SETIYA^ADI^(KAMAR^:^ROSE1^BED^A,^ROSEMARY^1)	1985-06-10	M	2025-10-03	13:12:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.515873	\N	2026-01-10 01:30:26.516037	2026-01-10 01:30:26.516037
816	1.2.276.0.26.1.1.1.2.2025.313.41727.6410011	5a4f00e7-3896a513-c017ee07-5fbdfacb-1772d156		067883	Suwarti	\N	F	2025-10-03	18:35:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.521821	\N	2026-01-10 01:30:26.521974	2026-01-10 01:30:26.521975
818	1.2.826.0.1.3680043.8.498.30281998312577579158503496295820275728	ce99c704-6eff83ea-e525a8a1-30b06fd5-f2e0b16d	PR202510030002	067880	NADHIFA^QALESYA^KURNIANTO^(KAMAR^:^AGC2^BED^A,^AGLONEMA^C^2)	2018-04-14	F	2025-10-03	13:12:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.527431	\N	2026-01-10 01:30:26.527653	2026-01-10 01:30:26.527653
820	1.2.276.0.26.1.1.1.2.2025.316.40469.4093746	14ddc982-ab3a274e-bfe2926f-d4848765-83608044		032080	Agil Nila Nur Fafiah	\N	F	2025-10-06	18:14:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.553118	\N	2026-01-10 01:30:26.55331	2026-01-10 01:30:26.55331
822	1.2.276.0.26.1.1.1.2.2025.316.41718.3988247	22fc9af8-88897c7e-21734f60-936998a2-624d2550		033593	Veby	\N	F	2025-10-06	18:35:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.557956	\N	2026-01-10 01:30:26.558107	2026-01-10 01:30:26.558108
824	1.2.276.0.26.1.1.1.2.2025.316.46133.122778	2d19cd9f-49f7a304-4545154f-7ac78dff-e7ce7db0		049077	Estria	1990-10-28	F	2025-10-06	19:48:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.563381	\N	2026-01-10 01:30:26.563599	2026-01-10 01:30:26.5636
826	1.2.276.0.26.1.1.1.2.2025.316.4570.1966064	308de2c3-a03c3fd2-dd535a2c-c209f7de-3ad78ed8		066437	Riyanti	\N	F	2025-10-06	08:16:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.5689	\N	2026-01-10 01:30:26.56906	2026-01-10 01:30:26.56906
828	1.2.276.0.26.1.1.1.2.2025.316.43759.3227499	330ac231-e75c06a8-790b3140-2e3e6316-bc79da52		018382	Kaminem	\N	F	2025-10-06	19:09:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.574169	\N	2026-01-10 01:30:26.574319	2026-01-10 01:30:26.574319
830	1.2.276.0.26.1.1.1.2.2025.316.8596.5945665	4fb13bb5-30015082-2491479b-98fb8430-0e46dc7c		067366	Luli	\N	F	2025-10-06	09:23:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.58006	\N	2026-01-10 01:30:26.580255	2026-01-10 01:30:26.580256
832	1.2.276.0.26.1.1.1.2.2025.316.9024.4446055	62555bae-e06cd6e3-64e07b07-22c1805d-4d5ee9a2		067896	Mistiani	\N	F	2025-10-06	09:30:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.585826	\N	2026-01-10 01:30:26.586038	2026-01-10 01:30:26.586038
834	1.2.826.0.1.3680043.8.498.95953384404364430782758153863116580012	22963def-7c8fee77-49d07474-c583be7b-7fb16617	PR202510070003	067795	ARVINZA^LEONA^ANINDYASWARI^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	2020-11-05	F	2025-10-07	13:12:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.604546	\N	2026-01-10 01:30:26.604852	2026-01-10 01:30:26.604853
836	1.2.276.0.26.1.1.1.2.2025.317.8054.6601719	5d71c935-85808a38-1d0979a8-46b226d3-0b888138		035001	Anggesty Ayu Anjali	\N	F	2025-10-07	09:14:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.611598	\N	2026-01-10 01:30:26.611771	2026-01-10 01:30:26.611772
838	1.2.276.0.26.1.1.1.2.2025.317.3309.2588484	6e5beafb-ad5bbaa8-03daf3b1-2a290d8f-8576ea07		067910	Sanginah	\N	F	2025-10-07	07:55:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.617065	\N	2026-01-10 01:30:26.617225	2026-01-10 01:30:26.617226
840	1.2.826.0.1.3680043.8.498.49399151291504997819696522033425495640	ebf14ddf-20941a4b-a48baa45-b034923f-27856afc	PR202510070002	067911	HIFZA^ADREENA^MIKANADIRA^(KAMAR^:^K0000081,^CRHYSANT A 2)	2023-02-26	F	2025-10-07	13:12:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.622537	\N	2026-01-10 01:30:26.622726	2026-01-10 01:30:26.622727
842	1.2.276.0.26.1.1.1.2.2025.318.42727.1099690	59485dd0-48a0540a-35487484-425e2361-95bc19ee		067935	ELFA SAFITRI	\N	F	2025-10-08	18:52:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.633153	\N	2026-01-10 01:30:26.633327	2026-01-10 01:30:26.633328
844	1.2.276.0.26.1.1.1.2.2025.319.31950.6651461	07a9aa8d-f4b907c0-c026ff47-8ed7aa7d-f8310675		053504	Sri Purwati	\N	F	2025-10-09	15:52:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.648973	\N	2026-01-10 01:30:26.649244	2026-01-10 01:30:26.649245
846	1.2.276.0.26.1.1.1.2.2025.319.39419.4480752	1422e663-233e45bf-4127db97-6e3df900-2a9ad959		034187	Anis Supriani	2001-03-25	F	2025-10-09	17:56:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.655193	\N	2026-01-10 01:30:26.655409	2026-01-10 01:30:26.655409
848	1.2.276.0.26.1.1.1.2.2025.319.38705.7827142	28d49970-33ab1bf6-b47dc552-c95181a1-cbb78ea9		067945	Mia Tri Agiani	\N	F	2025-10-09	17:45:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.661065	\N	2026-01-10 01:30:26.661369	2026-01-10 01:30:26.661371
850	1.2.826.0.1.3680043.8.498.81559230783806068422214005140910015406	4871235c-b457188b-5e083b8a-88b12e35-350b2ca1	PR202510090001	053109	QISYA^ZHAFIRA^FIRDAUS^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2018-10-09	F	2025-10-09	13:12:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.666969	\N	2026-01-10 01:30:26.667152	2026-01-10 01:30:26.667152
852	1.2.276.0.26.1.1.1.2.2025.320.48107.6061692	0eae07ef-401e7ba0-6ee42e7b-30df6f4f-2030629c		067945	Mia Tri Agiani	\N	F	2025-10-10	20:21:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.688915	\N	2026-01-10 01:30:26.689232	2026-01-10 01:30:26.689233
854	1.2.276.0.26.1.1.1.2.2025.320.39538.6355858	202f7248-791ab731-fb87197f-cf513858-0af40656		067958	Muslimah Afiani	\N	F	2025-10-10	17:58:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.694624	\N	2026-01-10 01:30:26.694782	2026-01-10 01:30:26.694782
856	1.2.276.0.26.1.1.1.2.2025.320.46910.3811641	2c9e901e-270ddacf-83781e6a-81dac84d-08159a9b		065390	ULLY	\N	F	2025-10-10	20:01:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.700215	\N	2026-01-10 01:30:26.700369	2026-01-10 01:30:26.700369
858	1.2.276.0.26.1.1.1.2.2025.320.4848.8162769	426cb92a-67b4d769-fd85d78d-7699ef5c-80eeec97		039412	Dita Erza Kusuma	\N	F	2025-10-10	08:20:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.705393	\N	2026-01-10 01:30:26.705538	2026-01-10 01:30:26.705539
860	1.2.276.0.26.1.1.1.2.2025.320.48411.7077654	578bd120-4ce86efb-c5007c43-e35ed7f5-6aa6b40e		VP8806240-25-10-10-1	Mita	\N	F	2025-10-10	20:26:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.710884	\N	2026-01-10 01:30:26.711174	2026-01-10 01:30:26.711175
862	1.2.276.0.26.1.1.1.2.2025.320.44730.1668857	63ff0d8a-5d67701d-98694bce-49cca30f-2f8b8ebb		063810	SUNARTI	\N	F	2025-10-10	19:25:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.716703	\N	2026-01-10 01:30:26.716906	2026-01-10 01:30:26.716907
864	1.2.276.0.26.1.1.1.2.2025.323.45063.3505625	08c8b6b5-dfcf39bc-fd8c4516-ac626af5-2d8adf38		062306	Paras Putri	\N	F	2025-10-13	19:31:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.734955	\N	2026-01-10 01:30:26.73524	2026-01-10 01:30:26.73524
866	1.2.276.0.26.1.1.1.2.2025.323.6395.6996861	2e2e1c09-2b3ee601-f1e5c7ed-18d16378-6fa8e668		067825	Nera Nurfitriana	\N	F	2025-10-13	08:46:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.740756	\N	2026-01-10 01:30:26.74091	2026-01-10 01:30:26.740911
868	1.2.276.0.26.1.1.1.2.2025.323.47668.4512766	5dd9ec88-4e0e59e7-5886daba-f8b0d893-f13867b9		015547	Hindun Asnawi	\N	F	2025-10-13	20:14:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.746473	\N	2026-01-10 01:30:26.746684	2026-01-10 01:30:26.746684
817	1.2.276.0.26.1.1.1.2.2025.313.41961.622389	6c220bbf-f2dbafbc-d0c44ffb-3a3b66b6-e4f1acaa		067825	Nera Nurfitriana	\N	F	2025-10-03	18:39:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.524361	\N	2026-01-10 01:30:26.524603	2026-01-10 01:30:26.524603
819	1.2.276.0.26.1.1.1.2.2025.316.45087.3399665	0f5058f0-00dd089f-82aada4f-aca73d57-4e27f912		067365	Ponirah	\N	F	2025-10-06	19:31:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.549987	\N	2026-01-10 01:30:26.550279	2026-01-10 01:30:26.550279
821	1.2.276.0.26.1.1.1.2.2025.316.41353.7401265	19e7b470-bfb9540f-e586f44e-9f3b9b13-dd6092e3		052522	Reva Tiar	2005-10-12	F	2025-10-06	18:29:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.555552	\N	2026-01-10 01:30:26.555706	2026-01-10 01:30:26.555707
823	1.2.276.0.26.1.1.1.2.2025.316.40833.7567276	265ab308-6800e2d4-2c274e8c-d79fef74-cc700b0e		062713	Sutirah	\N	F	2025-10-06	18:20:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.560556	\N	2026-01-10 01:30:26.560755	2026-01-10 01:30:26.560756
825	1.2.276.0.26.1.1.1.2.2025.316.9260.4847518	3052d6b0-809ce46b-6e9a21ab-72a0a845-5a800a0b		066659	Naryati	\N	F	2025-10-06	09:34:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.566211	\N	2026-01-10 01:30:26.566425	2026-01-10 01:30:26.566425
827	1.2.276.0.26.1.1.1.2.2025.316.8768.2781956	32f69234-bebf8e48-86cacb52-f3b72ce7-ee520c0a		034409	DWI DESTI ANGGRAENI	1992-12-27	F	2025-10-06	09:26:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.571711	\N	2026-01-10 01:30:26.571857	2026-01-10 01:30:26.571858
829	1.2.276.0.26.1.1.1.2.2025.316.42629.3635001	39915616-8492baaf-2dfcb6d3-7bf11f56-924199a6		023147	MELINDA	\N	F	2025-10-06	18:50:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.577161	\N	2026-01-10 01:30:26.577394	2026-01-10 01:30:26.577395
831	1.2.276.0.26.1.1.1.2.2025.316.44147.4325191	59f01104-d8854fae-0c33462d-f90538c7-1d9cf2e7		067261	Meyla	\N	F	2025-10-06	19:15:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.582728	\N	2026-01-10 01:30:26.582907	2026-01-10 01:30:26.582907
833	1.2.276.0.26.1.1.1.2.2025.317.36534.896856	1766d658-04382097-dd35481d-d0085dfa-a3a2bc41		067921	Nurjanah	\N	F	2025-10-07	17:08:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.600788	\N	2026-01-10 01:30:26.601174	2026-01-10 01:30:26.601175
835	1.2.276.0.26.1.1.1.2.2025.317.42104.5700837	4fa4e77b-fd01ac91-cc2dbcc0-d12a5336-690a5fb7		060466	Dwi Nur	\N	F	2025-10-07	18:41:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.60868	\N	2026-01-10 01:30:26.608968	2026-01-10 01:30:26.608969
837	1.2.826.0.1.3680043.8.498.12053989349284771805698724204990213419	62c36e0d-84c25fc4-d79d75ca-0259a6c0-0f514ab8	PR202510070001	051473	KENZIA^AULIANISSYAFA^NURCAHYO^(KAMAR^:^AGC2^BED^B,^AGLONEMA^C^2)	2010-03-06	F	2025-10-07	13:12:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.614288	\N	2026-01-10 01:30:26.614538	2026-01-10 01:30:26.614538
839	1.2.826.0.1.3680043.8.498.99326756531934086733093907836881548752	cfa3df04-1b3c4348-2a3c2dfd-26087c8f-c5fc806e	PR202510070004	067920	YUMNA^HUMAIRA^AHMAD^(KAMAR^:^K0000081,^CRHYSANT A 2)	2024-09-09	F	2025-10-07	13:12:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.619555	\N	2026-01-10 01:30:26.6197	2026-01-10 01:30:26.6197
841	1.2.276.0.26.1.1.1.2.2025.318.41009.5124980	46971d44-f43a7e88-773cd5ee-5fd718e4-56dcdaaf		058219	Siska Miranda Sari	\N	F	2025-10-08	18:23:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.630317	\N	2026-01-10 01:30:26.630593	2026-01-10 01:30:26.630594
843	1.2.276.0.26.1.1.1.2.2025.319.5980.6256234	00c9dd4f-33ca4d2e-d0832484-2821628d-caf9e2c8		067516	Maelia	\N	F	2025-10-09	08:39:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.645626	\N	2026-01-10 01:30:26.645894	2026-01-10 01:30:26.645895
845	1.2.276.0.26.1.1.1.2.2025.319.40636.7206460	0bec0510-7f2ae5a5-5bc83cd5-25ae7917-98037e9e		056654	Supartini	\N	F	2025-10-09	18:17:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.652158	\N	2026-01-10 01:30:26.652392	2026-01-10 01:30:26.652393
847	1.2.276.0.26.1.1.1.2.2025.319.39619.7208769	2229dcb5-e54f5850-cc9e4133-2d8122fd-51846691		038859	Riyan	\N	F	2025-10-09	18:00:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.658239	\N	2026-01-10 01:30:26.658431	2026-01-10 01:30:26.658432
849	1.2.826.0.1.3680043.8.498.93178811810240982135190548603513812729	40ed90a8-153f6fd5-7e7e29c2-354c13f3-3f68b4d0	PR202510090002	032347	TURSIYAH^(POLI^:^UNIT^IGD)	1970-07-04	F	2025-10-09	13:12:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.664074	\N	2026-01-10 01:30:26.664229	2026-01-10 01:30:26.664229
851	1.2.276.0.26.1.1.1.2.2025.320.41265.3112739	074a841d-af95d48f-9874dd72-d87c6a6a-5731a85a		067969	Khaula	\N	F	2025-10-10	18:27:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.685675	\N	2026-01-10 01:30:26.685959	2026-01-10 01:30:26.685959
853	1.2.276.0.26.1.1.1.2.2025.320.42859.6250422	1584ebab-493d2273-63626206-76e17ccf-c0d8ebe4		063972	Nuning Mutiara	1995-04-01	F	2025-10-10	18:54:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.692059	\N	2026-01-10 01:30:26.692263	2026-01-10 01:30:26.692263
855	1.2.276.0.26.1.1.1.2.2025.320.42506.491387	2c6fa2ba-8c0767db-d1fecd48-21adea79-ae106333		067468	Farida Lin Sururoh	\N	F	2025-10-10	18:48:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.697589	\N	2026-01-10 01:30:26.69776	2026-01-10 01:30:26.69776
857	1.2.276.0.26.1.1.1.2.2025.320.2739.1095482	305e2a16-e4457523-d84edc84-2ca3937e-c9aa857f		067954	Deshtri S	\N	F	2025-10-10	07:45:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.702884	\N	2026-01-10 01:30:26.703041	2026-01-10 01:30:26.703041
859	1.2.276.0.26.1.1.1.2.2025.320.39802.4980733	461954a6-dbc45413-7b343b40-8f0b6b8c-3c282131		067847	Nur Khotimah	\N	F	2025-10-10	18:03:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.707958	\N	2026-01-10 01:30:26.708157	2026-01-10 01:30:26.708157
861	1.2.276.0.26.1.1.1.2.2025.320.7460.1374064	62201a08-a2e8e28e-87c6696b-6a332e76-ab079c90		017670	Maya Anggraeni	\N	F	2025-10-10	09:04:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.713745	\N	2026-01-10 01:30:26.713911	2026-01-10 01:30:26.713911
863	1.2.826.0.1.3680043.8.498.12880962565230787512664826349545964972	dab476bd-e0538377-28caadc2-d35195bd-6d476abe	PR202510100001	024046	PARYONO^(POLI^:^UNIT^IGD)	1950-05-12	M	2025-10-10	13:12:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.719207	\N	2026-01-10 01:30:26.719358	2026-01-10 01:30:26.719358
865	1.2.276.0.26.1.1.1.2.2025.323.47149.1769082	0f576a6b-df9d2a10-13c4755c-327d9909-aed52b3e		037807	Siti Aminah	1999-09-12	F	2025-10-13	20:05:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.738004	\N	2026-01-10 01:30:26.738204	2026-01-10 01:30:26.738205
867	1.2.276.0.26.1.1.1.2.2025.323.43709.806865	446d4342-b3fb2c60-ff5f3178-cdbad555-3d051a28		067363	Radna Wati	1976-11-11	F	2025-10-13	19:08:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.743414	\N	2026-01-10 01:30:26.743598	2026-01-10 01:30:26.743598
869	1.2.276.0.26.1.1.1.2.2025.323.7833.1261390	623d08b2-d594c808-9d5a2ed0-5ae10bc0-aef9bc01		057984	Tari	\N	F	2025-10-13	09:10:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.749441	\N	2026-01-10 01:30:26.749653	2026-01-10 01:30:26.749653
871	1.2.276.0.26.1.1.1.2.2025.323.7303.5730233	6c1b048a-93bec1b4-849137e2-2cb52f92-2b0af526		067549	Nur Mustanginah	\N	F	2025-10-13	09:01:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.755411	\N	2026-01-10 01:30:26.755594	2026-01-10 01:30:26.755594
873	1.2.276.0.26.1.1.1.2.2025.324.47402.1191755	341156df-f1ae74bc-1893770f-42a224ea-d4ec81cb		VP8806240-25-10-14-1	Devi	\N	F	2025-10-14	20:10:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.772223	\N	2026-01-10 01:30:26.772547	2026-01-10 01:30:26.772548
875	1.2.826.0.1.3680043.8.498.67573808400486355673259896033262717471	430dfc80-32ede8d8-26953fed-4b0d8ea2-37389feb	PR202510140002	067363	RADNA^WATI^(KAMAR^:^AGD^BED^A,^AGLONEMA^D)	1976-11-11	F	2025-10-14	13:12:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.777908	\N	2026-01-10 01:30:26.778098	2026-01-10 01:30:26.778098
877	1.2.276.0.26.1.1.1.2.2025.324.46231.6896636	56362215-796f9e50-ee520a5e-df7677c5-03ae2ed3		067993	Purwowati	\N	F	2025-10-14	19:50:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.783025	\N	2026-01-10 01:30:26.78332	2026-01-10 01:30:26.783322
879	1.2.276.0.26.1.1.1.2.2025.325.46045.8023616	13b831d1-366bea7c-1367adb9-db5addd1-7a23fe09		066203	Vena Kristiana	\N	F	2025-10-15	19:47:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.795707	\N	2026-01-10 01:30:26.795989	2026-01-10 01:30:26.79599
881	1.2.826.0.1.3680043.8.498.60697645751042872100888105187865511188	80f50b4d-95078273-cbd3c6ce-ce46726a-7bd476f7	PR202510150002	067992	ADI^BARAYA^QUEENA^ALINEA^MEGA^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2019-10-23	F	2025-10-15	13:12:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.801446	\N	2026-01-10 01:30:26.801598	2026-01-10 01:30:26.801598
870	1.2.276.0.26.1.1.1.2.2025.323.37039.677671	697f4ce0-9394a099-8b552846-5432392f-e05ed38c		066833	Diah Nurjanah	1999-09-24	F	2025-10-13	17:17:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.752206	\N	2026-01-10 01:30:26.752391	2026-01-10 01:30:26.752392
872	1.2.826.0.1.3680043.8.498.65279652781200219238440635983609534197	03d8ea63-c886294b-a64e3285-945bbd2b-3c360dbd	PR202510140003	067989	KANAYA^AMIRA^WIDIYANTO^(KAMAR^:^AGB^BED^4,^AGLONEMA^B)	2020-02-02	F	2025-10-14	13:12:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.768286	\N	2026-01-10 01:30:26.768747	2026-01-10 01:30:26.768748
874	1.2.276.0.26.1.1.1.2.2025.324.46967.884593	38dc5a61-41668fd5-bfb789c8-c0bbf38d-65bef08b		067045	Nimas Zulfi Salsabila	\N	F	2025-10-14	20:02:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.77525	\N	2026-01-10 01:30:26.775469	2026-01-10 01:30:26.77547
876	1.2.276.0.26.1.1.1.2.2025.324.40704.7141270	49c795cd-8e25fad0-b2ce80b9-76e4bb7a-bee70fe2		065405	Samiyah	\N	O	2025-10-14	18:18:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.780753	\N	2026-01-10 01:30:26.780905	2026-01-10 01:30:26.780905
878	1.2.826.0.1.3680043.8.498.11136602769997722846511175168572418467	d2066800-f31dc6c9-d5c308ad-72d042f7-3340b1f9	PR202510140001	067863	MEI^PURWANTI^(KAMAR^:^AGD^BED^D,^AGLONEMA^D)	1989-05-02	F	2025-10-14	13:12:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.785891	\N	2026-01-10 01:30:26.786069	2026-01-10 01:30:26.786069
880	1.2.276.0.26.1.1.1.2.2025.325.4716.6717241	65113a64-d64f6e1b-ff2b4e6b-da0785bf-748674ec		067878	Munika	\N	F	2025-10-15	08:18:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.798864	\N	2026-01-10 01:30:26.799048	2026-01-10 01:30:26.799048
882	1.2.826.0.1.3680043.8.498.79201789388970385834646729360396808143	d4c19e57-a2ecfc9e-256acc67-02ee4621-72fa74a9	PR202510150001	054778	NUGROHO^DANI^SAPUTRA^(KAMAR^:^AGB^BED^3,^AGLONEMA^B)	1997-12-11	M	2025-10-15	13:12:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.804473	\N	2026-01-10 01:30:26.804633	2026-01-10 01:30:26.804634
884	1.2.276.0.26.1.1.1.2.2025.326.40956.8157972	572ee91f-f8f1ff05-0e50e093-30d8d469-22ad666a		068008	INDAH DWI UTAMI	1997-06-29	F	2025-10-16	18:22:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.819955	\N	2026-01-10 01:30:26.820132	2026-01-10 01:30:26.820133
886	1.2.276.0.26.1.1.1.2.2025.326.41593.6585299	5e184992-f5952fa8-2b9896a9-ae2a1e42-509bb1eb		011637	SERLY WINDI PRATIWI	1993-03-04	F	2025-10-16	18:33:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.824448	\N	2026-01-10 01:30:26.824589	2026-01-10 01:30:26.824589
888	1.2.276.0.26.1.1.1.2.2025.326.45519.4093251	6741311a-50a75841-782df131-5d30d4be-8920cd83		065232	LILIES NOVITA	1999-11-09	F	2025-10-16	19:38:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.830365	\N	2026-01-10 01:30:26.83057	2026-01-10 01:30:26.83057
890	1.2.276.0.26.1.1.1.2.2025.327.9437.6637290	043992f8-8029d805-998fc976-2c0d59b5-634c8bd6		067857	Maryani	\N	F	2025-10-17	09:37:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.851912	\N	2026-01-10 01:30:26.852318	2026-01-10 01:30:26.852319
892	1.2.276.0.26.1.1.1.2.2025.327.42941.8240480	18368619-ccc5f046-ffa8b5db-e68bd7ca-a729f1da		066691	Tutung	\N	F	2025-10-17	18:55:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.858356	\N	2026-01-10 01:30:26.858535	2026-01-10 01:30:26.858536
894	1.2.276.0.26.1.1.1.2.2025.327.44821.4046602	30857a91-deee35f9-03daf123-6b6afb62-1e205af3		067611	Nida	\N	F	2025-10-17	19:27:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.863656	\N	2026-01-10 01:30:26.863805	2026-01-10 01:30:26.863806
896	1.2.276.0.26.1.1.1.2.2025.327.6236.472592	3f392aee-b3d14131-cee53bab-c3f6bbb0-f34e0138		068012	Siti Fatonah	\N	F	2025-10-17	08:43:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.869172	\N	2026-01-10 01:30:26.869349	2026-01-10 01:30:26.86935
898	1.2.276.0.26.1.1.1.2.2025.327.42580.1820546	44bc9762-c7dde440-06ca3865-be380694-52b78260		067737	Desi	\N	F	2025-10-17	18:49:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.874617	\N	2026-01-10 01:30:26.874769	2026-01-10 01:30:26.874769
900	1.2.826.0.1.3680043.8.498.10517107373102433648696435898596589684	87360c39-22d9caf5-65ce6224-c99d0782-902ff73b	PR202510170003	020163	MEINART^BUDILASTUTI^(KAMAR^:^CRB^BED^1,^CHRYSANT^B)	1988-05-24	F	2025-10-17	13:12:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.879899	\N	2026-01-10 01:30:26.880073	2026-01-10 01:30:26.880074
902	1.2.826.0.1.3680043.8.498.75235257228517505110729588586027541326	f6161080-84c81d6b-048d0719-72c5d0cf-870c3b5d	PR202510170004	067996	NAJWA^AYUDIA^INARA^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2018-07-31	F	2025-10-17	13:12:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.88598	\N	2026-01-10 01:30:26.886202	2026-01-10 01:30:26.886203
904	1.2.276.0.26.1.1.1.2.2025.330.35159.2096818	048134cb-148ed49d-60c93cbd-50c0ca40-71c8202a		023901	Sri Kuntari	\N	F	2025-10-20	16:45:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.908901	\N	2026-01-10 01:30:26.909144	2026-01-10 01:30:26.909144
906	1.2.276.0.26.1.1.1.2.2025.330.42994.1718820	19d00ca3-cf46257d-e0fc37f8-1a610ffa-577b20ff		067770	Devi Setia	\N	F	2025-10-20	18:56:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.915242	\N	2026-01-10 01:30:26.915402	2026-01-10 01:30:26.915403
908	1.2.276.0.26.1.1.1.2.2025.330.40453.4062000	5f4b0a58-b3bf5472-9692aebc-32439450-afc3c233		067969	Khaula	\N	F	2025-10-20	18:14:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.921775	\N	2026-01-10 01:30:26.922023	2026-01-10 01:30:26.922023
910	1.2.276.0.26.1.1.1.2.2025.330.40996.5308381	61e1caf3-e1ae83a5-e3b99a42-2b164131-907f2723		067932	Rindi Ardela	\N	F	2025-10-20	18:23:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.928719	\N	2026-01-10 01:30:26.928969	2026-01-10 01:30:26.92897
912	1.2.826.0.1.3680043.8.498.12071377194144166994937216863422524594	92afd09c-f1fd3fa2-25b0adca-f788c03e-d49bfb8b	PR202510200003	050794	FATIHA^RIZKA^ABDULLAH^(KAMAR^:^AGB^BED^4,^AGLONEMA^B)	2020-01-21	F	2025-10-20	13:12:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.934331	\N	2026-01-10 01:30:26.934481	2026-01-10 01:30:26.934482
914	1.2.276.0.26.1.1.1.2.2025.331.38455.7175579	0e2bd390-d858d981-f33eafc2-e8b87f8c-38658525		068040	Alvisah	\N	F	2025-10-21	17:40:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.952012	\N	2026-01-10 01:30:26.952201	2026-01-10 01:30:26.952201
916	1.2.276.0.26.1.1.1.2.2025.331.5295.7192156	254c100d-918bda62-54ef175d-2c1dd886-2ed224ee		067234	Citra Rosadi	\N	F	2025-10-21	08:28:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.957007	\N	2026-01-10 01:30:26.957215	2026-01-10 01:30:26.957216
918	1.2.276.0.26.1.1.1.2.2025.331.5602.2223844	58ae36cd-bdffc2ba-4c092a96-64af9456-2fe8c19c		032328	Elysajelin	\N	F	2025-10-21	08:33:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.962841	\N	2026-01-10 01:30:26.963006	2026-01-10 01:30:26.963006
920	1.2.826.0.1.3680043.8.498.16555122732364111374991597687791547050	e59c0d6f-e7ff6c90-8176aea2-c1fff368-7ee444c0	PR202510210002	068035	DIMAS^SURYA^SYAHPUTRA^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	2005-11-28	M	2025-10-21	13:12:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.968101	\N	2026-01-10 01:30:26.968288	2026-01-10 01:30:26.968288
922	1.2.276.0.26.1.1.1.2.2025.332.42210.4816702	4d530ffb-26021342-a2614388-cdb0bfd1-66bf7a8a		054652	Veni	\N	F	2025-10-22	18:43:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.982608	\N	2026-01-10 01:30:26.982987	2026-01-10 01:30:26.982987
924	1.2.276.0.26.1.1.1.2.2025.333.38311.752157	08c4386b-71308051-7f14a3ef-dd920520-aea32a27		067884	Chacha Syela	1996-02-22	F	2025-10-23	17:38:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.002057	\N	2026-01-10 01:30:27.002347	2026-01-10 01:30:27.002347
926	1.2.276.0.26.1.1.1.2.2025.333.42406.2490340	2b0067f4-e97463e4-42a7574a-1881a4f5-5f988e69		067677	WAHYUNI	\N	F	2025-10-23	18:46:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.007649	\N	2026-01-10 01:30:27.007872	2026-01-10 01:30:27.007872
928	1.2.276.0.26.1.1.1.2.2025.333.42749.1857419	33155547-96319556-c1f4de07-1a0a57f0-334f3be6		067798	Regina Ayu	2002-10-13	F	2025-10-23	18:52:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.01378	\N	2026-01-10 01:30:27.013929	2026-01-10 01:30:27.01393
930	1.2.276.0.26.1.1.1.2.2025.333.45732.5865206	43ce07a8-5e9c4194-851e2003-de9a9819-22a45100		066762	Amelia	2003-07-08	F	2025-10-23	19:42:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.018601	\N	2026-01-10 01:30:27.018744	2026-01-10 01:30:27.018744
932	1.2.276.0.26.1.1.1.2.2025.333.6544.6649302	689a799e-627f6227-d19bf041-1e2fb1e7-7be6a404		067258	Ria Dwi Anggraeni	1999-01-04	F	2025-10-23	08:49:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.023424	\N	2026-01-10 01:30:27.023566	2026-01-10 01:30:27.023566
934	1.2.276.0.26.1.1.1.2.2025.334.9579.2258769	012611bc-07d96ea9-5b8e66b9-3b408787-a0192bd0		068064	Puji Astuti	\N	F	2025-10-24	09:39:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.038204	\N	2026-01-10 01:30:27.038417	2026-01-10 01:30:27.038417
883	1.2.276.0.26.1.1.1.2.2025.326.7198.7499560	38d47a12-c925bba2-c5606fb7-c213b5ad-545061cd		007001	Ariyatun	\N	F	2025-10-16	08:59:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.817138	\N	2026-01-10 01:30:26.817423	2026-01-10 01:30:26.817423
885	1.2.276.0.26.1.1.1.2.2025.326.41250.4587334	597f2095-a65e1ab9-785ac484-78c2daee-713f1f22		066290	SILVI R	\N	F	2025-10-16	18:27:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.82229	\N	2026-01-10 01:30:26.822437	2026-01-10 01:30:26.822438
887	1.2.276.0.26.1.1.1.2.2025.326.42505.8042776	642366e6-a003a66a-cceb6560-32c06325-6bb6fa0d		044190	Lita Fiana	\N	F	2025-10-16	18:48:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.827031	\N	2026-01-10 01:30:26.827445	2026-01-10 01:30:26.827446
889	1.2.276.0.26.1.1.1.2.2025.326.47979.7535861	6d347d91-14e5a6d0-e82ac37b-e4b2ac27-d6bae2f5		068009	AUDIANA	\N	F	2025-10-16	20:19:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.833521	\N	2026-01-10 01:30:26.833683	2026-01-10 01:30:26.833684
891	1.2.276.0.26.1.1.1.2.2025.327.35486.2005997	1318fb01-95abed01-1f424d39-dff564e3-51c16fc7		063575	Sunarsih	\N	F	2025-10-17	16:51:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.855375	\N	2026-01-10 01:30:26.855617	2026-01-10 01:30:26.855618
893	1.2.276.0.26.1.1.1.2.2025.327.9563.2332368	240b19b4-28da27db-e51b7556-9a473183-33598b49		064086	ANGGUN	\N	F	2025-10-17	09:39:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.861067	\N	2026-01-10 01:30:26.861236	2026-01-10 01:30:26.861237
895	1.2.276.0.26.1.1.1.2.2025.327.9073.3497628	3d87a0a6-1be10a1b-54befade-cbc1651e-94249889		014794	Sefti	1991-09-04	F	2025-10-17	09:31:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.866248	\N	2026-01-10 01:30:26.86649	2026-01-10 01:30:26.866491
897	1.2.276.0.26.1.1.1.2.2025.327.40747.5857025	40980c4e-061d6deb-49379747-584e1e9c-5c5e8870		067470	Nurul	\N	F	2025-10-17	18:19:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.871905	\N	2026-01-10 01:30:26.872057	2026-01-10 01:30:26.872057
899	1.2.276.0.26.1.1.1.2.2025.327.6686.6881212	6ae6b743-68724db7-38f36dce-d4135d9d-89960a93		067668	Ragil Maheni	\N	F	2025-10-17	08:51:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.877358	\N	2026-01-10 01:30:26.877504	2026-01-10 01:30:26.877504
901	1.2.826.0.1.3680043.8.498.75904892065084014789351562440671669639	a8af0f00-287062fd-115f68f3-a0dd977b-30738bfb	PR202510170002	059140	RAFA^ALI^KHAN^(KAMAR^:^K0000087,^CRHYSANT A 1)	2019-07-14	M	2025-10-17	13:12:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.882833	\N	2026-01-10 01:30:26.88298	2026-01-10 01:30:26.88298
903	1.2.276.0.26.1.1.1.2.2025.330.7837.4095803	00a3e560-0e073e8d-db3f78c9-ca9cc716-ed76e54e		023185	Suwarni	\N	F	2025-10-20	09:10:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.905621	\N	2026-01-10 01:30:26.905948	2026-01-10 01:30:26.905948
905	1.2.276.0.26.1.1.1.2.2025.330.41817.2357362	09dbf0ca-f5a3aec6-53f8f939-95594570-ac0d1668		055870	Hestinah	\N	F	2025-10-20	18:36:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.911972	\N	2026-01-10 01:30:26.912168	2026-01-10 01:30:26.912169
907	1.2.826.0.1.3680043.8.498.50611300601534738260712684465994394563	19f0910a-7c24d17a-c3a6d2bd-ef85bb61-333509a6	PR202510200001	068027	NUR^HUDA^(POLI^:^UNIT^IGD)	1991-04-21	M	2025-10-20	13:12:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.918061	\N	2026-01-10 01:30:26.918252	2026-01-10 01:30:26.918253
909	1.2.276.0.26.1.1.1.2.2025.330.42561.4565885	60cb6062-c0b0e78c-f5350209-b121fdab-9fc1de74		067937	Della	\N	F	2025-10-20	18:49:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.924893	\N	2026-01-10 01:30:26.925212	2026-01-10 01:30:26.925213
911	1.2.276.0.26.1.1.1.2.2025.330.42104.4898722	69bdb793-abdc4b1d-c93e2d4d-24795f9a-582d4bda		030744	Sunarti	\N	F	2025-10-20	18:41:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.931754	\N	2026-01-10 01:30:26.931924	2026-01-10 01:30:26.931925
913	1.2.276.0.26.1.1.1.2.2025.331.35761.2897726	077c33f3-073c40e8-e9cb716b-c78bd18e-de9e4e3e		067662	Nofa	\N	F	2025-10-21	16:56:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.948922	\N	2026-01-10 01:30:26.949204	2026-01-10 01:30:26.949204
915	1.2.276.0.26.1.1.1.2.2025.331.4431.6553387	1c6e1c0d-39681b84-9c8ad7ca-5f0c54f1-8378490e		067389	Rohati Aulia	1996-06-04	F	2025-10-21	08:13:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.954499	\N	2026-01-10 01:30:26.954664	2026-01-10 01:30:26.954665
917	1.2.276.0.26.1.1.1.2.2025.331.37981.2158375	3bebd42f-13a83675-ea621aec-384b915b-e86d0dda		066568	Gayantri	\N	F	2025-10-21	17:33:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.959948	\N	2026-01-10 01:30:26.960186	2026-01-10 01:30:26.960187
919	1.2.276.0.26.1.1.1.2.2025.331.1210.2145397	654e961c-3f1c84e9-3b99ccbc-c7a508bb-8252bfda		066651	Sartiah	1962-06-16	F	2025-10-21	07:20:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.96538	\N	2026-01-10 01:30:26.965534	2026-01-10 01:30:26.965534
921	1.2.276.0.26.1.1.1.2.2025.332.31810.5111453	3f4bf2f6-5e1d07f2-f49edbb5-d44f1c57-9efe113a		016309	Rani Septiana	\N	F	2025-10-22	15:50:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.978456	\N	2026-01-10 01:30:26.978818	2026-01-10 01:30:26.978819
923	1.2.276.0.26.1.1.1.2.2025.332.1489.7501162	64c6fb3d-8c110ba7-99ca10d3-d5c19ac4-3d48c974		068046	Ipah Setyaningsih	1993-09-26	F	2025-10-22	07:24:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:26.986203	\N	2026-01-10 01:30:26.986442	2026-01-10 01:30:26.986443
925	1.2.276.0.26.1.1.1.2.2025.333.9470.3827139	17a59458-458df033-25fcf18c-423d430b-36ea9c80		068057	Rizky Rahmawati	\N	F	2025-10-23	09:37:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.004958	\N	2026-01-10 01:30:27.005158	2026-01-10 01:30:27.005158
927	1.2.826.0.1.3680043.8.498.58001448118059316996306405446935822535	2dbc9c31-4525531b-aac3b8de-cacdc543-5c1cd166	PR202510230001	068051	MUHAMMAD^FALAH^HUSAIN^(KAMAR^:^K0000081,^CRHYSANT A 2)	2024-06-14	M	2025-10-23	13:12:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.010654	\N	2026-01-10 01:30:27.010848	2026-01-10 01:30:27.010848
929	1.2.276.0.26.1.1.1.2.2025.333.40146.5057493	3df4306d-98e9f071-d349c1b9-0728ca37-62e92e52		058494	Surtiyah	1973-09-28	F	2025-10-23	18:09:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.016164	\N	2026-01-10 01:30:27.016313	2026-01-10 01:30:27.016313
931	1.2.276.0.26.1.1.1.2.2025.333.5851.344033	6115c308-1f0ce88a-81629d37-160ad8b8-d0dda113		057984	Tari	\N	F	2025-10-23	08:37:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.020952	\N	2026-01-10 01:30:27.021106	2026-01-10 01:30:27.021107
933	1.2.276.0.26.1.1.1.2.2025.333.7518.1718161	69f58a4a-cab51450-37be46ce-2bda25d3-b3a0d881		067715	Rizki Rosiana	\N	F	2025-10-23	09:05:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.025819	\N	2026-01-10 01:30:27.02597	2026-01-10 01:30:27.02597
935	1.2.276.0.26.1.1.1.2.2025.334.3704.3952550	0bc2cfe9-cdccadfa-058bd3d9-75f8de5c-7b2e6b55		067336	Shopia	\N	F	2025-10-24	08:01:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.040857	\N	2026-01-10 01:30:27.041018	2026-01-10 01:30:27.041018
937	1.2.276.0.26.1.1.1.2.2025.334.32619.359244	3a25974e-307d729d-6df26243-7f7b6e89-79bfa3e7		068067	Marni	\N	F	2025-10-24	16:03:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.045687	\N	2026-01-10 01:30:27.045835	2026-01-10 01:30:27.045836
939	1.2.276.0.26.1.1.1.2.2025.334.37276.1232445	6b244248-c4b8ff92-063cc2a3-3af1abc7-e9fbd13b		068068	Fadilaah Emiliana	\N	F	2025-10-24	17:21:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.051024	\N	2026-01-10 01:30:27.051188	2026-01-10 01:30:27.051189
941	1.2.826.0.1.3680043.8.498.47740413858559063122298366498722524092	38b35276-88d55822-331fee1f-ad362161-eaa61d5a	PR202510250001	068069	BAYI^NYONYA^MELI^ALFIANI^(KAMAR^:^AGC7^BED^B,^AGLONEMA C 7)	2025-08-13	F	2025-10-25	13:12:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.058567	\N	2026-01-10 01:30:27.058758	2026-01-10 01:30:27.058759
943	1.2.826.0.1.3680043.8.498.10116893171193801921065623749601303114	9a125a08-54014773-5dd915a8-92cdb6d8-4d7df273	PR202510260002	068077	RADENDA^ZAYN^ALSHAKI^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	2025-03-06	M	2025-10-26	13:12:41	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.068838	\N	2026-01-10 01:30:27.06901	2026-01-10 01:30:27.069011
945	1.2.276.0.26.1.1.1.2.2025.337.9016.8145560	03971bbc-04308fed-88ebf2c3-a6386fc7-57687d05		067363	Radna Wati	1976-11-11	F	2025-10-27	09:30:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.089414	\N	2026-01-10 01:30:27.089576	2026-01-10 01:30:27.089576
947	1.2.276.0.26.1.1.1.2.2025.337.7718.5897203	098a0b2d-58ad16d9-520a673e-b549790a-558293b8		067470	Nurul	\N	F	2025-10-27	09:08:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.09468	\N	2026-01-10 01:30:27.09483	2026-01-10 01:30:27.09483
949	1.2.276.0.26.1.1.1.2.2025.337.38838.448013	355395fa-c0565966-e236bcc3-efea3a7c-4575bf5a		061208	Mahmudah	1979-03-15	F	2025-10-27	17:47:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.101017	\N	2026-01-10 01:30:27.10121	2026-01-10 01:30:27.101212
936	1.2.276.0.26.1.1.1.2.2025.334.6237.2956852	11e1c37a-0d991a62-d4a1d24d-468c0e3e-ecd1f32c		068063	Windiana	\N	F	2025-10-24	08:43:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.043301	\N	2026-01-10 01:30:27.04345	2026-01-10 01:30:27.04345
938	1.2.826.0.1.3680043.8.498.13140097630327055287534023144768741026	43df3474-f04a4d26-eb03d12f-5bc37ce1-33c945c9	PR202510240002	063302	ARSENIO^GALIH^MAHENDRADINATA^(KAMAR^:^AGC5^ISO^A,^AGLONEMA C 5)	2020-03-15	M	2025-10-24	13:12:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.048097	\N	2026-01-10 01:30:27.048244	2026-01-10 01:30:27.048245
940	1.2.276.0.26.1.1.1.2.2025.334.7316.325562	6edcef67-c04afae1-14fde7ed-2d16d200-3cc78a0f		041346	Ikhlasia	\N	F	2025-10-24	09:01:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.053498	\N	2026-01-10 01:30:27.053644	2026-01-10 01:30:27.053645
942	1.2.826.0.1.3680043.8.498.64510223268979889669590250998245313079	68572f85-fa67022e-2f3ecd90-baafd3af-e0103fbe	PR202510260001	068074	NATHAN^KENZIO^PUTRA^DARELANO^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2024-12-22	M	2025-10-26	13:12:41	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.065647	\N	2026-01-10 01:30:27.065883	2026-01-10 01:30:27.065883
944	1.2.276.0.26.1.1.1.2.2025.337.38974.1036788	02b9ebbf-fb506f66-74cfe9ec-480bae3d-91f1a171		064557	Risti Umi	1999-06-05	F	2025-10-27	17:49:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.086609	\N	2026-01-10 01:30:27.08683	2026-01-10 01:30:27.08683
946	1.2.276.0.26.1.1.1.2.2025.337.40517.1473300	04c17775-ba7a2f80-d2b42485-c9408c6f-e1fdef98		067677	WAHYUNI	\N	F	2025-10-27	18:15:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.092305	\N	2026-01-10 01:30:27.092506	2026-01-10 01:30:27.092507
948	1.2.276.0.26.1.1.1.2.2025.337.7488.5008788	2c53990e-dbd0f97a-ab4f8d7c-0c2c00e3-7a256642		066691	Tutung	\N	F	2025-10-27	09:04:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.097434	\N	2026-01-10 01:30:27.097745	2026-01-10 01:30:27.097745
950	1.2.826.0.1.3680043.8.498.32307855890522119374433342569062230816	421ce47e-9eb9e7b4-ca0795b8-645ecdef-e7741900	PR202510270003	050372	RAFANDRIA^ALTEZZA^FIRMANSYAH^(POLI^:^KLINIK^ANAK)	2018-03-20	M	2025-10-27	13:12:41	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.103863	\N	2026-01-10 01:30:27.104045	2026-01-10 01:30:27.104046
952	1.2.276.0.26.1.1.1.2.2025.337.34625.3950889	431225b2-8c9a6df9-18ad2016-00ba93a4-38af8270		054574	Esti Rahayu	1987-11-01	F	2025-10-27	16:37:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.109212	\N	2026-01-10 01:30:27.10937	2026-01-10 01:30:27.109371
954	1.2.276.0.26.1.1.1.2.2025.337.4808.2778537	49cad97e-54424d85-a0c6dd9d-e48d65be-d6c96d85		057320	SUHARWANTI	1982-06-14	F	2025-10-27	08:20:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.11435	\N	2026-01-10 01:30:27.114499	2026-01-10 01:30:27.1145
956	1.2.826.0.1.3680043.8.498.66593227773503668979743616999326154740	6d02eaa1-a6c35f9c-75a0ee86-eae88a1f-e55eb0cf	PR202510270002	066393	MAZEA^ZEHRA^SOFYAN^(KAMAR^:^AGB^BED^8,^AGLONEMA^B)	2022-03-10	F	2025-10-27	13:12:41	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.119508	\N	2026-01-10 01:30:27.119658	2026-01-10 01:30:27.119658
958	1.2.276.0.26.1.1.1.2.2025.338.38801.1981835	0fc61b91-2343adcd-284f1eba-bab78787-a763d41d		067493	Septi Damaiyanti	1999-09-19	F	2025-10-28	17:46:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.132973	\N	2026-01-10 01:30:27.133143	2026-01-10 01:30:27.133144
960	1.2.276.0.26.1.1.1.2.2025.338.6538.3694902	3d387947-155a3fc9-c5b224f5-b420b056-b4d373a9		060296	Sawiyati	\N	F	2025-10-28	08:48:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.138068	\N	2026-01-10 01:30:27.13822	2026-01-10 01:30:27.138221
962	1.2.276.0.26.1.1.1.2.2025.339.39650.129993	01edc09e-91bc3f25-ffccb622-daa2f3bb-06c1c6ef		060678	SEPTYARINI	\N	F	2025-10-29	18:00:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.150002	\N	2026-01-10 01:30:27.150209	2026-01-10 01:30:27.150209
964	1.2.276.0.26.1.1.1.2.2025.339.46403.5468961	493f15fb-8735a7f1-4a4a50ac-b2e57abb-2c7583ec		039631	SEFTINA	\N	F	2025-10-29	19:53:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.155515	\N	2026-01-10 01:30:27.155665	2026-01-10 01:30:27.155666
966	1.2.276.0.26.1.1.1.2.2025.339.44545.3436112	6c6411c3-30857f03-7186ed94-6b22cab8-fbacd1c0		063561	NYAI SUHARYANI	\N	F	2025-10-29	19:22:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.160715	\N	2026-01-10 01:30:27.160863	2026-01-10 01:30:27.160863
968	1.2.276.0.26.1.1.1.2.2025.340.6607.5549883	20a1ecff-2ea20ce4-d99e382d-5535964b-848c2726		032608	Karyati	\N	F	2025-10-30	08:50:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.173404	\N	2026-01-10 01:30:27.17357	2026-01-10 01:30:27.17357
970	1.2.276.0.26.1.1.1.2.2025.340.8179.671536	59d74c39-2b95b032-ad4179aa-2cd39bd3-4987d013		056827	Viki Cahyani	\N	F	2025-10-30	09:16:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.177833	\N	2026-01-10 01:30:27.177971	2026-01-10 01:30:27.177972
972	1.2.276.0.26.1.1.1.2.2025.341.6362.2971484	21339517-0a44ac97-01e9b293-90d25b0b-26c76de2		067689	Tarsiwen	\N	F	2025-10-31	08:46:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.195373	\N	2026-01-10 01:30:27.195609	2026-01-10 01:30:27.195609
974	1.2.276.0.26.1.1.1.2.2025.341.5660.3045179	2c6b5fd5-2e413228-bdc56bff-50c6563c-d1597fe4		067389	Rohati Aulia	1996-06-04	F	2025-10-31	08:34:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.20047	\N	2026-01-10 01:30:27.20061	2026-01-10 01:30:27.200611
976	1.2.276.0.26.1.1.1.2.2025.341.4893.5437269	3973c56a-9314878c-fa525f89-e519b36a-997863a6		063069	Winda Fitriana	\N	F	2025-10-31	08:21:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.204901	\N	2026-01-10 01:30:27.205042	2026-01-10 01:30:27.205042
978	1.2.276.0.26.1.1.1.2.2025.341.7471.3060419	59a13fde-74895f31-c7af4a8e-5cbba687-baa8418a		063929	Asih Musriati	1989-03-29	F	2025-10-31	09:04:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.209637	\N	2026-01-10 01:30:27.209782	2026-01-10 01:30:27.209783
980	1.2.826.0.1.3680043.8.498.12626422638705720178048203274579611217	624746e6-f19879df-1842ded2-f5d29603-c366c14a	PR202510310001	068113	MUHAMMAD^ALIAMSYAH^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2022-01-07	M	2025-10-31	13:12:41	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.214415	\N	2026-01-10 01:30:27.214563	2026-01-10 01:30:27.214563
982	1.2.826.0.1.3680043.8.498.32124776604338737629332596739588154622	c11ea020-05454336-876d796e-95653351-fe862dba	PR202510310002	066730	RAIZEL^HANA^PRASETYO^(KAMAR^:^AGC2^BED^A,^AGLONEMA^C^2)	2024-02-27	F	2025-10-31	13:12:41	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.219969	\N	2026-01-10 01:30:27.220129	2026-01-10 01:30:27.22013
984	1.2.826.0.1.3680043.8.498.10076884590880621575033312971780300819	caad0a58-9e92d70a-5f89c0c0-5b4d82df-e86fd300	PR202511010003	055265	ALMIRA^RUMAISHA^ZAHINA^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	2021-03-09	F	2025-11-01	13:12:41	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.230702	\N	2026-01-10 01:30:27.23086	2026-01-10 01:30:27.23086
986	1.2.276.0.26.1.1.1.2.2025.344.40034.7929703	149ef3a9-cd307a9b-efd19ec2-03250ac9-0e7ff729		068114	Septiyani	\N	F	2025-11-03	18:07:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.259873	\N	2026-01-10 01:30:27.260059	2026-01-10 01:30:27.260059
988	1.2.276.0.26.1.1.1.2.2025.344.40351.2654120	1a8438c1-285309c9-423d977c-843d48fa-8cb35e66		067583	Cynthya	\N	F	2025-11-03	18:12:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.265283	\N	2026-01-10 01:30:27.26543	2026-01-10 01:30:27.26543
990	1.2.276.0.26.1.1.1.2.2025.344.46311.2886987	23f4d476-3173f0dd-12abe0ff-f62066a3-87eb5dec		056388	Maryana	\N	F	2025-11-03	19:51:51			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.270668	\N	2026-01-10 01:30:27.270821	2026-01-10 01:30:27.270821
992	1.2.276.0.26.1.1.1.2.2025.344.40987.6057949	3d36a3fe-615054f1-f31966d6-8d66604b-aab561de		068137	Siti Zuyinah	1993-07-10	F	2025-11-03	18:23:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.275439	\N	2026-01-10 01:30:27.275581	2026-01-10 01:30:27.275581
994	1.2.276.0.26.1.1.1.2.2025.344.46653.5591204	3eedc2d4-b38b6313-3f86ae3f-813ec7a5-5fcc7d09		057309	Devi Inganatul	\N	F	2025-11-03	19:57:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.280389	\N	2026-01-10 01:30:27.280528	2026-01-10 01:30:27.280529
996	1.2.276.0.26.1.1.1.2.2025.344.39353.3828621	4cba61fd-d30fe221-677881f2-94023da2-d98f1e65		067363	Radna Wati	1976-11-11	F	2025-11-03	17:55:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.28551	\N	2026-01-10 01:30:27.28569	2026-01-10 01:30:27.285691
998	1.2.276.0.26.1.1.1.2.2025.344.6300.6909471	5f7ffb64-77d06d31-b5352751-3c1c76f4-33fa323a		016782	Ana Rostiana	\N	F	2025-11-03	08:45:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.290606	\N	2026-01-10 01:30:27.290749	2026-01-10 01:30:27.290749
1000	1.2.276.0.26.1.1.1.2.2025.344.46684.5531077	664064ae-619ca1aa-9ed77a8f-bdcb735d-83f89b2f		057309	Devi Inganatul	\N	F	2025-11-03	19:58:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.295593	\N	2026-01-10 01:30:27.295738	2026-01-10 01:30:27.295738
951	1.2.276.0.26.1.1.1.2.2025.337.4353.3669268	42c7784f-67664942-63b3c31f-af8ed574-3de2d5e0		067484	Fani S	\N	F	2025-10-27	08:12:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.106583	\N	2026-01-10 01:30:27.106728	2026-01-10 01:30:27.106729
953	1.2.276.0.26.1.1.1.2.2025.337.40025.3685852	47c47149-62e1371a-976ccc4d-1f4e75bb-0ff3d31e		033518	DWI PRATIWI	\N	F	2025-10-27	18:07:05			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.111784	\N	2026-01-10 01:30:27.111932	2026-01-10 01:30:27.111932
955	1.2.276.0.26.1.1.1.2.2025.337.43444.1965974	65987bc0-82459f61-8566619e-0cb44907-2f1173ef		049609	HUSNIAH	1988-03-14	F	2025-10-27	19:04:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.11702	\N	2026-01-10 01:30:27.117172	2026-01-10 01:30:27.117173
957	1.2.276.0.26.1.1.1.2.2025.338.38574.7665243	0e0135e2-e0a387fb-a7595d1f-b0a5aef3-3be29acd		030696	Triani	\N	F	2025-10-28	17:42:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.130024	\N	2026-01-10 01:30:27.130283	2026-01-10 01:30:27.130283
959	1.2.276.0.26.1.1.1.2.2025.338.44168.2739347	1b1beac5-1525228e-ee0b4404-babad445-3baced06		018472	Puji Hartati	\N	F	2025-10-28	19:16:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.135696	\N	2026-01-10 01:30:27.135841	2026-01-10 01:30:27.135841
961	1.2.276.0.26.1.1.1.2.2025.338.34864.3553158	692e1a2b-4b0a2e7e-0956a58e-d6ff644b-9e9b2d44		068099	Ida Darwati	1986-03-16	F	2025-10-28	16:41:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.140575	\N	2026-01-10 01:30:27.140718	2026-01-10 01:30:27.140719
963	1.2.276.0.26.1.1.1.2.2025.339.39372.5467973	16b6117a-1fc53631-eb16f56d-106a9c2e-6eee317d		059377	Chindy Siffri P	\N	F	2025-10-29	17:56:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.152781	\N	2026-01-10 01:30:27.152935	2026-01-10 01:30:27.152935
965	1.2.826.0.1.3680043.8.498.13285425514845586348204381290786633874	569ed2e9-c302cd7d-e203d784-525c5586-6a8194c1	PR202510290001	068097	ADIBA^QIANA^SALSABILA^(KAMAR^:^AGC5^ISO^A,^AGLONEMA C 5)	2020-08-12	F	2025-10-29	13:12:41	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.158032	\N	2026-01-10 01:30:27.158184	2026-01-10 01:30:27.158185
967	1.2.276.0.26.1.1.1.2.2025.340.39791.4058429	05bd2611-0430f711-5a3583f3-b7efb506-98d2c262		066290	SILVI R	\N	F	2025-10-30	18:03:11			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.170577	\N	2026-01-10 01:30:27.170846	2026-01-10 01:30:27.170846
969	1.2.276.0.26.1.1.1.2.2025.340.34972.4095727	2a4c0084-47387d86-54b111ad-75afce55-88f5f637		005623	Awalia Uti	\N	F	2025-10-30	16:42:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.175673	\N	2026-01-10 01:30:27.175816	2026-01-10 01:30:27.175817
971	1.2.276.0.26.1.1.1.2.2025.340.39229.4714268	663cc69e-385ee70a-369f8160-a00eb21d-b0cdf74a		068107	Lova	\N	F	2025-10-30	17:53:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.1801	\N	2026-01-10 01:30:27.180244	2026-01-10 01:30:27.180244
973	1.2.276.0.26.1.1.1.2.2025.341.43922.7824839	29d20673-c3891f93-f75589ec-908bd42c-234a735f		067606	Neni Sulistiowati	\N	F	2025-10-31	19:12:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.198123	\N	2026-01-10 01:30:27.198285	2026-01-10 01:30:27.198286
975	1.2.276.0.26.1.1.1.2.2025.341.35928.2531076	364ba4d7-f79bdd4e-47b278b8-808962dc-fd40a3df		068119	Evidea	\N	F	2025-10-31	16:58:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.202635	\N	2026-01-10 01:30:27.202776	2026-01-10 01:30:27.202776
977	1.2.276.0.26.1.1.1.2.2025.341.4801.2062334	4004c87c-60eafb5c-59f6efdd-282862a1-b249e2e6		046914	Linawati	\N	F	2025-10-31	08:20:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.207308	\N	2026-01-10 01:30:27.207446	2026-01-10 01:30:27.207446
979	1.2.276.0.26.1.1.1.2.2025.341.6648.3997391	600d0a7b-1840a11b-2b388655-3cc3c13e-9402d0f9		067722	Wesly Dea	\N	F	2025-10-31	08:50:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.211815	\N	2026-01-10 01:30:27.211971	2026-01-10 01:30:27.211972
981	1.2.276.0.26.1.1.1.2.2025.341.44813.3553884	64fc62af-82f86367-3d6b6a1e-9a0e6140-52288540		064329	Solekha	\N	F	2025-10-31	19:26:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.217384	\N	2026-01-10 01:30:27.21753	2026-01-10 01:30:27.21753
983	1.2.826.0.1.3680043.8.498.14881986870424656075269929297505477342	35231305-7d613368-26e59498-aa9c6965-fa3ebf41	PR202511010002	068115	ILHAM^AKBAR^(KAMAR^:^K00000858,^AGLONEMA C 1)	2024-10-08	M	2025-11-01	13:12:40	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.22734	\N	2026-01-10 01:30:27.227551	2026-01-10 01:30:27.227552
985	1.2.276.0.26.1.1.1.2.2025.344.45208.3567514	0e11342a-86f375b9-77de8831-47fde5e9-7cedfed4		068133	Ulfa	\N	F	2025-11-03	19:33:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.25664	\N	2026-01-10 01:30:27.256919	2026-01-10 01:30:27.25692
987	1.2.276.0.26.1.1.1.2.2025.344.5313.5222252	15b85016-accd5556-4a8cbe62-62e27be9-379d070b		066871	PONI	\N	F	2025-11-03	08:28:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.262687	\N	2026-01-10 01:30:27.26284	2026-01-10 01:30:27.26284
989	1.2.276.0.26.1.1.1.2.2025.344.8700.6815450	1ba9e0b4-c4acd1dc-c407a2f1-886f948f-07f1beea		043806	Srinikita	\N	F	2025-11-03	09:25:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.268054	\N	2026-01-10 01:30:27.268254	2026-01-10 01:30:27.268254
991	1.2.276.0.26.1.1.1.2.2025.344.40699.503666	2cf4e5bf-47d82170-e3e02084-5a716f4f-cbefe4d4		068134	Kharyza	\N	F	2025-11-03	18:18:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.273005	\N	2026-01-10 01:30:27.273155	2026-01-10 01:30:27.273155
993	1.2.276.0.26.1.1.1.2.2025.344.9610.748836	3d6727a9-8dbf3064-268781c7-2dfdc12e-69859dde		068129	Ani Rahmawati	\N	F	2025-11-03	09:40:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.277828	\N	2026-01-10 01:30:27.277969	2026-01-10 01:30:27.277969
995	1.2.276.0.26.1.1.1.2.2025.344.38942.3177321	4c82e108-c2cac38c-393fbaa4-c71527a1-bbf63846		068132	Ameliya	\N	F	2025-11-03	17:49:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.282946	\N	2026-01-10 01:30:27.283093	2026-01-10 01:30:27.283093
997	1.2.276.0.26.1.1.1.2.2025.344.7998.7008119	50fb4a7f-aad6be14-34639dac-295b4ea6-f7cb859c		052281	Wiwit	\N	F	2025-11-03	09:13:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.288111	\N	2026-01-10 01:30:27.288252	2026-01-10 01:30:27.288252
999	1.2.276.0.26.1.1.1.2.2025.344.10009.5553319	61722786-728fab81-c35a8291-c0ff9543-8ee9d906		067715	Rizki Rosiana	\N	F	2025-11-03	09:46:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.293044	\N	2026-01-10 01:30:27.293201	2026-01-10 01:30:27.293202
1001	1.2.276.0.26.1.1.1.2.2025.344.46415.1439017	670b0d2c-eb40ee8e-8315fd30-504dc6f4-4cf65f24		061644	Titis	\N	F	2025-11-03	19:53:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.298107	\N	2026-01-10 01:30:27.29825	2026-01-10 01:30:27.298251
1003	1.2.826.0.1.3680043.8.498.12270031384352446252281631752283034554	fe0a2afb-f7df85ff-6d47f243-04224f7d-54c272ed	PR202511030001	060002	YANUAR^CAHYO^PRADIPTA^(KAMAR^:^K00000858,^AGLONEMA C 1)	2012-01-22	M	2025-11-03	13:12:40	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.303115	\N	2026-01-10 01:30:27.30326	2026-01-10 01:30:27.30326
1005	1.2.276.0.26.1.1.1.2.2025.345.5212.1162620	16eb615a-a9039f1c-71f6c994-ff0ccffe-4f388752		067983	Ambar Rohimatul	\N	F	2025-11-04	08:26:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.318168	\N	2026-01-10 01:30:27.318333	2026-01-10 01:30:27.318333
1007	1.2.276.0.26.1.1.1.2.2025.345.41764.1097726	23516f3b-c9a38b84-59a35fad-720fe991-0412ad45		067691	Yuni Dwi Lestari	\N	F	2025-11-04	18:36:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.323458	\N	2026-01-10 01:30:27.323597	2026-01-10 01:30:27.323598
1009	1.2.276.0.26.1.1.1.2.2025.345.7439.4718503	65417696-b815e7e4-fb578bb5-5fea6007-42410a4c		068143	Indri	\N	F	2025-11-04	09:03:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.328856	\N	2026-01-10 01:30:27.328997	2026-01-10 01:30:27.328997
1011	1.2.276.0.26.1.1.1.2.2025.346.38864.5118799	03b788b1-7eebe125-c1da594c-4ffa8302-af78518b		062560	Niken	\N	F	2025-11-05	17:47:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.340317	\N	2026-01-10 01:30:27.340501	2026-01-10 01:30:27.340501
1013	1.2.276.0.26.1.1.1.2.2025.346.42352.506703	5409ad0f-a93fb5d6-65cb69c4-a9f77ae5-475917e4		067796	Masruroh	\N	F	2025-11-05	18:45:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.345715	\N	2026-01-10 01:30:27.345864	2026-01-10 01:30:27.345864
1015	1.2.276.0.26.1.1.1.2.2025.347.36669.1257232	3a01bb10-7705e370-1e1ac2a2-b796f329-583e073e		067877	Novita	\N	F	2025-11-06	17:11:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.356729	\N	2026-01-10 01:30:27.356914	2026-01-10 01:30:27.356915
1017	1.2.276.0.26.1.1.1.2.2025.347.38934.850775	660c94a9-8135db3a-8a78711b-bb2337cb-7ae7fe39		067111	Romiati	\N	F	2025-11-06	17:48:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.362043	\N	2026-01-10 01:30:27.362202	2026-01-10 01:30:27.362202
1019	1.2.276.0.26.1.1.1.2.2025.348.2392.2719582	110167e8-3a5adafe-d6bbf7ab-52317bdd-34da1460		067492	Tika	\N	F	2025-11-07	07:39:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.37484	\N	2026-01-10 01:30:27.375132	2026-01-10 01:30:27.375133
1002	1.2.276.0.26.1.1.1.2.2025.344.9353.7860077	6a065188-c8c89514-214ffb53-2b810615-88ce8d4c		067039	Siti Solihah	\N	F	2025-11-03	09:35:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.300506	\N	2026-01-10 01:30:27.300648	2026-01-10 01:30:27.300648
1004	1.2.276.0.26.1.1.1.2.2025.345.42610.6651465	02bfdb40-cf8eb0ea-98830c92-98393227-51bced82		029187	Nur Sulistyowati	\N	F	2025-11-04	18:50:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.315283	\N	2026-01-10 01:30:27.315489	2026-01-10 01:30:27.315489
1006	1.2.276.0.26.1.1.1.2.2025.345.5584.2092605	1eca48d7-5c441a3d-3e8e3d0c-afa9ae9f-7b2ecce5		066119	Selly Anggraeni	\N	F	2025-11-04	08:33:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.321074	\N	2026-01-10 01:30:27.321229	2026-01-10 01:30:27.321229
1008	1.2.826.0.1.3680043.8.498.78857268490720879966739742346621383921	3b0b7822-e5e516ae-5bb8e04c-bd7f8bef-2cb8dda6	PR202511040001	021921	RASEM^(KAMAR^:^CRB^BED^2,^CHRYSANT^B)	1965-04-27	F	2025-11-04	13:12:40	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.325994	\N	2026-01-10 01:30:27.326143	2026-01-10 01:30:27.326144
1010	1.2.276.0.26.1.1.1.2.2025.345.45030.7732145	6d85af37-aad72a82-35923dce-abf9efe5-7958939c		067606	Neni Sulistiowati	\N	F	2025-11-04	19:30:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.331521	\N	2026-01-10 01:30:27.331667	2026-01-10 01:30:27.331667
1012	1.2.276.0.26.1.1.1.2.2025.346.9436.1605479	216fddda-5592b82b-ba0aa118-4dc4a64a-ad7541b9		067737	Desi	\N	F	2025-11-05	09:37:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.343063	\N	2026-01-10 01:30:27.343229	2026-01-10 01:30:27.343229
1014	1.2.826.0.1.3680043.8.498.10801898079087688652778256167221876062	af451ce5-86dfbebc-35be8ece-46e32dee-944ec48e	PR202511050003	054679	SUBUR^TRIYONO^(POLI^:^KLINIK^PENYAKIT^DALAM)	1954-04-04	M	2025-11-05	13:12:40	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.348223	\N	2026-01-10 01:30:27.348368	2026-01-10 01:30:27.348368
1016	1.2.276.0.26.1.1.1.2.2025.347.39415.3430270	495c4742-c8675e3e-5df06543-3065e1be-048f61b0		066854	Widhiatul	\N	F	2025-11-06	17:56:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.359433	\N	2026-01-10 01:30:27.359596	2026-01-10 01:30:27.359596
1018	1.2.826.0.1.3680043.8.498.31920556582563287874204151799240291633	d9b6286f-e2d83312-fc6909e0-c5fd1a4f-4f13b34d	PR202511060001	068158	BARA^SEPTA^ARIFKI^FISABILILLAH^(KAMAR^:^K0000081,^CRHYSANT A 2)	2023-09-12	M	2025-11-06	13:12:40	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.364959	\N	2026-01-10 01:30:27.36512	2026-01-10 01:30:27.36512
1020	1.2.276.0.26.1.1.1.2.2025.348.48977.6747404	201c1aaf-ab0573a4-9fd38f16-224e7bdc-a56190c6		067623	Sri	\N	F	2025-11-07	20:36:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.378199	\N	2026-01-10 01:30:27.378431	2026-01-10 01:30:27.378431
1022	1.2.276.0.26.1.1.1.2.2025.348.45795.225166	6a124481-9fa50a2e-59a72002-ae1645dd-59349ea8		037189	Letdi Desisandi	\N	F	2025-11-07	19:43:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.384659	\N	2026-01-10 01:30:27.384844	2026-01-10 01:30:27.384845
1024	1.2.826.0.1.3680043.8.498.28192130684825964346093923498738181659	0a63963c-556195b4-1857ac3e-13d78f16-103dd28e	PR202511100004	068176	BAYI^NYONYA^WULANDARI^(KAMAR^:^VUP.01,^INKUBATOR^&^^RANAP^BAYI^SAKIT)	2025-11-10	F	2025-11-10	13:12:39	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.421382	\N	2026-01-10 01:30:27.421666	2026-01-10 01:30:27.421666
1026	1.2.276.0.26.1.1.1.2.2025.351.40286.3625960	146e3b64-b58d7d36-94cad381-732ca2c3-7ff46076		041424	Rezzita	\N	F	2025-11-10	18:11:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.428344	\N	2026-01-10 01:30:27.42854	2026-01-10 01:30:27.42854
1028	1.2.276.0.26.1.1.1.2.2025.351.6567.2169672	1f15d368-3455c1e3-eb13c997-eb74369b-b7e1ab6c		067750	Indra Setiowati	1976-03-18	F	2025-11-10	08:49:27			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.433683	\N	2026-01-10 01:30:27.43383	2026-01-10 01:30:27.43383
1030	1.2.276.0.26.1.1.1.2.2025.351.5123.3234805	27766c92-64dc65cf-e3084391-5a6abe6e-7231d25b		052880	Siti Jaetun	1977-10-02	F	2025-11-10	08:25:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.439055	\N	2026-01-10 01:30:27.439216	2026-01-10 01:30:27.439217
1032	1.2.276.0.26.1.1.1.2.2025.351.39399.1012934	2b35dba2-0b6ac214-9f03afb6-cdf8650f-a0b741fd		018472	Puji Hartati	\N	F	2025-11-10	17:56:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.444113	\N	2026-01-10 01:30:27.444276	2026-01-10 01:30:27.444276
1034	1.2.276.0.26.1.1.1.2.2025.351.7318.2359155	33bce70d-e3a70a6b-93742a1b-2191a328-2c6db688		068173	Monako Ciko S	1999-09-28	F	2025-11-10	09:01:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.449188	\N	2026-01-10 01:30:27.449332	2026-01-10 01:30:27.449333
1036	1.2.276.0.26.1.1.1.2.2025.351.2941.5558152	3fa5aec1-d0289a7c-205b0303-15cb8bd5-8436975a		057114	Wulandari	1994-02-24	F	2025-11-10	07:49:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.453656	\N	2026-01-10 01:30:27.453798	2026-01-10 01:30:27.453799
1038	1.2.276.0.26.1.1.1.2.2025.351.39210.7130879	55a0a898-567036d4-88f05295-492b8062-749e1d23		068180	Sugi	\N	F	2025-11-10	17:53:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.458224	\N	2026-01-10 01:30:27.458414	2026-01-10 01:30:27.458415
1040	1.2.276.0.26.1.1.1.2.2025.351.10711.4586350	591436e7-982d7ca2-7db58470-13a9eaac-756714cd		067789	Lely April Lianawati	1997-04-05	F	2025-11-10	09:58:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.463171	\N	2026-01-10 01:30:27.463487	2026-01-10 01:30:27.463487
1042	1.2.276.0.26.1.1.1.2.2025.351.7857.3194546	66422755-02595f36-6c2b3326-62e6b3e2-4a8d7d7e		068063	Windiana	1994-03-03	F	2025-11-10	09:10:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.467791	\N	2026-01-10 01:30:27.467931	2026-01-10 01:30:27.467931
1044	1.2.826.0.1.3680043.8.498.88639736289168606331066104543100270144	7d24f4db-6effc14a-aab94d58-e9656845-2fe44941	PR202511100003	043354	ENDANG^YULIATI^KARTININGSIH^(POLI^:^UNIT^IGD)	1963-07-04	F	2025-11-10	13:12:40	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.473069	\N	2026-01-10 01:30:27.473272	2026-01-10 01:30:27.473273
1046	1.2.826.0.1.3680043.8.498.11389824799233199847219029645566925528	f0593397-7ca40efc-41ee181e-392d1999-a454fcc2	PR202511100002	054073	GHAILAN^RAFKA^DHEDIT^ZEALFARIZI^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2021-07-24	M	2025-11-10	13:12:40	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.479377	\N	2026-01-10 01:30:27.479558	2026-01-10 01:30:27.479558
1048	1.2.276.0.26.1.1.1.2.2025.352.6709.3833583	1db5e568-761f68ea-8e1d8792-29c2b61e-d3a3c310		064036	SUSI NOVIANTI	\N	F	2025-11-11	08:51:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.493471	\N	2026-01-10 01:30:27.49367	2026-01-10 01:30:27.49367
1050	1.2.276.0.26.1.1.1.2.2025.352.4889.5791554	24e4aa58-3cce6462-4a6a927f-8170d3f1-518b7045		039412	Dita Erza Kusuma	\N	F	2025-11-11	08:21:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.499112	\N	2026-01-10 01:30:27.499278	2026-01-10 01:30:27.499278
1052	1.2.276.0.26.1.1.1.2.2025.353.44142.6476004	2528c590-2f7f3b00-0f34cced-396e2e51-02ee2e4a		067813	Lia Susanti	1996-04-18	F	2025-11-12	19:15:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.512127	\N	2026-01-10 01:30:27.512388	2026-01-10 01:30:27.512388
1054	1.2.276.0.26.1.1.1.2.2025.353.6386.2678718	4c13f7dd-42a7c5fe-0878374d-7a8c2592-fa55194b		068055	Dian Yufita Sari	\N	F	2025-11-12	08:46:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.51777	\N	2026-01-10 01:30:27.517913	2026-01-10 01:30:27.517913
1056	1.2.276.0.26.1.1.1.2.2025.353.46194.7927571	65c14c7c-2d12bcd1-b8e898f1-2202e952-e69e782e		068199	Adinda Febiyora	\N	F	2025-11-12	19:49:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.522569	\N	2026-01-10 01:30:27.522709	2026-01-10 01:30:27.52271
1058	1.2.276.0.26.1.1.1.2.2025.354.43090.767986	2aa4981c-8b02bd39-0d44e05a-a8eab499-2adccc07		043806	Srinikita	1994-03-23	F	2025-11-13	18:58:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.539065	\N	2026-01-10 01:30:27.539278	2026-01-10 01:30:27.539279
1060	1.2.276.0.26.1.1.1.2.2025.354.40576.6026712	3358ec78-176fc04f-23ba00e1-7763faf2-3d4a1ccc		059377	Chindy Siffri P	1993-07-28	F	2025-11-13	18:16:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.544254	\N	2026-01-10 01:30:27.544414	2026-01-10 01:30:27.544414
1062	1.2.276.0.26.1.1.1.2.2025.354.39530.1957501	62d6f039-87081ee1-9e02c6b8-ea8a0bb6-1956881b		025525	Warinten	1987-02-15	F	2025-11-13	17:58:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.549778	\N	2026-01-10 01:30:27.549924	2026-01-10 01:30:27.549925
1064	1.2.826.0.1.3680043.8.498.65234811432208485174147512103333707546	e476b7a3-fe6211fd-4944ffca-3ac39e36-6898df14	PR202511130001	068203	DANISH^ZAYN^SHANKARA^(KAMAR^:^K00000858,^AGLONEMA C 1)	2022-07-29	M	2025-11-13	13:12:39	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.554987	\N	2026-01-10 01:30:27.555138	2026-01-10 01:30:27.555139
1021	1.2.276.0.26.1.1.1.2.2025.348.6919.1190116	384c569c-7ab83dab-98194346-8073a69c-d7ff9768		028432	Karsiti	\N	F	2025-11-07	08:55:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.381595	\N	2026-01-10 01:30:27.381843	2026-01-10 01:30:27.381843
1023	1.2.826.0.1.3680043.8.498.10849868561630011398829372509060695710	fec44c27-b6ba3cbd-f2f527f4-904c06b8-f68c5628	PR202511080001	068167	BERLIN^MIKAILA^MUSYAFA^(KAMAR^:^AGC5^ISO^A,^AGLONEMA C 5)	2025-07-12	F	2025-11-08	13:12:40	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.390884	\N	2026-01-10 01:30:27.391141	2026-01-10 01:30:27.391141
1025	1.2.276.0.26.1.1.1.2.2025.351.7600.6089183	13e366dd-9ee9b6f1-36b538e6-29de127c-bb63317f		064251	MeiLANI	1984-05-07	F	2025-11-10	09:06:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.425169	\N	2026-01-10 01:30:27.425362	2026-01-10 01:30:27.425363
1027	1.2.276.0.26.1.1.1.2.2025.351.40972.400249	1cd85e2d-540215be-ad994161-3d397feb-cb145aa2		056090	Widiyanti	\N	F	2025-11-10	18:22:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.431032	\N	2026-01-10 01:30:27.431191	2026-01-10 01:30:27.431191
1029	1.2.276.0.26.1.1.1.2.2025.351.39841.3465168	21138cdd-8a52dcc1-888992b1-7353011b-07ffe35a		034187	Anis Supriani	2001-03-25	F	2025-11-10	18:04:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.436206	\N	2026-01-10 01:30:27.436363	2026-01-10 01:30:27.436364
1031	1.2.276.0.26.1.1.1.2.2025.351.6761.2227851	2946b554-321e9e91-d0125e61-ad6cbd00-aeca23d5		035001	Anggesty Ayu Anjali	1992-07-10	F	2025-11-10	08:52:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.441726	\N	2026-01-10 01:30:27.441873	2026-01-10 01:30:27.441873
1033	1.2.276.0.26.1.1.1.2.2025.351.40018.2766326	2eddca0f-c5c3c4d7-c11073ea-489daee0-d069ba7f		054297	Indri	\N	F	2025-11-10	18:06:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.446939	\N	2026-01-10 01:30:27.447093	2026-01-10 01:30:27.447094
1035	1.2.276.0.26.1.1.1.2.2025.351.43975.4642836	343958b9-1d39cde2-c0df0514-cc5ec1b0-ac37fba3		018382	Kaminem	\N	F	2025-11-10	19:12:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.451462	\N	2026-01-10 01:30:27.451615	2026-01-10 01:30:27.451616
1037	1.2.276.0.26.1.1.1.2.2025.351.48515.2533991	43a3d422-275eed6c-cfb3bdb0-cc7c6c0d-3f7efe68		055124	TRI MUKTI	1996-08-19	F	2025-11-10	20:28:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.455883	\N	2026-01-10 01:30:27.456023	2026-01-10 01:30:27.456023
1039	1.2.276.0.26.1.1.1.2.2025.351.9130.5930918	578281b6-1dc9809a-3dcdcb61-0d76c373-66272a0d		068116	Nasroh	1999-12-07	F	2025-11-10	09:32:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.460699	\N	2026-01-10 01:30:27.46086	2026-01-10 01:30:27.460861
1041	1.2.276.0.26.1.1.1.2.2025.351.34867.5200662	5a65612e-3d99f7f8-4d15a953-97ff5a43-0699d105		068179	Nadya Savitri	2000-04-13	F	2025-11-10	16:41:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.465551	\N	2026-01-10 01:30:27.465692	2026-01-10 01:30:27.465692
1043	1.2.276.0.26.1.1.1.2.2025.351.4296.8114116	6862bd94-276b7c1a-5955fa3e-3020b080-d380d1e4		064793	Yanti	1986-04-16	F	2025-11-10	08:11:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.470198	\N	2026-01-10 01:30:27.470338	2026-01-10 01:30:27.470338
1045	1.2.826.0.1.3680043.8.498.11484235817403338726938511925977616696	d0d60e7a-f02da1ff-9381f0b5-3c2620bf-b45cc053	PR202511100003	043354	ENDANG^YULIATI^KARTININGSIH^(POLI^:^UNIT^IGD)	1963-07-04	F	2025-11-10	13:12:40	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.476224	\N	2026-01-10 01:30:27.476413	2026-01-10 01:30:27.476414
1047	1.2.826.0.1.3680043.8.498.53560332305125209295574951203228444809	0a872e6b-7f692e75-7d08055f-b8e0fda0-e5a8bccb	PR202511110001	068183	ELSHANUM^SHAQUEENA^MAHREEN^(POLI^:^KLINIK^ANAK)	2023-08-17	F	2025-11-11	13:12:39	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.490297	\N	2026-01-10 01:30:27.490506	2026-01-10 01:30:27.490506
1049	1.2.276.0.26.1.1.1.2.2025.352.43720.7043678	1ef69b7a-0b771d79-ce7d9dd6-5ae1ee09-1c43e921		063810	SUNARTI	\N	F	2025-11-11	19:08:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.49623	\N	2026-01-10 01:30:27.496406	2026-01-10 01:30:27.496406
1051	1.2.276.0.26.1.1.1.2.2025.352.37039.8257509	45369d25-5318efe7-8a0b2242-9795dde5-e43a46f0		028338	Yuni Aris	1984-06-10	F	2025-11-11	17:17:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.501715	\N	2026-01-10 01:30:27.501868	2026-01-10 01:30:27.501869
1053	1.2.276.0.26.1.1.1.2.2025.353.2404.4387823	3849b74a-a7c9719d-e62eb4a0-75d282d9-b18b2228		066203	Vena Kristiana	\N	F	2025-11-12	07:40:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.515199	\N	2026-01-10 01:30:27.515381	2026-01-10 01:30:27.515381
1055	1.2.276.0.26.1.1.1.2.2025.353.46701.4421496	4c4c8431-7aa148f7-baa95c5b-df55bf53-dc6550ca		068200	Cahyo Murtika	\N	F	2025-11-12	19:58:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.52015	\N	2026-01-10 01:30:27.520289	2026-01-10 01:30:27.52029
1057	1.2.276.0.26.1.1.1.2.2025.354.38998.3472205	1a33a406-4c175960-5def1e2d-4b6aeb84-c4b0b2f1		014236	Sri Palupi	1993-03-04	F	2025-11-13	17:49:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.535894	\N	2026-01-10 01:30:27.536181	2026-01-10 01:30:27.536182
1059	1.2.276.0.26.1.1.1.2.2025.354.8081.7651173	33128a15-ae9e94ec-68527b8b-b3846e3b-88fd88d3		025897	Putri	\N	F	2025-11-13	09:14:41			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.541826	\N	2026-01-10 01:30:27.54199	2026-01-10 01:30:27.541991
1061	1.2.276.0.26.1.1.1.2.2025.354.7012.6905300	58deb7c0-10ab2054-58644fbd-fc2bf219-0855cd8e		068204	Dewi	\N	F	2025-11-13	08:56:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.547029	\N	2026-01-10 01:30:27.547193	2026-01-10 01:30:27.547194
1063	1.2.276.0.26.1.1.1.2.2025.354.39226.589763	646b7ccd-35dd5894-340bd283-5c618f41-7626e240		038859	Riyan	1993-05-13	F	2025-11-13	17:53:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.552195	\N	2026-01-10 01:30:27.552343	2026-01-10 01:30:27.552344
1065	1.2.276.0.26.1.1.1.2.2025.355.2956.3665868	172cf264-10280f09-489a65c5-82d826a9-9cdf953a		066690	Lina Handriyani	\N	F	2025-11-14	07:49:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.568396	\N	2026-01-10 01:30:27.568675	2026-01-10 01:30:27.568676
1067	1.2.276.0.26.1.1.1.2.2025.355.11437.2437948	46821ac1-81f4da70-f5ebdf55-7d1a5f74-f391d1aa		023623	Gini Gianti	\N	F	2025-11-14	10:10:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.574198	\N	2026-01-10 01:30:27.574404	2026-01-10 01:30:27.574404
1069	1.2.276.0.26.1.1.1.2.2025.355.9244.7041368	4f777368-f22c5fde-af0b429b-c10d4151-ca6ba2ac		067967	Wahyuning Prasetya Mukti	1997-08-18	F	2025-11-14	09:34:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.580524	\N	2026-01-10 01:30:27.580686	2026-01-10 01:30:27.580686
1071	1.2.276.0.26.1.1.1.2.2025.355.10034.1564102	68345c94-0529e460-82e8e671-bfeda8f2-a8276b0e		035763	Kartinah	\N	F	2025-11-14	09:47:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.585807	\N	2026-01-10 01:30:27.585959	2026-01-10 01:30:27.585959
1073	1.2.826.0.1.3680043.8.498.12969953321512874114327022734655229115	d993dc8e-5a08f19f-020ef201-c8da87ca-32a75ff3	PR202511150001	012626	ROBIN^WAHYU^IBRAHIM^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	2013-03-22	M	2025-11-15	13:12:39	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.595883	\N	2026-01-10 01:30:27.596203	2026-01-10 01:30:27.596204
1075	1.2.276.0.26.1.1.1.2.2025.358.34343.2402812	0701e682-12169095-c037399d-5459c312-af6f7753		068242	Eni Susanti	\N	F	2025-11-17	16:32:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.623945	\N	2026-01-10 01:30:27.624174	2026-01-10 01:30:27.624175
1077	1.2.276.0.26.1.1.1.2.2025.358.41488.1743845	1bc8a5e9-e4642168-197810e7-681b6bc8-5ef010ed		035349	Tuti	\N	F	2025-11-17	18:31:28			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.630334	\N	2026-01-10 01:30:27.630487	2026-01-10 01:30:27.630488
1079	1.2.276.0.26.1.1.1.2.2025.358.47430.3065806	3bf75b6c-0e19271f-234b5d2d-9ddb4f60-9159f9d7		057309	Devi Inganatul	\N	F	2025-11-17	20:10:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.635913	\N	2026-01-10 01:30:27.636059	2026-01-10 01:30:27.63606
1081	1.2.276.0.26.1.1.1.2.2025.358.8207.16208	3ef97c1f-88cf414e-3e6a06d2-e5c2e06d-7a50b868		068237	Sakinah	1986-03-05	F	2025-11-17	09:16:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.641409	\N	2026-01-10 01:30:27.641556	2026-01-10 01:30:27.641556
1083	1.2.276.0.26.1.1.1.2.2025.358.46602.7299986	4c9927ae-cfa29950-95ef9407-17828169-999b1a60		067994	Isnaeni	\N	F	2025-11-17	19:56:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.646736	\N	2026-01-10 01:30:27.646883	2026-01-10 01:30:27.646883
1085	1.2.276.0.26.1.1.1.2.2025.358.5184.5414016	6aad3f5c-a6018add-e00bcdce-eb881900-a9d67db0		068235	Maelani Nurlaela	2004-01-31	F	2025-11-17	08:26:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.652024	\N	2026-01-10 01:30:27.652204	2026-01-10 01:30:27.652204
1087	1.2.826.0.1.3680043.8.498.10802565084042093638210644808177693844	b274fd4b-2313e120-3d047af3-d1e22160-519f8378	PR202511170005	068240	SUWARTI^(KAMAR^:^AGC6^BED^A,^AGLONEMA C 6)	1971-08-15	F	2025-11-17	13:12:38	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.657682	\N	2026-01-10 01:30:27.657916	2026-01-10 01:30:27.657916
1066	1.2.276.0.26.1.1.1.2.2025.355.39151.7136374	197c1b65-20b19fd8-df61155d-8891c283-6dc156ab		066854	Widhiatul	\N	F	2025-11-14	17:52:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.571586	\N	2026-01-10 01:30:27.571789	2026-01-10 01:30:27.571789
1068	1.2.276.0.26.1.1.1.2.2025.355.5357.1621980	4c3ae2fb-42bfe96b-cf8466df-61bf438b-b30e5750		051173	Khusnul	\N	F	2025-11-14	08:29:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.57753	\N	2026-01-10 01:30:27.577727	2026-01-10 01:30:27.577728
1070	1.2.276.0.26.1.1.1.2.2025.355.46064.5762696	626e5728-a78a590c-32c15434-46c2a0ac-5f8b2723		067923	Lesvaya	2000-05-25	F	2025-11-14	19:47:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.583182	\N	2026-01-10 01:30:27.583334	2026-01-10 01:30:27.583335
1072	1.2.826.0.1.3680043.8.498.46406783917364926755554069911272806917	8602df87-976fa1a3-8b9a4559-99aa0dd3-78cfbbae	PR202511140001	068216	JENNAIRA^WIBOWO^(KAMAR^:^CRA^BED^2,^CHRYSANT^A)	2025-04-07	F	2025-11-14	13:12:39	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.588475	\N	2026-01-10 01:30:27.588633	2026-01-10 01:30:27.588633
1074	1.2.276.0.26.1.1.1.2.2025.358.7941.7741295	02c8d887-091bf058-4ca701af-e6f8d8cd-dc8e98cf		068236	Irva Nur Agustin	1997-08-10	F	2025-11-17	09:12:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.620824	\N	2026-01-10 01:30:27.621119	2026-01-10 01:30:27.62112
1076	1.2.276.0.26.1.1.1.2.2025.358.44397.7174790	0dfed990-611a0bec-b84a0569-d079a0ab-d1fce18e		042013	Darsiyah	\N	F	2025-11-17	19:19:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.627293	\N	2026-01-10 01:30:27.627526	2026-01-10 01:30:27.627527
1078	1.2.276.0.26.1.1.1.2.2025.358.44934.3328971	1fd4ab16-b4f3217e-ad5d37d8-bad75eb0-92890318		068091	PRAMITA ROSMA	1997-02-26	F	2025-11-17	19:28:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.633197	\N	2026-01-10 01:30:27.633343	2026-01-10 01:30:27.633344
1080	1.2.276.0.26.1.1.1.2.2025.358.47279.1633678	3cb94b12-f54781a1-e197d4cf-56135555-f030d05a		066881	Afnah	2002-06-07	F	2025-11-17	20:07:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.638705	\N	2026-01-10 01:30:27.638854	2026-01-10 01:30:27.638854
1082	1.2.276.0.26.1.1.1.2.2025.358.41310.1463684	45d253c8-fde55553-841db6cb-018ef86a-969c0234		065232	LILIES NOVITA	1999-11-09	F	2025-11-17	18:28:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.643877	\N	2026-01-10 01:30:27.644034	2026-01-10 01:30:27.644034
1084	1.2.276.0.26.1.1.1.2.2025.358.40895.225317	5af894e7-87c5e11b-c111d822-0e6732da-f0a006b4		068244	Neni Setiyani	\N	F	2025-11-17	18:21:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.649292	\N	2026-01-10 01:30:27.64945	2026-01-10 01:30:27.649451
1086	1.2.826.0.1.3680043.8.498.12034820281252856884413864502652261617	94813762-daf3b2a9-3057a78b-692eca2f-cea14a87	PR202511170003	068231	JUAN^FATTAH^HILMI^(KAMAR^:^AGB^BED^8,^AGLONEMA^B)	2015-03-06	M	2025-11-17	13:12:39	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.654549	\N	2026-01-10 01:30:27.654702	2026-01-10 01:30:27.654702
1088	1.2.826.0.1.3680043.8.498.12141238674764805234337524903332296413	bc224758-3cdbd39b-83d5b1d1-0d0277f2-4d1871be	PR202511170002	068230	ARKENZIE^MAHARDIKA^SUBEKTI^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	2019-12-30	M	2025-11-17	13:12:39	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.660618	\N	2026-01-10 01:30:27.660774	2026-01-10 01:30:27.660774
1090	1.2.826.0.1.3680043.8.498.71080864902404588381580409389080324887	ecd3991a-bc09ac80-69247015-b037269a-ed7f0934	PR202511170001	068223	MUHAMMAD^RAYYAN^SAFARAZ^(KAMAR^:^K00000858,^AGLONEMA C 1)	2018-11-19	M	2025-11-17	13:12:38	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.666654	\N	2026-01-10 01:30:27.666807	2026-01-10 01:30:27.666807
1092	1.2.276.0.26.1.1.1.2.2025.359.40848.4177561	17459cdc-736c22e0-1b387852-c04ca744-f457ac0a		068114	Septiyani	1999-09-18	F	2025-11-18	18:20:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.685707	\N	2026-01-10 01:30:27.685898	2026-01-10 01:30:27.685899
1094	1.2.276.0.26.1.1.1.2.2025.359.38503.7470632	2e0930b7-fd2fbd01-4cc0388d-69998b46-ef8b3a63		068255	Najwa Triniswara	2009-11-23	F	2025-11-18	17:41:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.691254	\N	2026-01-10 01:30:27.691529	2026-01-10 01:30:27.69153
1096	1.2.276.0.26.1.1.1.2.2025.359.41598.3141523	32f3b701-d62488c7-7cf7e6c1-3f4195b9-5e9c00cd		068257	Indah Ayu Diah L	1999-12-13	F	2025-11-18	18:33:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.696718	\N	2026-01-10 01:30:27.696896	2026-01-10 01:30:27.696897
1098	1.2.276.0.26.1.1.1.2.2025.359.47629.6274822	3c07e7da-5011bac6-7f40ef5f-f3cd7f43-97851360		068261	Salsabila	2005-03-16	F	2025-11-18	20:13:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.702197	\N	2026-01-10 01:30:27.702342	2026-01-10 01:30:27.702342
1100	1.2.826.0.1.3680043.8.498.33286064014077575805508187848247376909	e220d0ec-7a0bd979-f9f385ac-f9c1da8c-1681074c	PR202511180001	068241	ISHAQ^ZAYYAN^ELFATHAN^(KAMAR^:^ROSE5^BED^A,^ROSEMARY^5)	2025-07-01	M	2025-11-18	13:12:38	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.707158	\N	2026-01-10 01:30:27.707303	2026-01-10 01:30:27.707304
1102	1.2.826.0.1.3680043.8.498.11223416894570259014211102888876686844	8925c9e1-a4e85104-9581204a-c266a94c-2021ad26	PR202511190001	068251	YUMNA^DHYA^RIZALDI^(KAMAR^:^ROSE5^BED^A,^ROSEMARY^5)	2019-02-03	F	2025-11-19	13:12:38	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.717261	\N	2026-01-10 01:30:27.717423	2026-01-10 01:30:27.717424
1104	1.2.276.0.26.1.1.1.2.2025.361.39775.3800488	2c36788d-ee89dd24-b53d7df5-9569ca0f-a5783f23		067988	Rita	\N	F	2025-11-20	18:02:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.729095	\N	2026-01-10 01:30:27.729298	2026-01-10 01:30:27.729299
1106	1.2.826.0.1.3680043.8.498.11436725382599676876155077435433689099	e12ddb10-4379fba9-9db25372-0524c5dc-3d3d3b2c	PR202511200002	068267	SOENARSO^(POLI^:^KLINIK^PENYAKIT^DALAM)	1948-07-26	M	2025-11-20	13:12:38	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.734224	\N	2026-01-10 01:30:27.734369	2026-01-10 01:30:27.734369
1108	1.2.276.0.26.1.1.1.2.2025.362.3718.7255860	3381b129-0d3cdc02-372e5c14-dce1d1c0-b9eb88e2		067492	Tika	\N	F	2025-11-21	08:01:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.748386	\N	2026-01-10 01:30:27.748579	2026-01-10 01:30:27.74858
1110	1.2.276.0.26.1.1.1.2.2025.362.36681.7822794	4ca187ea-183cf01c-f414b7f3-732a2538-9d95d8fd		068179	Nadya Savitri	2000-04-13	F	2025-11-21	17:11:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.753872	\N	2026-01-10 01:30:27.754018	2026-01-10 01:30:27.754018
1112	1.2.826.0.1.3680043.8.498.11678388018400268199077886089742319652	aab590ff-93d71e7c-dedae21b-ddcce5d6-646989c5	PR202511210002	068274	MAYZURA^ZEVANIA^CAITLYN^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2025-05-26	F	2025-11-21	13:12:37	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.758636	\N	2026-01-10 01:30:27.758785	2026-01-10 01:30:27.758786
1114	1.2.276.0.26.1.1.1.2.2025.365.43337.2804728	0d476820-3489570a-2cfc22fb-e42f0ae5-42e74b2d		067258	Ria Dwi Anggraeni	1999-01-04	F	2025-11-24	19:02:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.779901	\N	2026-01-10 01:30:27.780127	2026-01-10 01:30:27.780127
1116	1.2.276.0.26.1.1.1.2.2025.365.37756.1370070	19b8537c-6eca67c2-ba18c022-e6b83f54-eea6a4cf		059776	NELLI	\N	F	2025-11-24	17:29:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.785776	\N	2026-01-10 01:30:27.786003	2026-01-10 01:30:27.786004
1118	1.2.276.0.26.1.1.1.2.2025.365.40461.6524689	32f375d5-9217ee7c-d5c21488-4bddc2ec-2ee4b689		068296	Parsiti	\N	F	2025-11-24	18:14:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.791378	\N	2026-01-10 01:30:27.791621	2026-01-10 01:30:27.791621
1120	1.2.276.0.26.1.1.1.2.2025.365.42512.1703825	4628fd46-b710d262-bb80d1db-cab102fd-a468621d		026827	Endang	\N	F	2025-11-24	18:48:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.797249	\N	2026-01-10 01:30:27.797431	2026-01-10 01:30:27.797432
1122	1.2.276.0.26.1.1.1.2.2025.365.4860.4192183	46c9a9cc-56ba4078-552809c9-d783c2bb-c0e4d773		056548	Wartini	\N	F	2025-11-24	08:21:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.802478	\N	2026-01-10 01:30:27.80264	2026-01-10 01:30:27.802641
1124	1.2.276.0.26.1.1.1.2.2025.366.39263.7987381	282a9e97-964a7857-cfd6f981-711fa1d4-bf4f6eb8		059966	Melsiana	1999-05-07	F	2025-11-25	17:54:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.817052	\N	2026-01-10 01:30:27.817341	2026-01-10 01:30:27.817342
1126	1.2.276.0.26.1.1.1.2.2025.366.39076.6973416	4b7e82c9-f47589e3-48300937-198a274e-d4df39ad		068307	Dadek	\N	F	2025-11-25	17:51:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.823082	\N	2026-01-10 01:30:27.823243	2026-01-10 01:30:27.823244
1128	1.2.826.0.1.3680043.8.498.56047263037799404743061392355135039425	7d07ef62-dfa12738-7582519b-28838f9e-e5a6e8a5	PR202511250002	068297	BAYI^NYONYA^DEVIA^NITA^ANGGRAENI^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	2025-07-06	M	2025-11-25	13:12:37	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.828693	\N	2026-01-10 01:30:27.828869	2026-01-10 01:30:27.82887
1089	1.2.826.0.1.3680043.8.498.12947057294325267979673879963832767004	d267aa43-e0eaa4fd-bb895382-14670da7-1ca49544	PR202511170004	057744	ALBIYAN^DWI^RAMADHANI^(KAMAR^:^AGC7^BED^B,^AGLONEMA C 7)	2022-04-30	M	2025-11-17	13:12:39	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.663819	\N	2026-01-10 01:30:27.663967	2026-01-10 01:30:27.663967
1091	1.2.276.0.26.1.1.1.2.2025.359.43410.2874109	113549a1-dd5daec4-fc2035f5-3bde04b5-d3fbe30f		068258	Sri Komariyah	\N	F	2025-11-18	19:03:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.682503	\N	2026-01-10 01:30:27.682787	2026-01-10 01:30:27.682788
1093	1.2.276.0.26.1.1.1.2.2025.359.38160.5009366	1848a92e-422c18a8-3dc66cab-f5d36766-20d13641		063575	Sunarsih	1977-06-13	F	2025-11-18	17:36:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.688585	\N	2026-01-10 01:30:27.688768	2026-01-10 01:30:27.688769
1095	1.2.276.0.26.1.1.1.2.2025.359.44543.2206030	2fb5389f-4348facb-fb6005dd-1522975c-5ec95384		068259	Selviana	\N	F	2025-11-18	19:22:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.694027	\N	2026-01-10 01:30:27.694186	2026-01-10 01:30:27.694187
1097	1.2.826.0.1.3680043.8.498.77546365712136942521408504081775959203	3b205410-128913e3-f8383a53-49ceec44-56a82988	PR202511180003	068249	MINARNI^(KAMAR^:^ROSE4^BED^B,^ROSEMARY^4)	1971-06-12	F	2025-11-18	13:12:38	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.699626	\N	2026-01-10 01:30:27.699781	2026-01-10 01:30:27.699781
1099	1.2.826.0.1.3680043.8.498.37192722178148537250254104970965953550	b3c7df33-4f621054-45729bb2-d804b90c-4bb5576c	PR202511180004	024318	MARIA^GORETI^SULIYEM^(KAMAR^:^ROSE4^BED^C,^ROSEMARY^4)	1968-10-13	F	2025-11-18	13:12:38	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.704586	\N	2026-01-10 01:30:27.704729	2026-01-10 01:30:27.704729
1101	1.2.276.0.26.1.1.1.2.2025.360.2934.3946403	40033abd-40f27061-530f2037-156f9051-1ef1badc		053110	MILA SEKAR AYU	2001-08-11	F	2025-11-19	07:48:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.714498	\N	2026-01-10 01:30:27.714756	2026-01-10 01:30:27.714756
1103	1.2.276.0.26.1.1.1.2.2025.361.40260.2031484	1d900795-32d2de8d-26a2d324-26cd4d82-5259f6fe		068272	Fitri Wachyu	\N	F	2025-11-20	18:11:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.726133	\N	2026-01-10 01:30:27.726347	2026-01-10 01:30:27.726348
1105	1.2.826.0.1.3680043.8.498.59116737579578758857639906714344343577	e0637bd0-9430e99c-e30c6790-c54b067c-06764e93	PR202511200001	067488	KANAYA^HAFSHAH^ATQIYA^(KAMAR^:^K00000858,^AGLONEMA C 1)	2025-08-21	F	2025-11-20	13:12:38	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.731593	\N	2026-01-10 01:30:27.731745	2026-01-10 01:30:27.731745
1107	1.2.276.0.26.1.1.1.2.2025.362.39129.3761974	1cd24328-60fde120-34ca96d4-06117283-a9ca88ee		002364	Erna Indrawati	\N	F	2025-11-21	17:52:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.745306	\N	2026-01-10 01:30:27.745596	2026-01-10 01:30:27.745596
1109	1.2.826.0.1.3680043.8.498.40907101736668561545225079515026147129	41940413-b0f6c9b5-84a77ed0-784336b2-cbd4a7c8	PR202511210001	065000	ERNI^INDRAWATI^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	1978-04-01	F	2025-11-21	13:12:37	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.751026	\N	2026-01-10 01:30:27.751179	2026-01-10 01:30:27.751179
1111	1.2.276.0.26.1.1.1.2.2025.362.39968.5110783	706fe9b6-eddc8f14-3dc38f04-2a73ee8d-aa85339d		068082	Asri	\N	F	2025-11-21	18:06:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.756358	\N	2026-01-10 01:30:27.756499	2026-01-10 01:30:27.7565
1113	1.2.276.0.26.1.1.1.2.2025.365.9932.302778	077eb5ce-5e4b7b8f-71be7e42-e5b171d5-d4d608c5		068294	Siti Aisah	\N	F	2025-11-24	09:45:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.776649	\N	2026-01-10 01:30:27.776931	2026-01-10 01:30:27.776931
1115	1.2.276.0.26.1.1.1.2.2025.365.40257.351130	0ed67220-9f625944-78a3450d-cfb8b887-2790512a		065032	Sulastri	1980-08-28	F	2025-11-24	18:10:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.782807	\N	2026-01-10 01:30:27.782991	2026-01-10 01:30:27.782992
1117	1.2.276.0.26.1.1.1.2.2025.365.4264.4487617	2a415124-7bccd4b4-00314310-bb009f71-823c0b0e		029476	Dias Indah Cahyani	\N	F	2025-11-24	08:11:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.788758	\N	2026-01-10 01:30:27.788954	2026-01-10 01:30:27.788955
1119	1.2.276.0.26.1.1.1.2.2025.365.349.6600352	3dec28ea-91fa6929-422c25fb-8d3747ab-a6bc76c5		066651	Sartiah	1962-06-16	F	2025-11-24	07:05:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.79452	\N	2026-01-10 01:30:27.794743	2026-01-10 01:30:27.794744
1121	1.2.276.0.26.1.1.1.2.2025.365.44478.3702736	46a9225d-757350ed-498e8ea8-cd7bbab0-15c26fa3		038058	Hetty Setyani	1975-04-01	F	2025-11-24	19:21:18			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.799872	\N	2026-01-10 01:30:27.800025	2026-01-10 01:30:27.800026
1123	1.2.276.0.26.1.1.1.2.2025.365.41477.4464512	5e4f9e5b-c322da9b-768157e7-569c022b-a9888ffb		VP8806240-25-11-24-1	Wesly	\N	F	2025-11-24	18:31:17			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.805201	\N	2026-01-10 01:30:27.805352	2026-01-10 01:30:27.805352
1125	1.2.276.0.26.1.1.1.2.2025.366.40521.785372	29d1685a-35372f8a-9ed6a06c-d9e64d64-457b1e31		061738	Siti Maesaroh	\N	F	2025-11-25	18:15:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.820231	\N	2026-01-10 01:30:27.820414	2026-01-10 01:30:27.820415
1127	1.2.276.0.26.1.1.1.2.2025.366.39362.5681575	6cbcefdb-4522d537-c5512bdd-9a2e352b-1d2d1706		068002	Cindy Rizky S	\N	F	2025-11-25	17:56:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.825709	\N	2026-01-10 01:30:27.825865	2026-01-10 01:30:27.825865
1129	1.2.826.0.1.3680043.8.498.12213423472599893686760691941995382744	9ebe7e17-9114d5b3-62955d8d-c65d525c-52afb070	PR202511250003	065497	ABHINARA^HIBBAN^GITA^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2023-10-01	M	2025-11-25	13:12:37	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.831653	\N	2026-01-10 01:30:27.831861	2026-01-10 01:30:27.831862
1131	1.2.276.0.26.1.1.1.2.2025.367.6393.6418289	21cfe5a0-37dde27d-a1a3d739-b783d76b-ab159db4		059828	Ernawati	\N	F	2025-11-26	08:46:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.847682	\N	2026-01-10 01:30:27.847863	2026-01-10 01:30:27.847864
1133	1.2.276.0.26.1.1.1.2.2025.367.38389.8166703	30b908bb-a3928d08-5783acff-9a46469f-f7049153		051313	Natalia Desi Lusiani	1993-12-27	F	2025-11-26	17:39:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.853644	\N	2026-01-10 01:30:27.853872	2026-01-10 01:30:27.853873
1135	1.2.826.0.1.3680043.8.498.29361647375031939106599309250457927017	f7ab7e2b-ae7e2bf8-7bb95365-88262a3e-54b78b1d	PR202511260002	064997	KISNO^(KAMAR^:^ROSE5^BED^A,^ROSEMARY^5)	1960-12-31	M	2025-11-26	13:12:37	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.859338	\N	2026-01-10 01:30:27.859508	2026-01-10 01:30:27.859509
1137	1.2.276.0.26.1.1.1.2.2025.368.35814.8157010	32acf64b-ed382423-b64fc03b-5f8968bc-41a869cb		041466	Endang	\N	F	2025-11-27	16:56:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.877887	\N	2026-01-10 01:30:27.878071	2026-01-10 01:30:27.878071
1139	1.2.276.0.26.1.1.1.2.2025.368.42663.7438193	45f01cb2-92e7f996-a47fe7de-90f1e436-2c75e379		053110	MILA SEKAR AYU	2001-08-11	F	2025-11-27	18:51:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.883135	\N	2026-01-10 01:30:27.883334	2026-01-10 01:30:27.883334
1141	1.2.276.0.26.1.1.1.2.2025.368.44055.3716720	520a0235-1b5f0bf8-ace02a6e-b503e650-b69d8e09		068322	Asih	\N	F	2025-11-27	19:14:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.888925	\N	2026-01-10 01:30:27.889089	2026-01-10 01:30:27.889089
1143	1.2.826.0.1.3680043.8.498.28742705331392066916270747443426031506	d3682374-d47967d8-69388850-0efe92a2-4ec4fc11	PR202511270005	068309	REYHAN^DZAKI^PRABOWO^(KAMAR^:^ROSE6^BED^A,^ROSEMARY^6)	2019-10-23	M	2025-11-27	13:12:37	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.895459	\N	2026-01-10 01:30:27.895729	2026-01-10 01:30:27.89573
1145	1.2.826.0.1.3680043.8.498.78596181021849159967758333315831372327	f0fddb34-3084b7df-9f700452-a542c9ea-d226eced	PR202511270007	063367	FILZAH^NATHANIA^FITRIANI^(KAMAR^:^AGB^BED^2,^AGLONEMA^B)	2011-09-03	F	2025-11-27	13:12:37	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.901456	\N	2026-01-10 01:30:27.901606	2026-01-10 01:30:27.901607
1147	1.2.276.0.26.1.1.1.2.2025.369.39610.8027530	09f0b66d-1ef6d7b2-ee489311-5dbac9c9-f03ee1a2		067282	Atika Indriyani	\N	F	2025-11-28	18:00:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.932645	\N	2026-01-10 01:30:27.932951	2026-01-10 01:30:27.932952
1149	1.2.276.0.26.1.1.1.2.2025.369.45142.1079655	1e74eaca-e257d981-94715498-5b61371f-880c97e3		066378	Khoirun Nisaa	\N	F	2025-11-28	19:32:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.93909	\N	2026-01-10 01:30:27.93926	2026-01-10 01:30:27.939261
1151	1.2.276.0.26.1.1.1.2.2025.369.40896.1736554	202f5173-22c0e6f5-33e1cc97-bfc57263-6b6a8932		068332	Santi Elawati	1991-06-20	F	2025-11-28	18:21:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.945223	\N	2026-01-10 01:30:27.945421	2026-01-10 01:30:27.945422
1130	1.2.276.0.26.1.1.1.2.2025.367.44557.5365675	095a0e44-ef2ca8b0-ee0f45cb-df664f0b-3e996a23		046018	Puji Lestari	1999-06-21	F	2025-11-26	19:22:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.84445	\N	2026-01-10 01:30:27.844726	2026-01-10 01:30:27.844727
1132	1.2.276.0.26.1.1.1.2.2025.367.8320.1910780	2bb9235c-bbcc36ce-25b00d5d-489334df-831b97a0		068116	Nasroh	1999-12-07	F	2025-11-26	09:18:40			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.850621	\N	2026-01-10 01:30:27.850849	2026-01-10 01:30:27.85085
1134	1.2.276.0.26.1.1.1.2.2025.367.47353.679301	3d51edcd-a9d8fab2-f761d1be-3fa01a59-ce4bd76a		068100	Sri Sulistio	2006-05-19	F	2025-11-26	20:09:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.85664	\N	2026-01-10 01:30:27.856807	2026-01-10 01:30:27.856807
1136	1.2.276.0.26.1.1.1.2.2025.368.44806.7033696	091ed39f-7d8f9be0-41e50a2c-ff78db9f-a78181c6		060479	Machica	\N	F	2025-11-27	19:26:46			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.874763	\N	2026-01-10 01:30:27.875084	2026-01-10 01:30:27.875085
1138	1.2.276.0.26.1.1.1.2.2025.368.4699.1849723	3b306c9d-5c90cedd-16bf0d1c-8068e3a0-222a37ca		068106	Sri Sulastri	\N	F	2025-11-27	08:18:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.880587	\N	2026-01-10 01:30:27.880741	2026-01-10 01:30:27.880742
1140	1.2.276.0.26.1.1.1.2.2025.368.8791.1179456	4b829f6d-7412ef0b-7f1cb59d-cafea414-f509d3b3		056090	Widiyanti	1999-09-23	F	2025-11-27	09:26:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.886271	\N	2026-01-10 01:30:27.886442	2026-01-10 01:30:27.886442
1142	1.2.826.0.1.3680043.8.498.10591264357592219610524583871615842794	abed0e47-44f9f4ec-e260ce6e-c848998d-bb951f7e	PR202511270008	060549	HAFIDZ^ZAYN^ALVARENDRA^(KAMAR^:^AGC3^BED^B,^AGLONEMA C 3)	2025-03-17	M	2025-11-27	13:12:36	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.891975	\N	2026-01-10 01:30:27.892174	2026-01-10 01:30:27.892175
1144	1.2.826.0.1.3680043.8.498.92100918262462511900948667671026095404	e9385380-abae18a2-b680d438-b58b79b0-5b4700f4	PR202511270006	068314	NENI^SUSANTI^(KAMAR^:^ROSE2^BED^A,^ROSEMARY^2)	1985-12-18	F	2025-11-27	13:12:37	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.898523	\N	2026-01-10 01:30:27.898686	2026-01-10 01:30:27.898686
1146	1.2.276.0.26.1.1.1.2.2025.369.4753.2752498	06eb7ce2-16b04b7f-3a7259a8-f4242af0-498110b2		068327	Umi Dzawiyatus Saidah	1994-11-04	F	2025-11-28	08:19:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.928782	\N	2026-01-10 01:30:27.929079	2026-01-10 01:30:27.92908
1148	1.2.276.0.26.1.1.1.2.2025.369.38539.481809	1b9330b0-38e1193d-1ed9175c-e453f2e2-ea94e8ea		067641	Sri Wahyuni	\N	F	2025-11-28	17:42:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.936015	\N	2026-01-10 01:30:27.936238	2026-01-10 01:30:27.936238
1150	1.2.276.0.26.1.1.1.2.2025.369.9513.5865163	1f1efca7-55e35847-e9e12f24-2c014d43-f110e07a		068213	Watmi	1981-06-08	F	2025-11-28	09:38:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.942018	\N	2026-01-10 01:30:27.942193	2026-01-10 01:30:27.942194
1152	1.2.276.0.26.1.1.1.2.2025.369.9172.4161479	22c4d7ac-823f40ec-e1d87160-7c806f5e-eeb3428b		068042	Deby	2001-09-18	F	2025-11-28	09:32:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.947884	\N	2026-01-10 01:30:27.948047	2026-01-10 01:30:27.948048
1154	1.2.276.0.26.1.1.1.2.2025.369.45645.2194697	37284948-21875efc-89ca4a35-c9667718-4038d202		021669	Mey Indriyani	1989-05-03	F	2025-11-28	19:40:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.952984	\N	2026-01-10 01:30:27.953165	2026-01-10 01:30:27.953165
1156	1.2.826.0.1.3680043.8.498.88786737225736049094424693522286582915	3b65cb6e-bce78f48-588cdd0b-bf478ac3-451d1788	PR202511280003a	068311	AL^MUFARIZZA^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	2006-07-16	F	2025-11-28	13:12:36	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.958726	\N	2026-01-10 01:30:27.958903	2026-01-10 01:30:27.958904
1158	1.2.276.0.26.1.1.1.2.2025.369.48595.720862	518c8b2c-70b7a985-4c612903-a179eb64-703740c0		067933	CITRA FITRIA	2001-11-04	F	2025-11-28	20:29:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.964737	\N	2026-01-10 01:30:27.964911	2026-01-10 01:30:27.964911
1160	1.2.826.0.1.3680043.8.498.10483421099177065948968782218800019341	59384cf5-d929dd03-eea1c53d-03475e09-c374c171	PR202511280003a	068311	AL^MUFARIZZA^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	2006-07-16	F	2025-11-28	13:12:36	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.970009	\N	2026-01-10 01:30:27.970167	2026-01-10 01:30:27.970168
1162	1.2.276.0.26.1.1.1.2.2025.369.7896.8027105	64531808-164d2854-aa216e2f-44e75194-c4c2de13		068012	Siti Fatonah	\N	F	2025-11-28	09:11:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.975789	\N	2026-01-10 01:30:27.976024	2026-01-10 01:30:27.976025
1164	1.2.826.0.1.3680043.8.498.11786113157230178628066672833199268628	e9a016ef-2f7a04d5-f28fd376-502f1937-cc62e31f	PR202511280001	068326	SABINA^KHAIRA^AZIMAH^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2024-07-04	F	2025-11-28	13:12:36	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.981762	\N	2026-01-10 01:30:27.981923	2026-01-10 01:30:27.981923
1166	1.2.826.0.1.3680043.8.498.61062427159945432206741964159531779139	d055a073-88e282c1-b352a39f-a0aef733-8122e140	PR202511290005	068335	EDELWISH^PINASTI^ARIAN^(KAMAR^:^PERIN^BED^2,^PERINA)	2025-11-28	F	2025-11-29	13:12:36	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.991975	\N	2026-01-10 01:30:27.99217	2026-01-10 01:30:27.99217
1168	1.2.276.0.26.1.1.1.2.2025.373.6592.5678895	1e839c98-c3ac6f45-4bc4245d-94656ba7-62661959		038859	Riyan	1993-05-13	F	2025-12-01	08:49:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.015551	\N	2026-01-10 01:30:28.015793	2026-01-10 01:30:28.015794
1170	1.2.276.0.26.1.1.1.2.2025.373.28690.6360950	2a2dd37e-d5accfff-12e06328-0fd1e1bb-8f72fe52		030245	Sekar Melin Wening	2000-01-01	F	2025-12-01	14:58:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.021293	\N	2026-01-10 01:30:28.021439	2026-01-10 01:30:28.02144
1172	1.2.276.0.26.1.1.1.2.2025.373.43313.2273132	3602fbdf-d35c89ea-7733e911-44bdc44b-57903d6c		068351	Dea	\N	F	2025-12-01	19:01:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.026329	\N	2026-01-10 01:30:28.026471	2026-01-10 01:30:28.026472
1174	1.2.276.0.26.1.1.1.2.2025.373.28072.3783638	445791ac-30df7dbb-e378c652-7f2c2460-857639b4		059163	Siti Wahyuni	1989-06-27	F	2025-12-01	14:47:52			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.03139	\N	2026-01-10 01:30:28.031535	2026-01-10 01:30:28.031535
1176	1.2.276.0.26.1.1.1.2.2025.373.35748.6029205	4b6c37f2-af40a9b8-4e1e735a-e61f3244-6df90de5		014794	Sefti	1991-09-04	F	2025-12-01	16:55:48			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.036741	\N	2026-01-10 01:30:28.036919	2026-01-10 01:30:28.036919
1178	1.2.276.0.26.1.1.1.2.2025.373.46358.4488373	673136d5-d435ad6a-4de755d9-21c49a39-920fa857		057309	Devi Inganatul	\N	F	2025-12-01	19:52:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.042122	\N	2026-01-10 01:30:28.042269	2026-01-10 01:30:28.042269
1180	1.2.276.0.26.1.1.1.2.2025.373.42835.8159048	6c154d41-67b726e7-55879d04-c2595860-2c7087f0		068350	Winda	\N	F	2025-12-01	18:53:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.047204	\N	2026-01-10 01:30:28.047347	2026-01-10 01:30:28.047347
1182	1.2.276.0.26.1.1.1.2.2025.374.45096.6618381	1d7f038e-cc0acfc5-d3f8f008-e0c06fbd-1320555c		067045	Nimas Zulfi Salsabila	\N	F	2025-12-02	19:31:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.063741	\N	2026-01-10 01:30:28.06393	2026-01-10 01:30:28.06393
1184	1.2.276.0.26.1.1.1.2.2025.374.45373.1957261	2b0b5b24-0943299a-15df14e9-f868e0a8-241d56ca		068368	Eka Latifah	1995-07-05	F	2025-12-02	19:36:13			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.068393	\N	2026-01-10 01:30:28.068535	2026-01-10 01:30:28.068535
1186	1.2.826.0.1.3680043.8.498.58171243903909384259215618938523849142	50fee01f-e636d5fe-6e0ba07c-3ee96ae2-c2bad587	USG202511240003	066320	ESTI^APRILIANI	1997-04-09	F	2025-12-02	01:03:13	USG Pregnancy Check		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.073279	\N	2026-01-10 01:30:28.073497	2026-01-10 01:30:28.073498
1188	1.2.826.0.1.3680043.8.498.62263579007898509404887824455391249062	940e8a91-9486dfc2-a37701df-4d1cc387-74896012	USG202511240003	066320	ESTI^APRILIANI	1997-04-09	F	2025-12-02	01:03:07	USG Pregnancy Check		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.07945	\N	2026-01-10 01:30:28.079601	2026-01-10 01:30:28.079601
1190	1.2.276.0.26.1.1.1.2.2025.375.26460.2848633	1f130c76-07111c1e-f51e6188-f1f6f277-82390714		068345	Rachmat Cesar	2004-05-18	M	2025-12-03	14:21:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.095185	\N	2026-01-10 01:30:28.095468	2026-01-10 01:30:28.095468
1192	1.2.276.0.26.1.1.1.2.2025.375.33500.6843338	31e6f310-1913c974-c3b13dbf-f7b2aa72-7c06e651		021601	Putri Ratna Sari	1990-10-24	F	2025-12-03	16:18:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.100926	\N	2026-01-10 01:30:28.101084	2026-01-10 01:30:28.101084
1153	1.2.276.0.26.1.1.1.2.2025.369.38222.5537364	24e1a285-f6b02432-9c21385c-5ea1ea43-91f2bb7b		054574	Esti Rahayu	1987-11-01	F	2025-11-28	17:37:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.950546	\N	2026-01-10 01:30:27.950694	2026-01-10 01:30:27.950695
1155	1.2.276.0.26.1.1.1.2.2025.369.40087.7624535	39051668-d1599570-88d1e79b-39c20cc7-59f3c031		067677	WAHYUNI	1987-10-02	F	2025-11-28	18:08:07			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.95589	\N	2026-01-10 01:30:27.956106	2026-01-10 01:30:27.956106
1157	1.2.276.0.26.1.1.1.2.2025.369.41145.5436968	4eddbec8-6ad89d55-89d57876-294ef633-3c5a9b7e		058879	Dwi Ismiani	1995-03-20	F	2025-11-28	18:25:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.961798	\N	2026-01-10 01:30:27.961984	2026-01-10 01:30:27.961984
1159	1.2.276.0.26.1.1.1.2.2025.369.39285.2485656	58265a47-084a83d0-07784540-f542361e-c3c76d18		020567	Rava Nur	\N	F	2025-11-28	17:54:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.96737	\N	2026-01-10 01:30:27.96754	2026-01-10 01:30:27.96754
1161	1.2.276.0.26.1.1.1.2.2025.369.38382.2210302	61146101-df6a8adc-05fc29cd-39051101-35f57275		068330	Retno Wati	1989-10-10	F	2025-11-28	17:39:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.972709	\N	2026-01-10 01:30:27.972876	2026-01-10 01:30:27.972877
1163	1.2.276.0.26.1.1.1.2.2025.369.39950.5960976	6e9821dd-2c5397c3-36066bd9-b4a99fdc-f9151863		068099	Ida Darwati	1986-03-16	F	2025-11-28	18:05:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.978942	\N	2026-01-10 01:30:27.97919	2026-01-10 01:30:27.97919
1165	1.2.826.0.1.3680043.8.498.12869680412072111964817451264989643837	99601ffb-daf98755-fe8131a0-4bf5e201-35dc7c9f	PR202511290001	068335	EDELWISH^PINASTI^ARIAN^(POLI^:^KLINIK^OBGYN)	2025-11-28	F	2025-11-29	13:12:36	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:27.988728	\N	2026-01-10 01:30:27.988995	2026-01-10 01:30:27.988996
1167	1.2.276.0.26.1.1.1.2.2025.373.39573.1803043	19b6ecd9-9d67ab4a-38ee0b95-800a8e77-16315267		067492	Tika	\N	F	2025-12-01	17:59:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.012382	\N	2026-01-10 01:30:28.012699	2026-01-10 01:30:28.012699
1169	1.2.826.0.1.3680043.8.498.34823188409190910384148653845899458961	28eb6b88-8343cffb-7eebe8ac-7fa07cb6-bc754914	PR202512010001	068339	SUDARMI^(KAMAR^:^ROSE4^BED^B,^ROSEMARY^4)	1973-12-04	F	2025-12-01	13:12:36	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.018359	\N	2026-01-10 01:30:28.018516	2026-01-10 01:30:28.018516
1171	1.2.276.0.26.1.1.1.2.2025.373.15254.5748644	2c653c0e-87a5d008-c19b0bfb-ed6419f9-78dd59f9		066690	Lina Handriyani	\N	F	2025-12-01	11:14:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.02383	\N	2026-01-10 01:30:28.023975	2026-01-10 01:30:28.023976
1173	1.2.276.0.26.1.1.1.2.2025.373.7724.3373884	3e8d032a-b77aeefd-4767076f-cf6fd1c9-9c15342d		068343	Ana Farihatus	1992-06-16	F	2025-12-01	09:08:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.028725	\N	2026-01-10 01:30:28.028869	2026-01-10 01:30:28.02887
1175	1.2.276.0.26.1.1.1.2.2025.373.38775.2915280	471c5bca-7e3bf41c-7b9ba791-39d5bd74-3ae00e7c		053323	Turmini	1976-02-15	F	2025-12-01	17:46:15			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.033973	\N	2026-01-10 01:30:28.034189	2026-01-10 01:30:28.034189
1177	1.2.276.0.26.1.1.1.2.2025.373.44646.4388114	51b18087-f491f787-0d2290ec-d90172b9-ce29dd6a		068352	Safitri	\N	F	2025-12-01	19:24:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.039542	\N	2026-01-10 01:30:28.039699	2026-01-10 01:30:28.0397
1179	1.2.276.0.26.1.1.1.2.2025.373.26906.2964940	6892bd91-5ff12128-c9289926-d7157af4-9c5b1a9e		021731	Elisa Setiani	1984-03-02	F	2025-12-01	14:28:26			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.044884	\N	2026-01-10 01:30:28.04503	2026-01-10 01:30:28.04503
1181	1.2.276.0.26.1.1.1.2.2025.374.7054.1900308	0a35c3c0-04c9c106-4635bd87-06b5da49-6e9ac6e1		067140	Berliana	\N	F	2025-12-02	08:57:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.060795	\N	2026-01-10 01:30:28.06108	2026-01-10 01:30:28.06108
1183	1.2.276.0.26.1.1.1.2.2025.374.45689.8154000	2606db4b-87428970-77a3a78c-68f77ad9-b07bc772		063561	NYAI SUHARYANI	\N	F	2025-12-02	19:41:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.066218	\N	2026-01-10 01:30:28.066371	2026-01-10 01:30:28.066371
1185	1.2.276.0.26.1.1.1.2.2025.374.40921.7727595	338dfb7e-70450352-b8644bfa-075f6936-61605dd9		026827	Endang	\N	F	2025-12-02	18:22:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.07069	\N	2026-01-10 01:30:28.070845	2026-01-10 01:30:28.070845
1187	1.2.276.0.26.1.1.1.2.2025.374.5863.7166784	669924c9-34b0b581-d52918e4-dac7274b-b3677a08		059046	Widi	\N	F	2025-12-02	08:37:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.076749	\N	2026-01-10 01:30:28.077027	2026-01-10 01:30:28.077027
1189	1.2.826.0.1.3680043.8.498.39598315018532475555476857778814424721	c859771e-68387869-90b18c1c-879b74e6-4f065ee0	PR202512020001	068342	AGUSTIN^HAYATI^(KAMAR^:^ROSE6^BED^A,^ROSEMARY^6)	1982-08-17	F	2025-12-02	13:12:36	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.082294	\N	2026-01-10 01:30:28.082442	2026-01-10 01:30:28.082442
1191	1.2.276.0.26.1.1.1.2.2025.375.39331.7264809	2a955ea1-aa49995f-75dc1098-7c014bb1-7fcbac67		063069	Winda Fitriana	\N	F	2025-12-03	17:55:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.098272	\N	2026-01-10 01:30:28.09844	2026-01-10 01:30:28.09844
1193	1.2.276.0.26.1.1.1.2.2025.375.40623.6877058	41ec6f33-564b05c4-5be2594b-761cf413-fa149d5f		041466	Endang	\N	F	2025-12-03	18:17:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.103475	\N	2026-01-10 01:30:28.103621	2026-01-10 01:30:28.103622
1195	1.2.276.0.26.1.1.1.2.2025.375.42477.5472220	55e59583-365bd922-c63f3b92-65d1b8c6-7eb267a4		024853	Wiwit Mulyaningsih	\N	F	2025-12-03	18:47:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.109119	\N	2026-01-10 01:30:28.109301	2026-01-10 01:30:28.109302
1197	1.2.826.0.1.3680043.8.498.96665798938080777411270346915103167077	205fe8d5-bc11600b-a1cc08ed-ce53b59d-9d88f4e7	PR202512040001	068386	MUHAMMAD^NIZARIL^KEILANO^(KAMAR^:^ISO^A,^AGLONEMA C 5)	2024-05-04	M	2025-12-04	13:12:35	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.120316	\N	2026-01-10 01:30:28.12064	2026-01-10 01:30:28.120641
1199	1.2.826.0.1.3680043.8.498.10732461514520743651614057912086435500	da7ae2c5-e154635b-6701a0ac-aeb61484-d4165ae3	PR202512040002	068345	RACHMAT^CESAR^MAULUDDIN^(KAMAR^:^K0000093,^CRHYSANT A 3)	2004-05-18	M	2025-12-04	13:12:35	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.126636	\N	2026-01-10 01:30:28.126803	2026-01-10 01:30:28.126803
1201	1.2.826.0.1.3680043.8.498.73965494964847109314109313532881539990	6875ff90-ea66da82-29da83c6-10e9b6ef-0f9ebcb1	PR202512060001	068397	ALEA^NAZAFARIN^PRASETIYO^(KAMAR^:^AGC2^BED^B,^AGLONEMA^C^2)	2022-02-27	F	2025-12-06	13:12:35	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.138541	\N	2026-01-10 01:30:28.138812	2026-01-10 01:30:28.138812
1203	1.2.276.0.26.1.1.1.2.2025.380.6745.5744434	04525c8d-e75fc15d-6bcb2c5f-4b2832cb-18f57166		029476	Dias Indah Cahyani	\N	F	2025-12-08	08:52:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.168653	\N	2026-01-10 01:30:28.168932	2026-01-10 01:30:28.168933
1205	1.2.276.0.26.1.1.1.2.2025.380.3381.3538686	0ccd72d3-3fd1a717-4594cb39-28cb34b9-0fb8d06e		068312	Fitri Yani	\N	F	2025-12-08	07:56:21			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.175299	\N	2026-01-10 01:30:28.1756	2026-01-10 01:30:28.175601
1207	1.2.276.0.26.1.1.1.2.2025.380.39818.1990540	341809e8-2c36c8c6-4c7c393d-930b952a-f32dded2		011201	Sri Hartati	1966-10-06	F	2025-12-08	18:03:38			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.18146	\N	2026-01-10 01:30:28.181643	2026-01-10 01:30:28.181644
1209	1.2.276.0.26.1.1.1.2.2025.380.40676.1277748	414573c7-8fb2820d-cfe42c9a-c25ff322-32806d86		067363	Radna Wati	1976-11-11	F	2025-12-08	18:17:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.187385	\N	2026-01-10 01:30:28.187549	2026-01-10 01:30:28.187549
1211	1.2.276.0.26.1.1.1.2.2025.380.6957.278149	4fad1e63-ca06b84e-364c3798-8cb47595-db5ee07a		066320	ESTI Apriliani	\N	F	2025-12-08	08:55:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.192794	\N	2026-01-10 01:30:28.192952	2026-01-10 01:30:28.192953
1213	1.2.276.0.26.1.1.1.2.2025.380.46083.3202434	53a6f709-7197b3e8-cf0f0b1d-f3c0bcf8-406b3b6e		056128	Dewi Aminah	\N	F	2025-12-08	19:48:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.198346	\N	2026-01-10 01:30:28.198517	2026-01-10 01:30:28.198518
1215	1.2.276.0.26.1.1.1.2.2025.380.7305.4763547	546c949a-efd9cd0a-e03b4722-284f1fbd-0862672c		063924	Elin Tiana Putri	\N	F	2025-12-08	09:01:45			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.203413	\N	2026-01-10 01:30:28.203553	2026-01-10 01:30:28.203554
1217	1.2.276.0.26.1.1.1.2.2025.380.28272.518982	7097ec7f-d234ac55-2f934cd9-3bb4e363-91642b25		068390	Ratimah	1983-08-03	F	2025-12-08	14:51:12			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.208595	\N	2026-01-10 01:30:28.208739	2026-01-10 01:30:28.208739
1194	1.2.276.0.26.1.1.1.2.2025.375.45934.7955914	54e93910-4cd0d96a-5628a0b7-f5a0e83e-0bcdfdda		068384	MaNISEM	1984-01-07	F	2025-12-03	19:45:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.10586	\N	2026-01-10 01:30:28.106011	2026-01-10 01:30:28.106011
1196	1.2.826.0.1.3680043.8.498.12537929323423024715106486657443485374	c9ae4780-e167c662-e6b739c5-d67a75ff-8b4e4c4b	PR202512030001	068367	SUBIYANTO^(KAMAR^:^AGC7^BED^B,^AGLONEMA C 7)	1963-01-30	M	2025-12-03	13:12:35	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.111852	\N	2026-01-10 01:30:28.112019	2026-01-10 01:30:28.11202
1198	1.2.826.0.1.3680043.8.498.91357397210484270081856253368955389165	d5780664-db816ebf-79dd624e-45db815d-d8a65361	PR202512040003	060075	YULLY^ASTUTI^(POLI^:^KLINIK^PENYAKIT^DALAM)	1974-07-26	F	2025-12-04	13:12:35	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.123897	\N	2026-01-10 01:30:28.124078	2026-01-10 01:30:28.124079
1200	1.2.826.0.1.3680043.8.498.42305167137905076060859842091048659678	236ed336-e011277e-e9227282-e829da79-e7a5fb66	PR202512050001	068360	MERINDA^(KAMAR^:^ROSE1^BED^B,^ROSEMARY^1)	1987-10-17	F	2025-12-05	13:12:35	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.13238	\N	2026-01-10 01:30:28.132571	2026-01-10 01:30:28.132572
1202	1.2.276.0.26.1.1.1.2.2025.380.40436.2522404	025e9157-92a31989-6b18e150-4883184a-e58988ff		010040	Wahyu Apriyani	\N	F	2025-12-08	18:13:56			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.165029	\N	2026-01-10 01:30:28.165485	2026-01-10 01:30:28.165486
1204	1.2.276.0.26.1.1.1.2.2025.380.40237.5664748	0532ff60-2587fee3-052241ff-1a0168f0-3fa330e3		064708	Kuni Malikah	2011-01-29	F	2025-12-08	18:10:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.17173	\N	2026-01-10 01:30:28.171989	2026-01-10 01:30:28.17199
1206	1.2.276.0.26.1.1.1.2.2025.380.5714.4813440	2faf2235-8eda8f6e-7af6b527-04215da5-e38cf22a		035624	Rita	\N	F	2025-12-08	08:35:14			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.178546	\N	2026-01-10 01:30:28.178789	2026-01-10 01:30:28.17879
1208	1.2.276.0.26.1.1.1.2.2025.380.39355.7307011	3b3d06f9-1a9b75fe-3609e2cf-915e6c86-bc5a4999		051313	Natalia Desi Lusiani	1993-12-27	F	2025-12-08	17:55:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.184663	\N	2026-01-10 01:30:28.184838	2026-01-10 01:30:28.184839
1210	1.2.276.0.26.1.1.1.2.2025.380.9121.6602080	427f0465-828fa030-4ac4124b-1b2b7930-a299bd4a		055109	Ratini	1984-02-15	F	2025-12-08	09:32:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.190303	\N	2026-01-10 01:30:28.190485	2026-01-10 01:30:28.190485
1212	1.2.276.0.26.1.1.1.2.2025.380.7544.1964008	51a28687-2cc261db-d28bb576-87a45a78-431b4968		059828	Ernawati	\N	F	2025-12-08	09:05:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.195573	\N	2026-01-10 01:30:28.195828	2026-01-10 01:30:28.195829
1214	1.2.276.0.26.1.1.1.2.2025.380.2004.8126337	53eee36c-98497735-ca0fa5e1-d73c4a84-6338ee85		068330	Retno Wati	1989-10-10	F	2025-12-08	07:33:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.200911	\N	2026-01-10 01:30:28.201059	2026-01-10 01:30:28.20106
1216	1.2.276.0.26.1.1.1.2.2025.380.43790.1867074	651267c5-5c4c3be2-a02bab0b-3c0b3117-3c05e785		068146	Kiella Amanda	2003-07-01	F	2025-12-08	19:09:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.206027	\N	2026-01-10 01:30:28.206176	2026-01-10 01:30:28.206176
1218	1.2.826.0.1.3680043.8.498.82475226212145343364065343494916516286	8481b780-2e64a9fa-e69bd929-b0f15024-fea73d4a	PR202512080004	068401	MAHESA^ARCELIO^GIOVANO^(KAMAR^:^K00000858,^AGLONEMA C 1)	2024-10-11	M	2025-12-08	13:12:35	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.211685	\N	2026-01-10 01:30:28.211858	2026-01-10 01:30:28.211859
1220	1.2.826.0.1.3680043.8.498.56904333276896631542780264314515735452	09e4c036-3f93eeea-c131b1fc-6d1776e5-660bb934	PR202512090001	065457	ARGHANI^RIZKY^ASSYAWAL^^(KAMAR^:^ISO^A,^AGLONEMA C 5)	2023-05-11	M	2025-12-09	23:15:48	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.231652	\N	2026-01-10 01:30:28.231881	2026-01-10 01:30:28.231881
1222	1.2.276.0.26.1.1.1.2.2025.381.46086.4520687	252f123f-d94c753e-94d93bef-a544732a-7bcdabe4		068322	Asih	\N	F	2025-12-09	19:48:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.237884	\N	2026-01-10 01:30:28.238045	2026-01-10 01:30:28.238046
1224	1.2.826.0.1.3680043.8.498.17808756233114984450025074488706298924	4a429a19-5d8a77ce-881a0914-6243800a-5ebdc4f8	PR202512090002	068415	DHIAN^PANCA^PUTRI^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	1986-01-22	F	2025-12-09	13:12:34	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.243258	\N	2026-01-10 01:30:28.2434	2026-01-10 01:30:28.2434
1226	1.2.276.0.26.1.1.1.2.2025.381.37475.6969253	67c84f65-97c7821e-27812a8d-3cee8e84-0c38c738		014962	Martuti	1993-05-18	F	2025-12-09	17:24:35			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.248361	\N	2026-01-10 01:30:28.248504	2026-01-10 01:30:28.248505
1228	1.2.826.0.1.3680043.8.498.12887929347998720181111163964791708727	927701db-8e472057-4331e8cf-f8a685ef-7a12a055	PR202512090004	057501	HAKIM^ELZIO^BRAMANTIO^(KAMAR^:^AGC2^BED^B,^AGLONEMA^C^2)	2023-06-02	M	2025-12-09	23:15:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.253312	\N	2026-01-10 01:30:28.253551	2026-01-10 01:30:28.253551
1230	1.2.826.0.1.3680043.8.498.13216982586980693220495515496348070954	fc39c280-c25ca3d5-8879facd-67d772ca-50aaaa26	PR202512090003	068417	ADMAN^(POLI^:^UNIT^IGD)	1989-03-05	M	2025-12-09	23:15:48	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.258981	\N	2026-01-10 01:30:28.259129	2026-01-10 01:30:28.25913
1232	1.2.276.0.26.1.1.1.2.2025.382.41725.3692323	278175ec-f63be75c-80336508-c137dd51-f15a6a4a		07663	Novi	\N	F	2025-12-10	18:35:25			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.286606	\N	2026-01-10 01:30:28.286773	2026-01-10 01:30:28.286774
1234	1.2.826.0.1.3680043.8.498.10480256306215049077985787854150406564	39b5a8bc-291f6c70-c40153d5-361cc8cd-c1ac7f72	PR202512100003	068423	VIANDRA^ALVAREZZA^(KAMAR^:^K00000858,^AGLONEMA C 1)	2019-11-22	M	2025-12-10	13:12:34	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.292366	\N	2026-01-10 01:30:28.292588	2026-01-10 01:30:28.292588
1236	1.2.276.0.26.1.1.1.2.2025.382.40263.5897637	46d69fa3-1eb32fd9-26d1d4c7-1da4f604-1fb4f609		036725	Minarti	\N	F	2025-12-10	18:11:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.298145	\N	2026-01-10 01:30:28.298297	2026-01-10 01:30:28.298297
1238	1.2.276.0.26.1.1.1.2.2025.382.40122.6315317	491c9dbe-4185d67f-a81f9575-a0cab1a0-68a29f35		066290	SILVI R	\N	F	2025-12-10	18:08:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.303204	\N	2026-01-10 01:30:28.303361	2026-01-10 01:30:28.303362
1240	1.2.276.0.26.1.1.1.2.2025.382.4472.6860578	62ae4ce3-5281c707-6fc4f2ac-62521379-021d613f		042566	Lilis Baetul Hikmah	\N	F	2025-12-10	08:14:32			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.308579	\N	2026-01-10 01:30:28.30873	2026-01-10 01:30:28.30873
1242	1.2.276.0.26.1.1.1.2.2025.382.42156.3144392	6949351a-2c85aed2-e9925868-28112de5-a5ba70c4		062948	Masfufah	\N	F	2025-12-10	18:42:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.314024	\N	2026-01-10 01:30:28.314186	2026-01-10 01:30:28.314187
1244	1.2.276.0.7230010.3.1.2.313262848.1.1768008224.721439	bc9c66f4-b92c0fac-32e604bd-4194ab94-d4586303	USG202512100072	055563	Devi Anggun	1995-12-26	F	2025-12-10	09:44:04			1	0		MATCHED	AUTO	1	2026-01-10 01:30:28.319287	2026-01-10 01:30:28.321822	2026-01-10 01:30:28.319436	2026-01-10 01:30:28.32205
1245	1.2.826.0.1.3680043.8.498.93952628009880080138519239057934712124	ccb4ee45-a1cb0f74-294d21b4-45284d3b-f50304ce	PR202512100002	068413	^JOVAN^ALFARIZI^^(KAMAR^:^AGC6^BED^B,^AGLONEMA C 6)	2025-01-30	M	2025-12-10	23:15:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.324957	\N	2026-01-10 01:30:28.325115	2026-01-10 01:30:28.325116
1247	1.2.276.0.26.1.1.1.2.2025.383.6162.1325883	0822530c-33c77f1a-435bbcad-04595d06-1285f317		056198	Fivie Fajar	\N	F	2025-12-11	08:42:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.344469	\N	2026-01-10 01:30:28.344728	2026-01-10 01:30:28.344728
1249	1.2.276.0.26.1.1.1.2.2025.383.44720.1339853	1d87d00d-7caed2ef-48721bcb-490f88c5-07bef9f1		018382	Kaminem	\N	F	2025-12-11	19:25:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.350412	\N	2026-01-10 01:30:28.350562	2026-01-10 01:30:28.350563
1251	1.2.276.0.26.1.1.1.2.2025.383.35191.5119961	30d504e6-f36efdfa-30fe2af6-2dfc57f9-2088d4a1		013110	Siti Muslichan	\N	F	2025-12-11	16:46:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.355613	\N	2026-01-10 01:30:28.355774	2026-01-10 01:30:28.355775
1253	1.2.276.0.26.1.1.1.2.2025.383.38950.2776952	50288586-8058536b-4cfa0e0b-7b45b7a7-04a13df5		065089	Ratna Isnaeni	1991-02-05	F	2025-12-11	17:49:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.361027	\N	2026-01-10 01:30:28.361198	2026-01-10 01:30:28.361198
1219	1.2.826.0.1.3680043.8.498.10216601013148745372793732863456811252	e64a4e3f-93976984-461a7ed8-97332007-e30ebe74	PR202512080003	067835	ALIFAH^PUTRI^RAMADHANI^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2023-04-03	F	2025-12-08	13:12:35	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.215149	\N	2026-01-10 01:30:28.215302	2026-01-10 01:30:28.215302
1221	1.2.826.0.1.3680043.8.498.12110796407754090772168915189305060287	0b879483-ba519702-3902f241-7df5ff68-9259f351	PR202512090001	065457	ARGHANI^RIZKY^ASSYAWAL^^(KAMAR^:^ISO^A,^AGLONEMA C 5)	2023-05-11	M	2025-12-09	13:12:34	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.234977	\N	2026-01-10 01:30:28.235196	2026-01-10 01:30:28.235197
1223	1.2.826.0.1.3680043.8.498.40710932099483468025772845634660409963	3cc4c9c0-9122fcf3-a607d06c-8e07a3eb-bb12c6d3	PR202512090004	057501	HAKIM^ELZIO^BRAMANTIO^(KAMAR^:^AGC2^BED^B,^AGLONEMA^C^2)	2023-06-02	M	2025-12-09	13:12:34	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.240481	\N	2026-01-10 01:30:28.240642	2026-01-10 01:30:28.240642
1225	1.2.276.0.26.1.1.1.2.2025.381.45714.4119840	6759f44f-c73506c7-660e8f54-6c0ae21d-b537c84d		067606	Neni Sulistiowati	\N	F	2025-12-09	19:41:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.2459	\N	2026-01-10 01:30:28.24604	2026-01-10 01:30:28.246041
1227	1.2.276.0.26.1.1.1.2.2025.381.47563.683023	6ce7beef-62db3f21-aa3a1b26-ce05e7e9-7dd388f4		041346	Ikhlasia	\N	F	2025-12-09	20:12:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.250858	\N	2026-01-10 01:30:28.250998	2026-01-10 01:30:28.250998
1229	1.2.826.0.1.3680043.8.498.75550669224978090921367615686644354276	aeb8501d-152797e0-2e5505e5-b5f6fdfb-9d5e419f	PR202512090003	068417	ADMAN^(POLI^:^UNIT^IGD)	1989-03-05	M	2025-12-09	13:12:34	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.256137	\N	2026-01-10 01:30:28.256281	2026-01-10 01:30:28.256281
1231	1.2.826.0.1.3680043.8.498.14042808051574494410244730491125937247	00958a54-8a26fa3e-c2484589-74b61bc7-056ca193	PR202512100002	068413	^JOVAN^ALFARIZI^^(KAMAR^:^AGC6^BED^B,^AGLONEMA C 6)	2025-01-30	M	2025-12-10	13:12:34	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.282983	\N	2026-01-10 01:30:28.283229	2026-01-10 01:30:28.28323
1233	1.2.276.0.26.1.1.1.2.2025.382.8513.5765897	37986e19-dc4e348a-93f4a064-1d8d0494-f2b174a9		039179	Siti Khasanah	\N	F	2025-12-10	09:21:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.28929	\N	2026-01-10 01:30:28.289485	2026-01-10 01:30:28.289486
1235	1.2.276.0.26.1.1.1.2.2025.382.41222.4485045	3e5f9193-10d73bf4-eef7aaa7-fe5a986b-90f4f01f		033593	Veby	\N	F	2025-12-10	18:27:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.295604	\N	2026-01-10 01:30:28.295764	2026-01-10 01:30:28.295765
1237	1.2.276.0.26.1.1.1.2.2025.382.44596.2293657	48fd855c-e64cf787-7205aa98-0fd9f62c-b967e0c9		043958	Tris Siya	\N	F	2025-12-10	19:23:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.300811	\N	2026-01-10 01:30:28.300957	2026-01-10 01:30:28.300958
1239	1.2.276.0.26.1.1.1.2.2025.382.6339.2334665	4e34f1c9-c4ad1b8d-3df0028c-ba1af7a5-f5874b0f		019947	Sobiyati	\N	F	2025-12-10	08:45:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.305885	\N	2026-01-10 01:30:28.306032	2026-01-10 01:30:28.306032
1241	1.2.826.0.1.3680043.8.498.20044187460424343501922828186751108287	68da3aca-11c63c53-3e1457a6-8c3ed923-f8c2824d	PR202512100004	047328	KAHUNA^DARREN^RINALDY^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2021-04-19	M	2025-12-10	13:12:34	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.311271	\N	2026-01-10 01:30:28.311418	2026-01-10 01:30:28.311418
1243	1.2.826.0.1.3680043.8.498.19843924909675079889588732862068690909	bc9a6b02-1c94b54e-eccf9324-9d0ca0a7-2455cb50	PR202512100004	047328	KAHUNA^DARREN^RINALDY^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2021-04-19	M	2025-12-10	23:15:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.316577	\N	2026-01-10 01:30:28.316722	2026-01-10 01:30:28.316723
1246	1.2.826.0.1.3680043.8.498.27915201723891709123878004899630375888	f4193035-12803e59-cc959e5f-6a5ea0d3-7c3cb661	PR202512100003	068423	VIANDRA^ALVAREZZA^(KAMAR^:^K00000858,^AGLONEMA C 1)	2019-11-22	M	2025-12-10	23:15:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.327722	\N	2026-01-10 01:30:28.327868	2026-01-10 01:30:28.327869
1248	1.2.276.0.26.1.1.1.2.2025.383.43621.3513625	123746d6-77b85126-802ae707-c2467034-b46fbf85		064508	Retnoningsih	1992-03-03	F	2025-12-11	19:07:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.347755	\N	2026-01-10 01:30:28.34792	2026-01-10 01:30:28.347921
1250	1.2.276.0.26.1.1.1.2.2025.383.2289.3891287	30cf3766-8ae3b927-82eb0000-7e1c9e35-c80f705e		016782	Ana Rostiana	\N	F	2025-12-11	07:38:09			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.35303	\N	2026-01-10 01:30:28.353198	2026-01-10 01:30:28.353199
1252	1.2.276.0.26.1.1.1.2.2025.383.4261.7837496	439e35c8-c76f6f21-c2eb7df8-6b018a16-941b57fe		064793	Yanti	1986-04-16	F	2025-12-11	08:11:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.358559	\N	2026-01-10 01:30:28.358713	2026-01-10 01:30:28.358713
1254	1.2.276.0.26.1.1.1.2.2025.383.39481.2124609	58096f57-63454eec-d0082622-cfbb1955-c87a12f2		066568	Gayantri	\N	F	2025-12-11	17:58:01			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.363621	\N	2026-01-10 01:30:28.363785	2026-01-10 01:30:28.363786
1256	1.2.826.0.1.3680043.8.498.49591104188189169026752289760832394953	9c1c7d62-3bf45074-954217cb-69823c7f-effe1e37	PR202512110001	068427	BAYI^NYONYA^ADE^DWI^SURYANI^(KAMAR^:^AGC7^BED^A,^AGLONEMA C 7)	2025-11-14	M	2025-12-11	23:15:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.368784	\N	2026-01-10 01:30:28.368942	2026-01-10 01:30:28.368942
1258	1.2.276.0.26.1.1.1.2.2025.384.8864.6008481	00cd11a9-a3a49576-09424edb-6eea94dc-0c8e7e79		068441	Maylin Angelica	\N	F	2025-12-12	09:27:44			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.394361	\N	2026-01-10 01:30:28.394658	2026-01-10 01:30:28.394659
1260	1.2.276.0.26.1.1.1.2.2025.384.7549.7864024	2098663e-420ed01f-ba04bc2c-2557073f-0a41c0c2		067492	Tika	\N	F	2025-12-12	09:05:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.400316	\N	2026-01-10 01:30:28.400469	2026-01-10 01:30:28.400469
1262	1.2.826.0.1.3680043.8.498.65439278029255877201128997104093211867	340d36f2-03f853e4-44fbfc09-542514d1-17e6b810	PR202512120003	046684	NATHANIA^VARISHA^ANNABEL^(KAMAR^:^K0000087,^CRHYSANT A 1)	2016-09-23	F	2025-12-12	23:15:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.405517	\N	2026-01-10 01:30:28.40567	2026-01-10 01:30:28.405671
1264	1.2.826.0.1.3680043.8.498.78764260316644365187306424797858466411	4f91be09-b3898f69-5982ca0a-f56d60ed-311602fa	PR202512120006	068443	NAQIYYA^YUMNA^ESA^ARIENTA^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	2020-01-17	F	2025-12-12	13:12:33	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.411635	\N	2026-01-10 01:30:28.411801	2026-01-10 01:30:28.411801
1266	1.2.276.0.26.1.1.1.2.2025.384.6955.5635298	55053e28-993ccd94-75017442-12f4d8e3-100b8cfe		066690	Lina Handriyani	\N	F	2025-12-12	08:55:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.416994	\N	2026-01-10 01:30:28.417155	2026-01-10 01:30:28.417156
1268	1.2.826.0.1.3680043.8.498.69651182662817563385427269129098870713	61aca446-10479182-c5247b4c-84740120-3e5770c2	PR202512120003	046684	NATHANIA^VARISHA^ANNABEL^(KAMAR^:^K0000087,^CRHYSANT A 1)	2016-09-23	F	2025-12-12	13:12:33	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.422527	\N	2026-01-10 01:30:28.422679	2026-01-10 01:30:28.422679
1270	1.2.276.0.26.1.1.1.2.2025.384.8274.1996589	6b9718c3-975cd687-ead7cc12-74f27dbf-3eb89c61		067533	Rosita Ismaniar	\N	F	2025-12-12	09:17:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.428177	\N	2026-01-10 01:30:28.428344	2026-01-10 01:30:28.428344
1272	1.2.826.0.1.3680043.8.498.21744422514817899793818910091053233659	957090c9-6f559bf3-9b90cda3-eeead7cd-05f2c771	PR202512120005	064575	RAVENNA^MAISYARA^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2024-09-24	F	2025-12-12	23:15:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.433779	\N	2026-01-10 01:30:28.433936	2026-01-10 01:30:28.433936
1274	1.2.276.0.26.1.1.1.2.2025.387.47802.7331139	062eab29-898d38ae-f693af01-043ceea6-64f9f0fa		068470	Rosa	\N	F	2025-12-15	20:16:42			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.464386	\N	2026-01-10 01:30:28.46467	2026-01-10 01:30:28.464671
1276	1.2.276.0.26.1.1.1.2.2025.387.9647.4480376	14dc0f01-fa2dded7-ea7dcd11-eb5b2772-8d455770		068322	Asih	\N	F	2025-12-15	09:40:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.470367	\N	2026-01-10 01:30:28.470523	2026-01-10 01:30:28.470523
1278	1.2.276.0.26.1.1.1.2.2025.387.6486.7890846	27dc6e77-21968755-b3ad780c-b5ca43e1-1a0b65d8		013579	Watini	\N	F	2025-12-15	08:48:06			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.475921	\N	2026-01-10 01:30:28.476117	2026-01-10 01:30:28.476117
1255	1.2.276.0.26.1.1.1.2.2025.383.39271.972324	5b858e24-9d868578-664c3b31-8580edc9-ae63eb75		063545	Siti Marátun	\N	F	2025-12-11	17:54:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.366184	\N	2026-01-10 01:30:28.366335	2026-01-10 01:30:28.366336
1257	1.2.826.0.1.3680043.8.498.70514970549619692366213395605009675941	fdfb7e43-bdfdfd6d-494600f3-29f7e7ed-b290f6a8	PR202512110001	068427	BAYI^NYONYA^ADE^DWI^SURYANI^(KAMAR^:^AGC7^BED^A,^AGLONEMA C 7)	2025-11-14	M	2025-12-11	13:12:34	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.371715	\N	2026-01-10 01:30:28.371882	2026-01-10 01:30:28.371883
1259	1.2.826.0.1.3680043.8.498.11906794123777074753774385263416163989	1635b206-6ebc3850-09d2dfb6-4a39a1fe-1079d5f1	PR202512120004	054717	MUHAMMAD^FAHMI^GIBRAN^(KAMAR^:^CRB^BED1,^CHRYSANT^B)	2023-01-05	M	2025-12-12	23:15:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.397559	\N	2026-01-10 01:30:28.397744	2026-01-10 01:30:28.397745
1261	1.2.826.0.1.3680043.8.498.94034598834893483879852159397039635756	222716db-42ecc216-06ea5a2a-930cb97a-078c1df4	PR202512120005	064575	RAVENNA^MAISYARA^(KAMAR^:^AGC8^BED^B,^AGLONEMA C 8)	2024-09-24	F	2025-12-12	13:12:33	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.402746	\N	2026-01-10 01:30:28.402897	2026-01-10 01:30:28.402897
1263	1.2.826.0.1.3680043.8.498.61840610721579316802001564998168284193	4de7c9fc-91fa3169-b61e0219-6183ed67-6976238e	PR202512120004	054717	MUHAMMAD^FAHMI^GIBRAN^(KAMAR^:^CRB^BED1,^CHRYSANT^B)	2023-01-05	M	2025-12-12	13:12:33	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.408817	\N	2026-01-10 01:30:28.408995	2026-01-10 01:30:28.408995
1265	1.2.276.0.26.1.1.1.2.2025.384.38989.225149	5102da8f-b578793d-39c4e583-29f497cb-08c207de		067931	Umi Basiroh	1984-06-21	F	2025-12-12	17:49:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.414554	\N	2026-01-10 01:30:28.414708	2026-01-10 01:30:28.414708
1267	1.2.826.0.1.3680043.8.498.77341065970346099085326951272086902751	5a4c12b4-abd4bf66-5cecf1f0-185fe546-46aeac72	PR202512120006	068443	NAQIYYA^YUMNA^ESA^ARIENTA^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	2020-01-17	F	2025-12-12	23:15:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.419726	\N	2026-01-10 01:30:28.419873	2026-01-10 01:30:28.419873
1269	1.2.276.0.26.1.1.1.2.2025.384.40440.4214523	65c9f481-1d3af639-6dba7de5-ff6205b5-622799bd		067921	Nurjanah	\N	F	2025-12-12	18:14:00			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.425693	\N	2026-01-10 01:30:28.425865	2026-01-10 01:30:28.425865
1271	1.2.826.0.1.3680043.8.498.21537598989219494329454810462070479379	7171b4f2-59880cc9-997eac0b-44cb8241-faf71700	PR202512120001	068435	ZAVIAN^ALFARIZKY^ELZAYN^^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2024-10-18	M	2025-12-12	23:15:47	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.430926	\N	2026-01-10 01:30:28.431086	2026-01-10 01:30:28.431086
1273	1.2.826.0.1.3680043.8.498.13686399419536723544642457601421844969	a88467a9-11e87488-8ec254c5-3477e97c-e18e8f69	PR202512120001	068435	ZAVIAN^ALFARIZKY^ELZAYN^^(KAMAR^:^AGC3^BED^A,^AGLONEMA C 3)	2024-10-18	M	2025-12-12	13:12:33	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.436755	\N	2026-01-10 01:30:28.436903	2026-01-10 01:30:28.436903
1275	1.2.276.0.26.1.1.1.2.2025.387.40237.5209970	08d334ec-9ca69700-a2b135eb-29cbd2b7-6691d210		067111	Romiati	\N	F	2025-12-15	18:10:37			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.467709	\N	2026-01-10 01:30:28.467891	2026-01-10 01:30:28.467892
1277	1.2.826.0.1.3680043.8.498.80942998361796537284885612766407919234	174003b8-e99f689c-6e49180e-cbaa9387-eb4787f4	PR202512150006	068454	NI^LUH^PUTU^ARSYILA^NANDINI^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2024-05-02	F	2025-12-15	13:12:32	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.472932	\N	2026-01-10 01:30:28.473103	2026-01-10 01:30:28.473103
1279	1.2.826.0.1.3680043.8.498.10081140515215404918431663799420945886	298368ea-9f9362fd-90fe9550-7963c418-3e9b5682	PR202512150001	059804	ATHARRAZKA^BARRA^HANIF^^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2023-10-10	M	2025-12-15	23:15:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.478829	\N	2026-01-10 01:30:28.479053	2026-01-10 01:30:28.479053
1281	1.2.276.0.26.1.1.1.2.2025.387.42063.4005628	41e5a0d1-f10fc6ca-2a42c9df-8fdfad59-38b2b122		067934	MARWATI SETYANINGSIH	1996-01-30	F	2025-12-15	18:41:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.485103	\N	2026-01-10 01:30:28.48528	2026-01-10 01:30:28.48528
1283	1.2.826.0.1.3680043.8.498.21738758582757430969201179472561602192	476b5e5b-903e7aff-61e651be-33551d91-fac5d26a	PR202512150005	059188	ARIQ^ALKHALIFI^PUTRA^NUGROHO^(KAMAR^:^ROSE5^BED^A,^ROSEMARY^5)	2023-02-06	M	2025-12-15	23:15:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.490171	\N	2026-01-10 01:30:28.490324	2026-01-10 01:30:28.490325
1285	1.2.826.0.1.3680043.8.498.53697415475978420376981323852531097067	48a56efb-7fc2d979-f869c0bf-d95125c2-6659d834	PR202512150006	068454	NI^LUH^PUTU^ARSYILA^NANDINI^(KAMAR^:^AGB^BED^5,^AGLONEMA^B)	2024-05-02	F	2025-12-15	23:15:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.496746	\N	2026-01-10 01:30:28.497043	2026-01-10 01:30:28.497044
1287	1.2.826.0.1.3680043.8.498.92959570381751145125786731043223465429	5a1edcd4-6c81aa48-38aedbe5-0ef1831a-f846fd56	PR202512150004	068453	DAFFA^PUTRA^WARDOYO^(KAMAR^:^K00000858,^AGLONEMA C 1)	2024-05-13	M	2025-12-15	13:12:33	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.502804	\N	2026-01-10 01:30:28.502967	2026-01-10 01:30:28.502968
1289	1.2.826.0.1.3680043.8.498.36719281806449942883499145600973139599	705068f3-48582b0e-251f8f8c-7f77542f-4f0e1bfc	PR202512150003	064572	NAWASENA^BHRE^SANKARA^(KAMAR^:^K0000090,^CRHYSANT B 7)	2024-02-16	M	2025-12-15	23:15:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.50878	\N	2026-01-10 01:30:28.50896	2026-01-10 01:30:28.50896
1291	1.2.826.0.1.3680043.8.498.11384837466203629216666376715769789579	92e40215-250474e3-f56efe05-7092119f-2d8b789f	PR202512150003	064572	NAWASENA^BHRE^SANKARA^(KAMAR^:^K0000090,^CRHYSANT B 7)	2024-02-16	M	2025-12-15	13:12:33	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.514644	\N	2026-01-10 01:30:28.514857	2026-01-10 01:30:28.514858
1293	1.2.826.0.1.3680043.8.498.12903144291970382544556914330929017588	e113b153-ba694894-f48bf307-68ac003d-432474a2	PR202512150007	068464	LUTHFY^PRAJA^ALFAREZQI^(KAMAR^:^K00000858,^AGLONEMA C 1)	2025-08-14	M	2025-12-15	23:15:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.520893	\N	2026-01-10 01:30:28.521061	2026-01-10 01:30:28.521062
1295	1.2.276.0.26.1.1.1.2.2025.388.6482.4157278	0ebc30ef-8511ff26-002b6438-95c064cf-b28a17cc		067813	Lia Susanti	1996-04-18	F	2025-12-16	08:48:02			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.534558	\N	2026-01-10 01:30:28.534747	2026-01-10 01:30:28.534747
1297	1.2.276.0.26.1.1.1.2.2025.388.8439.806197	2bb7caf9-eeb645e1-656586e2-2cba2420-dec6813d		019410	Nelly	\N	F	2025-12-16	09:20:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.540681	\N	2026-01-10 01:30:28.540859	2026-01-10 01:30:28.540859
1299	1.2.276.0.26.1.1.1.2.2025.389.33800.3292089	2216c85d-d3f58cbc-f070f729-7d379f88-2452fdb4		068482	Ardana Olivia Rista	\N	F	2025-12-17	16:23:20			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.555335	\N	2026-01-10 01:30:28.555617	2026-01-10 01:30:28.555618
1301	1.2.276.0.26.1.1.1.2.2025.389.38509.1926980	27d5d9ab-f53e67e9-ead25e73-32d4bbbd-7dbe5d18		058850	Ersi Miswati	1993-02-02	F	2025-12-17	17:41:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.561815	\N	2026-01-10 01:30:28.562032	2026-01-10 01:30:28.562033
1303	1.2.826.0.1.3680043.8.498.80902981854867568988570270409959788139	602ac488-b022b4b1-dcc7a6b9-06af0423-54f767ea	PR202512170001	068476	AULIA^HUMAIRA^^(KAMAR^:^AGB1^BED^2,^AGLONEMA B 1)	2025-10-02	F	2025-12-17	23:15:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.567563	\N	2026-01-10 01:30:28.567737	2026-01-10 01:30:28.567738
1305	1.2.826.0.1.3680043.8.498.11891502605684248340190311094357299424	023fd701-14377ed5-77c95b1b-b9c34e3b-9c4f30e1	PR202512180005	065633	YUKA^ZUNAIRA^KHANZA^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	2021-02-20	F	2025-12-18	13:12:32	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.590217	\N	2026-01-10 01:30:28.590503	2026-01-10 01:30:28.590504
1307	1.2.826.0.1.3680043.8.498.35511406848195807869684416027555777426	13bf4d15-6100f231-b396a84f-2ff01410-df6d0e0a	PR202512180001	067695	DAVIRA^AYUNINDYA^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2019-11-19	F	2025-12-18	23:15:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.596748	\N	2026-01-10 01:30:28.596932	2026-01-10 01:30:28.596932
1280	1.2.826.0.1.3680043.8.498.89298158324954622027177500680966574675	3b2450af-9f3aa24a-0160c5d7-913a028b-0fc2503a	PR202512150001	059804	ATHARRAZKA^BARRA^HANIF^^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2023-10-10	M	2025-12-15	13:12:33	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.481975	\N	2026-01-10 01:30:28.482207	2026-01-10 01:30:28.482207
1282	1.2.276.0.26.1.1.1.2.2025.387.46582.5417643	44a71bf8-8aafc2ae-2a76a501-1badb234-d37ea0ff		053129	Ela Mugiati	\N	F	2025-12-15	19:56:22			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.487576	\N	2026-01-10 01:30:28.487728	2026-01-10 01:30:28.487728
1284	1.2.276.0.26.1.1.1.2.2025.387.40498.5263708	479bea3e-51eda2f3-f1b300bb-dc66af52-25c88eac		067549	Nur Mustanginah	\N	F	2025-12-15	18:14:58			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.493244	\N	2026-01-10 01:30:28.493469	2026-01-10 01:30:28.493469
1286	1.2.276.0.26.1.1.1.2.2025.387.4990.3088375	50ead9d4-67baea8d-79e15ba0-699d983f-a83eeaab		068458	Fitri Indaryanti	1995-03-03	F	2025-12-15	08:23:10			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.500113	\N	2026-01-10 01:30:28.500313	2026-01-10 01:30:28.500314
1288	1.2.826.0.1.3680043.8.498.13147165267751667004394885499672066687	6503e6cd-d00c3f5c-d9823745-452f65ea-ae66a58a	PR202512150005	059188	ARIQ^ALKHALIFI^PUTRA^NUGROHO^(KAMAR^:^ROSE5^BED^A,^ROSEMARY^5)	2023-02-06	M	2025-12-15	13:12:32	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.505717	\N	2026-01-10 01:30:28.505887	2026-01-10 01:30:28.505888
1290	1.2.826.0.1.3680043.8.498.84147870158695906443377387173184438609	71f8ee8a-d6795db6-db41b53f-2a0ae730-ad53d923	PR202512150004	068453	DAFFA^PUTRA^WARDOYO^(KAMAR^:^K00000858,^AGLONEMA C 1)	2024-05-13	M	2025-12-15	23:15:46	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.511668	\N	2026-01-10 01:30:28.511834	2026-01-10 01:30:28.511835
1292	1.2.826.0.1.3680043.8.498.93260812218436115935462491896380945699	9bcfa8ab-fc292139-5f324eef-09a0ba55-6813b766	PR202512150007	068464	LUTHFY^PRAJA^ALFAREZQI^(KAMAR^:^K00000858,^AGLONEMA C 1)	2025-08-14	M	2025-12-15	13:12:32	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.517968	\N	2026-01-10 01:30:28.51821	2026-01-10 01:30:28.518211
1294	1.2.826.0.1.3680043.8.498.61077815066253101510409627277338472059	06cc1b96-6fbd0088-32f327ea-aeb22944-310164dd	PR202512160001	068462	ZHIANDRA^AULIA^RAFFASYA^(KAMAR^:^K0000087,^CRHYSANT A 1)	2024-03-20	M	2025-12-16	23:15:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.531118	\N	2026-01-10 01:30:28.531397	2026-01-10 01:30:28.531398
1296	1.2.276.0.26.1.1.1.2.2025.388.45993.2762596	1628ee9b-5a4e3541-44b36290-84356b19-56e60607		065390	ULLY	\N	F	2025-12-16	19:46:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.537719	\N	2026-01-10 01:30:28.537975	2026-01-10 01:30:28.537975
1298	1.2.826.0.1.3680043.8.498.36810171915716849276767121901221421541	fe98bf14-e5f4d995-11fbdb82-851d649d-13afbbd0	PR202512160001	068462	ZHIANDRA^AULIA^RAFFASYA^(KAMAR^:^K0000087,^CRHYSANT A 1)	2024-03-20	M	2025-12-16	13:12:32	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.543418	\N	2026-01-10 01:30:28.543594	2026-01-10 01:30:28.543594
1300	1.2.276.0.26.1.1.1.2.2025.389.42475.7043682	27a080da-4e7cbd4a-f09c45eb-7fdb46e8-4354ea03		068488	Suryani	1979-11-29	F	2025-12-17	18:47:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.558787	\N	2026-01-10 01:30:28.559052	2026-01-10 01:30:28.559053
1302	1.2.276.0.26.1.1.1.2.2025.389.45783.4406810	51a4aa53-4e41277e-79041cb7-c9d4492d-92fbc615		068491	Lutfiah Nur	1999-04-29	F	2025-12-17	19:43:03			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.564713	\N	2026-01-10 01:30:28.564913	2026-01-10 01:30:28.564914
1304	1.2.826.0.1.3680043.8.498.87076306118935792037406248031909610496	f737f776-4cd897cb-9707ee06-75394198-85e33bde	PR202512170001	068476	AULIA^HUMAIRA^^(KAMAR^:^AGB1^BED^2,^AGLONEMA B 1)	2025-10-02	F	2025-12-17	13:12:32	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.570651	\N	2026-01-10 01:30:28.570818	2026-01-10 01:30:28.570819
1306	1.2.276.0.26.1.1.1.2.2025.390.6347.1963960	0d87bb7f-08341fdc-af97fd9c-3e74a0f9-aa8f3d9b		068495	Izatul Ulya	\N	F	2025-12-18	08:45:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.593838	\N	2026-01-10 01:30:28.594063	2026-01-10 01:30:28.594064
1308	1.2.276.0.26.1.1.1.2.2025.390.45488.65165	290deb06-9dc4a762-61140641-b0fb1c08-b7918c1f		068497	Fatmawati Sudiro	1991-07-13	F	2025-12-18	19:38:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.599713	\N	2026-01-10 01:30:28.599941	2026-01-10 01:30:28.599942
1310	1.2.276.0.26.1.1.1.2.2025.390.46794.735223	56bb1b67-c7018d37-d53f45b6-defc6efd-9d725139		068498	Nadhifatul Ngulya	\N	F	2025-12-18	19:59:54			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.605944	\N	2026-01-10 01:30:28.606139	2026-01-10 01:30:28.606139
1312	1.2.826.0.1.3680043.8.498.36500143256050344074724420970762883371	88975f5c-ede7a776-95c09723-f7a42fb6-8ca248bd	PR202512180003	068489	ATHALLAH^JAYA^AZHARI^(KAMAR^:^ROSE4^BED^B,^ROSEMARY^4)	2020-05-08	M	2025-12-18	23:15:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.611545	\N	2026-01-10 01:30:28.611715	2026-01-10 01:30:28.611715
1314	1.2.826.0.1.3680043.8.498.29356669592139583440325778332933736883	a35b5989-136a3a74-c297b1d9-aa277ad2-54e4aaae	PR202512180004	068496	MUHAMMAD^YUSUF^ASSYAFI^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	2020-11-10	M	2025-12-18	13:12:32	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.617432	\N	2026-01-10 01:30:28.617589	2026-01-10 01:30:28.617589
1316	1.2.826.0.1.3680043.8.498.13280168819428847571741388760432340428	fe70a24f-4e3afb98-372d555f-2604ad1e-590b98a7	PR202512180003	068489	ATHALLAH^JAYA^AZHARI^(KAMAR^:^ROSE4^BED^B,^ROSEMARY^4)	2020-05-08	M	2025-12-18	13:12:32	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.623624	\N	2026-01-10 01:30:28.623842	2026-01-10 01:30:28.623843
1318	1.2.276.0.26.1.1.1.2.2025.391.35944.5347293	1b57c49d-c1a440c2-1498dd7a-bdbb4ae1-c32222b7		063575	Sunarsih	1977-06-13	F	2025-12-19	16:59:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.637688	\N	2026-01-10 01:30:28.637954	2026-01-10 01:30:28.637955
1320	1.2.276.0.26.1.1.1.2.2025.391.6570.8175412	27b5f5dd-0222b633-e1b01046-7a6bc48e-88fc280d		066203	Vena Kristiana	\N	F	2025-12-19	08:49:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.644066	\N	2026-01-10 01:30:28.64428	2026-01-10 01:30:28.64428
1322	1.2.276.0.26.1.1.1.2.2025.391.39384.3382619	6c0902fe-e9ad4f56-4f9bb348-077a6bba-615b9737		017964	Nur Izza	\N	F	2025-12-19	17:56:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.649051	\N	2026-01-10 01:30:28.64921	2026-01-10 01:30:28.649211
1324	1.2.826.0.1.3680043.8.498.13293176051483822636850904278905676759	965d7079-d71f8271-5156d0e0-0df40abe-71ea0b9d	PR202512200001	068507	SYAMILA^SAFWA^YUSAPUTRI^(KAMAR^:^AGB^BED^8,^AGLONEMA^B)	2025-07-11	F	2025-12-20	13:12:31	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.66137	\N	2026-01-10 01:30:28.661735	2026-01-10 01:30:28.661736
1326	1.2.826.0.1.3680043.8.498.99838909213326296491370826677071895185	b47051b3-1c98c4cd-0b13f92b-3f94bc51-2e51b790	PR202512200003	064061	PUTRI^ALINA^FARZANA^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	2024-07-31	F	2025-12-20	13:12:31	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.668086	\N	2026-01-10 01:30:28.668308	2026-01-10 01:30:28.668309
1328	1.2.826.0.1.3680043.8.498.12342918839297057896585385397722994096	521ba0b6-b9a31f36-bc1e050f-501b5db1-99412a01	PR202512210001	068512	SOLIHATI^(KAMAR^:^AGC7^BED^A,^AGLONEMA C 7)	1979-09-09	F	2025-12-21	13:12:31	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.681132	\N	2026-01-10 01:30:28.681413	2026-01-10 01:30:28.681413
1330	1.2.826.0.1.3680043.8.498.75210870768049958173588819684450558791	8bd526d8-90b88c09-35afa1b2-cd65645f-d3e7ac08	PR202512210002	047668	KINANTI^CITRA^MAHESWARI^(KAMAR^:^CRA^BED^1,^CHRYSANT^A)	2021-05-20	F	2025-12-21	23:15:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.6881	\N	2026-01-10 01:30:28.688415	2026-01-10 01:30:28.688416
1332	1.2.826.0.1.3680043.8.498.92553247006726475359476598262767369790	0ba54caf-2ef8034f-86ce5326-1c2756eb-4c5167bd	PR202512220002	068508	KHALISA^SYADZIA^ALKAAF^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2021-09-12	F	2025-12-22	23:15:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.718744	\N	2026-01-10 01:30:28.719028	2026-01-10 01:30:28.719028
1334	1.2.276.0.26.1.1.1.2.2025.394.48319.8114115	1421e17a-7769f65a-c305cef1-83111088-00c1e90b		068527	Ernawati	2000-09-15	F	2025-12-22	20:25:19			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.725652	\N	2026-01-10 01:30:28.725977	2026-01-10 01:30:28.725978
1336	1.2.276.0.26.1.1.1.2.2025.394.8796.3887064	26c3a1d1-2fa6b63e-7c9ffc59-ff34782e-c471e689		068517	Arba Lulu	\N	F	2025-12-22	09:26:36			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.731772	\N	2026-01-10 01:30:28.731969	2026-01-10 01:30:28.73197
1309	1.2.276.0.26.1.1.1.2.2025.390.4953.7497645	4111b0b9-749fb0f8-536a73f1-5fac497e-4580e280		068494	Turiyah	\N	F	2025-12-18	08:22:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.6029	\N	2026-01-10 01:30:28.603152	2026-01-10 01:30:28.603153
1311	1.2.276.0.26.1.1.1.2.2025.390.9629.7240076	64ceb253-0a63682f-5c3cc966-e34850f7-31535de2		068493	Nela	\N	F	2025-12-18	09:40:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.608783	\N	2026-01-10 01:30:28.608966	2026-01-10 01:30:28.608966
1313	1.2.826.0.1.3680043.8.498.36252716190594994856240645491723973149	9684fe80-7eeb1870-7cac1c2e-cf4883bf-f0b695e6	PR202512180005	065633	YUKA^ZUNAIRA^KHANZA^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	2021-02-20	F	2025-12-18	23:15:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.614582	\N	2026-01-10 01:30:28.614739	2026-01-10 01:30:28.614739
1315	1.2.826.0.1.3680043.8.498.13224024043459572707359744618866671026	d8a96f72-65d84c13-d397e8ac-0b0c67c3-ac13838f	PR202512180004	068496	MUHAMMAD^YUSUF^ASSYAFI^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	2020-11-10	M	2025-12-18	23:15:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.620274	\N	2026-01-10 01:30:28.620442	2026-01-10 01:30:28.620442
1317	1.2.826.0.1.3680043.8.498.61765881316062483076556485036792618401	fef9cc81-5fc77670-e6b88c23-bdc10b4e-f7d80287	PR202512180001	067695	DAVIRA^AYUNINDYA^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2019-11-19	F	2025-12-18	13:12:31	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.626889	\N	2026-01-10 01:30:28.627085	2026-01-10 01:30:28.627086
1319	1.2.276.0.26.1.1.1.2.2025.391.39204.507652	2760a77e-7928d7e0-d8e19cd0-45176bf2-5598c397		053470	Meliana	\N	F	2025-12-19	17:53:24			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.640798	\N	2026-01-10 01:30:28.641255	2026-01-10 01:30:28.641256
1321	1.2.276.0.26.1.1.1.2.2025.391.4204.3074853	2a6fdcce-3b63a2d3-c5b82758-66c69804-1f6a5ca9		068500	Istriyaningsih	\N	F	2025-12-19	08:10:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.646498	\N	2026-01-10 01:30:28.646653	2026-01-10 01:30:28.646654
1323	1.2.276.0.26.1.1.1.2.2025.391.6119.4714239	70d89878-0c01c04c-d9af3d85-24f0b7a8-a77af4f4		04458	Rini	\N	F	2025-12-19	08:41:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.651768	\N	2026-01-10 01:30:28.651935	2026-01-10 01:30:28.651935
1325	1.2.826.0.1.3680043.8.498.10308038169069693721937235406905207585	a0b32b06-bf2ec40c-00ad096d-071f4242-7f3272cd	PR202512200003	064061	PUTRI^ALINA^FARZANA^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	2024-07-31	F	2025-12-20	23:15:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.664892	\N	2026-01-10 01:30:28.66511	2026-01-10 01:30:28.66511
1327	1.2.826.0.1.3680043.8.498.49729864227950807971273924420542574679	d1738752-7f78a14c-d71d87d6-f2699a84-3f77cab3	PR202512200001	068507	SYAMILA^SAFWA^YUSAPUTRI^(KAMAR^:^AGB^BED^8,^AGLONEMA^B)	2025-07-11	F	2025-12-20	23:15:45	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.671244	\N	2026-01-10 01:30:28.671442	2026-01-10 01:30:28.671442
1329	1.2.826.0.1.3680043.8.498.73972153639498399504064419108047560338	5b7dc77c-2fb7bbd8-068f51b3-535a437c-e5e4450e	PR202512210001	068512	SOLIHATI^(KAMAR^:^AGC7^BED^A,^AGLONEMA C 7)	1979-09-09	F	2025-12-21	23:15:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.684958	\N	2026-01-10 01:30:28.68522	2026-01-10 01:30:28.68522
1331	1.2.826.0.1.3680043.8.498.73018888820990819557808179312035591862	dba08eba-bcd081d4-30ba6eed-9abf9726-2ac79292	PR202512210002	047668	KINANTI^CITRA^MAHESWARI^(KAMAR^:^CRA^BED^1,^CHRYSANT^A)	2021-05-20	F	2025-12-21	13:12:31	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.691337	\N	2026-01-10 01:30:28.691533	2026-01-10 01:30:28.691533
1333	1.2.276.0.26.1.1.1.2.2025.394.50430.6471262	128b547c-754f8e80-da45f009-686c038b-a3eeedaf		054544	Ayu Anida	1994-06-04	F	2025-12-22	21:00:30			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.722106	\N	2026-01-10 01:30:28.722311	2026-01-10 01:30:28.722312
1335	1.2.826.0.1.3680043.8.498.97498857176267981745370825609091528911	19f16a7b-46329db6-b1b7423c-06b92093-209ff5bc	PR202512220003	068518	ANISAH^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	1982-10-09	F	2025-12-22	13:12:30	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.72872	\N	2026-01-10 01:30:28.728931	2026-01-10 01:30:28.728931
1337	1.2.276.0.26.1.1.1.2.2025.394.16748.2798010	311d47bb-1a3ab492-9faf5cd8-ae525d59-f604b912		068508	Khalisa Syadzia	2021-09-12	F	2025-12-22	11:39:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.734391	\N	2026-01-10 01:30:28.734563	2026-01-10 01:30:28.734563
1339	1.2.276.0.26.1.1.1.2.2025.394.7607.7270011	3ca2339e-273067fc-efa52d0e-818aff47-485aea6c		068185	Apri	\N	F	2025-12-22	09:06:47			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.739418	\N	2026-01-10 01:30:28.739567	2026-01-10 01:30:28.739567
1341	1.2.276.0.26.1.1.1.2.2025.394.49829.6110797	56c7ca64-cad8194a-14e9d56c-a15bbf28-6688456f		068055	Dian Yufita Sari	\N	F	2025-12-22	20:50:29			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.745166	\N	2026-01-10 01:30:28.745472	2026-01-10 01:30:28.745473
1343	1.2.826.0.1.3680043.8.498.11153246850386589296270367415305357894	5c8cda44-7385aad8-77402009-357a932c-141c735e	PR202512220001	068514	YOHANAH^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	1972-07-18	F	2025-12-22	13:12:31	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.752341	\N	2026-01-10 01:30:28.752543	2026-01-10 01:30:28.752544
1345	1.2.826.0.1.3680043.8.498.92801768523599068452105012658324062802	60af21d6-10efa5a7-0ab96720-3c2dc34c-d8a0ec45	PR202512220002	068508	KHALISA^SYADZIA^ALKAAF^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2021-09-12	F	2025-12-22	23:15:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.758686	\N	2026-01-10 01:30:28.758865	2026-01-10 01:30:28.758866
1347	1.2.826.0.1.3680043.8.498.71156699134090603907219801786583980506	88ca11db-56e757a1-e4e2d974-2f5250c2-3b0db1ca	PR202512220003	068518	ANISAH^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	1982-10-09	F	2025-12-22	23:15:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.764855	\N	2026-01-10 01:30:28.765084	2026-01-10 01:30:28.765084
1349	1.2.276.0.7230010.3.1.2.313262848.1.1766977578.970778	989c6360-215c3779-42da7e4f-b7f97863-ea02d351	PR202512220002	068508	Khalisa Syadzia	2021-09-12	F	2025-12-22	11:39:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.771677	\N	2026-01-10 01:30:28.771882	2026-01-10 01:30:28.771882
1351	1.2.826.0.1.3680043.8.498.10796843570590367970305733638967508157	bfc4808f-5994c101-4a6bab39-9169df6e-f943e52f	PR202512220003	068518	ANISAH^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	1982-10-09	F	2025-12-22	13:12:30	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.777553	\N	2026-01-10 01:30:28.777771	2026-01-10 01:30:28.777772
1353	1.2.276.0.26.1.1.1.2.2025.395.43850.7633423	14806d9f-07edf628-f13a7a29-e6195e12-c6e4cc89		061546	Siti Rukmana	1999-05-11	F	2025-12-23	19:10:50			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.81349	\N	2026-01-10 01:30:28.813787	2026-01-10 01:30:28.813788
1355	1.2.826.0.1.3680043.8.498.59258395267317611866650904787484451504	1bf42c57-b2527f39-e49d136a-21bf71aa-d16ae26c	PR202512230003	044703	SARTONO^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	1989-12-20	M	2025-12-23	23:15:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.819718	\N	2026-01-10 01:30:28.819877	2026-01-10 01:30:28.819878
1357	1.2.276.0.26.1.1.1.2.2025.395.42333.16146	338ac1c6-0ca2ea28-554aee5c-e16fe5d8-1f7dc072		068541	Dyah Rahma P	1999-10-17	F	2025-12-23	18:45:33			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.825025	\N	2026-01-10 01:30:28.82519	2026-01-10 01:30:28.82519
1359	1.2.826.0.1.3680043.8.498.92222452209535880253267813626129039335	3876b565-27cef5e5-d22d1ec7-e103dfe7-b2494897	PR202512230003	044703	SARTONO^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	1989-12-20	M	2025-12-23	13:12:30	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.830963	\N	2026-01-10 01:30:28.831172	2026-01-10 01:30:28.831173
1361	1.2.276.0.26.1.1.1.2.2025.395.46797.8241051	47e7956c-909f6518-2020f27c-cce47506-395db59f		068544	Naima	2008-12-12	F	2025-12-23	19:59:57			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.837229	\N	2026-01-10 01:30:28.83738	2026-01-10 01:30:28.83738
1363	1.2.276.0.26.1.1.1.2.2025.395.42159.1490117	5dfb65fe-9beb2574-17f1a451-8fbff181-f9a646b6		007293	Umi Salamah	1981-02-28	F	2025-12-23	18:42:39			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.842878	\N	2026-01-10 01:30:28.843046	2026-01-10 01:30:28.843047
1365	1.2.276.0.26.1.1.1.2.2025.395.38095.7498132	6e178324-e0841411-c5c88978-0aa045e8-0369c85e		002364	Erna Indrawati	\N	F	2025-12-23	17:34:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.849214	\N	2026-01-10 01:30:28.849439	2026-01-10 01:30:28.84944
1338	1.2.276.0.26.1.1.1.2.2025.394.47569.7945592	3159a020-b568359e-b487afd9-345c94f6-4d2086d3		068521	Anis Novianti	1991-11-24	F	2025-12-22	20:12:49			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.736843	\N	2026-01-10 01:30:28.736996	2026-01-10 01:30:28.736997
1340	1.2.826.0.1.3680043.8.498.99304775262328736616833234325652661810	48f3d7a0-32a79785-b64dd34a-18d06278-956bac85	PR202512220002	068508	KHALISA^SYADZIA^ALKAAF^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2021-09-12	F	2025-12-22	23:15:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.741915	\N	2026-01-10 01:30:28.742084	2026-01-10 01:30:28.742084
1342	1.2.826.0.1.3680043.8.498.27555737107789453415555313831709091223	59cb8c0c-af1209f6-f2f43ca6-e7c8bd6c-0a2aba92	PR202512220002	068508	KHALISA^SYADZIA^ALKAAF^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2021-09-12	F	2025-12-22	13:12:30	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.748828	\N	2026-01-10 01:30:28.749094	2026-01-10 01:30:28.749095
1344	1.2.276.0.26.1.1.1.2.2025.394.33814.6339339	5f6f046a-5bfc5514-741590b2-526060ec-1b2c1dfb		068520	Sri Mumpuni	2002-07-27	F	2025-12-22	16:23:34			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.755618	\N	2026-01-10 01:30:28.755853	2026-01-10 01:30:28.755853
1346	1.2.826.0.1.3680043.8.498.13100914232643645372643465543842721400	83e346ac-68144914-ba4dcc56-99db6b0c-333c5e31	PR202512220001	068514	YOHANAH^(KAMAR^:^CRB^BED^7,^CHRYSANT^B)	1972-07-18	F	2025-12-22	23:15:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.761788	\N	2026-01-10 01:30:28.761963	2026-01-10 01:30:28.761964
1348	1.2.826.0.1.3680043.8.498.40452983670512860543909388373034816038	8c5bb9d9-2358fb57-7f951aa0-5d17ff69-1007c0ef	PR202512220002	068508	KHALISA^SYADZIA^ALKAAF^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2021-09-12	F	2025-12-22	13:12:31	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.768265	\N	2026-01-10 01:30:28.7685	2026-01-10 01:30:28.768501
1350	1.2.826.0.1.3680043.8.498.97383698962587938996062718001430058993	a99e2aff-10875842-760adca4-1d16695e-3f631009	PR202512220002	068508	KHALISA^SYADZIA^ALKAAF^(KAMAR^:^AGC4^BED^A,^AGLONEMA C 4)	2021-09-12	F	2025-12-22	13:12:31	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.774614	\N	2026-01-10 01:30:28.774782	2026-01-10 01:30:28.774783
1352	1.2.826.0.1.3680043.8.498.10937311823181287511004406962556846917	cfbde0d1-027a5787-be34f89b-f6a48aa1-3c0b879a	PR202512220003	068518	ANISAH^(KAMAR^:^ROSE4^BED^A,^ROSEMARY^4)	1982-10-09	F	2025-12-22	23:15:44	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.780769	\N	2026-01-10 01:30:28.780973	2026-01-10 01:30:28.780974
1354	1.2.826.0.1.3680043.8.498.61342577397811453441770403020348770165	152c9020-5fa26ec6-cb8e66f2-0739838c-1be72e17	PR202512230004	068529	AURORA^SORA^FATIMA^WAHYONO^^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2024-10-29	F	2025-12-23	13:12:30	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.81669	\N	2026-01-10 01:30:28.816876	2026-01-10 01:30:28.816876
1356	1.2.276.0.26.1.1.1.2.2025.395.42724.3243962	1f7f5074-6f4589ce-bd8886f8-8a23f189-d67f1b43		068133	Ulfa	1999-01-28	F	2025-12-23	18:52:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.82237	\N	2026-01-10 01:30:28.822521	2026-01-10 01:30:28.822521
1358	1.2.276.0.26.1.1.1.2.2025.395.7919.6778788	370d2bbf-b4dac59a-6c2b3ac4-dfad0ea6-4dd9d022		067737	Desi	\N	F	2025-12-23	09:11:59			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.827816	\N	2026-01-10 01:30:28.828079	2026-01-10 01:30:28.82808
1360	1.2.276.0.26.1.1.1.2.2025.395.1096.4914457	3df54a3a-8ed5b0bc-16302199-1923933d-f586db52		068530	Yuli Tri	\N	F	2025-12-23	07:18:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.834469	\N	2026-01-10 01:30:28.834633	2026-01-10 01:30:28.834634
1362	1.2.826.0.1.3680043.8.498.12309890845583434978776176570620159538	4be51332-7b1909f3-105a655f-f8ff6091-f8958b8a	PR202512230004	068529	AURORA^SORA^FATIMA^WAHYONO^^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2024-10-29	F	2025-12-23	23:15:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.839846	\N	2026-01-10 01:30:28.840001	2026-01-10 01:30:28.840001
1364	1.2.826.0.1.3680043.8.498.53525788884411876880495781906559930661	63e38a89-8cc87e06-7256ac4a-041a3add-c9e5afaf	PR202512230003	044703	SARTONO^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	1989-12-20	M	2025-12-23	13:12:30	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.845829	\N	2026-01-10 01:30:28.84617	2026-01-10 01:30:28.846171
1366	1.2.276.0.26.1.1.1.2.2025.395.5575.6732623	6f82e2e4-5b03b4ef-29a849a2-e1d00c97-f833fc04		044703	Sartono	1989-12-20	M	2025-12-23	08:32:55			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.852036	\N	2026-01-10 01:30:28.8522	2026-01-10 01:30:28.8522
1368	1.2.826.0.1.3680043.8.498.12068434048017760502974763357332753560	73c31daa-349adaad-43ecd935-e90022cf-1e0c008a	PR202512230010	068519	CITRA^RAFADYA^KHAIRANI^(KAMAR^:^AGB^BED^4,^AGLONEMA^B)	2022-09-03	F	2025-12-23	23:15:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.857168	\N	2026-01-10 01:30:28.857328	2026-01-10 01:30:28.857328
1370	1.2.826.0.1.3680043.8.498.91224985476166747271802913534663201119	9e01a305-b3ae0198-b400cef7-82da1f39-6d90af0c	PR202512230003	044703	SARTONO^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	1989-12-20	M	2025-12-23	23:15:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.862888	\N	2026-01-10 01:30:28.863048	2026-01-10 01:30:28.863049
1372	1.2.826.0.1.3680043.8.498.81892130980243548700575216184366615462	b5282e40-2f256dd1-076e7a73-3eb782b2-ae285733	PR202512230010	068519	CITRA^RAFADYA^KHAIRANI^(KAMAR^:^AGB^BED^4,^AGLONEMA^B)	2022-09-03	F	2025-12-23	13:12:29	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.868894	\N	2026-01-10 01:30:28.869116	2026-01-10 01:30:28.869117
1374	1.2.826.0.1.3680043.8.498.97538391378194996346049916010898400633	c9e3dfb0-cc973691-6d796bc7-4d66a253-c4759322	PR202512230009	057532	FARASYA^KHADEEJA^AZIZ^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2023-03-24	F	2025-12-23	23:15:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.875376	\N	2026-01-10 01:30:28.875592	2026-01-10 01:30:28.875593
1376	1.2.826.0.1.3680043.8.498.11449431596539303560990963118922846991	dbd7326f-5364801c-5e6474cd-34b3a04a-875d2646	PR202512230006	061363	LEON^ZAHAIR^MERZYSKYE^(KAMAR^:^K00000858,^AGLONEMA C 1)	2024-01-21	M	2025-12-23	13:12:30	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.881485	\N	2026-01-10 01:30:28.881763	2026-01-10 01:30:28.881764
1378	1.2.826.0.1.3680043.8.498.68059571308442169941389377316037071758	e3f4b815-7d40cc58-7423366e-d3b42c31-e8896e2d	PR202512230007	068535	NUDIA^ZEHRIYANA^NURULAZWANA^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2025-06-19	F	2025-12-23	23:15:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.887683	\N	2026-01-10 01:30:28.887909	2026-01-10 01:30:28.887909
1380	1.2.276.0.26.1.1.1.2.2025.396.41483.976652	03a105d9-a79e9fce-1450f9d4-3520c1c3-76dcd8e7		068410	Siti Wasingatun	1990-07-27	F	2025-12-24	18:31:23			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.913378	\N	2026-01-10 01:30:28.913659	2026-01-10 01:30:28.913659
1382	1.2.276.0.26.1.1.1.2.2025.396.6031.3177857	1fa24392-887777f5-9c7c990a-df9e7aa4-f2f2c753		067877	Novita	\N	F	2025-12-24	08:40:31			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.919689	\N	2026-01-10 01:30:28.919849	2026-01-10 01:30:28.919849
1384	1.2.276.0.26.1.1.1.2.2025.396.6968.3327902	23f99021-42bff8e8-53c7f50e-3a9d0cc9-b4d888d3		064086	ANGGUN	\N	F	2025-12-24	08:56:08			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.926209	\N	2026-01-10 01:30:28.92639	2026-01-10 01:30:28.926391
1386	1.2.276.0.26.1.1.1.2.2025.396.47704.5335538	2edf8bc5-54ea10d3-bb2b34d0-f6bf4c03-d0a43f6e		036388	Yetti Suprapti	1991-08-08	F	2025-12-24	20:15:04			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.932054	\N	2026-01-10 01:30:28.932219	2026-01-10 01:30:28.93222
1388	1.2.826.0.1.3680043.8.498.54980027044225296274988761733097778577	33336bfc-ee920930-49b53d9a-7325c25e-21ea7f85	PR202512240005	068549	ASFAH^NATASYA^AMALIA^(KAMAR^:^CRB^BED^2,^CHRYSANT^B)	2022-05-07	F	2025-12-24	23:15:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.937183	\N	2026-01-10 01:30:28.937326	2026-01-10 01:30:28.937326
1390	1.2.826.0.1.3680043.8.498.37652950431561559271294431726758066854	450c36a1-6332c62e-a8452a5f-ea21b78e-138c8158	PR202512240002	068537	MUHAMMAD^AMMAR^BILFAQIH^^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2025-06-25	M	2025-12-24	13:12:29	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.942877	\N	2026-01-10 01:30:28.943041	2026-01-10 01:30:28.943041
1392	1.2.826.0.1.3680043.8.498.89168177821228080846633743920577353262	cb54da6e-d64236f0-82556b99-c53b6eec-a6baafab	PR202512240003	051383	MUHAMMAD^MALIK^AL^FATAH^(KAMAR^:^AGB^BED^2,^AGLONEMA^B)	2021-08-03	M	2025-12-24	13:12:29	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.949112	\N	2026-01-10 01:30:28.949271	2026-01-10 01:30:28.949271
1367	1.2.826.0.1.3680043.8.498.89732407348388458657419105910696510963	6fe3a281-6c594211-c4a811bf-7fab183d-f11dd094	PR202512230003	044703	SARTONO^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	1989-12-20	M	2025-12-23	13:12:30	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.854474	\N	2026-01-10 01:30:28.85462	2026-01-10 01:30:28.85462
1369	1.2.826.0.1.3680043.8.498.10567056462849060563963853983503555889	8b04ad1d-9f6b8049-a5dbe6f1-af6a0072-589fda85	PR202512230009	057532	FARASYA^KHADEEJA^AZIZ^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	2023-03-24	F	2025-12-23	13:12:29	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.859899	\N	2026-01-10 01:30:28.860072	2026-01-10 01:30:28.860073
1371	1.2.826.0.1.3680043.8.498.61654639071167943184406144581937425017	b3600301-99f8719c-83fecf88-cd33ca18-9a35a51c	PR202512230006	061363	LEON^ZAHAIR^MERZYSKYE^(KAMAR^:^K00000858,^AGLONEMA C 1)	2024-01-21	M	2025-12-23	23:15:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.8658	\N	2026-01-10 01:30:28.86598	2026-01-10 01:30:28.865981
1373	1.2.826.0.1.3680043.8.498.71022378817759176821119871809182291487	c6fd342c-3d638d48-939c5db8-57a6b154-adde88a7	PR202512230003	044703	SARTONO^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	1989-12-20	M	2025-12-23	13:12:30	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.872456	\N	2026-01-10 01:30:28.872643	2026-01-10 01:30:28.872644
1375	1.2.826.0.1.3680043.8.498.61420520236636066224208965672796523436	d75e61a8-0ced4cbc-7e82d788-ae298be2-b68b41ac	PR202512230003	044703	SARTONO^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	1989-12-20	M	2025-12-23	23:15:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.878457	\N	2026-01-10 01:30:28.878655	2026-01-10 01:30:28.878656
1377	1.2.826.0.1.3680043.8.498.25050327858812956636047310906234894770	e254ad6d-883a783b-5b6f868a-8ca7af62-fe81b68e	PR202512230003	044703	SARTONO^(KAMAR^:^CRB^BED^4,^CHRYSANT^B)	1989-12-20	M	2025-12-23	23:15:43	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.884562	\N	2026-01-10 01:30:28.88472	2026-01-10 01:30:28.88472
1379	1.2.826.0.1.3680043.8.498.41200434702934809781730202867369639501	fa568430-1cf01682-c42cd6a3-125d55bb-18f4ef1b	PR202512230007	068535	NUDIA^ZEHRIYANA^NURULAZWANA^(KAMAR^:^AGC8^BED^A,^AGLONEMA C 8)	2025-06-19	F	2025-12-23	13:12:29	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.890826	\N	2026-01-10 01:30:28.891034	2026-01-10 01:30:28.891035
1381	1.2.826.0.1.3680043.8.498.71059703789715064882482782787228575791	1e1e71a7-3bd65ec8-b614279e-c2144004-e7125846	PR202512240003	051383	MUHAMMAD^MALIK^AL^FATAH^(KAMAR^:^AGB^BED^2,^AGLONEMA^B)	2021-08-03	M	2025-12-24	23:15:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.916537	\N	2026-01-10 01:30:28.916697	2026-01-10 01:30:28.916698
1383	1.2.826.0.1.3680043.8.498.48268947467155872610386066482772664923	20b0ac27-f1b5395f-ff0f8233-b711bc93-765199c3	PR202512240005	068549	ASFAH^NATASYA^AMALIA^(KAMAR^:^CRB^BED^2,^CHRYSANT^B)	2022-05-07	F	2025-12-24	13:12:28	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.922994	\N	2026-01-10 01:30:28.923179	2026-01-10 01:30:28.92318
1385	1.2.826.0.1.3680043.8.498.62828262270917055478722344274330009638	2c5eca3d-21325b5c-c46bbd77-8f0c3786-426b1793	PR202512240004	068533	MUHAMAD^ABDUL^PAHRI^(KAMAR^:^ROSE2^BED^B,^ROSEMARY^2)	1994-08-30	M	2025-12-24	23:15:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.929089	\N	2026-01-10 01:30:28.929298	2026-01-10 01:30:28.929299
1387	1.2.276.0.26.1.1.1.2.2025.396.37216.290737	2f9784eb-14e79a36-aefa4f29-0aa86a65-7f40fe90		011637	SERLY WINDI PRATIWI	1993-03-04	F	2025-12-24	17:20:16			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.934705	\N	2026-01-10 01:30:28.934852	2026-01-10 01:30:28.934852
1389	1.2.276.0.26.1.1.1.2.2025.396.42883.6054911	3ebc1865-ce9f57e8-b62fe9b4-5bac56c7-8b157fb3		067180	ZIANA WALIDAH	\N	F	2025-12-24	18:54:43			1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.940138	\N	2026-01-10 01:30:28.94033	2026-01-10 01:30:28.94033
1391	1.2.826.0.1.3680043.8.498.66872270075638981000454505570388123355	5edcc091-cce64a27-da1fd44b-c16b809e-6b5fcc0b	PR202512240002	068537	MUHAMMAD^AMMAR^BILFAQIH^^(KAMAR^:^CRB^BED^6,^CRHYSANT B 6)	2025-06-25	M	2025-12-24	23:15:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.945763	\N	2026-01-10 01:30:28.945937	2026-01-10 01:30:28.945937
1393	1.2.826.0.1.3680043.8.498.72835002119555146445803349589525272126	ce20e3ab-99aa479e-788699f0-d585820e-36fc6e95	PR202512240001	052802	AYSHA^AYUDIA^INARA^(KAMAR^:^K0000081,^CRHYSANT A 2)	2018-08-01	F	2025-12-24	23:15:42	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.951792	\N	2026-01-10 01:30:28.951935	2026-01-10 01:30:28.951935
1395	1.2.826.0.1.3680043.8.498.12798859867977577747433128589008687109	f56fea96-615d979f-b862a826-199cf614-be70b9ac	PR202512240001	052802	AYSHA^AYUDIA^INARA^(KAMAR^:^K0000081,^CRHYSANT A 2)	2018-08-01	F	2025-12-24	13:12:29	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.957808	\N	2026-01-10 01:30:28.957978	2026-01-10 01:30:28.957978
1397	1.2.826.0.1.3680043.8.498.76912602708656203147357754427857373029	599ffb62-3fd5fd05-6917ee2b-1bee8a79-4bf750df	PR202512290001	057918	SLAMET^RIYADI^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	1965-09-20	M	2025-12-29	23:15:41	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.972572	\N	2026-01-10 01:30:28.972854	2026-01-10 01:30:28.972854
1399	1.2.826.0.1.3680043.8.498.81617903360224617075680904791776985369	8d6c88a4-e5fb2e7b-f24159db-a8e08ffd-ff879d47	PR202601010001	679000	MARTIYANI^(POLI^:^KLINIK^OBGYN)	1979-03-10	F	2026-01-01	14:09:37	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:29.007706	\N	2026-01-10 01:30:29.007925	2026-01-10 01:30:29.007926
1401	1.2.826.0.1.3680043.8.498.84502461661352719821282937026458030245	c9074926-58c4b1e7-2b2ffcd3-7fe50357-1a9c19f9	PR202601010001	679000	MARTIYANI^(POLI^:^KLINIK^OBGYN)	1979-03-10	F	2026-01-01	14:42:06	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:29.013719	\N	2026-01-10 01:30:29.01387	2026-01-10 01:30:29.013871
1403	1.2.276.0.7230010.3.1.2.313262848.1.1768008623.721443	d78e9805-e9efde1d-2712637d-5c8fba61-34938dda	PR202506210002	057142	ARSENIO^NATHAN^FADLI^(KAMAR^:^CRA^BED^3,^CHRYSANT^A)	2021-11-11	M	2025-06-21	13:13:01	Radiology Image Import		1	0		MATCHED	AUTO	1	2026-01-10 01:31:29.092576	2026-01-10 01:31:29.097089	2026-01-10 01:31:29.092871	2026-01-10 01:31:29.097354
1404	1.2.276.0.7230010.3.1.2.313262848.1.1768008625.721446	1fcdcd66-ef89d293-883c4fc2-9f5472a2-578f29ff	USG202508190040	055563	Devi Anggun	1995-12-26	F	2025-08-19	20:10:21			1	0		MATCHED	AUTO	1	2026-01-10 01:31:29.64435	2026-01-10 01:31:29.65336	2026-01-10 01:31:29.644649	2026-01-10 01:31:29.653635
1405	1.2.276.0.7230010.3.1.2.313262848.1.1768008628.721452	050dfd3d-7577345d-1749fe0a-60002945-254c5f39	USG202601010006	679000	MARTIYANI^(POLI^:^KLINIK^OBGYN)	1979-03-10	F	2026-01-01	23:15:41	Radiology Image Import		1	0		MATCHED	AUTO	1	2026-01-10 01:31:31.224226	2026-01-10 01:31:31.232702	2026-01-10 01:31:31.224525	2026-01-10 01:31:31.232979
1394	1.2.826.0.1.3680043.8.498.42163338521924348121045318654368307579	e9a2f832-62c719e1-a6cf2c83-854a2d53-22e31042	PR202512240004	068533	MUHAMAD^ABDUL^PAHRI^(KAMAR^:^ROSE2^BED^B,^ROSEMARY^2)	1994-08-30	M	2025-12-24	13:12:29	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.954592	\N	2026-01-10 01:30:28.954776	2026-01-10 01:30:28.954776
1396	1.2.826.0.1.3680043.8.498.34359849828970408225056855698671564907	493559c8-dda10abc-95410e56-7716f2a4-3eda9ee7	PR202512290001	057918	SLAMET^RIYADI^(KAMAR^:^CRB^BED^5,^CHRYSANT^B)	1965-09-20	M	2025-12-29	13:12:28	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:28.968892	\N	2026-01-10 01:30:28.969171	2026-01-10 01:30:28.969172
1398	1.2.826.0.1.3680043.8.498.20204980763333469923493750999382763637	3236e017-173eaf33-1aec4e42-d2cb9974-6e90d59e	USG202601010006	679000	MARTIYANI^(POLI^:^KLINIK^OBGYN)	1979-03-10	F	2026-01-01	23:15:41	Radiology Image Import		1	0		MATCHED	AUTO	0.7	2026-01-10 01:30:28.984952	2026-01-10 01:30:28.987989	2026-01-10 01:30:28.985238	2026-01-10 01:30:29.003198
1400	1.2.826.0.1.3680043.8.498.71353226911921571120807723311181251889	c8092294-4732a452-d22c8b1d-dc8bdbc6-0aaae35a	PR202601010001	679000	MARTIYANI^(POLI^:^KLINIK^OBGYN)	1979-03-10	F	2026-01-01	13:12:28	Radiology Image Import		1	0		UNMATCHED	\N	0	2026-01-10 01:30:29.010772	\N	2026-01-10 01:30:29.010984	2026-01-10 01:30:29.010985
1402	1.2.276.0.7230010.3.1.2.380371456.1.1767687100.159621	dc60c610-a5ea7df7-35cff3b3-704a0233-2a748f0e	USG202601060017	007293	Umi Salamah	1981-02-28	F	2026-01-06	08:28:53			1	0		UNMATCHED	\N	0	2026-01-10 01:30:29.023175	\N	2026-01-10 01:30:29.023422	2026-01-10 01:30:29.023423
\.


--
-- Data for Name: patients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patients (id, patient_id, patient_name, birth_date, sex, phone, address, created_at, updated_at) FROM stdin;
1	065659	DENNY TRIAWAN	1995-12-15	M	\N	\N	2026-01-02 14:08:44.124813	2026-01-02 14:08:44.124819
2	065747	HAIDAR ALI MUSYAFA	2019-09-18	M	\N	\N	2026-01-02 14:08:44.312284	2026-01-02 14:08:44.312288
3	063554	ARETHA NAFIZHA PRAMUJIAWAN	2021-12-08	F	\N	\N	2026-01-02 14:08:44.400126	2026-01-02 14:08:44.400128
4	066055	MUJIATI	1978-02-07	F	\N	\N	2026-01-02 14:08:44.643784	2026-01-02 14:08:44.643787
5	066051	 ZHAFI ALHANAN	2021-03-02	M	\N	\N	2026-01-02 14:08:44.733828	2026-01-02 14:08:44.733831
6	066156	ZAIDAN YAZID RUZANI	2022-01-19	M	\N	\N	2026-01-02 14:08:44.818365	2026-01-02 14:08:44.818368
7	066153	HAIDAR ALI INZAGHI	2025-01-20	M	\N	\N	2026-01-02 14:08:44.902918	2026-01-02 14:08:44.902921
8	050280	QIANNA ARCELIA AQILA	2022-01-06	F	\N	\N	2026-01-02 14:08:44.98839	2026-01-02 14:08:44.988393
9	066139	KHANSA ADELIA NAIFAH	2016-05-10	F	\N	\N	2026-01-02 14:08:45.072345	2026-01-02 14:08:45.072348
10	066243	NAHLA NAZIHA 	2024-01-19	F	\N	\N	2026-01-02 14:08:45.232682	2026-01-02 14:08:45.232685
11	064502	HAFIS ARDIAN SAPUTRA	2020-04-10	M	\N	\N	2026-01-02 14:08:45.322241	2026-01-02 14:08:45.322244
12	066311	RAFLI PRADIPTA ARRAFIF	2015-09-12	M	\N	\N	2026-01-02 14:08:45.403561	2026-01-02 14:08:45.403564
13	066355	BAGAS RIFAI	2023-10-02	M	\N	\N	2026-01-02 14:08:45.487907	2026-01-02 14:08:45.487909
14	038664	PERMANA NOVI WIJAYANTY	1987-11-02	F	\N	\N	2026-01-02 14:08:45.569504	2026-01-02 14:08:45.569518
15	063746	NADYA PRAMESWARI PURNAWAN	2019-10-01	F	\N	\N	2026-01-02 14:08:45.729984	2026-01-02 14:08:45.729987
16	066518	TARSO SUDIARSO	1969-08-27	M	\N	\N	2026-01-02 14:08:45.973875	2026-01-02 14:08:45.973878
17	066532	AYYARA YUAN NISSAKA	2017-09-25	F	\N	\N	2026-01-02 14:08:46.064923	2026-01-02 14:08:46.064926
18	066580	ENDANG PUJI MULYANI	1978-04-02	F	\N	\N	2026-01-02 14:08:46.297848	2026-01-02 14:08:46.297851
19	066710	ALFAREZKY HUSAIN PRASETYA 	2025-02-21	M	\N	\N	2026-01-02 14:08:46.386745	2026-01-02 14:08:46.386748
20	052593	DEVINA MUTIARA PUTRI WIDODO	2010-12-31	F	\N	\N	2026-01-02 14:08:46.470399	2026-01-02 14:08:46.470401
21	066792	ANDI KURNIAWAN	1970-09-03	M	\N	\N	2026-01-02 14:08:46.628693	2026-01-02 14:08:46.628696
22	057142	ARSENIO NATHAN FADLI	2021-11-11	M	\N	\N	2026-01-02 14:08:46.942852	2026-01-02 14:08:46.942854
23	056975	DZULFIKAR ALLUKA AZHAR	2023-05-05	M	\N	\N	2026-01-02 14:08:47.032524	2026-01-02 14:08:47.032528
24	067252	MUHAMMAD AL GHIFARI	2021-04-15	M	\N	\N	2026-01-02 14:08:47.191452	2026-01-02 14:08:47.191455
25	067353	RAHMAWATI DWI ARINI	1993-10-30	F	\N	\N	2026-01-02 14:08:47.500843	2026-01-02 14:08:47.500846
26	067381	SUYATMI	1958-09-06	F	\N	\N	2026-01-02 14:08:47.58968	2026-01-02 14:08:47.589684
27	067383	KHOLIF MUMTAZ ALI	2015-02-17	M	\N	\N	2026-01-02 14:08:47.67148	2026-01-02 14:08:47.671483
28	055876	MUHAMMAD ALHAFIZH IRSYAD ATMAJA	2019-05-14	M	\N	\N	2026-01-02 14:08:47.830287	2026-01-02 14:08:47.83029
29	067423	EL KHALIL NARESWARA OZIL 	2024-03-26	M	\N	\N	2026-01-02 14:08:47.919795	2026-01-02 14:08:47.919798
30	067439	CHARLES OKTRI MUZIZAT	1989-10-10	M	\N	\N	2026-01-02 14:08:48.004219	2026-01-02 14:08:48.004221
31	047280	H.MUDJADI DJAJADINATA, SE.MBA	1941-09-02	M	\N	\N	2026-01-02 14:08:48.087098	2026-01-02 14:08:48.087101
32	065860	FAHIRA AL KHAIRU	2019-03-27	F	\N	\N	2026-01-02 14:08:48.169562	2026-01-02 14:08:48.169565
33	679000	MARTIYANI (46 Th)	1979-03-10	F	\N	\N	2026-01-03 23:58:50.453223	2026-01-03 23:58:50.453225
34	054574	ESTI RAHAYU (38 Th)	1987-11-01	F	\N	\N	2026-01-04 00:05:59.391335	2026-01-04 00:05:59.391337
35	046685	DIANTI HAJI APRILIA (29 Th)	1996-04-06	F	\N	\N	2026-01-04 00:05:59.578744	2026-01-04 00:05:59.578747
36	066871	PONI TIARA RACHMADANI (29 Th)	1996-02-10	F	\N	\N	2026-01-04 00:05:59.768877	2026-01-04 00:05:59.76888
37	036388	YETTI SUPRAPTI (34 Th)	1991-08-08	F	\N	\N	2026-01-04 00:05:59.969328	2026-01-04 00:05:59.969331
38	057309	DEVI INGANATUL FAUZI (30 Th)	1995-05-18	F	\N	\N	2026-01-04 00:06:00.158939	2026-01-04 00:06:00.158941
39	067611	NIDA NUROTUL HIDAYAH (26 Th)	1999-09-21	F	\N	\N	2026-01-04 00:06:00.343405	2026-01-04 00:06:00.343408
40	038769	TYAS NURCAHYANTI (37 Th)	1988-04-12	F	\N	\N	2026-01-04 00:06:00.53015	2026-01-04 00:06:00.530152
41	026083	RETNO RAHAYU PURWANTI,SE (43 Th)	1982-03-11	F	\N	\N	2026-01-04 00:06:00.727055	2026-01-04 00:06:00.727057
42	038058	HETTY SETYANI (50 Th)	1975-04-01	F	\N	\N	2026-01-04 00:06:00.914843	2026-01-04 00:06:00.914845
43	064686	MISTI QURNIATUN (24 Th)	2001-09-22	F	\N	\N	2026-01-04 00:06:01.099887	2026-01-04 00:06:01.09989
44	068579	SISWATI ADININGSIH (26 Th)	1999-08-17	F	\N	\N	2026-01-04 00:06:01.290537	2026-01-04 00:06:01.29054
45	062032	RAHMA FITRI OCTAVIA (27 Th)	1998-10-05	F	\N	\N	2026-01-04 00:06:01.478096	2026-01-04 00:06:01.478098
46	005623	AWALIA UTI RAHMAWATI (32 Th)	1993-05-13	F	\N	\N	2026-01-04 00:06:01.666531	2026-01-04 00:06:01.666533
47	066442	ALIF NASYAILLA (19 Th)	2006-01-06	F	\N	\N	2026-01-04 00:06:01.856375	2026-01-04 00:06:01.856378
48	068042	DEBY TRIWIJAYANTI (24 Th)	2001-09-18	F	\N	\N	2026-01-04 00:06:02.040643	2026-01-04 00:06:02.040646
49	056548	WARTINI (58 Th)	1967-10-31	F	\N	\N	2026-01-04 00:06:02.226598	2026-01-04 00:06:02.226601
50	012946	APRILIANA DRASTISIANTI (40 Th)	1985-04-29	F	\N	\N	2026-01-04 00:06:02.415371	2026-01-04 00:06:02.415374
51	066775	YANI KUSTIYAH (37 Th)	1988-09-17	F	\N	\N	2026-01-04 00:06:02.601545	2026-01-04 00:06:02.601548
52	033384	SRI HARTATI (40 Th)	1985-01-29	F	\N	\N	2026-01-04 00:06:02.789128	2026-01-04 00:06:02.789131
53	066568	GAYANTRI (25 Th)	2000-07-08	F	\N	\N	2026-01-04 00:06:02.980942	2026-01-04 00:06:02.980944
54	068577	ASRI ALFIANI (23 Th)	2002-06-06	F	\N	\N	2026-01-04 00:06:03.171418	2026-01-04 00:06:03.171421
55	035624	RITA PRILIANI (30 Th)	1995-04-02	F	\N	\N	2026-01-04 00:06:03.356207	2026-01-04 00:06:03.35621
56	068576	JULIA PUTRI UTAMI (26 Th)	1999-07-18	M	\N	\N	2026-01-04 00:06:03.547824	2026-01-04 00:06:03.547826
57	052281	WIWIT KRISWANTI (27 Th)	1998-06-26	F	\N	\N	2026-01-04 00:06:03.739375	2026-01-04 00:06:03.739378
58	068055	DIAN YUFITA SARI (25 Th)	2000-07-04	F	\N	\N	2026-01-04 00:06:03.928443	2026-01-04 00:06:03.928445
59	050568	FAMELA AVIT YOLANDA (30 Th)	1995-06-10	F	\N	\N	2026-01-04 00:06:04.112917	2026-01-04 00:06:04.112919
60	068582	NURKHAYATI (35 Th)	1990-10-24	F	\N	\N	2026-01-04 00:06:04.298576	2026-01-04 00:06:04.298578
61	059966	MELSIANA ANUGRAH SARI (26 Th)	1999-05-07	F	\N	\N	2026-01-04 00:06:04.485307	2026-01-04 00:06:04.48531
62	068116	NASROH (26 Th)	1999-12-07	F	\N	\N	2026-01-04 00:06:04.686032	2026-01-04 00:06:04.686034
63	067789	LELY APRIL LIANAWATI (28 Th)	1997-04-05	F	\N	\N	2026-01-04 00:06:04.872679	2026-01-04 00:06:04.872681
64	068493	NELA NABILATUZ ZAKIYAH (24 Th)	2001-05-24	F	\N	\N	2026-01-04 00:06:05.059971	2026-01-04 00:06:05.059974
65	016782	ANA ROSTIANA ASSYGAF (33 Th)	1992-01-05	F	\N	\N	2026-01-04 00:06:05.249592	2026-01-04 00:06:05.249595
66	066746	MARNI (49 Th)	1976-06-26	F	\N	\N	2026-01-04 00:06:05.442055	2026-01-04 00:06:05.442057
67	042566	LILIS BAETUL HIKMAH (26 Th)	1999-09-18	F	\N	\N	2026-01-04 00:06:05.626505	2026-01-04 00:06:05.626508
68	068571	HANIFAH DWI LESTARI  (28 Th)	1997-06-20	F	\N	\N	2026-01-04 00:06:05.809331	2026-01-04 00:06:05.809333
69	054976	SUNARTI (49 Th)	1976-07-28	F	\N	\N	2026-01-04 00:06:05.996486	2026-01-04 00:06:05.996489
70	032080	AGIL NILA NUR FAFIAH (28 Th)	1997-08-08	F	\N	\N	2026-01-04 00:06:06.18178	2026-01-04 00:06:06.181783
71	060637	HELMI FITRIANA (52 Th)	1973-10-30	F	\N	\N	2026-01-04 00:06:06.368485	2026-01-04 00:06:06.368487
72	068572	ANGGIH KURNIATI (23 Th)	2002-07-15	F	\N	\N	2026-01-04 00:06:06.55762	2026-01-04 00:06:06.557623
73	033641	PRANI AYU MARDIYANI (30 Th)	1995-08-02	F	\N	\N	2026-01-04 00:06:06.746425	2026-01-04 00:06:06.746428
74	068137	SITI ZUYINAH (32 Th)	1993-07-10	F	\N	\N	2026-01-04 00:06:06.936182	2026-01-04 00:06:06.936184
75	068457	ISTIKOMAH (29 Th)	1996-09-19	F	\N	\N	2026-01-04 00:06:07.122332	2026-01-04 00:06:07.122334
76	068082	ASRI DWI SAPUTRI (28 Th)	1997-06-23	F	\N	\N	2026-01-04 00:06:07.309852	2026-01-04 00:06:07.309855
77	001112	WARTI (49 Th)	1976-02-26	F	\N	\N	2026-01-04 00:06:07.49805	2026-01-04 00:06:07.498053
78	066651	SARTIYAH (63 Th)	1962-06-16	F	\N	\N	2026-01-04 00:06:07.685096	2026-01-04 00:06:07.685099
79	068554	OKTI SETYANINGRUM (29 Th)	1996-10-02	F	\N	\N	2026-01-04 00:06:08.061116	2026-01-04 00:06:08.061118
80	055563	DEVI ANGGUN PAMUNGKAS (29 Th)	1995-12-26	F	\N	\N	2026-01-10 01:10:52.148557	2026-01-10 01:10:52.14856
81	062650	DANENDRA KURNIA ABHISEVA (1 Th)	2023-08-04	M	\N	\N	2026-01-10 01:11:09.724673	2026-01-10 01:11:09.724676
\.


--
-- Data for Name: radiology_reports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.radiology_reports (id, accession_number, worklist_id, study_instance_uid, findings, impression, recommendation, radiologist_id, radiologist_name, status, created_at, updated_at, reported_at) FROM stdin;
\.


--
-- Data for Name: studies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.studies (id, study_code, description, modality, body_part, duration_minutes, is_active, created_at) FROM stdin;
1	AUTO-US-20260102140844	THORAX (Dewasa) PKT 1	US	UNKNOWN	30	t	2026-01-02 14:08:44.129138
\.


--
-- Data for Name: study_analysis; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.study_analysis (id, study_instance_uid, status, findings, confidence_score, model_name, model_version, created_at, completed_at) FROM stdin;
1	1.2.840.113619.2.55.3.4271045733.996.1449464144.595	FAILED	{"error": "Study not found in Orthanc"}	0	MONAI DenseNet121	0.1.0-poc	2026-01-02 13:46:56.310475	\N
\.


--
-- Data for Name: study_worklist_links; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.study_worklist_links (id, orthanc_study_id, worklist_id, link_method, confidence_score, linked_by_user_id, notes, created_at) FROM stdin;
1	2	85	AUTO	0.7	\N	\N	2026-01-10 01:23:44.746241
2	7	2	AUTO	0.7	\N	\N	2026-01-10 01:30:22.712399
3	8	3	AUTO	0.7	\N	\N	2026-01-10 01:30:22.726942
4	9	3	AUTO	1	\N	\N	2026-01-10 01:30:22.735749
5	25	5	AUTO	0.7	\N	\N	2026-01-10 01:30:22.880189
6	26	4	AUTO	0.7	\N	\N	2026-01-10 01:30:22.88665
7	33	7	AUTO	0.7	\N	\N	2026-01-10 01:30:22.945299
8	35	8	AUTO	0.7	\N	\N	2026-01-10 01:30:22.964184
9	44	11	AUTO	0.7	\N	\N	2026-01-10 01:30:23.028701
10	49	13	AUTO	0.7	\N	\N	2026-01-10 01:30:23.065126
11	51	14	AUTO	0.7	\N	\N	2026-01-10 01:30:23.078262
12	55	15	AUTO	0.7	\N	\N	2026-01-10 01:30:23.11445
13	56	15	AUTO	1	\N	\N	2026-01-10 01:30:23.119786
14	60	16	AUTO	0.7	\N	\N	2026-01-10 01:30:23.153579
15	71	21	AUTO	0.7	\N	\N	2026-01-10 01:30:23.237701
16	157	22	AUTO	0.7	\N	\N	2026-01-10 01:30:23.729638
17	386	25	AUTO	0.7	\N	\N	2026-01-10 01:30:24.674874
18	438	27	AUTO	0.7	\N	\N	2026-01-10 01:30:24.876413
19	452	28	AUTO	0.7	\N	\N	2026-01-10 01:30:24.932954
20	475	30	AUTO	0.7	\N	\N	2026-01-10 01:30:25.033975
21	481	30	AUTO	1	\N	\N	2026-01-10 01:30:25.052817
22	482	31	AUTO	0.7	\N	\N	2026-01-10 01:30:25.061743
23	492	86	AUTO	0.7	\N	\N	2026-01-10 01:30:25.162706
24	499	32	AUTO	0.7	\N	\N	2026-01-10 01:30:25.1851
25	1244	85	AUTO	1	\N	\N	2026-01-10 01:30:28.32242
26	1398	83	AUTO	0.7	\N	\N	2026-01-10 01:30:29.004023
27	1403	22	AUTO	1	\N	\N	2026-01-10 01:31:29.097758
28	1404	86	AUTO	1	\N	\N	2026-01-10 01:31:29.654051
29	1405	83	AUTO	1	\N	\N	2026-01-10 01:31:31.233416
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, email, password_hash, full_name, role, is_active, created_at, last_login, menu_permissions) FROM stdin;
1	admin	admin@example.com	scrypt:32768:8:1$EshAwDqAExqF9cZd$dbf0815e2ebb26add1be9c4b4881f7b64e3a0c77ed7d839edf1e3a12b71708f7c2aa0c8c88099fcba2c5ffef363df35c3d4c7ebaf599a0d241b7745fd2a84e07	Admin User	admin	t	2026-01-02 13:35:17.103956	2026-01-10 02:49:29.558651	\N
\.


--
-- Data for Name: verified_reports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.verified_reports (id, study_instance_uid, original_report, corrected_report, verified_by_id, created_at) FROM stdin;
\.


--
-- Data for Name: worklists; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.worklists (id, accession_number, patient_id, study_id, scheduled_date, scheduled_time, scheduled_station_ae_title, scheduled_station_name, requested_procedure_id, requested_procedure_description, scheduled_procedure_step_id, scheduled_procedure_step_description, referring_physician, status, worklist_file, sync_status, sync_error, synced_at, barcode_data, created_at, updated_at) FROM stdin;
1	PR202501110001	1	1	2025-01-11	10:33:29	CS04	US	PR202501110001	THORAX (Dewasa) PKT 1	SPSPR202501110001	THORAX (Dewasa) PKT 1	dr. I.M. Reza Brianto, Sp.Rad	SCHEDULED	/worklists/PR202501110001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:44.132034	2026-01-02 14:08:44.138835
5	PR202502240002	5	1	2025-02-24	11:12:26	CS04	US	PR202502240002	THORAX (Anak) PKT 1	SPSPR202502240002	THORAX (Anak) PKT 1	dr. Aisyah Imas Setiawati	SCHEDULED	/worklists/PR202502240002.wl	SYNCED	\N	2026-01-10 01:30:22.879359	\N	2026-01-02 14:08:44.735895	2026-01-10 01:30:22.879871
3	PR202501230001	3	1	2025-01-23	08:08:00	CS04	US	PR202501230001	Elbow Join PKT 2	SPSPR202501230001	Elbow Join PKT 2	dr. Aisyah Imas Setiawati	SCHEDULED	/worklists/PR202501230001.wl	SYNCED	\N	2026-01-10 01:30:22.734472	\N	2026-01-02 14:08:44.401878	2026-01-10 01:30:22.735457
7	PR202503070001	7	1	2025-03-07	10:35:31	CS04	US	PR202503070001	THORAX (Anak) PKT 1	SPSPR202503070001	THORAX (Anak) PKT 1	dr. Tezar Pramana Yudha	SCHEDULED	/worklists/PR202503070001.wl	SYNCED	\N	2026-01-10 01:30:22.944432	\N	2026-01-02 14:08:44.905449	2026-01-10 01:30:22.945074
4	PR202502240003	4	1	2025-02-24	15:42:01	CS04	US	PR202502240003	THORAX (Dewasa) PKT 1	SPSPR202502240003	THORAX (Dewasa) PKT 1	dr. Rumi Sekarsati, Sp. PD	SCHEDULED	/worklists/PR202502240003.wl	SYNCED	\N	2026-01-10 01:30:22.885786	\N	2026-01-02 14:08:44.645436	2026-01-10 01:30:22.886496
6	PR202503070002	6	1	2025-03-07	18:10:32	CS04	US	PR202503070002	Thorak Anak PKT 1	SPSPR202503070002	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202503070002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:44.820171	2026-01-02 14:08:44.823577
8	PR202503080004	8	1	2025-03-08	09:23:32	CS04	US	PR202503080004	THORAX (Anak) PKT 1	SPSPR202503080004	THORAX (Anak) PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202503080004.wl	SYNCED	\N	2026-01-10 01:30:22.963372	\N	2026-01-02 14:08:44.990411	2026-01-10 01:30:22.963981
11	PR202503220003	11	1	2025-03-22	12:13:03	CS04	US	PR202503220003	THORAX (Anak) PKT 1	SPSPR202503220003	THORAX (Anak) PKT 1	dr. Inayatul Edsa Suroya	SCHEDULED	/worklists/PR202503220003.wl	SYNCED	\N	2026-01-10 01:30:23.028065	\N	2026-01-02 14:08:45.323942	2026-01-10 01:30:23.028541
9	PR202503100001	9	1	2025-03-10	08:34:45	CS04	US	PR202503100001	THORAX (Anak) PKT 1	SPSPR202503100001	THORAX (Anak) PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202503100001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.074145	2026-01-02 14:08:45.077772
10	PR202503190001	10	1	2025-03-19	11:50:04	CS04	US	PR202503190001	THORAX (Anak) PKT 1	SPSPR202503190001	THORAX (Anak) PKT 1	dr. Tezar Pramana Yudha	SCHEDULED	/worklists/PR202503190001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.234417	2026-01-02 14:08:45.243135
13	PR202504030001	13	1	2025-04-03	10:25:49	CS04	US	PR202504030001	THORAX (Anak) PKT 1	SPSPR202504030001	THORAX (Anak) PKT 1	dr. Marieta Puspa Regina	SCHEDULED	/worklists/PR202504030001.wl	SYNCED	\N	2026-01-10 01:30:23.064154	\N	2026-01-02 14:08:45.489339	2026-01-10 01:30:23.06488
12	PR202503260003	12	1	2025-03-26	19:12:13	CS04	US	PR202503260003	Thorak Anak PKT 1	SPSPR202503260003	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202503260003.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.405293	2026-01-02 14:08:45.408646
14	PR202504040002	14	1	2025-04-04	10:07:09	CS04	US	PR202504040002	THORAX (Dewasa) PKT 1	SPSPR202504040002	THORAX (Dewasa) PKT 1	dr. Rumi Sekarsati, Sp. PD	SCHEDULED	/worklists/PR202504040002.wl	SYNCED	\N	2026-01-10 01:30:23.077673	\N	2026-01-02 14:08:45.571225	2026-01-10 01:30:23.078108
16	PR202504220001	16	1	2025-04-22	10:36:58	CS04	US	PR202504220001	Thorak Dewasa PKT 1	SPSPR202504220001	Thorak Dewasa PKT 1	dr. Marieta Puspa Regina	SCHEDULED	/worklists/PR202504220001.wl	SYNCED	\N	2026-01-10 01:30:23.152783	\N	2026-01-02 14:08:45.976211	2026-01-10 01:30:23.153409
15	PR202504120001	15	1	2025-04-12	11:22:35	CS04	US	PR202504120001	Pedis PKT 1	SPSPR202504120001	Pedis PKT 1	dr. Tezar Pramana Yudha	SCHEDULED	/worklists/PR202504120001.wl	SYNCED	\N	2026-01-10 01:30:23.119251	\N	2026-01-02 14:08:45.732684	2026-01-10 01:30:23.119637
21	PR202505210001	21	1	2025-05-21	13:05:00	CS04	US	PR202505210001	Thorak Dewasa PKT 1	SPSPR202505210001	Thorak Dewasa PKT 1	dr. Aisyah Imas Setiawati	SCHEDULED	/worklists/PR202505210001.wl	SYNCED	\N	2026-01-10 01:30:23.236917	\N	2026-01-02 14:08:46.63101	2026-01-10 01:30:23.237497
17	PR202504240001	17	1	2025-04-24	08:46:47	CS04	US	PR202504240001	Thorak Anak PKT 1	SPSPR202504240001	Thorak Anak PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202504240001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.066303	2026-01-02 14:08:46.069372
18	PR202505080001	18	1	2025-05-08	08:39:46	CS04	US	PR202505080001	Thorak Dewasa PKT 1	SPSPR202505080001	Thorak Dewasa PKT 1	dr. Aisyah Imas Setiawati	SCHEDULED	/worklists/PR202505080001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.299659	2026-01-02 14:08:46.308237
19	PR202505100001	19	1	2025-05-10	18:45:37	CS04	US	PR202505100001	THORAX (Anak) PKT 1	SPSPR202505100001	THORAX (Anak) PKT 1	dr. Nova Dwi Swadesi	SCHEDULED	/worklists/PR202505100001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.38876	2026-01-02 14:08:46.392513
20	PR202505130001	20	1	2025-05-13	14:35:58	CS04	US	PR202505130001	Thorak Anak PKT 1	SPSPR202505130001	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202505130001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.471945	2026-01-02 14:08:46.47469
25	PR202508010001	25	1	2025-08-01	10:18:40	CS04	US	PR202508010001	Thorak Dewasa PKT 1	SPSPR202508010001	Thorak Dewasa PKT 1	dr. Tezar Pramana Yudha	SCHEDULED	/worklists/PR202508010001.wl	SYNCED	\N	2026-01-10 01:30:24.674187	\N	2026-01-02 14:08:47.502903	2026-01-10 01:30:24.674717
23	PR202506270001	23	1	2025-06-27	20:31:22	CS04	US	PR202506270001	Thorak Anak PKT 1	SPSPR202506270001	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202506270001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.0348	2026-01-02 14:08:47.037733
24	PR202507160002	24	1	2025-07-16	17:13:12	CS04	US	PR202507160002	THORAX (Anak) PKT 1	SPSPR202507160002	THORAX (Anak) PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202507160002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.193217	2026-01-02 14:08:47.20176
27	PR202508080002	27	1	2025-08-08	08:35:57	CS04	US	PR202508080002	Thorak Anak PKT 1	SPSPR202508080002	Thorak Anak PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202508080002.wl	SYNCED	\N	2026-01-10 01:30:24.87581	\N	2026-01-02 14:08:47.673318	2026-01-10 01:30:24.876253
26	PR202508070001	26	1	2025-08-07	13:54:05	CS04	US	PR202508070001	THORAX (Dewasa) PKT 1	SPSPR202508070001	THORAX (Dewasa) PKT 1	dr. Elisabet Ratri Pangestuti, Sp.PD	SCHEDULED	/worklists/PR202508070001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.591297	2026-01-02 14:08:47.594332
31	PR202508160001	31	1	2025-08-16	12:57:18	CS04	US	PR202508160001	Thorak Dewasa PKT 1	SPSPR202508160001	Thorak Dewasa PKT 1	dr. Elisabet Ratri Pangestuti, Sp.PD	SCHEDULED	/worklists/PR202508160001.wl	SYNCED	\N	2026-01-10 01:30:25.061189	\N	2026-01-02 14:08:48.089024	2026-01-10 01:30:25.061593
30	PR202508150001	30	1	2025-08-15	11:36:30	CS04	US	PR202508150001	MANUS PKT 1	SPSPR202508150001	MANUS PKT 1	dr. Marieta Puspa Regina	SCHEDULED	/worklists/PR202508150001.wl	SYNCED	\N	2026-01-10 01:30:25.052288	\N	2026-01-02 14:08:48.005607	2026-01-10 01:30:25.05267
29	PR202508130002	29	1	2025-08-13	18:37:52	CS04	US	PR202508130002	THORAX (Anak) PKT 1	SPSPR202508130002	THORAX (Anak) PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202508130002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.921813	2026-01-02 14:08:47.925087
22	PR202506210002	22	1	2025-06-21	10:42:19	CS04	US	PR202506210002	Thorak Anak PKT 1	SPSPR202506210002	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202506210002.wl	SYNCED	\N	2026-01-10 01:31:29.097092	\N	2026-01-02 14:08:46.944879	2026-01-10 01:31:29.097596
2	PR202501220001	2	1	2025-01-22	13:21:07	CS04	US	PR202501220001	Thorak Anak PKT 1	SPSPR202501220001	Thorak Anak PKT 1	dr. I.M. Reza Brianto, Sp.Rad	SCHEDULED	/worklists/PR202501220001.wl	SYNCED	\N	2026-01-10 01:30:22.710573	\N	2026-01-02 14:08:44.314826	2026-01-10 01:30:22.711852
33	PR202601030001	33	1	2026-01-03	23:58:50	USG-STATION	US	PR202601030001	Permintaan USG	SPSPR202601030001	Permintaan USG	D0000004	SCHEDULED	/worklists/PR202601030001.wl	PENDING	\N	\N	\N	2026-01-03 23:58:50.4601	2026-01-03 23:58:50.464437
34	USG202601040001	33	1	2026-01-04	00:05:44	USG-STATION	US	USG202601040001	Permintaan USG	SPSUSG202601040001	Permintaan USG	D0000004	SCHEDULED	/worklists/USG202601040001.wl	PENDING	\N	\N	\N	2026-01-04 00:05:44.490029	2026-01-04 00:05:44.494223
35	USG202601040002	33	1	2026-01-04	00:05:59	USG-STATION	US	USG202601040002	Permintaan USG	SPSUSG202601040002	Permintaan USG	D0000004	SCHEDULED	/worklists/USG202601040002.wl	PENDING	\N	\N	\N	2026-01-04 00:05:59.199648	2026-01-04 00:05:59.203665
36	USG202601040003	34	1	2026-01-04	00:05:59	USG-STATION	US	USG202601040003	Permintaan USG	SPSUSG202601040003	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040003.wl	PENDING	\N	\N	\N	2026-01-04 00:05:59.393167	2026-01-04 00:05:59.397169
37	USG202601040004	35	1	2026-01-04	00:05:59	USG-STATION	US	USG202601040004	Permintaan USG	SPSUSG202601040004	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040004.wl	PENDING	\N	\N	\N	2026-01-04 00:05:59.580498	2026-01-04 00:05:59.584136
38	USG202601040005	36	1	2026-01-04	00:05:59	USG-STATION	US	USG202601040005	Permintaan USG	SPSUSG202601040005	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040005.wl	PENDING	\N	\N	\N	2026-01-04 00:05:59.77052	2026-01-04 00:05:59.778798
39	USG202601040006	37	1	2026-01-04	00:05:59	USG-STATION	US	USG202601040006	Permintaan USG	SPSUSG202601040006	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040006.wl	PENDING	\N	\N	\N	2026-01-04 00:05:59.971314	2026-01-04 00:05:59.97571
40	USG202601040007	38	1	2026-01-04	00:06:00	USG-STATION	US	USG202601040007	Permintaan USG	SPSUSG202601040007	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040007.wl	PENDING	\N	\N	\N	2026-01-04 00:06:00.160436	2026-01-04 00:06:00.163733
41	USG202601040008	39	1	2026-01-04	00:06:00	USG-STATION	US	USG202601040008	Permintaan USG	SPSUSG202601040008	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040008.wl	PENDING	\N	\N	\N	2026-01-04 00:06:00.345018	2026-01-04 00:06:00.348589
42	USG202601040009	40	1	2026-01-04	00:06:00	USG-STATION	US	USG202601040009	Permintaan USG	SPSUSG202601040009	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040009.wl	PENDING	\N	\N	\N	2026-01-04 00:06:00.531526	2026-01-04 00:06:00.534627
43	USG202601040010	41	1	2026-01-04	00:06:00	USG-STATION	US	USG202601040010	Permintaan USG	SPSUSG202601040010	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040010.wl	PENDING	\N	\N	\N	2026-01-04 00:06:00.728646	2026-01-04 00:06:00.732329
44	USG202601040011	42	1	2026-01-04	00:06:00	USG-STATION	US	USG202601040011	Permintaan USG	SPSUSG202601040011	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040011.wl	PENDING	\N	\N	\N	2026-01-04 00:06:00.916813	2026-01-04 00:06:00.9208
45	USG202601040012	43	1	2026-01-04	00:06:01	USG-STATION	US	USG202601040012	Permintaan USG	SPSUSG202601040012	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040012.wl	PENDING	\N	\N	\N	2026-01-04 00:06:01.101653	2026-01-04 00:06:01.105645
46	USG202601040013	44	1	2026-01-04	00:06:01	USG-STATION	US	USG202601040013	Permintaan USG	SPSUSG202601040013	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040013.wl	PENDING	\N	\N	\N	2026-01-04 00:06:01.29224	2026-01-04 00:06:01.296273
47	USG202601040014	45	1	2026-01-04	00:06:01	USG-STATION	US	USG202601040014	Permintaan USG	SPSUSG202601040014	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040014.wl	PENDING	\N	\N	\N	2026-01-04 00:06:01.479539	2026-01-04 00:06:01.483778
48	USG202601040015	46	1	2026-01-04	00:06:01	USG-STATION	US	USG202601040015	Permintaan USG	SPSUSG202601040015	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040015.wl	PENDING	\N	\N	\N	2026-01-04 00:06:01.668205	2026-01-04 00:06:01.671571
49	USG202601040016	47	1	2026-01-04	00:06:01	USG-STATION	US	USG202601040016	Permintaan USG	SPSUSG202601040016	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040016.wl	PENDING	\N	\N	\N	2026-01-04 00:06:01.858681	2026-01-04 00:06:01.861865
50	USG202601040017	48	1	2026-01-04	00:06:01	USG-STATION	US	USG202601040017	Permintaan USG	SPSUSG202601040017	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040017.wl	PENDING	\N	\N	\N	2026-01-04 00:06:02.042567	2026-01-04 00:06:02.046132
51	USG202601040018	49	1	2026-01-04	00:06:02	USG-STATION	US	USG202601040018	Permintaan USG	SPSUSG202601040018	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040018.wl	PENDING	\N	\N	\N	2026-01-04 00:06:02.228382	2026-01-04 00:06:02.231396
52	USG202601040019	50	1	2026-01-04	00:06:02	USG-STATION	US	USG202601040019	Permintaan USG	SPSUSG202601040019	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040019.wl	PENDING	\N	\N	\N	2026-01-04 00:06:02.417183	2026-01-04 00:06:02.421159
53	USG202601040020	51	1	2026-01-04	00:06:02	USG-STATION	US	USG202601040020	Permintaan USG	SPSUSG202601040020	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040020.wl	PENDING	\N	\N	\N	2026-01-04 00:06:02.603352	2026-01-04 00:06:02.608391
54	USG202601040021	52	1	2026-01-04	00:06:02	USG-STATION	US	USG202601040021	Permintaan USG	SPSUSG202601040021	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040021.wl	PENDING	\N	\N	\N	2026-01-04 00:06:02.791587	2026-01-04 00:06:02.795893
55	USG202601040022	53	1	2026-01-04	00:06:02	USG-STATION	US	USG202601040022	Permintaan USG	SPSUSG202601040022	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040022.wl	PENDING	\N	\N	\N	2026-01-04 00:06:02.982648	2026-01-04 00:06:02.987048
56	USG202601040023	54	1	2026-01-04	00:06:03	USG-STATION	US	USG202601040023	Permintaan USG	SPSUSG202601040023	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040023.wl	PENDING	\N	\N	\N	2026-01-04 00:06:03.173138	2026-01-04 00:06:03.176087
57	USG202601040024	55	1	2026-01-04	00:06:03	USG-STATION	US	USG202601040024	Permintaan USG	SPSUSG202601040024	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040024.wl	PENDING	\N	\N	\N	2026-01-04 00:06:03.358715	2026-01-04 00:06:03.362027
58	USG202601040025	56	1	2026-01-04	00:06:03	USG-STATION	US	USG202601040025	Permintaan USG	SPSUSG202601040025	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040025.wl	PENDING	\N	\N	\N	2026-01-04 00:06:03.549486	2026-01-04 00:06:03.552822
59	USG202601040026	57	1	2026-01-04	00:06:03	USG-STATION	US	USG202601040026	Permintaan USG	SPSUSG202601040026	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040026.wl	PENDING	\N	\N	\N	2026-01-04 00:06:03.74122	2026-01-04 00:06:03.744929
60	USG202601040027	58	1	2026-01-04	00:06:03	USG-STATION	US	USG202601040027	Permintaan USG	SPSUSG202601040027	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040027.wl	PENDING	\N	\N	\N	2026-01-04 00:06:03.929968	2026-01-04 00:06:03.932881
61	USG202601040028	59	1	2026-01-04	00:06:04	USG-STATION	US	USG202601040028	Permintaan USG	SPSUSG202601040028	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040028.wl	PENDING	\N	\N	\N	2026-01-04 00:06:04.11438	2026-01-04 00:06:04.117056
62	USG202601040029	60	1	2026-01-04	00:06:04	USG-STATION	US	USG202601040029	Permintaan USG	SPSUSG202601040029	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040029.wl	PENDING	\N	\N	\N	2026-01-04 00:06:04.300329	2026-01-04 00:06:04.304478
63	USG202601040030	61	1	2026-01-04	00:06:04	USG-STATION	US	USG202601040030	Permintaan USG	SPSUSG202601040030	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040030.wl	PENDING	\N	\N	\N	2026-01-04 00:06:04.486723	2026-01-04 00:06:04.49126
64	USG202601040031	62	1	2026-01-04	00:06:04	USG-STATION	US	USG202601040031	Permintaan USG	SPSUSG202601040031	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040031.wl	PENDING	\N	\N	\N	2026-01-04 00:06:04.688218	2026-01-04 00:06:04.69294
65	USG202601040032	63	1	2026-01-04	00:06:04	USG-STATION	US	USG202601040032	Permintaan USG	SPSUSG202601040032	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040032.wl	PENDING	\N	\N	\N	2026-01-04 00:06:04.87441	2026-01-04 00:06:04.877771
66	USG202601040033	64	1	2026-01-04	00:06:04	USG-STATION	US	USG202601040033	Permintaan USG	SPSUSG202601040033	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040033.wl	PENDING	\N	\N	\N	2026-01-04 00:06:05.061676	2026-01-04 00:06:05.064514
67	USG202601040034	65	1	2026-01-04	00:06:05	USG-STATION	US	USG202601040034	Permintaan USG	SPSUSG202601040034	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040034.wl	PENDING	\N	\N	\N	2026-01-04 00:06:05.251284	2026-01-04 00:06:05.259472
68	USG202601040035	66	1	2026-01-04	00:06:05	USG-STATION	US	USG202601040035	Permintaan USG	SPSUSG202601040035	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040035.wl	PENDING	\N	\N	\N	2026-01-04 00:06:05.443393	2026-01-04 00:06:05.44751
69	USG202601040036	67	1	2026-01-04	00:06:05	USG-STATION	US	USG202601040036	Permintaan USG	SPSUSG202601040036	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040036.wl	PENDING	\N	\N	\N	2026-01-04 00:06:05.628292	2026-01-04 00:06:05.631862
70	USG202601040037	68	1	2026-01-04	00:06:05	USG-STATION	US	USG202601040037	Permintaan USG	SPSUSG202601040037	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040037.wl	PENDING	\N	\N	\N	2026-01-04 00:06:05.811113	2026-01-04 00:06:05.814395
71	USG202601040038	69	1	2026-01-04	00:06:05	USG-STATION	US	USG202601040038	Permintaan USG	SPSUSG202601040038	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040038.wl	PENDING	\N	\N	\N	2026-01-04 00:06:05.99852	2026-01-04 00:06:06.001893
72	USG202601040039	70	1	2026-01-04	00:06:06	USG-STATION	US	USG202601040039	Permintaan USG	SPSUSG202601040039	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040039.wl	PENDING	\N	\N	\N	2026-01-04 00:06:06.183358	2026-01-04 00:06:06.185971
73	USG202601040040	71	1	2026-01-04	00:06:06	USG-STATION	US	USG202601040040	Permintaan USG	SPSUSG202601040040	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040040.wl	PENDING	\N	\N	\N	2026-01-04 00:06:06.370181	2026-01-04 00:06:06.374995
74	USG202601040041	72	1	2026-01-04	00:06:06	USG-STATION	US	USG202601040041	Permintaan USG	SPSUSG202601040041	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040041.wl	PENDING	\N	\N	\N	2026-01-04 00:06:06.558997	2026-01-04 00:06:06.563236
75	USG202601040042	73	1	2026-01-04	00:06:06	USG-STATION	US	USG202601040042	Permintaan USG	SPSUSG202601040042	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040042.wl	PENDING	\N	\N	\N	2026-01-04 00:06:06.748336	2026-01-04 00:06:06.757498
76	USG202601040043	74	1	2026-01-04	00:06:06	USG-STATION	US	USG202601040043	Permintaan USG	SPSUSG202601040043	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040043.wl	PENDING	\N	\N	\N	2026-01-04 00:06:06.937912	2026-01-04 00:06:06.940937
77	USG202601040044	75	1	2026-01-04	00:06:07	USG-STATION	US	USG202601040044	Permintaan USG	SPSUSG202601040044	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040044.wl	PENDING	\N	\N	\N	2026-01-04 00:06:07.125065	2026-01-04 00:06:07.128084
78	USG202601040045	76	1	2026-01-04	00:06:07	USG-STATION	US	USG202601040045	Permintaan USG	SPSUSG202601040045	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040045.wl	PENDING	\N	\N	\N	2026-01-04 00:06:07.311288	2026-01-04 00:06:07.314349
79	USG202601040046	77	1	2026-01-04	00:06:07	USG-STATION	US	USG202601040046	Permintaan USG	SPSUSG202601040046	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040046.wl	PENDING	\N	\N	\N	2026-01-04 00:06:07.49958	2026-01-04 00:06:07.503962
80	USG202601040047	78	1	2026-01-04	00:06:07	USG-STATION	US	USG202601040047	Permintaan USG	SPSUSG202601040047	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040047.wl	PENDING	\N	\N	\N	2026-01-04 00:06:07.686617	2026-01-04 00:06:07.690112
81	USG202601040048	37	1	2026-01-04	00:06:07	USG-STATION	US	USG202601040048	Permintaan USG	SPSUSG202601040048	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040048.wl	PENDING	\N	\N	\N	2026-01-04 00:06:07.874178	2026-01-04 00:06:07.877928
82	USG202601040049	79	1	2026-01-04	00:06:07	USG-STATION	US	USG202601040049	Permintaan USG	SPSUSG202601040049	Permintaan USG	d012	SCHEDULED	/worklists/USG202601040049.wl	PENDING	\N	\N	\N	2026-01-04 00:06:08.062712	2026-01-04 00:06:08.065875
84	USG202512290104	43	1	2025-12-29	00:28:18	USG-STATION	US	USG202512290104	Permintaan USG	SPSUSG202512290104	Permintaan USG	d012	SCHEDULED	/worklists/USG202512290104.wl	PENDING	\N	\N	\N	2026-01-04 00:28:18.207196	2026-01-04 00:28:18.210331
87	USG202507180038	80	1	2025-07-18	01:11:03	USG-STATION	US	USG202507180038	Permintaan USG	SPSUSG202507180038	Permintaan USG	d012	SCHEDULED	/worklists/USG202507180038.wl	PENDING	\N	\N	\N	2026-01-10 01:11:03.873209	2026-01-10 01:11:03.876096
88	USG202504210028	80	1	2025-04-21	01:11:07	USG-STATION	US	USG202504210028	Permintaan USG	SPSUSG202504210028	Permintaan USG	d012	SCHEDULED	/worklists/USG202504210028.wl	PENDING	\N	\N	\N	2026-01-10 01:11:07.080321	2026-01-10 01:11:07.082859
89	USG202409150002	81	1	2024-09-15	01:11:09	USG-STATION	US	USG202409150002	Permintaan USG	SPSUSG202409150002	Permintaan USG	d001	SCHEDULED	/worklists/USG202409150002.wl	PENDING	\N	\N	\N	2026-01-10 01:11:09.72627	2026-01-10 01:11:09.728986
28	PR202508110004	28	1	2025-08-11	11:01:21	CS04	US	PR202508110004	THORAX (Anak) PKT 1	SPSPR202508110004	THORAX (Anak) PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202508110004.wl	SYNCED	\N	2026-01-10 01:30:24.93213	\N	2026-01-02 14:08:47.83233	2026-01-10 01:30:24.932711
32	PR202508190002	32	1	2025-08-19	09:00:31	CS04	US	PR202508190002	Thorak Anak PKT 1	SPSPR202508190002	Thorak Anak PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202508190002.wl	SYNCED	\N	2026-01-10 01:30:25.184406	\N	2026-01-02 14:08:48.171424	2026-01-10 01:30:25.184882
85	USG202512100072	80	1	2025-12-10	01:10:52	USG-STATION	US	USG202512100072	Permintaan USG	SPSUSG202512100072	Permintaan USG	d012	SCHEDULED	/worklists/USG202512100072.wl	SYNCED	\N	2026-01-10 01:30:28.321825	\N	2026-01-10 01:10:52.152688	2026-01-10 01:30:28.322261
86	USG202508190040	80	1	2025-08-19	01:11:00	USG-STATION	US	USG202508190040	Permintaan USG	SPSUSG202508190040	Permintaan USG	d012	SCHEDULED	/worklists/USG202508190040.wl	SYNCED	\N	2026-01-10 01:31:29.653364	\N	2026-01-10 01:11:00.961706	2026-01-10 01:31:29.653881
83	USG202601010006	33	1	2026-01-01	00:28:13	USG-STATION	US	USG202601010006	Permintaan USG	SPSUSG202601010006	Permintaan USG	D0000004	SCHEDULED	/worklists/USG202601010006.wl	SYNCED	\N	2026-01-10 01:31:31.232704	\N	2026-01-04 00:28:13.525695	2026-01-10 01:31:31.233228
\.


--
-- Name: dicom_modalities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dicom_modalities_id_seq', 1, true);


--
-- Name: modalities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.modalities_id_seq', 1, false);


--
-- Name: orthanc_studies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orthanc_studies_id_seq', 1405, true);


--
-- Name: patients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.patients_id_seq', 81, true);


--
-- Name: radiology_reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.radiology_reports_id_seq', 1, false);


--
-- Name: studies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.studies_id_seq', 1, true);


--
-- Name: study_analysis_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.study_analysis_id_seq', 1, true);


--
-- Name: study_worklist_links_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.study_worklist_links_id_seq', 29, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- Name: verified_reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.verified_reports_id_seq', 1, false);


--
-- Name: worklists_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.worklists_id_seq', 89, true);


--
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- Name: dicom_modalities dicom_modalities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dicom_modalities
    ADD CONSTRAINT dicom_modalities_pkey PRIMARY KEY (id);


--
-- Name: modalities modalities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modalities
    ADD CONSTRAINT modalities_pkey PRIMARY KEY (id);


--
-- Name: orthanc_studies orthanc_studies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orthanc_studies
    ADD CONSTRAINT orthanc_studies_pkey PRIMARY KEY (id);


--
-- Name: patients patients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patients
    ADD CONSTRAINT patients_pkey PRIMARY KEY (id);


--
-- Name: radiology_reports radiology_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.radiology_reports
    ADD CONSTRAINT radiology_reports_pkey PRIMARY KEY (id);


--
-- Name: studies studies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.studies
    ADD CONSTRAINT studies_pkey PRIMARY KEY (id);


--
-- Name: study_analysis study_analysis_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.study_analysis
    ADD CONSTRAINT study_analysis_pkey PRIMARY KEY (id);


--
-- Name: study_worklist_links study_worklist_links_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.study_worklist_links
    ADD CONSTRAINT study_worklist_links_pkey PRIMARY KEY (id);


--
-- Name: study_worklist_links unique_study_worklist; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.study_worklist_links
    ADD CONSTRAINT unique_study_worklist UNIQUE (orthanc_study_id, worklist_id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: verified_reports verified_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.verified_reports
    ADD CONSTRAINT verified_reports_pkey PRIMARY KEY (id);


--
-- Name: worklists worklists_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.worklists
    ADD CONSTRAINT worklists_pkey PRIMARY KEY (id);


--
-- Name: ix_dicom_modalities_aet; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_dicom_modalities_aet ON public.dicom_modalities USING btree (aet);


--
-- Name: ix_modalities_ae_title; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_modalities_ae_title ON public.modalities USING btree (ae_title);


--
-- Name: ix_orthanc_studies_accession_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_orthanc_studies_accession_number ON public.orthanc_studies USING btree (accession_number);


--
-- Name: ix_orthanc_studies_match_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_orthanc_studies_match_status ON public.orthanc_studies USING btree (match_status);


--
-- Name: ix_orthanc_studies_modality; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_orthanc_studies_modality ON public.orthanc_studies USING btree (modality);


--
-- Name: ix_orthanc_studies_orthanc_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_orthanc_studies_orthanc_id ON public.orthanc_studies USING btree (orthanc_id);


--
-- Name: ix_orthanc_studies_patient_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_orthanc_studies_patient_id ON public.orthanc_studies USING btree (patient_id);


--
-- Name: ix_orthanc_studies_received_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_orthanc_studies_received_at ON public.orthanc_studies USING btree (received_at);


--
-- Name: ix_orthanc_studies_study_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_orthanc_studies_study_date ON public.orthanc_studies USING btree (study_date);


--
-- Name: ix_orthanc_studies_study_instance_uid; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_orthanc_studies_study_instance_uid ON public.orthanc_studies USING btree (study_instance_uid);


--
-- Name: ix_patients_patient_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_patients_patient_id ON public.patients USING btree (patient_id);


--
-- Name: ix_radiology_reports_accession_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_radiology_reports_accession_number ON public.radiology_reports USING btree (accession_number);


--
-- Name: ix_radiology_reports_study_instance_uid; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_radiology_reports_study_instance_uid ON public.radiology_reports USING btree (study_instance_uid);


--
-- Name: ix_studies_study_code; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_studies_study_code ON public.studies USING btree (study_code);


--
-- Name: ix_study_analysis_study_instance_uid; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_study_analysis_study_instance_uid ON public.study_analysis USING btree (study_instance_uid);


--
-- Name: ix_study_worklist_links_orthanc_study_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_study_worklist_links_orthanc_study_id ON public.study_worklist_links USING btree (orthanc_study_id);


--
-- Name: ix_study_worklist_links_worklist_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_study_worklist_links_worklist_id ON public.study_worklist_links USING btree (worklist_id);


--
-- Name: ix_users_username; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_users_username ON public.users USING btree (username);


--
-- Name: ix_verified_reports_study_instance_uid; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_verified_reports_study_instance_uid ON public.verified_reports USING btree (study_instance_uid);


--
-- Name: ix_worklists_accession_number; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_worklists_accession_number ON public.worklists USING btree (accession_number);


--
-- Name: radiology_reports radiology_reports_radiologist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.radiology_reports
    ADD CONSTRAINT radiology_reports_radiologist_id_fkey FOREIGN KEY (radiologist_id) REFERENCES public.users(id);


--
-- Name: radiology_reports radiology_reports_worklist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.radiology_reports
    ADD CONSTRAINT radiology_reports_worklist_id_fkey FOREIGN KEY (worklist_id) REFERENCES public.worklists(id);


--
-- Name: study_analysis study_analysis_study_instance_uid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.study_analysis
    ADD CONSTRAINT study_analysis_study_instance_uid_fkey FOREIGN KEY (study_instance_uid) REFERENCES public.orthanc_studies(study_instance_uid);


--
-- Name: study_worklist_links study_worklist_links_linked_by_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.study_worklist_links
    ADD CONSTRAINT study_worklist_links_linked_by_user_id_fkey FOREIGN KEY (linked_by_user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: study_worklist_links study_worklist_links_orthanc_study_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.study_worklist_links
    ADD CONSTRAINT study_worklist_links_orthanc_study_id_fkey FOREIGN KEY (orthanc_study_id) REFERENCES public.orthanc_studies(id) ON DELETE CASCADE;


--
-- Name: study_worklist_links study_worklist_links_worklist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.study_worklist_links
    ADD CONSTRAINT study_worklist_links_worklist_id_fkey FOREIGN KEY (worklist_id) REFERENCES public.worklists(id) ON DELETE CASCADE;


--
-- Name: verified_reports verified_reports_study_instance_uid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.verified_reports
    ADD CONSTRAINT verified_reports_study_instance_uid_fkey FOREIGN KEY (study_instance_uid) REFERENCES public.orthanc_studies(study_instance_uid);


--
-- Name: verified_reports verified_reports_verified_by_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.verified_reports
    ADD CONSTRAINT verified_reports_verified_by_id_fkey FOREIGN KEY (verified_by_id) REFERENCES public.users(id);


--
-- Name: worklists worklists_patient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.worklists
    ADD CONSTRAINT worklists_patient_id_fkey FOREIGN KEY (patient_id) REFERENCES public.patients(id);


--
-- Name: worklists worklists_study_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.worklists
    ADD CONSTRAINT worklists_study_id_fkey FOREIGN KEY (study_id) REFERENCES public.studies(id);


--
-- PostgreSQL database dump complete
--

\unrestrict gG3lwliPkbdcBRU0qTUVVdDO3aYsE8rayOXtNh8JnxUUs61EzZO4KGPJE18g8ZA

