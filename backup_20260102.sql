--
-- PostgreSQL database dump
--

\restrict s9Av3VuBaWaDxt1wL8K5awC1wdxwjfdhQLPYmLnqc396LRMKdEDtaXbNuLPITem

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
\.


--
-- Data for Name: patients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patients (id, patient_id, patient_name, birth_date, sex, phone, address, created_at, updated_at) FROM stdin;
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
\.


--
-- Data for Name: study_analysis; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.study_analysis (id, study_instance_uid, status, findings, confidence_score, model_name, model_version, created_at, completed_at) FROM stdin;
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

SELECT pg_catalog.setval('public.orthanc_studies_id_seq', 1, false);


--
-- Name: patients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.patients_id_seq', 1, false);


--
-- Name: radiology_reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.radiology_reports_id_seq', 1, false);


--
-- Name: studies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.studies_id_seq', 1, false);


--
-- Name: study_analysis_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.study_analysis_id_seq', 1, false);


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

SELECT pg_catalog.setval('public.worklists_id_seq', 1, false);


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

\unrestrict s9Av3VuBaWaDxt1wL8K5awC1wdxwjfdhQLPYmLnqc396LRMKdEDtaXbNuLPITem

