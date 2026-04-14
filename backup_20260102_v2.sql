--
-- PostgreSQL database dump
--

\restrict Kaw12F63gASZbeM4Xu7b1UyjzHgb0fPN4OPGY9ZpmsZHdv7z3q29arhT7bfT488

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
    last_login timestamp without time zone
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
0f047634d9c4
\.


--
-- Data for Name: dicom_modalities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dicom_modalities (id, aet, name, host, port, description, is_active, created_at, updated_at) FROM stdin;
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
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, email, password_hash, full_name, role, is_active, created_at, last_login) FROM stdin;
1	admin	admin@example.com	scrypt:32768:8:1$EshAwDqAExqF9cZd$dbf0815e2ebb26add1be9c4b4881f7b64e3a0c77ed7d839edf1e3a12b71708f7c2aa0c8c88099fcba2c5ffef363df35c3d4c7ebaf599a0d241b7745fd2a84e07	Admin User	admin	t	2026-01-02 13:35:17.103956	2026-01-02 13:38:22.93471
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
2	PR202501220001	2	1	2025-01-22	13:21:07	CS04	US	PR202501220001	Thorak Anak PKT 1	SPSPR202501220001	Thorak Anak PKT 1	dr. I.M. Reza Brianto, Sp.Rad	SCHEDULED	/worklists/PR202501220001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:44.314826	2026-01-02 14:08:44.320037
3	PR202501230001	3	1	2025-01-23	08:08:00	CS04	US	PR202501230001	Elbow Join PKT 2	SPSPR202501230001	Elbow Join PKT 2	dr. Aisyah Imas Setiawati	SCHEDULED	/worklists/PR202501230001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:44.401878	2026-01-02 14:08:44.405073
4	PR202502240003	4	1	2025-02-24	15:42:01	CS04	US	PR202502240003	THORAX (Dewasa) PKT 1	SPSPR202502240003	THORAX (Dewasa) PKT 1	dr. Rumi Sekarsati, Sp. PD	SCHEDULED	/worklists/PR202502240003.wl	PENDING	\N	\N	\N	2026-01-02 14:08:44.645436	2026-01-02 14:08:44.654091
5	PR202502240002	5	1	2025-02-24	11:12:26	CS04	US	PR202502240002	THORAX (Anak) PKT 1	SPSPR202502240002	THORAX (Anak) PKT 1	dr. Aisyah Imas Setiawati	SCHEDULED	/worklists/PR202502240002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:44.735895	2026-01-02 14:08:44.73946
6	PR202503070002	6	1	2025-03-07	18:10:32	CS04	US	PR202503070002	Thorak Anak PKT 1	SPSPR202503070002	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202503070002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:44.820171	2026-01-02 14:08:44.823577
7	PR202503070001	7	1	2025-03-07	10:35:31	CS04	US	PR202503070001	THORAX (Anak) PKT 1	SPSPR202503070001	THORAX (Anak) PKT 1	dr. Tezar Pramana Yudha	SCHEDULED	/worklists/PR202503070001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:44.905449	2026-01-02 14:08:44.908814
8	PR202503080004	8	1	2025-03-08	09:23:32	CS04	US	PR202503080004	THORAX (Anak) PKT 1	SPSPR202503080004	THORAX (Anak) PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202503080004.wl	PENDING	\N	\N	\N	2026-01-02 14:08:44.990411	2026-01-02 14:08:44.993564
9	PR202503100001	9	1	2025-03-10	08:34:45	CS04	US	PR202503100001	THORAX (Anak) PKT 1	SPSPR202503100001	THORAX (Anak) PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202503100001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.074145	2026-01-02 14:08:45.077772
10	PR202503190001	10	1	2025-03-19	11:50:04	CS04	US	PR202503190001	THORAX (Anak) PKT 1	SPSPR202503190001	THORAX (Anak) PKT 1	dr. Tezar Pramana Yudha	SCHEDULED	/worklists/PR202503190001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.234417	2026-01-02 14:08:45.243135
11	PR202503220003	11	1	2025-03-22	12:13:03	CS04	US	PR202503220003	THORAX (Anak) PKT 1	SPSPR202503220003	THORAX (Anak) PKT 1	dr. Inayatul Edsa Suroya	SCHEDULED	/worklists/PR202503220003.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.323942	2026-01-02 14:08:45.327014
12	PR202503260003	12	1	2025-03-26	19:12:13	CS04	US	PR202503260003	Thorak Anak PKT 1	SPSPR202503260003	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202503260003.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.405293	2026-01-02 14:08:45.408646
13	PR202504030001	13	1	2025-04-03	10:25:49	CS04	US	PR202504030001	THORAX (Anak) PKT 1	SPSPR202504030001	THORAX (Anak) PKT 1	dr. Marieta Puspa Regina	SCHEDULED	/worklists/PR202504030001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.489339	2026-01-02 14:08:45.49217
14	PR202504040002	14	1	2025-04-04	10:07:09	CS04	US	PR202504040002	THORAX (Dewasa) PKT 1	SPSPR202504040002	THORAX (Dewasa) PKT 1	dr. Rumi Sekarsati, Sp. PD	SCHEDULED	/worklists/PR202504040002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.571225	2026-01-02 14:08:45.57458
15	PR202504120001	15	1	2025-04-12	11:22:35	CS04	US	PR202504120001	Pedis PKT 1	SPSPR202504120001	Pedis PKT 1	dr. Tezar Pramana Yudha	SCHEDULED	/worklists/PR202504120001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.732684	2026-01-02 14:08:45.741774
16	PR202504220001	16	1	2025-04-22	10:36:58	CS04	US	PR202504220001	Thorak Dewasa PKT 1	SPSPR202504220001	Thorak Dewasa PKT 1	dr. Marieta Puspa Regina	SCHEDULED	/worklists/PR202504220001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:45.976211	2026-01-02 14:08:45.985438
17	PR202504240001	17	1	2025-04-24	08:46:47	CS04	US	PR202504240001	Thorak Anak PKT 1	SPSPR202504240001	Thorak Anak PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202504240001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.066303	2026-01-02 14:08:46.069372
18	PR202505080001	18	1	2025-05-08	08:39:46	CS04	US	PR202505080001	Thorak Dewasa PKT 1	SPSPR202505080001	Thorak Dewasa PKT 1	dr. Aisyah Imas Setiawati	SCHEDULED	/worklists/PR202505080001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.299659	2026-01-02 14:08:46.308237
19	PR202505100001	19	1	2025-05-10	18:45:37	CS04	US	PR202505100001	THORAX (Anak) PKT 1	SPSPR202505100001	THORAX (Anak) PKT 1	dr. Nova Dwi Swadesi	SCHEDULED	/worklists/PR202505100001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.38876	2026-01-02 14:08:46.392513
20	PR202505130001	20	1	2025-05-13	14:35:58	CS04	US	PR202505130001	Thorak Anak PKT 1	SPSPR202505130001	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202505130001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.471945	2026-01-02 14:08:46.47469
21	PR202505210001	21	1	2025-05-21	13:05:00	CS04	US	PR202505210001	Thorak Dewasa PKT 1	SPSPR202505210001	Thorak Dewasa PKT 1	dr. Aisyah Imas Setiawati	SCHEDULED	/worklists/PR202505210001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.63101	2026-01-02 14:08:46.639405
22	PR202506210002	22	1	2025-06-21	10:42:19	CS04	US	PR202506210002	Thorak Anak PKT 1	SPSPR202506210002	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202506210002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:46.944879	2026-01-02 14:08:46.953904
23	PR202506270001	23	1	2025-06-27	20:31:22	CS04	US	PR202506270001	Thorak Anak PKT 1	SPSPR202506270001	Thorak Anak PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202506270001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.0348	2026-01-02 14:08:47.037733
24	PR202507160002	24	1	2025-07-16	17:13:12	CS04	US	PR202507160002	THORAX (Anak) PKT 1	SPSPR202507160002	THORAX (Anak) PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202507160002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.193217	2026-01-02 14:08:47.20176
25	PR202508010001	25	1	2025-08-01	10:18:40	CS04	US	PR202508010001	Thorak Dewasa PKT 1	SPSPR202508010001	Thorak Dewasa PKT 1	dr. Tezar Pramana Yudha	SCHEDULED	/worklists/PR202508010001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.502903	2026-01-02 14:08:47.512039
26	PR202508070001	26	1	2025-08-07	13:54:05	CS04	US	PR202508070001	THORAX (Dewasa) PKT 1	SPSPR202508070001	THORAX (Dewasa) PKT 1	dr. Elisabet Ratri Pangestuti, Sp.PD	SCHEDULED	/worklists/PR202508070001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.591297	2026-01-02 14:08:47.594332
27	PR202508080002	27	1	2025-08-08	08:35:57	CS04	US	PR202508080002	Thorak Anak PKT 1	SPSPR202508080002	Thorak Anak PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202508080002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.673318	2026-01-02 14:08:47.676136
28	PR202508110004	28	1	2025-08-11	11:01:21	CS04	US	PR202508110004	THORAX (Anak) PKT 1	SPSPR202508110004	THORAX (Anak) PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202508110004.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.83233	2026-01-02 14:08:47.841254
29	PR202508130002	29	1	2025-08-13	18:37:52	CS04	US	PR202508130002	THORAX (Anak) PKT 1	SPSPR202508130002	THORAX (Anak) PKT 1	dr. Adni Miftah Khudin	SCHEDULED	/worklists/PR202508130002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:47.921813	2026-01-02 14:08:47.925087
30	PR202508150001	30	1	2025-08-15	11:36:30	CS04	US	PR202508150001	MANUS PKT 1	SPSPR202508150001	MANUS PKT 1	dr. Marieta Puspa Regina	SCHEDULED	/worklists/PR202508150001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:48.005607	2026-01-02 14:08:48.008475
31	PR202508160001	31	1	2025-08-16	12:57:18	CS04	US	PR202508160001	Thorak Dewasa PKT 1	SPSPR202508160001	Thorak Dewasa PKT 1	dr. Elisabet Ratri Pangestuti, Sp.PD	SCHEDULED	/worklists/PR202508160001.wl	PENDING	\N	\N	\N	2026-01-02 14:08:48.089024	2026-01-02 14:08:48.092103
32	PR202508190002	32	1	2025-08-19	09:00:31	CS04	US	PR202508190002	Thorak Anak PKT 1	SPSPR202508190002	Thorak Anak PKT 1	dr. Bagyo Soewasono, Sp.A	SCHEDULED	/worklists/PR202508190002.wl	PENDING	\N	\N	\N	2026-01-02 14:08:48.171424	2026-01-02 14:08:48.174963
\.


--
-- Name: dicom_modalities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dicom_modalities_id_seq', 1, false);


--
-- Name: modalities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.modalities_id_seq', 1, false);


--
-- Name: orthanc_studies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orthanc_studies_id_seq', 1, true);


--
-- Name: patients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.patients_id_seq', 32, true);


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

SELECT pg_catalog.setval('public.study_worklist_links_id_seq', 1, false);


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

SELECT pg_catalog.setval('public.worklists_id_seq', 32, true);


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

\unrestrict Kaw12F63gASZbeM4Xu7b1UyjzHgb0fPN4OPGY9ZpmsZHdv7z3q29arhT7bfT488

