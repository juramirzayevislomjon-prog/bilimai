--
-- PostgreSQL database dump
--

\restrict gfTh4lWBCA0pm8jVDEc7efaxzAbsM2uUAHMd64PA5eBZlnAZyLz8cdcBwEFk6z5

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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

ALTER TABLE IF EXISTS ONLY public.learning_topic DROP CONSTRAINT IF EXISTS learning_topic_subject_id_5b178a7c_fk_learning_subject_id;
ALTER TABLE IF EXISTS ONLY public.learning_subject DROP CONSTRAINT IF EXISTS learning_subject_teacher_id_c8c7ae06_fk_accounts_user_id;
ALTER TABLE IF EXISTS ONLY public.learning_quiz DROP CONSTRAINT IF EXISTS learning_quiz_topic_id_d822e701_fk_learning_topic_id;
ALTER TABLE IF EXISTS ONLY public.learning_quiz DROP CONSTRAINT IF EXISTS learning_quiz_source_material_id_a0714c13_fk_learning_;
ALTER TABLE IF EXISTS ONLY public.learning_quiz DROP CONSTRAINT IF EXISTS learning_quiz_created_by_id_5af7079e_fk_accounts_user_id;
ALTER TABLE IF EXISTS ONLY public.learning_question DROP CONSTRAINT IF EXISTS learning_question_quiz_id_ebebc8d1_fk_learning_quiz_id;
ALTER TABLE IF EXISTS ONLY public.learning_material DROP CONSTRAINT IF EXISTS learning_material_uploaded_by_id_ffb6debd_fk_accounts_user_id;
ALTER TABLE IF EXISTS ONLY public.learning_material DROP CONSTRAINT IF EXISTS learning_material_topic_id_59e7b05a_fk_learning_topic_id;
ALTER TABLE IF EXISTS ONLY public.learning_languageprofile DROP CONSTRAINT IF EXISTS learning_languageprofile_user_id_ee1cda5f_fk_accounts_user_id;
ALTER TABLE IF EXISTS ONLY public.learning_choice DROP CONSTRAINT IF EXISTS learning_choice_question_id_18dab741_fk_learning_question_id;
ALTER TABLE IF EXISTS ONLY public.learning_chatmessage DROP CONSTRAINT IF EXISTS learning_chatmessage_user_id_187965c2_fk_accounts_user_id;
ALTER TABLE IF EXISTS ONLY public.learning_chatmessage DROP CONSTRAINT IF EXISTS learning_chatmessage_topic_id_bfad7bd3_fk_learning_topic_id;
ALTER TABLE IF EXISTS ONLY public.learning_attemptanswer DROP CONSTRAINT IF EXISTS learning_attemptanswer_choice_id_3ac73d8c_fk_learning_choice_id;
ALTER TABLE IF EXISTS ONLY public.learning_attemptanswer DROP CONSTRAINT IF EXISTS learning_attemptansw_question_id_3fe81ca9_fk_learning_;
ALTER TABLE IF EXISTS ONLY public.learning_attemptanswer DROP CONSTRAINT IF EXISTS learning_attemptansw_attempt_id_7133d8a2_fk_learning_;
ALTER TABLE IF EXISTS ONLY public.learning_attempt DROP CONSTRAINT IF EXISTS learning_attempt_student_id_7c0cbb0a_fk_accounts_user_id;
ALTER TABLE IF EXISTS ONLY public.learning_attempt DROP CONSTRAINT IF EXISTS learning_attempt_quiz_id_f722a252_fk_learning_quiz_id;
ALTER TABLE IF EXISTS ONLY public.django_admin_log DROP CONSTRAINT IF EXISTS django_admin_log_user_id_c564eba6_fk_accounts_user_id;
ALTER TABLE IF EXISTS ONLY public.django_admin_log DROP CONSTRAINT IF EXISTS django_admin_log_content_type_id_c4bce8eb_fk_django_co;
ALTER TABLE IF EXISTS ONLY public.auth_permission DROP CONSTRAINT IF EXISTS auth_permission_content_type_id_2f476e4b_fk_django_co;
ALTER TABLE IF EXISTS ONLY public.auth_group_permissions DROP CONSTRAINT IF EXISTS auth_group_permissions_group_id_b120cbf9_fk_auth_group_id;
ALTER TABLE IF EXISTS ONLY public.auth_group_permissions DROP CONSTRAINT IF EXISTS auth_group_permissio_permission_id_84c5c92e_fk_auth_perm;
ALTER TABLE IF EXISTS ONLY public.accounts_user_user_permissions DROP CONSTRAINT IF EXISTS accounts_user_user_p_user_id_e4f0a161_fk_accounts_;
ALTER TABLE IF EXISTS ONLY public.accounts_user_user_permissions DROP CONSTRAINT IF EXISTS accounts_user_user_p_permission_id_113bb443_fk_auth_perm;
ALTER TABLE IF EXISTS ONLY public.accounts_user_groups DROP CONSTRAINT IF EXISTS accounts_user_groups_user_id_52b62117_fk_accounts_user_id;
ALTER TABLE IF EXISTS ONLY public.accounts_user_groups DROP CONSTRAINT IF EXISTS accounts_user_groups_group_id_bd11a704_fk_auth_group_id;
ALTER TABLE IF EXISTS ONLY public.accounts_parentlink DROP CONSTRAINT IF EXISTS accounts_parentlink_student_id_10810d83_fk_accounts_user_id;
ALTER TABLE IF EXISTS ONLY public.accounts_parentlink DROP CONSTRAINT IF EXISTS accounts_parentlink_parent_id_670389f8_fk_accounts_user_id;
DROP INDEX IF EXISTS public.learning_topic_subject_id_5b178a7c;
DROP INDEX IF EXISTS public.learning_subject_teacher_id_c8c7ae06;
DROP INDEX IF EXISTS public.learning_quiz_topic_id_d822e701;
DROP INDEX IF EXISTS public.learning_quiz_source_material_id_a0714c13;
DROP INDEX IF EXISTS public.learning_quiz_created_by_id_5af7079e;
DROP INDEX IF EXISTS public.learning_question_quiz_id_ebebc8d1;
DROP INDEX IF EXISTS public.learning_material_uploaded_by_id_ffb6debd;
DROP INDEX IF EXISTS public.learning_material_topic_id_59e7b05a;
DROP INDEX IF EXISTS public.learning_languageprofile_user_id_ee1cda5f;
DROP INDEX IF EXISTS public.learning_choice_question_id_18dab741;
DROP INDEX IF EXISTS public.learning_chatmessage_user_id_187965c2;
DROP INDEX IF EXISTS public.learning_chatmessage_topic_id_bfad7bd3;
DROP INDEX IF EXISTS public.learning_attemptanswer_question_id_3fe81ca9;
DROP INDEX IF EXISTS public.learning_attemptanswer_choice_id_3ac73d8c;
DROP INDEX IF EXISTS public.learning_attemptanswer_attempt_id_7133d8a2;
DROP INDEX IF EXISTS public.learning_attempt_student_id_7c0cbb0a;
DROP INDEX IF EXISTS public.learning_attempt_quiz_id_f722a252;
DROP INDEX IF EXISTS public.django_session_session_key_c0390e0f_like;
DROP INDEX IF EXISTS public.django_session_expire_date_a5c62663;
DROP INDEX IF EXISTS public.django_admin_log_user_id_c564eba6;
DROP INDEX IF EXISTS public.django_admin_log_content_type_id_c4bce8eb;
DROP INDEX IF EXISTS public.auth_permission_content_type_id_2f476e4b;
DROP INDEX IF EXISTS public.auth_group_permissions_permission_id_84c5c92e;
DROP INDEX IF EXISTS public.auth_group_permissions_group_id_b120cbf9;
DROP INDEX IF EXISTS public.auth_group_name_a6ea08ec_like;
DROP INDEX IF EXISTS public.accounts_user_username_6088629e_like;
DROP INDEX IF EXISTS public.accounts_user_user_permissions_user_id_e4f0a161;
DROP INDEX IF EXISTS public.accounts_user_user_permissions_permission_id_113bb443;
DROP INDEX IF EXISTS public.accounts_user_groups_user_id_52b62117;
DROP INDEX IF EXISTS public.accounts_user_groups_group_id_bd11a704;
DROP INDEX IF EXISTS public.accounts_parentlink_student_id_10810d83;
DROP INDEX IF EXISTS public.accounts_parentlink_parent_id_670389f8;
ALTER TABLE IF EXISTS ONLY public.learning_topic DROP CONSTRAINT IF EXISTS learning_topic_pkey;
ALTER TABLE IF EXISTS ONLY public.learning_subject DROP CONSTRAINT IF EXISTS learning_subject_pkey;
ALTER TABLE IF EXISTS ONLY public.learning_quiz DROP CONSTRAINT IF EXISTS learning_quiz_pkey;
ALTER TABLE IF EXISTS ONLY public.learning_question DROP CONSTRAINT IF EXISTS learning_question_pkey;
ALTER TABLE IF EXISTS ONLY public.learning_material DROP CONSTRAINT IF EXISTS learning_material_pkey;
ALTER TABLE IF EXISTS ONLY public.learning_languageprofile DROP CONSTRAINT IF EXISTS learning_languageprofile_user_id_language_a91924cf_uniq;
ALTER TABLE IF EXISTS ONLY public.learning_languageprofile DROP CONSTRAINT IF EXISTS learning_languageprofile_pkey;
ALTER TABLE IF EXISTS ONLY public.learning_choice DROP CONSTRAINT IF EXISTS learning_choice_pkey;
ALTER TABLE IF EXISTS ONLY public.learning_chatmessage DROP CONSTRAINT IF EXISTS learning_chatmessage_pkey;
ALTER TABLE IF EXISTS ONLY public.learning_attemptanswer DROP CONSTRAINT IF EXISTS learning_attemptanswer_pkey;
ALTER TABLE IF EXISTS ONLY public.learning_attempt DROP CONSTRAINT IF EXISTS learning_attempt_pkey;
ALTER TABLE IF EXISTS ONLY public.django_session DROP CONSTRAINT IF EXISTS django_session_pkey;
ALTER TABLE IF EXISTS ONLY public.django_migrations DROP CONSTRAINT IF EXISTS django_migrations_pkey;
ALTER TABLE IF EXISTS ONLY public.django_content_type DROP CONSTRAINT IF EXISTS django_content_type_pkey;
ALTER TABLE IF EXISTS ONLY public.django_content_type DROP CONSTRAINT IF EXISTS django_content_type_app_label_model_76bd3d3b_uniq;
ALTER TABLE IF EXISTS ONLY public.django_admin_log DROP CONSTRAINT IF EXISTS django_admin_log_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_permission DROP CONSTRAINT IF EXISTS auth_permission_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_permission DROP CONSTRAINT IF EXISTS auth_permission_content_type_id_codename_01ab375a_uniq;
ALTER TABLE IF EXISTS ONLY public.auth_group DROP CONSTRAINT IF EXISTS auth_group_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_group_permissions DROP CONSTRAINT IF EXISTS auth_group_permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_group_permissions DROP CONSTRAINT IF EXISTS auth_group_permissions_group_id_permission_id_0cd325b0_uniq;
ALTER TABLE IF EXISTS ONLY public.auth_group DROP CONSTRAINT IF EXISTS auth_group_name_key;
ALTER TABLE IF EXISTS ONLY public.accounts_user DROP CONSTRAINT IF EXISTS accounts_user_username_key;
ALTER TABLE IF EXISTS ONLY public.accounts_user_user_permissions DROP CONSTRAINT IF EXISTS accounts_user_user_permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.accounts_user_user_permissions DROP CONSTRAINT IF EXISTS accounts_user_user_permi_user_id_permission_id_2ab516c2_uniq;
ALTER TABLE IF EXISTS ONLY public.accounts_user DROP CONSTRAINT IF EXISTS accounts_user_pkey;
ALTER TABLE IF EXISTS ONLY public.accounts_user_groups DROP CONSTRAINT IF EXISTS accounts_user_groups_user_id_group_id_59c0b32f_uniq;
ALTER TABLE IF EXISTS ONLY public.accounts_user_groups DROP CONSTRAINT IF EXISTS accounts_user_groups_pkey;
ALTER TABLE IF EXISTS ONLY public.accounts_parentlink DROP CONSTRAINT IF EXISTS accounts_parentlink_pkey;
ALTER TABLE IF EXISTS ONLY public.accounts_parentlink DROP CONSTRAINT IF EXISTS accounts_parentlink_parent_id_student_id_be12e877_uniq;
DROP TABLE IF EXISTS public.learning_topic;
DROP TABLE IF EXISTS public.learning_subject;
DROP TABLE IF EXISTS public.learning_quiz;
DROP TABLE IF EXISTS public.learning_question;
DROP TABLE IF EXISTS public.learning_material;
DROP TABLE IF EXISTS public.learning_languageprofile;
DROP TABLE IF EXISTS public.learning_choice;
DROP TABLE IF EXISTS public.learning_chatmessage;
DROP TABLE IF EXISTS public.learning_attemptanswer;
DROP TABLE IF EXISTS public.learning_attempt;
DROP TABLE IF EXISTS public.django_session;
DROP TABLE IF EXISTS public.django_migrations;
DROP TABLE IF EXISTS public.django_content_type;
DROP TABLE IF EXISTS public.django_admin_log;
DROP TABLE IF EXISTS public.auth_permission;
DROP TABLE IF EXISTS public.auth_group_permissions;
DROP TABLE IF EXISTS public.auth_group;
DROP TABLE IF EXISTS public.accounts_user_user_permissions;
DROP TABLE IF EXISTS public.accounts_user_groups;
DROP TABLE IF EXISTS public.accounts_user;
DROP TABLE IF EXISTS public.accounts_parentlink;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: accounts_parentlink; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.accounts_parentlink (
    id bigint NOT NULL,
    relation character varying(50) NOT NULL,
    status character varying(10) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    decided_at timestamp with time zone,
    parent_id bigint NOT NULL,
    student_id bigint NOT NULL
);


ALTER TABLE public.accounts_parentlink OWNER TO bilimai;

--
-- Name: accounts_parentlink_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.accounts_parentlink ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.accounts_parentlink_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: accounts_user; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.accounts_user (
    id bigint NOT NULL,
    password character varying(128) NOT NULL,
    last_login timestamp with time zone,
    is_superuser boolean NOT NULL,
    username character varying(150) NOT NULL,
    first_name character varying(150) NOT NULL,
    last_name character varying(150) NOT NULL,
    email character varying(254) NOT NULL,
    is_staff boolean NOT NULL,
    is_active boolean NOT NULL,
    date_joined timestamp with time zone NOT NULL,
    role character varying(10) NOT NULL,
    full_name character varying(255) NOT NULL,
    institution character varying(255) NOT NULL,
    "position" character varying(255) NOT NULL,
    academic_title character varying(255) NOT NULL,
    subjects_taught character varying(255) NOT NULL,
    birth_date date,
    course smallint,
    "group" character varying(50) NOT NULL,
    phone character varying(30) NOT NULL,
    avatar character varying(100),
    CONSTRAINT accounts_user_course_check CHECK ((course >= 0))
);


ALTER TABLE public.accounts_user OWNER TO bilimai;

--
-- Name: accounts_user_groups; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.accounts_user_groups (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    group_id integer NOT NULL
);


ALTER TABLE public.accounts_user_groups OWNER TO bilimai;

--
-- Name: accounts_user_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.accounts_user_groups ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.accounts_user_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: accounts_user_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.accounts_user ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.accounts_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: accounts_user_user_permissions; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.accounts_user_user_permissions (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.accounts_user_user_permissions OWNER TO bilimai;

--
-- Name: accounts_user_user_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.accounts_user_user_permissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.accounts_user_user_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_group; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.auth_group (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public.auth_group OWNER TO bilimai;

--
-- Name: auth_group_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.auth_group ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_group_permissions; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.auth_group_permissions (
    id bigint NOT NULL,
    group_id integer NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.auth_group_permissions OWNER TO bilimai;

--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.auth_group_permissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_group_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_permission; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.auth_permission (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    content_type_id integer NOT NULL,
    codename character varying(100) NOT NULL
);


ALTER TABLE public.auth_permission OWNER TO bilimai;

--
-- Name: auth_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.auth_permission ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: django_admin_log; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.django_admin_log (
    id integer NOT NULL,
    action_time timestamp with time zone NOT NULL,
    object_id text,
    object_repr character varying(200) NOT NULL,
    action_flag smallint NOT NULL,
    change_message text NOT NULL,
    content_type_id integer,
    user_id bigint NOT NULL,
    CONSTRAINT django_admin_log_action_flag_check CHECK ((action_flag >= 0))
);


ALTER TABLE public.django_admin_log OWNER TO bilimai;

--
-- Name: django_admin_log_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.django_admin_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.django_admin_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: django_content_type; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.django_content_type (
    id integer NOT NULL,
    app_label character varying(100) NOT NULL,
    model character varying(100) NOT NULL
);


ALTER TABLE public.django_content_type OWNER TO bilimai;

--
-- Name: django_content_type_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.django_content_type ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.django_content_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: django_migrations; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.django_migrations (
    id bigint NOT NULL,
    app character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    applied timestamp with time zone NOT NULL
);


ALTER TABLE public.django_migrations OWNER TO bilimai;

--
-- Name: django_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.django_migrations ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.django_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: django_session; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.django_session (
    session_key character varying(40) NOT NULL,
    session_data text NOT NULL,
    expire_date timestamp with time zone NOT NULL
);


ALTER TABLE public.django_session OWNER TO bilimai;

--
-- Name: learning_attempt; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_attempt (
    id bigint NOT NULL,
    correct_count integer NOT NULL,
    total integer NOT NULL,
    score double precision NOT NULL,
    feedback text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    student_id bigint NOT NULL,
    quiz_id bigint NOT NULL,
    CONSTRAINT learning_attempt_correct_count_check CHECK ((correct_count >= 0)),
    CONSTRAINT learning_attempt_total_check CHECK ((total >= 0))
);


ALTER TABLE public.learning_attempt OWNER TO bilimai;

--
-- Name: learning_attempt_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_attempt ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_attempt_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: learning_attemptanswer; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_attemptanswer (
    id bigint NOT NULL,
    is_correct boolean NOT NULL,
    attempt_id bigint NOT NULL,
    choice_id bigint,
    question_id bigint NOT NULL
);


ALTER TABLE public.learning_attemptanswer OWNER TO bilimai;

--
-- Name: learning_attemptanswer_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_attemptanswer ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_attemptanswer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: learning_chatmessage; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_chatmessage (
    id bigint NOT NULL,
    mode character varying(10) NOT NULL,
    language character varying(2) NOT NULL,
    role character varying(10) NOT NULL,
    content text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    user_id bigint NOT NULL,
    topic_id bigint
);


ALTER TABLE public.learning_chatmessage OWNER TO bilimai;

--
-- Name: learning_chatmessage_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_chatmessage ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_chatmessage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: learning_choice; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_choice (
    id bigint NOT NULL,
    text character varying(500) NOT NULL,
    is_correct boolean NOT NULL,
    "order" integer NOT NULL,
    question_id bigint NOT NULL,
    CONSTRAINT learning_choice_order_check CHECK (("order" >= 0))
);


ALTER TABLE public.learning_choice OWNER TO bilimai;

--
-- Name: learning_choice_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_choice ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_choice_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: learning_languageprofile; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_languageprofile (
    id bigint NOT NULL,
    language character varying(2) NOT NULL,
    level character varying(2) NOT NULL,
    placement_score double precision,
    lessons_completed integer NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    user_id bigint NOT NULL,
    CONSTRAINT learning_languageprofile_lessons_completed_check CHECK ((lessons_completed >= 0))
);


ALTER TABLE public.learning_languageprofile OWNER TO bilimai;

--
-- Name: learning_languageprofile_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_languageprofile ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_languageprofile_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: learning_material; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_material (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    kind character varying(20) NOT NULL,
    file character varying(100) NOT NULL,
    original_name character varying(255) NOT NULL,
    size bigint NOT NULL,
    extracted_text text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    uploaded_by_id bigint,
    topic_id bigint NOT NULL,
    CONSTRAINT learning_material_size_check CHECK ((size >= 0))
);


ALTER TABLE public.learning_material OWNER TO bilimai;

--
-- Name: learning_material_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_material ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_material_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: learning_question; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_question (
    id bigint NOT NULL,
    text text NOT NULL,
    explanation text NOT NULL,
    "order" integer NOT NULL,
    quiz_id bigint NOT NULL,
    CONSTRAINT learning_question_order_check CHECK (("order" >= 0))
);


ALTER TABLE public.learning_question OWNER TO bilimai;

--
-- Name: learning_question_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_question ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_question_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: learning_quiz; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_quiz (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    kind character varying(20) NOT NULL,
    difficulty character varying(10) NOT NULL,
    status character varying(10) NOT NULL,
    language character varying(2) NOT NULL,
    level character varying(2) NOT NULL,
    lesson_text text NOT NULL,
    ai_provider character varying(20) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    published_at timestamp with time zone,
    created_by_id bigint NOT NULL,
    source_material_id bigint,
    topic_id bigint
);


ALTER TABLE public.learning_quiz OWNER TO bilimai;

--
-- Name: learning_quiz_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_quiz ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_quiz_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: learning_subject; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_subject (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    description text NOT NULL,
    "group" character varying(50) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    teacher_id bigint NOT NULL
);


ALTER TABLE public.learning_subject OWNER TO bilimai;

--
-- Name: learning_subject_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_subject ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_subject_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: learning_topic; Type: TABLE; Schema: public; Owner: bilimai
--

CREATE TABLE public.learning_topic (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text NOT NULL,
    "order" integer NOT NULL,
    ai_lesson text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    subject_id bigint NOT NULL,
    CONSTRAINT learning_topic_order_check CHECK (("order" >= 0))
);


ALTER TABLE public.learning_topic OWNER TO bilimai;

--
-- Name: learning_topic_id_seq; Type: SEQUENCE; Schema: public; Owner: bilimai
--

ALTER TABLE public.learning_topic ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.learning_topic_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: accounts_parentlink; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.accounts_parentlink (id, relation, status, created_at, decided_at, parent_id, student_id) FROM stdin;
8	Onasi	approved	2026-12-03 13:05:21.415593+00	2026-11-18 17:32:19.601177+00	72	58
6	Otasi	approved	2026-12-03 13:05:21.415148+00	2026-12-03 13:10:45.618984+00	71	54
7	Onasi	approved	2026-12-03 13:05:21.415446+00	2026-12-03 13:10:48.044658+00	72	54
\.


--
-- Data for Name: accounts_user; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.accounts_user (id, password, last_login, is_superuser, username, first_name, last_name, email, is_staff, is_active, date_joined, role, full_name, institution, "position", academic_title, subjects_taught, birth_date, course, "group", phone, avatar) FROM stdin;
9	pbkdf2_sha256$870000$0badRS6kV3UvstjYArTHQE$CXKvkOg5BWM3xzJi7G9ReY6wK4EHOaGrBXAfkP6ARE4=	\N	f	islomjon			juramirzayevislomjon@gmail.com	f	t	2026-12-03 12:57:36.728417+00	student	Islomjon Juramirzayev	TUIT				2005-12-05	4	735-23		
10	pbkdf2_sha256$870000$Uf5AmFJ3qsI4D06cJIBmEZ$fQUAtQNK96RQXN3dqiJMBhG14KU1B6ON4+4+TbACbgg=	\N	f	Ustoz1			juramirzayevislomjon@gmail.com	f	t	2026-12-03 13:01:05.195503+00	teacher	Islomjon Juramirzayev	TUIT	O'qituvchi	Dotsent	Fizika	1976-07-22	\N			
57	pbkdf2_sha256$870000$1jv0QaNeznUdRv1SA91X6K$NXw7kiLqehAZqWuFNB9O5LN0xkOBuVQOo8up2sbSetk=	\N	f	student4			student4@demo.uz	f	t	2026-12-03 13:05:20.023837+00	student	Qodirova Nilufar Sherzodovna	Demo universiteti				\N	1	101		
52	pbkdf2_sha256$870000$slgposDXoW3ux9Ln91NSmu$mDSFbM6brhAr9bDyl6iD9m8D9MvmpNZtIkkM9on3xig=	\N	f	teacher				f	t	2026-12-03 13:05:19.601212+00	teacher	Karimova Dilnoza Rustamovna	Demo universiteti	Dotsent	PhD	Informatika, Ma'lumotlar bazalari	\N	\N			
53	pbkdf2_sha256$870000$S40DHEZxG4EziIoAhrjR4c$LIXFS+9K8gJI80xkgbAbTGjMvaPicXjLHXqYvP15/WI=	\N	f	teacher2				f	t	2026-12-03 13:05:19.6887+00	teacher	Usmonov Bekzod Anvarovich	Demo universiteti	Katta o'qituvchi	Iqtisod fanlari nomzodi	Iqtisodiyot, Huquq	\N	\N			
55	pbkdf2_sha256$870000$1ujhXBKhMA5JMmclUUwmhb$BzamX01pKJo4fMH8zSHDH/pecqzglQ5zg3qqTuBNPJg=	\N	f	student2			student2@demo.uz	f	t	2026-12-03 13:05:19.856279+00	student	Tursunova Madina Akmalovna	Demo universiteti				\N	1	101		
56	pbkdf2_sha256$870000$SuQtgHiSZzb9Yd02r7BHoD$LYRTxuqt3gaM7QVUsGCousE0iIAJHMHe5uGNe5tz0AA=	\N	f	student3			student3@demo.uz	f	t	2026-12-03 13:05:19.94007+00	student	Rahimov Sardor Ulug'bekovich	Demo universiteti				\N	1	101		
58	pbkdf2_sha256$870000$kVTisl9GuhKjcQzq3nsL2x$3h4QESCoAUYYAX77wDAQeIVLNApDP4J9z2ar3/sP13E=	\N	f	student5			student5@demo.uz	f	t	2026-12-03 13:05:20.107521+00	student	Ergashev Doniyor Ravshanovich	Demo universiteti				\N	1	101		
59	pbkdf2_sha256$870000$vZQ4GpyBQeIZInYKvKlpHa$5X373JhzlcK6IwzQF0+W8PVlWmH1A8ztRD9WLKzyXq8=	\N	f	student6			student6@demo.uz	f	t	2026-12-03 13:05:20.19125+00	student	Yusupova Shahnoza Ilhomovna	Demo universiteti				\N	1	101		
60	pbkdf2_sha256$870000$J3gKKpKRS3XnTFP6TkFsF2$egbYdyr7enWC64ZvEj3mBRZzQleRFGzTojyPHGVX9Do=	\N	f	student7			student7@demo.uz	f	t	2026-12-03 13:05:20.275127+00	student	Mirzayev Otabek Komilovich	Demo universiteti				\N	1	101		
61	pbkdf2_sha256$870000$dQf3RbhHOHTjvR6DO8owTk$jIPIwThMxqGCc0v00NUXjX2YdWXdtVCUvVjK2ho9vRs=	\N	f	student8			student8@demo.uz	f	t	2026-12-03 13:05:20.35902+00	student	Abdullayeva Zarina Botirovna	Demo universiteti				\N	1	102		
62	pbkdf2_sha256$870000$2xVJuOEbwgMwozW9uhkrnv$gXDpCJuJLte5KSF8b0Fyxv7bKxrsxHWdM91MIraU60k=	\N	f	student9			student9@demo.uz	f	t	2026-12-03 13:05:20.442966+00	student	Xolmatov Bobur Farhodovich	Demo universiteti				\N	1	102		
63	pbkdf2_sha256$870000$CJbc47Uh4d4JYZ1Ay2ZGHW$kkJDP8IYrN14IR9AIH6stYqQfO7zJtlTkD/1Bg6sUDs=	\N	f	student10			student10@demo.uz	f	t	2026-12-03 13:05:20.526806+00	student	Saidova Malika Rustamovna	Demo universiteti				\N	1	102		
64	pbkdf2_sha256$870000$gHN7aQx0x20BTHuSqnRO8u$gbWdEjgvxYmrb+5XK6e/QSl/gafpmDvGEfx3GUNSYqQ=	\N	f	student11			student11@demo.uz	f	t	2026-12-03 13:05:20.612119+00	student	Nazarov Sanjar Erkinovich	Demo universiteti				\N	1	102		
65	pbkdf2_sha256$870000$J72KkweXvPYeggw2TGI32g$84yOPg5JAT2bkR4q+AzdSCGvmVIy5ku5grl0sU9fUdk=	\N	f	student12			student12@demo.uz	f	t	2026-12-03 13:05:20.702089+00	student	Karimova Sevara Davronovna	Demo universiteti				\N	1	102		
66	pbkdf2_sha256$870000$uNxZ2TFHORBSPYeb3iLFvs$S5ThrENy8r+BFB4J4zIa+S4uezOIraghUGscnrrb4wk=	\N	f	student13			student13@demo.uz	f	t	2026-12-03 13:05:20.791433+00	student	Ismoilov Javohir Alisherovich	Demo universiteti				\N	2	201		
67	pbkdf2_sha256$870000$uIP0H2oAnyaJ56X9HyNG3h$wS1DWtA+zo3M0KcIwHvjG3ZWlVhqxV0a2SNbj9+Wnj0=	\N	f	student14			student14@demo.uz	f	t	2026-12-03 13:05:20.880585+00	student	Hamidova Dilfuza Odilovna	Demo universiteti				\N	2	201		
68	pbkdf2_sha256$870000$wVOh0WYgOgADKJ0TW0CPt4$UX81PyaVeA9YN7CV/6q8mrKJVNf+W+nJ+PUsWnT0Nv0=	\N	f	student15			student15@demo.uz	f	t	2026-12-03 13:05:20.970076+00	student	Rustamov Aziz Baxtiyorovich	Demo universiteti				\N	2	201		
69	pbkdf2_sha256$870000$lsh2NK9fShSBlThDdVvpxc$KAERcobUe4FkXMVWrQAkXmcQmUpXWls+dMqKb0CsD10=	\N	f	student16			student16@demo.uz	f	t	2026-12-03 13:05:21.059151+00	student	Olimova Feruza Shuhratovna	Demo universiteti				\N	2	201		
70	pbkdf2_sha256$870000$XIrVv3HDGAT3ezWrYZ1Hn0$yQQ2K4yESQkPAvM4ZhyFDq1WXS8jdzjHipXL9BZ6xPQ=	\N	f	student17			student17@demo.uz	f	t	2026-12-03 13:05:21.148605+00	student	Toshpulatov Ulug'bek Nodirovich	Demo universiteti				\N	2	201		
54	pbkdf2_sha256$870000$R8zXe7z2pMexq4jyjLqMf1$F7C6jPH9bsrgTq+ArGEDoR67TnHJXqeW2B8YLs0qHO4=	\N	f	student			student@demo.uz	f	t	2026-12-03 13:05:19.772576+00	student	Aliyev Jasur Bahodirovich	Demo universiteti				2006-04-12	1	101	+998 90 000 00 00	
71	pbkdf2_sha256$870000$px4DUW0p8pqpzHUsw3TYiV$gAVvTY7DIxqkIVYQPFu1kCDBv9h4hjN9FZRgS1qorT4=	\N	f	parent				f	t	2026-12-03 13:05:21.237686+00	parent	Aliyev Bahodir Karimovich					\N	\N			
72	pbkdf2_sha256$870000$UZys3uNrt9Hp2TLSZkZQct$cWSlJHVMn4++dinJRbkbXiwV9QAAGMUBiUig4ZFCIHo=	\N	f	parent2				f	t	2026-12-03 13:05:21.326482+00	parent	Aliyeva Gulnora Saidovna					\N	\N			
73	pbkdf2_sha256$870000$mq9QEtsTlk7WrnfFbqAy8p$4nxeGlqL2WvvVCYywBLXd8yE3dcojjBD17rKwdukwuM=	\N	t	admin				t	t	2026-12-03 13:05:21.416099+00	teacher	Administrator	Demo universiteti				\N	\N			
\.


--
-- Data for Name: accounts_user_groups; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.accounts_user_groups (id, user_id, group_id) FROM stdin;
\.


--
-- Data for Name: accounts_user_user_permissions; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.accounts_user_user_permissions (id, user_id, permission_id) FROM stdin;
\.


--
-- Data for Name: auth_group; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.auth_group (id, name) FROM stdin;
\.


--
-- Data for Name: auth_group_permissions; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.auth_group_permissions (id, group_id, permission_id) FROM stdin;
\.


--
-- Data for Name: auth_permission; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.auth_permission (id, name, content_type_id, codename) FROM stdin;
1	Can add log entry	1	add_logentry
2	Can change log entry	1	change_logentry
3	Can delete log entry	1	delete_logentry
4	Can view log entry	1	view_logentry
5	Can add permission	2	add_permission
6	Can change permission	2	change_permission
7	Can delete permission	2	delete_permission
8	Can view permission	2	view_permission
9	Can add group	3	add_group
10	Can change group	3	change_group
11	Can delete group	3	delete_group
12	Can view group	3	view_group
13	Can add content type	4	add_contenttype
14	Can change content type	4	change_contenttype
15	Can delete content type	4	delete_contenttype
16	Can view content type	4	view_contenttype
17	Can add session	5	add_session
18	Can change session	5	change_session
19	Can delete session	5	delete_session
20	Can view session	5	view_session
21	Can add user	6	add_user
22	Can change user	6	change_user
23	Can delete user	6	delete_user
24	Can view user	6	view_user
25	Can add parent link	7	add_parentlink
26	Can change parent link	7	change_parentlink
27	Can delete parent link	7	delete_parentlink
28	Can view parent link	7	view_parentlink
29	Can add question	8	add_question
30	Can change question	8	change_question
31	Can delete question	8	delete_question
32	Can view question	8	view_question
33	Can add attempt	9	add_attempt
34	Can change attempt	9	change_attempt
35	Can delete attempt	9	delete_attempt
36	Can view attempt	9	view_attempt
37	Can add material	10	add_material
38	Can change material	10	change_material
39	Can delete material	10	delete_material
40	Can view material	10	view_material
41	Can add choice	11	add_choice
42	Can change choice	11	change_choice
43	Can delete choice	11	delete_choice
44	Can view choice	11	view_choice
45	Can add attempt answer	12	add_attemptanswer
46	Can change attempt answer	12	change_attemptanswer
47	Can delete attempt answer	12	delete_attemptanswer
48	Can view attempt answer	12	view_attemptanswer
49	Can add quiz	13	add_quiz
50	Can change quiz	13	change_quiz
51	Can delete quiz	13	delete_quiz
52	Can view quiz	13	view_quiz
53	Can add subject	14	add_subject
54	Can change subject	14	change_subject
55	Can delete subject	14	delete_subject
56	Can view subject	14	view_subject
57	Can add topic	15	add_topic
58	Can change topic	15	change_topic
59	Can delete topic	15	delete_topic
60	Can view topic	15	view_topic
61	Can add chat message	16	add_chatmessage
62	Can change chat message	16	change_chatmessage
63	Can delete chat message	16	delete_chatmessage
64	Can view chat message	16	view_chatmessage
65	Can add language profile	17	add_languageprofile
66	Can change language profile	17	change_languageprofile
67	Can delete language profile	17	delete_languageprofile
68	Can view language profile	17	view_languageprofile
\.


--
-- Data for Name: django_admin_log; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.django_admin_log (id, action_time, object_id, object_repr, action_flag, change_message, content_type_id, user_id) FROM stdin;
\.


--
-- Data for Name: django_content_type; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.django_content_type (id, app_label, model) FROM stdin;
1	admin	logentry
2	auth	permission
3	auth	group
4	contenttypes	contenttype
5	sessions	session
6	accounts	user
7	accounts	parentlink
8	learning	question
9	learning	attempt
10	learning	material
11	learning	choice
12	learning	attemptanswer
13	learning	quiz
14	learning	subject
15	learning	topic
16	learning	chatmessage
17	learning	languageprofile
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2026-12-03 12:29:59.371813+00
2	contenttypes	0002_remove_content_type_name	2026-12-03 12:29:59.37348+00
3	auth	0001_initial	2026-12-03 12:29:59.382683+00
4	auth	0002_alter_permission_name_max_length	2026-12-03 12:29:59.384579+00
5	auth	0003_alter_user_email_max_length	2026-12-03 12:29:59.385784+00
6	auth	0004_alter_user_username_opts	2026-12-03 12:29:59.386984+00
7	auth	0005_alter_user_last_login_null	2026-12-03 12:29:59.388186+00
8	auth	0006_require_contenttypes_0002	2026-12-03 12:29:59.388497+00
9	auth	0007_alter_validators_add_error_messages	2026-12-03 12:29:59.389745+00
10	auth	0008_alter_user_username_max_length	2026-12-03 12:29:59.390895+00
11	auth	0009_alter_user_last_name_max_length	2026-12-03 12:29:59.391975+00
12	auth	0010_alter_group_name_max_length	2026-12-03 12:29:59.393637+00
13	auth	0011_update_proxy_permissions	2026-12-03 12:29:59.394788+00
14	auth	0012_alter_user_first_name_max_length	2026-12-03 12:29:59.395818+00
15	accounts	0001_initial	2026-12-03 12:29:59.409491+00
16	admin	0001_initial	2026-12-03 12:29:59.415063+00
17	admin	0002_logentry_remove_auto_add	2026-12-03 12:29:59.417004+00
18	admin	0003_logentry_add_action_flag_choices	2026-12-03 12:29:59.418917+00
19	learning	0001_initial	2026-12-03 12:29:59.478579+00
20	sessions	0001_initial	2026-12-03 12:29:59.481483+00
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
\.


--
-- Data for Name: learning_attempt; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_attempt (id, correct_count, total, score, feedback, created_at, student_id, quiz_id) FROM stdin;
374	4	6	66.7	**Natija: 67%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n- Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?\n  - To'g'ri javob: **Natijaviylik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-12 11:19:19.601177+00	70	21
387	7	10	70	Tavsiyaviy darajangiz: **B2** (rasmiy CEFR sertifikati emas). Endi shu darajaga mos darslarni boshlashingiz mumkin.	2026-12-03 13:10:09.099879+00	54	31
375	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Quyidagilardan qaysi biri OOP tamoyili emas?\n  - To'g'ri javob: **Rekursiya**\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-14 21:30:19.601177+00	70	23
376	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-20 11:54:19.601177+00	70	23
377	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Quyidagilardan qaysi biri OOP tamoyili emas?\n  - To'g'ri javob: **Rekursiya**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-24 19:09:19.601177+00	70	23
378	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Jadvaldagi yozuvni yagona aniqlaydigan ustun nima deyiladi?\n  - To'g'ri javob: **Birlamchi kalit**\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n- Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?\n  - To'g'ri javob: **Oraliq jadval orqali**\n- Jadvalning ustuni yana qanday ataladi?\n  - To'g'ri javob: **Atribut**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 12:22:19.601177+00	70	24
379	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?\n  - To'g'ri javob: **LEFT JOIN**\n- Mavjud yozuvni o'zgartirish buyrug'i?\n  - To'g'ri javob: **UPDATE**\n- INNER JOIN nimani qaytaradi?\n  - To'g'ri javob: **Faqat ikkala jadvalda mos keluvchi yozuvlarni**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 14:22:19.601177+00	70	25
380	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-15 14:55:19.601177+00	70	25
373	2	6	33.3	**Natija: 33%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n- Binar qidiruvning vaqt murakkabligi qanday?\n  - To'g'ri javob: **O(log n)**\n- O'zini o'zi chaqiruvchi algoritm qanday ataladi?\n  - To'g'ri javob: **Rekursiv**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 12:11:19.601177+00	70	21
381	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-03 15:45:19.601177+00	70	26
382	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Xomashyo narxi oshishidan kelib chiqqan inflyatsiya turi?\n  - To'g'ri javob: **Xarajatlar inflyatsiyasi**\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 20:50:19.601177+00	70	27
383	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-12 14:19:19.601177+00	70	27
384	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Davlatning oliy yuridik kuchga ega asosiy qonuni?\n  - To'g'ri javob: **Konstitutsiya**\n- Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?\n  - To'g'ri javob: **Uchta**\n- Qonun Konstitutsiyaga zid bo'lsa…\n  - To'g'ri javob: **u qo'llanilmaydi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 19:12:19.601177+00	70	28
385	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Sud hokimiyatining asosiy xususiyati?\n  - To'g'ri javob: **Mustaqillik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 20:26:19.601177+00	70	28
386	4	5	80	Yaxshi natija! Bitta xato: zamonlarni moslashtirishni takrorlang.	2026-11-30 16:10:19.601177+00	54	30
229	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-08 17:49:19.601177+00	56	26
230	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Narxlar umumiy darajasining pasayishi nima deyiladi?\n  - To'g'ri javob: **Deflyatsiya**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 17:13:19.601177+00	56	27
231	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?\n  - To'g'ri javob: **Asosiy stavkani oshiradi**\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-16 20:16:19.601177+00	56	27
232	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 21:13:19.601177+00	57	21
233	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-07 11:21:19.601177+00	57	21
234	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Kalit bo'yicha o'rtacha O(1) vaqtda qidiruvchi tuzilma?\n  - To'g'ri javob: **Xesh-jadval**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 09:11:19.601177+00	57	22
235	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-13 14:22:19.601177+00	57	22
236	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?\n  - To'g'ri javob: **Vorislik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-12 21:29:19.601177+00	57	23
227	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n- Natijani kamayish tartibida saralash uchun nima yoziladi?\n  - To'g'ri javob: **ORDER BY ustun DESC**\n- Mavjud yozuvni o'zgartirish buyrug'i?\n  - To'g'ri javob: **UPDATE**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 14:11:19.601177+00	56	25
228	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Bozor muvozanati qachon yuzaga keladi?\n  - To'g'ri javob: **Talab va taklif miqdorlari teng bo'lganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 10:20:19.601177+00	56	26
237	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-06 21:54:19.601177+00	57	24
238	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-11 16:20:19.601177+00	57	24
239	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-06 12:01:19.601177+00	57	25
240	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Natijani kamayish tartibida saralash uchun nima yoziladi?\n  - To'g'ri javob: **ORDER BY ustun DESC**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-11 21:55:19.601177+00	57	25
241	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-20 20:34:19.601177+00	57	25
242	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-04 11:08:19.601177+00	57	26
243	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Taklif qonuniga ko'ra narx oshsa, taklif miqdori…\n  - To'g'ri javob: **ortadi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-07 21:11:19.601177+00	57	26
244	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-09 11:57:19.601177+00	57	27
273	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?\n  - To'g'ri javob: **Oraliq jadval orqali**\n- Quyidagilardan qaysi biri relyatsion MBBT?\n  - To'g'ri javob: **PostgreSQL**\n- Jadvalning ustuni yana qanday ataladi?\n  - To'g'ri javob: **Atribut**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 12:00:19.601177+00	60	24
274	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-11 14:55:19.601177+00	60	24
275	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- INNER JOIN nimani qaytaradi?\n  - To'g'ri javob: **Faqat ikkala jadvalda mos keluvchi yozuvlarni**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 10:06:19.601177+00	60	25
276	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n- Natijani kamayish tartibida saralash uchun nima yoziladi?\n  - To'g'ri javob: **ORDER BY ustun DESC**\n- Mavjud yozuvni o'zgartirish buyrug'i?\n  - To'g'ri javob: **UPDATE**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-12 12:20:19.601177+00	60	25
277	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?\n  - To'g'ri javob: **Asosiy stavkani oshiradi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 10:05:19.601177+00	60	27
278	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?\n  - To'g'ri javob: **Asosiy stavkani oshiradi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-16 21:08:19.601177+00	60	27
271	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-13 15:42:19.601177+00	60	22
272	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Quyidagilardan qaysi biri OOP tamoyili emas?\n  - To'g'ri javob: **Rekursiya**\n- Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?\n  - To'g'ri javob: **Vorislik**\n- Funksional dasturlashda nimadan qochiladi?\n  - To'g'ri javob: **Holat o'zgarishidan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-12 13:53:19.601177+00	60	23
279	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Davlatning oliy yuridik kuchga ega asosiy qonuni?\n  - To'g'ri javob: **Konstitutsiya**\n- Hokimiyatlar bo'linishining asosiy maqsadi?\n  - To'g'ri javob: **Hokimiyatning bir qo'lda to'planishining oldini olish**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 11:27:19.601177+00	60	28
280	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-05 20:14:19.601177+00	61	21
281	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-10 15:54:19.601177+00	61	21
282	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Stek qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **LIFO**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 15:47:19.601177+00	61	22
283	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-12 18:15:19.601177+00	61	23
284	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-05 16:38:19.601177+00	61	24
285	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-08 20:22:19.601177+00	61	25
286	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-13 17:34:19.601177+00	61	25
287	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Bozor muvozanati qachon yuzaga keladi?\n  - To'g'ri javob: **Talab va taklif miqdorlari teng bo'lganda**\n- Narx muvozanatdan yuqori bo'lsa nima yuz beradi?\n  - To'g'ri javob: **Taklif ortiqchaligi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 11:03:19.601177+00	61	26
197	4	6	66.7	**Natija: 67%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 18:33:19.601177+00	54	21
198	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-10 17:25:19.601177+00	54	21
199	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Kalit bo'yicha o'rtacha O(1) vaqtda qidiruvchi tuzilma?\n  - To'g'ri javob: **Xesh-jadval**\n- Brauzerdagi "orqaga" tugmasi qaysi tuzilmaga misol?\n  - To'g'ri javob: **Stek**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-07 20:43:19.601177+00	54	22
200	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Stek qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **LIFO**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-14 11:10:19.601177+00	54	22
201	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-13 15:19:19.601177+00	54	23
202	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Jadvaldagi yozuvni yagona aniqlaydigan ustun nima deyiladi?\n  - To'g'ri javob: **Birlamchi kalit**\n- Jadvalning ustuni yana qanday ataladi?\n  - To'g'ri javob: **Atribut**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 13:29:19.601177+00	54	24
203	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 17:50:19.601177+00	54	24
196	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?\n  - To'g'ri javob: **Natijaviylik**\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n- O'zini o'zi chaqiruvchi algoritm qanday ataladi?\n  - To'g'ri javob: **Rekursiv**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 16:20:19.601177+00	54	21
204	2	6	33.3	**Natija: 33%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n- Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?\n  - To'g'ri javob: **LEFT JOIN**\n- Mavjud yozuvni o'zgartirish buyrug'i?\n  - To'g'ri javob: **UPDATE**\n- INNER JOIN nimani qaytaradi?\n  - To'g'ri javob: **Faqat ikkala jadvalda mos keluvchi yozuvlarni**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 16:41:19.601177+00	54	25
205	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n- Natijani kamayish tartibida saralash uchun nima yoziladi?\n  - To'g'ri javob: **ORDER BY ustun DESC**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-11 11:22:19.601177+00	54	25
206	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-04 21:36:19.601177+00	54	26
207	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Xomashyo narxi oshishidan kelib chiqqan inflyatsiya turi?\n  - To'g'ri javob: **Xarajatlar inflyatsiyasi**\n- Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?\n  - To'g'ri javob: **Asosiy stavkani oshiradi**\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 10:27:19.601177+00	54	27
208	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?\n  - To'g'ri javob: **Asosiy stavkani oshiradi**\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 19:40:19.601177+00	54	27
209	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 15:55:19.601177+00	55	21
210	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-14 15:20:19.601177+00	55	23
211	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Dasturni satrma-satr o'qib bajaradigan dastur qanday ataladi?\n  - To'g'ri javob: **Interpretator**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-19 17:43:19.601177+00	55	23
212	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-26 09:18:19.601177+00	55	23
213	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 12:35:19.601177+00	55	24
214	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-10 14:26:19.601177+00	55	25
215	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-17 19:35:19.601177+00	55	25
216	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-06 11:35:19.601177+00	55	26
217	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Narxlar umumiy darajasining pasayishi nima deyiladi?\n  - To'g'ri javob: **Deflyatsiya**\n- Xomashyo narxi oshishidan kelib chiqqan inflyatsiya turi?\n  - To'g'ri javob: **Xarajatlar inflyatsiyasi**\n- Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?\n  - To'g'ri javob: **Asosiy stavkani oshiradi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-07 09:14:19.601177+00	55	27
218	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-12 14:55:19.601177+00	55	27
219	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Davlatning oliy yuridik kuchga ega asosiy qonuni?\n  - To'g'ri javob: **Konstitutsiya**\n- Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?\n  - To'g'ri javob: **Uchta**\n- Qonun Konstitutsiyaga zid bo'lsa…\n  - To'g'ri javob: **u qo'llanilmaydi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-03 09:22:19.601177+00	55	28
220	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Hokimiyatlar bo'linishining asosiy maqsadi?\n  - To'g'ri javob: **Hokimiyatning bir qo'lda to'planishining oldini olish**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 20:16:19.601177+00	55	28
221	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?\n  - To'g'ri javob: **Natijaviylik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 17:06:19.601177+00	56	21
222	4	6	66.7	**Natija: 67%.** Quyidagi savollarda xato bo'ldi:\n\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 13:18:19.601177+00	56	21
223	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-10 20:33:19.601177+00	56	22
224	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-10 13:13:19.601177+00	56	23
225	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Funksional dasturlashda nimadan qochiladi?\n  - To'g'ri javob: **Holat o'zgarishidan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-13 20:04:19.601177+00	56	23
226	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n- Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?\n  - To'g'ri javob: **Oraliq jadval orqali**\n- Quyidagilardan qaysi biri relyatsion MBBT?\n  - To'g'ri javob: **PostgreSQL**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 14:05:19.601177+00	56	24
245	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Davlatning oliy yuridik kuchga ega asosiy qonuni?\n  - To'g'ri javob: **Konstitutsiya**\n- Sud hokimiyatining asosiy xususiyati?\n  - To'g'ri javob: **Mustaqillik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 17:12:19.601177+00	57	28
246	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?\n  - To'g'ri javob: **Uchta**\n- Sud hokimiyatining asosiy xususiyati?\n  - To'g'ri javob: **Mustaqillik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 12:23:19.601177+00	57	28
247	2	6	33.3	**Natija: 33%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n- Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?\n  - To'g'ri javob: **Natijaviylik**\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n- O'zini o'zi chaqiruvchi algoritm qanday ataladi?\n  - To'g'ri javob: **Rekursiv**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 10:56:19.601177+00	58	21
248	1	6	16.7	**Natija: 17%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n- Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?\n  - To'g'ri javob: **Natijaviylik**\n- Binar qidiruvning vaqt murakkabligi qanday?\n  - To'g'ri javob: **O(log n)**\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n- O'zini o'zi chaqiruvchi algoritm qanday ataladi?\n  - To'g'ri javob: **Rekursiv**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-12 12:57:19.601177+00	58	21
249	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Dasturni satrma-satr o'qib bajaradigan dastur qanday ataladi?\n  - To'g'ri javob: **Interpretator**\n- Quyidagilardan qaysi biri OOP tamoyili emas?\n  - To'g'ri javob: **Rekursiya**\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n- Funksional dasturlashda nimadan qochiladi?\n  - To'g'ri javob: **Holat o'zgarishidan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-11 21:09:19.601177+00	58	23
250	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?\n  - To'g'ri javob: **Vorislik**\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n- Funksional dasturlashda nimadan qochiladi?\n  - To'g'ri javob: **Holat o'zgarishidan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-16 19:05:19.601177+00	58	23
251	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n- Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?\n  - To'g'ri javob: **LEFT JOIN**\n- INNER JOIN nimani qaytaradi?\n  - To'g'ri javob: **Faqat ikkala jadvalda mos keluvchi yozuvlarni**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 15:51:19.601177+00	58	25
252	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Talab qonuniga ko'ra narx oshsa, talab miqdori…\n  - To'g'ri javob: **kamayadi**\n- Bozor muvozanati qachon yuzaga keladi?\n  - To'g'ri javob: **Talab va taklif miqdorlari teng bo'lganda**\n- Narx muvozanatdan yuqori bo'lsa nima yuz beradi?\n  - To'g'ri javob: **Taklif ortiqchaligi**\n- Qaysi tovarga talab odatda noelastik?\n  - To'g'ri javob: **Non**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 20:04:19.601177+00	58	26
253	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 09:31:19.601177+00	58	27
335	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Stek qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **LIFO**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 15:34:19.601177+00	66	22
254	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Inflyatsiya qaysi ko'rsatkich bilan o'lchanadi?\n  - To'g'ri javob: **Iste'mol narxlari indeksi**\n- Xomashyo narxi oshishidan kelib chiqqan inflyatsiya turi?\n  - To'g'ri javob: **Xarajatlar inflyatsiyasi**\n- Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?\n  - To'g'ri javob: **Asosiy stavkani oshiradi**\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-14 17:01:19.601177+00	58	27
327	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-18 17:23:19.601177+00	65	23
255	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Inflyatsiya qaysi ko'rsatkich bilan o'lchanadi?\n  - To'g'ri javob: **Iste'mol narxlari indeksi**\n- Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?\n  - To'g'ri javob: **Asosiy stavkani oshiradi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-18 21:27:19.601177+00	58	27
256	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Davlatning oliy yuridik kuchga ega asosiy qonuni?\n  - To'g'ri javob: **Konstitutsiya**\n- Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?\n  - To'g'ri javob: **Uchta**\n- Qonun Konstitutsiyaga zid bo'lsa…\n  - To'g'ri javob: **u qo'llanilmaydi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 21:07:19.601177+00	58	28
257	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Hokimiyatlar bo'linishining asosiy maqsadi?\n  - To'g'ri javob: **Hokimiyatning bir qo'lda to'planishining oldini olish**\n- Sud hokimiyatining asosiy xususiyati?\n  - To'g'ri javob: **Mustaqillik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-12 13:58:19.601177+00	58	28
258	4	6	66.7	**Natija: 67%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?\n  - To'g'ri javob: **Natijaviylik**\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 19:59:19.601177+00	59	21
259	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 19:04:19.601177+00	59	21
260	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-19 11:35:19.601177+00	59	21
261	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-09 17:05:19.601177+00	59	22
262	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-11 10:01:19.601177+00	59	23
263	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Quyidagilardan qaysi biri relyatsion MBBT?\n  - To'g'ri javob: **PostgreSQL**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 16:35:19.601177+00	59	24
264	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Natijani kamayish tartibida saralash uchun nima yoziladi?\n  - To'g'ri javob: **ORDER BY ustun DESC**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 09:41:19.601177+00	59	25
265	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Narx muvozanatdan yuqori bo'lsa nima yuz beradi?\n  - To'g'ri javob: **Taklif ortiqchaligi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-03 18:06:19.601177+00	59	26
266	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-09 10:04:19.601177+00	59	26
267	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Narxlar umumiy darajasining pasayishi nima deyiladi?\n  - To'g'ri javob: **Deflyatsiya**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 18:07:19.601177+00	59	27
268	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-04 16:47:19.601177+00	59	28
269	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 12:55:19.601177+00	60	21
270	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Stek qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **LIFO**\n- Brauzerdagi "orqaga" tugmasi qaysi tuzilmaga misol?\n  - To'g'ri javob: **Stek**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 14:55:19.601177+00	60	22
288	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Inflyatsiya qaysi ko'rsatkich bilan o'lchanadi?\n  - To'g'ri javob: **Iste'mol narxlari indeksi**\n- Narxlar umumiy darajasining pasayishi nima deyiladi?\n  - To'g'ri javob: **Deflyatsiya**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 10:44:19.601177+00	61	27
289	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-15 09:08:19.601177+00	61	27
290	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-05 09:26:19.601177+00	61	28
291	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?\n  - To'g'ri javob: **Natijaviylik**\n- Binar qidiruvning vaqt murakkabligi qanday?\n  - To'g'ri javob: **O(log n)**\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 16:40:19.601177+00	62	21
292	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Brauzerdagi "orqaga" tugmasi qaysi tuzilmaga misol?\n  - To'g'ri javob: **Stek**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 10:12:19.601177+00	62	22
293	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?\n  - To'g'ri javob: **Vorislik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-11 13:05:19.601177+00	62	23
294	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n- Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?\n  - To'g'ri javob: **Oraliq jadval orqali**\n- Jadvalning ustuni yana qanday ataladi?\n  - To'g'ri javob: **Atribut**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 19:07:19.601177+00	62	24
295	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Jadvaldagi yozuvni yagona aniqlaydigan ustun nima deyiladi?\n  - To'g'ri javob: **Birlamchi kalit**\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n- Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?\n  - To'g'ri javob: **Oraliq jadval orqali**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-13 11:39:19.601177+00	62	24
296	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?\n  - To'g'ri javob: **LEFT JOIN**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 13:07:19.601177+00	62	25
297	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 10:18:19.601177+00	62	25
298	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-14 09:40:19.601177+00	62	25
299	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Talab qonuniga ko'ra narx oshsa, talab miqdori…\n  - To'g'ri javob: **kamayadi**\n- Qaysi tovarga talab odatda noelastik?\n  - To'g'ri javob: **Non**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 19:31:19.601177+00	62	26
300	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Inflyatsiya qaysi ko'rsatkich bilan o'lchanadi?\n  - To'g'ri javob: **Iste'mol narxlari indeksi**\n- Xomashyo narxi oshishidan kelib chiqqan inflyatsiya turi?\n  - To'g'ri javob: **Xarajatlar inflyatsiyasi**\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 15:29:19.601177+00	62	27
301	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Davlatning oliy yuridik kuchga ega asosiy qonuni?\n  - To'g'ri javob: **Konstitutsiya**\n- Qonun Konstitutsiyaga zid bo'lsa…\n  - To'g'ri javob: **u qo'llanilmaydi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 15:14:19.601177+00	62	28
302	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?\n  - To'g'ri javob: **Uchta**\n- Hokimiyatlar bo'linishining asosiy maqsadi?\n  - To'g'ri javob: **Hokimiyatning bir qo'lda to'planishining oldini olish**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 16:22:19.601177+00	62	28
336	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 16:11:19.601177+00	66	23
303	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?\n  - To'g'ri javob: **Natijaviylik**\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 12:05:19.601177+00	63	21
304	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-11 20:15:19.601177+00	63	21
305	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Massiv elementiga indeks orqali murojaat qilish murakkabligi?\n  - To'g'ri javob: **O(1)**\n- Kalit bo'yicha o'rtacha O(1) vaqtda qidiruvchi tuzilma?\n  - To'g'ri javob: **Xesh-jadval**\n- Brauzerdagi "orqaga" tugmasi qaysi tuzilmaga misol?\n  - To'g'ri javob: **Stek**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-07 18:26:19.601177+00	63	22
306	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-13 20:51:19.601177+00	63	23
307	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n- Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?\n  - To'g'ri javob: **LEFT JOIN**\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 12:20:19.601177+00	63	25
308	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Talab qonuniga ko'ra narx oshsa, talab miqdori…\n  - To'g'ri javob: **kamayadi**\n- Qaysi tovarga talab odatda noelastik?\n  - To'g'ri javob: **Non**\n- Taklif qonuniga ko'ra narx oshsa, taklif miqdori…\n  - To'g'ri javob: **ortadi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 11:17:19.601177+00	63	26
309	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-05 20:35:19.601177+00	63	26
310	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Inflyatsiya qaysi ko'rsatkich bilan o'lchanadi?\n  - To'g'ri javob: **Iste'mol narxlari indeksi**\n- Xomashyo narxi oshishidan kelib chiqqan inflyatsiya turi?\n  - To'g'ri javob: **Xarajatlar inflyatsiyasi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 10:28:19.601177+00	63	27
311	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Davlatning oliy yuridik kuchga ega asosiy qonuni?\n  - To'g'ri javob: **Konstitutsiya**\n- Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?\n  - To'g'ri javob: **Uchta**\n- Sud hokimiyatining asosiy xususiyati?\n  - To'g'ri javob: **Mustaqillik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 16:28:19.601177+00	63	28
312	4	6	66.7	**Natija: 67%.** Quyidagi savollarda xato bo'ldi:\n\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n- O'zini o'zi chaqiruvchi algoritm qanday ataladi?\n  - To'g'ri javob: **Rekursiv**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-03 12:32:19.601177+00	64	21
313	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Navbat qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **FIFO**\n- Brauzerdagi "orqaga" tugmasi qaysi tuzilmaga misol?\n  - To'g'ri javob: **Stek**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 14:58:19.601177+00	64	22
314	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Stek qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **LIFO**\n- Navbat qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **FIFO**\n- Massiv elementiga indeks orqali murojaat qilish murakkabligi?\n  - To'g'ri javob: **O(1)**\n- Kalit bo'yicha o'rtacha O(1) vaqtda qidiruvchi tuzilma?\n  - To'g'ri javob: **Xesh-jadval**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-15 09:32:19.601177+00	64	22
315	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Dasturni satrma-satr o'qib bajaradigan dastur qanday ataladi?\n  - To'g'ri javob: **Interpretator**\n- Funksional dasturlashda nimadan qochiladi?\n  - To'g'ri javob: **Holat o'zgarishidan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-14 20:56:19.601177+00	64	23
316	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Dasturni satrma-satr o'qib bajaradigan dastur qanday ataladi?\n  - To'g'ri javob: **Interpretator**\n- Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?\n  - To'g'ri javob: **Vorislik**\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n- Funksional dasturlashda nimadan qochiladi?\n  - To'g'ri javob: **Holat o'zgarishidan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-20 10:23:19.601177+00	64	23
317	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Jadvaldagi yozuvni yagona aniqlaydigan ustun nima deyiladi?\n  - To'g'ri javob: **Birlamchi kalit**\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n- Jadvalning ustuni yana qanday ataladi?\n  - To'g'ri javob: **Atribut**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 14:03:19.601177+00	64	24
318	2	6	33.3	**Natija: 33%.** Quyidagi savollarda xato bo'ldi:\n\n- Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?\n  - To'g'ri javob: **LEFT JOIN**\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n- Natijani kamayish tartibida saralash uchun nima yoziladi?\n  - To'g'ri javob: **ORDER BY ustun DESC**\n- Mavjud yozuvni o'zgartirish buyrug'i?\n  - To'g'ri javob: **UPDATE**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 11:17:19.601177+00	64	25
319	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n- Natijani kamayish tartibida saralash uchun nima yoziladi?\n  - To'g'ri javob: **ORDER BY ustun DESC**\n- Mavjud yozuvni o'zgartirish buyrug'i?\n  - To'g'ri javob: **UPDATE**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-14 17:51:19.601177+00	64	25
320	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Qaysi tovarga talab odatda noelastik?\n  - To'g'ri javob: **Non**\n- Taklif qonuniga ko'ra narx oshsa, taklif miqdori…\n  - To'g'ri javob: **ortadi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 11:25:19.601177+00	64	26
321	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Inflyatsiya qaysi ko'rsatkich bilan o'lchanadi?\n  - To'g'ri javob: **Iste'mol narxlari indeksi**\n- Narxlar umumiy darajasining pasayishi nima deyiladi?\n  - To'g'ri javob: **Deflyatsiya**\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 17:37:19.601177+00	64	27
322	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Davlatning oliy yuridik kuchga ega asosiy qonuni?\n  - To'g'ri javob: **Konstitutsiya**\n- Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?\n  - To'g'ri javob: **Uchta**\n- Qonun Konstitutsiyaga zid bo'lsa…\n  - To'g'ri javob: **u qo'llanilmaydi**\n- Sud hokimiyatining asosiy xususiyati?\n  - To'g'ri javob: **Mustaqillik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 14:56:19.601177+00	64	28
323	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?\n  - To'g'ri javob: **Uchta**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 19:32:19.601177+00	64	28
324	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 11:08:19.601177+00	65	21
325	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Navbat qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **FIFO**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 09:04:19.601177+00	65	22
326	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Quyidagilardan qaysi biri OOP tamoyili emas?\n  - To'g'ri javob: **Rekursiya**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-13 19:07:19.601177+00	65	23
328	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Jadvalning ustuni yana qanday ataladi?\n  - To'g'ri javob: **Atribut**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 19:59:19.601177+00	65	24
329	2	6	33.3	**Natija: 33%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n- Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?\n  - To'g'ri javob: **LEFT JOIN**\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n- INNER JOIN nimani qaytaradi?\n  - To'g'ri javob: **Faqat ikkala jadvalda mos keluvchi yozuvlarni**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-07 19:16:19.601177+00	65	25
330	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-10 12:23:19.601177+00	65	25
331	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Bozor muvozanati qachon yuzaga keladi?\n  - To'g'ri javob: **Talab va taklif miqdorlari teng bo'lganda**\n- Qaysi tovarga talab odatda noelastik?\n  - To'g'ri javob: **Non**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 16:25:19.601177+00	65	26
332	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-11 13:43:19.601177+00	65	26
333	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 13:46:19.601177+00	65	27
334	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-04 09:18:19.601177+00	66	21
337	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 15:22:19.601177+00	66	24
338	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-10 18:27:19.601177+00	66	24
339	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-10 10:07:19.601177+00	66	25
340	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Bozor muvozanati qachon yuzaga keladi?\n  - To'g'ri javob: **Talab va taklif miqdorlari teng bo'lganda**\n- Narx muvozanatdan yuqori bo'lsa nima yuz beradi?\n  - To'g'ri javob: **Taklif ortiqchaligi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 09:05:19.601177+00	66	26
341	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-09 13:54:19.601177+00	66	27
342	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-03 15:44:19.601177+00	66	28
343	4	6	66.7	**Natija: 67%.** Quyidagi savollarda xato bo'ldi:\n\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 19:25:19.601177+00	67	21
344	4	6	66.7	**Natija: 67%.** Quyidagi savollarda xato bo'ldi:\n\n- Binar qidiruvning vaqt murakkabligi qanday?\n  - To'g'ri javob: **O(log n)**\n- O'zini o'zi chaqiruvchi algoritm qanday ataladi?\n  - To'g'ri javob: **Rekursiv**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 10:08:19.601177+00	67	21
345	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n- Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?\n  - To'g'ri javob: **Romb**\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-13 17:12:19.601177+00	67	21
346	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?\n  - To'g'ri javob: **Vorislik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-13 11:21:19.601177+00	67	23
347	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?\n  - To'g'ri javob: **Vorislik**\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n- Funksional dasturlashda nimadan qochiladi?\n  - To'g'ri javob: **Holat o'zgarishidan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-19 12:18:19.601177+00	67	23
348	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Jadvaldagi yozuvni yagona aniqlaydigan ustun nima deyiladi?\n  - To'g'ri javob: **Birlamchi kalit**\n- Ikki jadvalni bog'lovchi ustun nima deyiladi?\n  - To'g'ri javob: **Tashqi kalit**\n- Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?\n  - To'g'ri javob: **Oraliq jadval orqali**\n- Quyidagilardan qaysi biri relyatsion MBBT?\n  - To'g'ri javob: **PostgreSQL**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 15:02:19.601177+00	67	24
349	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n- Qaysi biri agregat funksiya emas?\n  - To'g'ri javob: **UPPER**\n- Mavjud yozuvni o'zgartirish buyrug'i?\n  - To'g'ri javob: **UPDATE**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 17:07:19.601177+00	67	25
350	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Taklif qonuniga ko'ra narx oshsa, taklif miqdori…\n  - To'g'ri javob: **ortadi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 14:53:19.601177+00	67	26
351	3	5	60	**Natija: 60%.** Quyidagi savollarda xato bo'ldi:\n\n- Bozor muvozanati qachon yuzaga keladi?\n  - To'g'ri javob: **Talab va taklif miqdorlari teng bo'lganda**\n- Qaysi tovarga talab odatda noelastik?\n  - To'g'ri javob: **Non**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-05 10:36:19.601177+00	67	26
352	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-09 20:42:19.601177+00	67	27
353	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Qonun Konstitutsiyaga zid bo'lsa…\n  - To'g'ri javob: **u qo'llanilmaydi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-06 19:53:19.601177+00	67	28
354	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Davlatning oliy yuridik kuchga ega asosiy qonuni?\n  - To'g'ri javob: **Konstitutsiya**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-13 14:15:19.601177+00	67	28
355	3	6	50	**Natija: 50%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n- Binar qidiruv qanday massivda ishlaydi?\n  - To'g'ri javob: **Faqat saralangan massivda**\n- O'zini o'zi chaqiruvchi algoritm qanday ataladi?\n  - To'g'ri javob: **Rekursiv**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 17:20:19.601177+00	68	21
356	4	6	66.7	**Natija: 67%.** Quyidagi savollarda xato bo'ldi:\n\n- Algoritm deb nimaga aytiladi?\n  - To'g'ri javob: **Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga**\n- O'zini o'zi chaqiruvchi algoritm qanday ataladi?\n  - To'g'ri javob: **Rekursiv**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 17:02:19.601177+00	68	21
357	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Stek qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **LIFO**\n- Navbat qaysi tamoyil asosida ishlaydi?\n  - To'g'ri javob: **FIFO**\n- Kalit bo'yicha o'rtacha O(1) vaqtda qidiruvchi tuzilma?\n  - To'g'ri javob: **Xesh-jadval**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 17:51:19.601177+00	68	22
358	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Quyidagilardan qaysi biri OOP tamoyili emas?\n  - To'g'ri javob: **Rekursiya**\n- Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?\n  - To'g'ri javob: **Vorislik**\n- C++ qanday tilga misol?\n  - To'g'ri javob: **Kompilyatsiya qilinadigan**\n- Funksional dasturlashda nimadan qochiladi?\n  - To'g'ri javob: **Holat o'zgarishidan**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-12 15:41:19.601177+00	68	23
359	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Jadvaldagi yozuvni yagona aniqlaydigan ustun nima deyiladi?\n  - To'g'ri javob: **Birlamchi kalit**\n- Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?\n  - To'g'ri javob: **Oraliq jadval orqali**\n- Quyidagilardan qaysi biri relyatsion MBBT?\n  - To'g'ri javob: **PostgreSQL**\n- Jadvalning ustuni yana qanday ataladi?\n  - To'g'ri javob: **Atribut**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-02 13:29:19.601177+00	68	24
360	2	6	33.3	**Natija: 33%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n- Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?\n  - To'g'ri javob: **LEFT JOIN**\n- Natijani kamayish tartibida saralash uchun nima yoziladi?\n  - To'g'ri javob: **ORDER BY ustun DESC**\n- INNER JOIN nimani qaytaradi?\n  - To'g'ri javob: **Faqat ikkala jadvalda mos keluvchi yozuvlarni**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 17:27:19.601177+00	68	25
361	1	5	20	**Natija: 20%.** Quyidagi savollarda xato bo'ldi:\n\n- Talab qonuniga ko'ra narx oshsa, talab miqdori…\n  - To'g'ri javob: **kamayadi**\n- Bozor muvozanati qachon yuzaga keladi?\n  - To'g'ri javob: **Talab va taklif miqdorlari teng bo'lganda**\n- Narx muvozanatdan yuqori bo'lsa nima yuz beradi?\n  - To'g'ri javob: **Taklif ortiqchaligi**\n- Qaysi tovarga talab odatda noelastik?\n  - To'g'ri javob: **Non**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-03 19:54:19.601177+00	68	26
362	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Xomashyo narxi oshishidan kelib chiqqan inflyatsiya turi?\n  - To'g'ri javob: **Xarajatlar inflyatsiyasi**\n- Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?\n  - To'g'ri javob: **Asosiy stavkani oshiradi**\n- Giperinflyatsiya qachon deyiladi?\n  - To'g'ri javob: **Yillik inflyatsiya 100% dan oshganda**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-07 20:24:19.601177+00	68	27
363	2	5	40	**Natija: 40%.** Quyidagi savollarda xato bo'ldi:\n\n- Hokimiyatlar bo'linishining asosiy maqsadi?\n  - To'g'ri javob: **Hokimiyatning bir qo'lda to'planishining oldini olish**\n- Qonun Konstitutsiyaga zid bo'lsa…\n  - To'g'ri javob: **u qo'llanilmaydi**\n- Sud hokimiyatining asosiy xususiyati?\n  - To'g'ri javob: **Mustaqillik**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 09:51:19.601177+00	68	28
364	6	6	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-06 18:36:19.601177+00	69	21
365	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Brauzerdagi "orqaga" tugmasi qaysi tuzilmaga misol?\n  - To'g'ri javob: **Stek**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 20:23:19.601177+00	69	22
366	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-14 20:31:19.601177+00	69	23
367	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-21 16:04:19.601177+00	69	23
368	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-20 12:08:19.601177+00	69	23
369	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?\n  - To'g'ri javob: **Oraliq jadval orqali**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-04 09:30:19.601177+00	69	24
370	5	6	83.3	**Natija: 83%.** Quyidagi savollarda xato bo'ldi:\n\n- Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?\n  - To'g'ri javob: **HAVING**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-09 18:11:19.601177+00	69	25
371	5	5	100	Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin.	2026-11-04 14:55:19.601177+00	69	26
372	4	5	80	**Natija: 80%.** Quyidagi savollarda xato bo'ldi:\n\n- Inflyatsiya qaysi ko'rsatkich bilan o'lchanadi?\n  - To'g'ri javob: **Iste'mol narxlari indeksi**\n\n**Individual topshiriqlar:**\n1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling.	2026-11-08 10:19:19.601177+00	69	27
\.


--
-- Data for Name: learning_attemptanswer; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_attemptanswer (id, is_correct, attempt_id, choice_id, question_id) FROM stdin;
2060	t	387	657	165
2061	t	387	663	166
2062	t	387	667	167
2063	t	387	672	168
2064	t	387	674	169
2065	f	387	679	170
2066	t	387	681	171
2067	t	387	686	172
2068	f	387	692	173
2069	f	387	693	174
1047	t	196	461	116
1048	f	196	468	117
1049	f	196	471	118
1050	t	196	476	119
1051	t	196	477	120
1052	f	196	482	121
1053	f	197	464	116
1054	t	197	467	117
1055	t	197	472	118
1056	t	197	476	119
1057	f	197	478	120
1058	t	197	481	121
1059	t	198	461	116
1060	t	198	467	117
1061	t	198	472	118
1062	t	198	476	119
1063	t	198	477	120
1064	t	198	481	121
1065	t	199	488	122
1066	t	199	492	123
1067	t	199	494	124
1068	f	199	500	125
1069	f	199	502	126
1070	f	200	487	122
1071	t	200	492	123
1072	t	200	494	124
1073	t	200	499	125
1074	t	200	501	126
1075	t	201	507	127
1076	t	201	509	128
1077	t	201	513	129
1078	f	201	518	130
1079	t	201	523	131
1080	f	202	526	132
1081	t	202	529	133
1082	t	202	533	134
1083	t	202	537	135
1084	f	202	543	136
1085	t	203	527	132
1086	f	203	530	133
1087	t	203	533	134
1088	t	203	537	135
1089	t	203	541	136
1090	f	204	548	137
1091	f	204	552	138
1092	t	204	553	139
1093	t	204	558	140
1094	f	204	562	141
1095	f	204	565	142
1096	f	205	545	137
1097	t	205	549	138
1098	f	205	556	139
1099	f	205	560	140
1100	t	205	561	141
1101	t	205	568	142
1102	t	206	572	143
1103	t	206	574	144
1104	t	206	577	145
1105	t	206	582	146
1106	t	206	588	147
1107	t	207	591	148
1108	t	207	596	149
1109	f	207	600	150
1110	f	207	602	151
1111	f	207	607	152
1112	t	208	591	148
1113	t	208	596	149
1114	t	208	599	150
1115	f	208	604	151
1116	f	208	605	152
1117	f	209	462	116
1118	t	209	467	117
1119	t	209	472	118
1120	t	209	476	119
1121	t	209	477	120
1122	t	209	481	121
1123	t	210	507	127
1124	t	210	509	128
1125	t	210	513	129
1126	t	210	520	130
1127	t	210	523	131
1128	f	211	508	127
1129	t	211	509	128
1130	t	211	513	129
1131	t	211	520	130
1132	t	211	523	131
1133	t	212	507	127
1134	t	212	509	128
1135	t	212	513	129
1136	t	212	520	130
1137	t	212	523	131
1138	t	213	527	132
1139	f	213	532	133
1140	t	213	533	134
1141	t	213	537	135
1142	t	213	541	136
1143	t	214	546	137
1144	t	214	549	138
1145	t	214	553	139
1146	t	214	558	140
1147	t	214	561	141
1148	t	214	568	142
1149	t	215	546	137
1150	t	215	549	138
1151	t	215	553	139
1152	t	215	558	140
1153	t	215	561	141
1154	t	215	568	142
1155	t	216	572	143
1156	t	216	574	144
1157	t	216	577	145
1158	t	216	582	146
1159	t	216	588	147
1160	t	217	591	148
1161	f	217	594	149
1162	f	217	597	150
1163	f	217	604	151
1164	t	217	606	152
1165	t	218	591	148
1166	t	218	596	149
1167	t	218	599	150
1168	t	218	601	151
1169	t	218	606	152
1170	f	219	609	153
1171	f	219	615	154
1172	t	219	618	155
1173	f	219	623	156
1174	t	219	628	157
1175	t	220	610	153
1176	t	220	613	154
1177	f	220	620	155
1178	t	220	622	156
1179	t	220	628	157
1180	t	221	461	116
1181	f	221	465	117
1182	t	221	472	118
1183	t	221	476	119
1184	t	221	477	120
1185	t	221	481	121
1186	t	222	461	116
1187	t	222	467	117
1188	f	222	471	118
1189	t	222	476	119
1190	f	222	480	120
1191	t	222	481	121
1192	t	223	488	122
1193	t	223	492	123
1194	t	223	494	124
1195	t	223	499	125
1196	t	223	501	126
1197	t	224	507	127
1198	t	224	509	128
1199	t	224	513	129
1200	t	224	520	130
1201	t	224	523	131
1202	t	225	507	127
1203	t	225	509	128
1204	t	225	513	129
1205	t	225	520	130
1206	f	225	521	131
1207	t	226	527	132
1208	f	226	532	133
1209	f	226	534	134
1210	f	226	538	135
1211	t	226	541	136
1212	t	227	546	137
1213	t	227	549	138
1214	f	227	556	139
1215	f	227	559	140
1216	f	227	562	141
1217	t	227	568	142
1218	t	228	572	143
1219	f	228	575	144
1220	t	228	577	145
1221	t	228	582	146
1222	t	228	588	147
1223	t	229	572	143
1224	t	229	574	144
1225	t	229	577	145
1226	t	229	582	146
1227	t	229	588	147
1228	t	230	591	148
1229	f	230	594	149
1230	t	230	599	150
1231	t	230	601	151
1232	t	230	606	152
1233	t	231	591	148
1234	t	231	596	149
1235	t	231	599	150
1236	f	231	603	151
1237	f	231	607	152
1238	f	232	462	116
1239	t	232	467	117
1240	t	232	472	118
1241	t	232	476	119
1242	t	232	477	120
1243	t	232	481	121
1244	f	233	463	116
1245	t	233	467	117
1246	t	233	472	118
1247	t	233	476	119
1248	t	233	477	120
1249	t	233	481	121
1250	t	234	488	122
1251	t	234	492	123
1252	t	234	494	124
1253	f	234	500	125
1254	t	234	501	126
1255	t	235	488	122
1256	t	235	492	123
1257	t	235	494	124
1258	t	235	499	125
1259	t	235	501	126
1260	t	236	507	127
1261	t	236	509	128
1262	f	236	514	129
1263	t	236	520	130
1264	t	236	523	131
1265	t	237	527	132
1266	t	237	529	133
1267	t	237	533	134
1268	t	237	537	135
1269	t	237	541	136
1270	t	238	527	132
1271	t	238	529	133
1272	t	238	533	134
1273	t	238	537	135
1274	t	238	541	136
1275	t	239	546	137
1276	t	239	549	138
1277	t	239	553	139
1278	t	239	558	140
1279	t	239	561	141
1280	t	239	568	142
1281	t	240	546	137
1282	t	240	549	138
1283	t	240	553	139
1284	f	240	560	140
1285	t	240	561	141
1286	t	240	568	142
1287	t	241	546	137
1288	t	241	549	138
1289	t	241	553	139
1290	t	241	558	140
1291	t	241	561	141
1292	t	241	568	142
1293	t	242	572	143
1294	t	242	574	144
1295	t	242	577	145
1296	t	242	582	146
1297	t	242	588	147
1298	t	243	572	143
1299	t	243	574	144
1300	t	243	577	145
1301	t	243	582	146
1302	f	243	586	147
1303	t	244	591	148
1304	t	244	596	149
1305	t	244	599	150
1306	t	244	601	151
1307	t	244	606	152
1308	f	245	609	153
1309	t	245	613	154
1310	t	245	618	155
1311	t	245	622	156
1312	f	245	625	157
1313	t	246	610	153
1314	f	246	616	154
1315	t	246	618	155
1316	t	246	622	156
1317	f	246	625	157
1318	f	247	462	116
1319	f	247	465	117
1320	t	247	472	118
1321	t	247	476	119
1322	f	247	478	120
1323	f	247	482	121
1324	f	248	463	116
1325	f	248	466	117
1326	t	248	472	118
1327	f	248	475	119
1328	f	248	479	120
1329	f	248	483	121
1330	f	249	508	127
1331	f	249	512	128
1332	t	249	513	129
1333	f	249	519	130
1334	f	249	522	131
1335	t	250	507	127
1336	t	250	509	128
1337	f	250	514	129
1338	f	250	518	130
1339	f	250	522	131
1340	f	251	545	137
1341	f	251	550	138
1342	t	251	553	139
1343	t	251	558	140
1344	t	251	561	141
1345	f	251	565	142
1346	f	252	569	143
1347	f	252	575	144
1348	f	252	579	145
1349	f	252	581	146
1350	t	252	588	147
1351	t	253	591	148
1352	t	253	596	149
1353	t	253	599	150
1354	t	253	601	151
1355	f	253	607	152
1356	f	254	590	148
1357	t	254	596	149
1358	f	254	597	150
1359	f	254	604	151
1360	f	254	607	152
1361	f	255	592	148
1362	t	255	596	149
1363	t	255	599	150
1364	f	255	602	151
1365	t	255	606	152
1366	f	256	609	153
1367	f	256	615	154
1368	t	256	618	155
1369	f	256	621	156
1370	t	256	628	157
1371	t	257	610	153
1372	t	257	613	154
1373	f	257	620	155
1374	t	257	622	156
1375	f	257	627	157
1376	t	258	461	116
1377	f	258	466	117
1378	f	258	469	118
1379	t	258	476	119
1380	t	258	477	120
1381	t	258	481	121
1382	t	259	461	116
1383	t	259	467	117
1384	t	259	472	118
1385	t	259	476	119
1386	f	259	480	120
1387	t	259	481	121
1388	t	260	461	116
1389	t	260	467	117
1390	t	260	472	118
1391	t	260	476	119
1392	t	260	477	120
1393	t	260	481	121
1394	t	261	488	122
1395	t	261	492	123
1396	t	261	494	124
1397	t	261	499	125
1398	t	261	501	126
1399	t	262	507	127
1400	t	262	509	128
1401	t	262	513	129
1402	f	262	517	130
1403	t	262	523	131
1404	t	263	527	132
1405	t	263	529	133
1406	t	263	533	134
1407	f	263	539	135
1408	t	263	541	136
1409	t	264	546	137
1410	t	264	549	138
1411	t	264	553	139
1412	f	264	560	140
1413	t	264	561	141
1414	t	264	568	142
1415	t	265	572	143
1416	t	265	574	144
1417	f	265	580	145
1418	t	265	582	146
1419	t	265	588	147
1420	t	266	572	143
1421	t	266	574	144
1422	t	266	577	145
1423	t	266	582	146
1424	t	266	588	147
1425	t	267	591	148
1426	f	267	594	149
1427	t	267	599	150
1428	t	267	601	151
1429	t	267	606	152
1430	t	268	610	153
1431	t	268	613	154
1432	t	268	618	155
1433	t	268	622	156
1434	t	268	628	157
1435	t	269	461	116
1436	t	269	467	117
1437	f	269	471	118
1438	t	269	476	119
1439	t	269	477	120
1440	t	269	481	121
1441	f	270	485	122
1442	t	270	492	123
1443	t	270	494	124
1444	t	270	499	125
1445	f	270	503	126
1446	t	271	488	122
1447	t	271	492	123
1448	t	271	494	124
1449	t	271	499	125
1450	t	271	501	126
1451	t	272	507	127
1452	f	272	512	128
1453	f	272	515	129
1454	t	272	520	130
1455	f	272	524	131
1456	t	273	527	132
1457	t	273	529	133
1458	f	273	534	134
1459	f	273	540	135
1460	f	273	544	136
1461	t	274	527	132
1462	f	274	531	133
1463	t	274	533	134
1464	t	274	537	135
1465	t	274	541	136
1466	t	275	546	137
1467	t	275	549	138
1468	t	275	553	139
1469	t	275	558	140
1470	t	275	561	141
1471	f	275	565	142
1472	t	276	546	137
1473	t	276	549	138
1474	f	276	555	139
1475	f	276	557	140
1476	f	276	564	141
1477	t	276	568	142
1478	t	277	591	148
1479	t	277	596	149
1480	t	277	599	150
1481	f	277	604	151
1482	t	277	606	152
1483	t	278	591	148
1484	t	278	596	149
1485	t	278	599	150
1486	f	278	602	151
1487	t	278	606	152
1488	f	279	609	153
1489	t	279	613	154
1490	f	279	617	155
1491	t	279	622	156
1492	t	279	628	157
1493	t	280	461	116
1494	t	280	467	117
1495	t	280	472	118
1496	t	280	476	119
1497	t	280	477	120
1498	t	280	481	121
1499	t	281	461	116
1500	t	281	467	117
1501	t	281	472	118
1502	t	281	476	119
1503	t	281	477	120
1504	t	281	481	121
1505	f	282	485	122
1506	t	282	492	123
1507	t	282	494	124
1508	t	282	499	125
1509	t	282	501	126
1510	t	283	507	127
1511	t	283	509	128
1512	t	283	513	129
1513	t	283	520	130
1514	t	283	523	131
1515	t	284	527	132
1516	t	284	529	133
1517	t	284	533	134
1518	t	284	537	135
1519	t	284	541	136
1520	t	285	546	137
1521	t	285	549	138
1522	t	285	553	139
1523	t	285	558	140
1524	t	285	561	141
1525	t	285	568	142
1526	t	286	546	137
1527	t	286	549	138
1528	t	286	553	139
1529	t	286	558	140
1530	t	286	561	141
1531	t	286	568	142
1532	t	287	572	143
1533	f	287	576	144
1534	f	287	580	145
1535	t	287	582	146
1536	t	287	588	147
1537	f	288	592	148
1538	f	288	595	149
1539	t	288	599	150
1540	t	288	601	151
1541	t	288	606	152
1542	t	289	591	148
1543	t	289	596	149
1544	t	289	599	150
1545	t	289	601	151
1546	t	289	606	152
1547	t	290	610	153
1548	t	290	613	154
1549	t	290	618	155
1550	t	290	622	156
1551	t	290	628	157
1552	t	291	461	116
1553	f	291	466	117
1554	t	291	472	118
1555	f	291	475	119
1556	f	291	479	120
1557	t	291	481	121
1558	t	292	488	122
1559	t	292	492	123
1560	t	292	494	124
1561	t	292	499	125
1562	f	292	503	126
1563	t	293	507	127
1564	t	293	509	128
1565	f	293	516	129
1566	t	293	520	130
1567	t	293	523	131
1568	t	294	527	132
1569	f	294	531	133
1570	f	294	535	134
1571	t	294	537	135
1572	f	294	542	136
1573	f	295	525	132
1574	f	295	532	133
1575	f	295	535	134
1576	t	295	537	135
1577	t	295	541	136
1578	t	296	546	137
1579	f	296	552	138
1580	t	296	553	139
1581	t	296	558	140
1582	t	296	561	141
1583	t	296	568	142
1584	f	297	547	137
1585	t	297	549	138
1586	t	297	553	139
1587	t	297	558	140
1588	t	297	561	141
1589	t	297	568	142
1590	f	298	548	137
1591	t	298	549	138
1592	t	298	553	139
1593	t	298	558	140
1594	t	298	561	141
1595	t	298	568	142
1596	f	299	570	143
1597	t	299	574	144
1598	t	299	577	145
1599	f	299	584	146
1600	t	299	588	147
1601	f	300	590	148
1602	t	300	596	149
1603	f	300	598	150
1604	t	300	601	151
1605	f	300	605	152
1606	f	301	609	153
1607	t	301	613	154
1608	t	301	618	155
1609	f	301	624	156
1610	t	301	628	157
1611	t	302	610	153
1612	f	302	616	154
1613	f	302	619	155
1614	t	302	622	156
1615	t	302	628	157
1616	t	303	461	116
1617	f	303	468	117
1618	f	303	470	118
1619	t	303	476	119
1620	f	303	479	120
1621	t	303	481	121
1622	t	304	461	116
1623	t	304	467	117
1624	t	304	472	118
1625	t	304	476	119
1626	t	304	477	120
1627	t	304	481	121
1628	t	305	488	122
1629	t	305	492	123
1630	f	305	495	124
1631	f	305	500	125
1632	f	305	502	126
1633	t	306	507	127
1634	t	306	509	128
1635	t	306	513	129
1636	t	306	520	130
1637	t	306	523	131
1638	f	307	547	137
1639	f	307	550	138
1640	f	307	556	139
1641	t	307	558	140
1642	t	307	561	141
1643	t	307	568	142
1644	f	308	570	143
1645	t	308	574	144
1646	t	308	577	145
1647	f	308	584	146
1648	f	308	587	147
1649	t	309	572	143
1650	t	309	574	144
1651	t	309	577	145
1652	t	309	582	146
1653	t	309	588	147
1654	f	310	589	148
1655	t	310	596	149
1656	f	310	597	150
1657	t	310	601	151
1658	t	310	606	152
1659	f	311	609	153
1660	f	311	614	154
1661	t	311	618	155
1662	t	311	622	156
1663	f	311	626	157
1664	t	312	461	116
1665	t	312	467	117
1666	f	312	470	118
1667	t	312	476	119
1668	t	312	477	120
1669	f	312	482	121
1670	t	313	488	122
1671	f	313	489	123
1672	t	313	494	124
1673	t	313	499	125
1674	f	313	503	126
1675	f	314	485	122
1676	f	314	490	123
1677	f	314	495	124
1678	f	314	500	125
1679	t	314	501	126
1680	f	315	505	127
1681	t	315	509	128
1682	t	315	513	129
1683	t	315	520	130
1684	f	315	524	131
1685	f	316	505	127
1686	t	316	509	128
1687	f	316	515	129
1688	f	316	518	130
1689	f	316	521	131
1690	f	317	526	132
1691	f	317	532	133
1692	t	317	533	134
1693	t	317	537	135
1694	f	317	542	136
1695	t	318	546	137
1696	f	318	550	138
1697	f	318	556	139
1698	f	318	559	140
1699	f	318	563	141
1700	t	318	568	142
1701	t	319	546	137
1702	t	319	549	138
1703	f	319	556	139
1704	f	319	560	140
1705	f	319	562	141
1706	t	319	568	142
1707	t	320	572	143
1708	t	320	574	144
1709	t	320	577	145
1710	f	320	584	146
1711	f	320	587	147
1712	f	321	592	148
1713	f	321	593	149
1714	t	321	599	150
1715	t	321	601	151
1716	f	321	605	152
1717	f	322	609	153
1718	f	322	615	154
1719	t	322	618	155
1720	f	322	623	156
1721	f	322	627	157
1722	t	323	610	153
1723	f	323	614	154
1724	t	323	618	155
1725	t	323	622	156
1726	t	323	628	157
1727	t	324	461	116
1728	t	324	467	117
1729	f	324	470	118
1730	t	324	476	119
1731	t	324	477	120
1732	t	324	481	121
1733	t	325	488	122
1734	f	325	489	123
1735	t	325	494	124
1736	t	325	499	125
1737	t	325	501	126
1738	t	326	507	127
1739	f	326	511	128
1740	t	326	513	129
1741	t	326	520	130
1742	t	326	523	131
1743	t	327	507	127
1744	t	327	509	128
1745	t	327	513	129
1746	f	327	517	130
1747	t	327	523	131
1748	t	328	527	132
1749	t	328	529	133
1750	t	328	533	134
1751	t	328	537	135
1752	f	328	542	136
1753	f	329	545	137
1754	f	329	550	138
1755	f	329	556	139
1756	t	329	558	140
1757	t	329	561	141
1758	f	329	566	142
1759	t	330	546	137
1760	t	330	549	138
1761	f	330	556	139
1762	t	330	558	140
1763	t	330	561	141
1764	t	330	568	142
1765	t	331	572	143
1766	f	331	575	144
1767	t	331	577	145
1768	f	331	584	146
1769	t	331	588	147
1770	t	332	572	143
1771	t	332	574	144
1772	t	332	577	145
1773	t	332	582	146
1774	t	332	588	147
1775	t	333	591	148
1776	t	333	596	149
1777	t	333	599	150
1778	t	333	601	151
1779	f	333	607	152
1780	t	334	461	116
1781	t	334	467	117
1782	t	334	472	118
1783	t	334	476	119
1784	t	334	477	120
1785	t	334	481	121
1786	f	335	486	122
1787	t	335	492	123
1788	t	335	494	124
1789	t	335	499	125
1790	t	335	501	126
1791	t	336	507	127
1792	t	336	509	128
1793	t	336	513	129
1794	f	336	518	130
1795	t	336	523	131
1796	t	337	527	132
1797	f	337	530	133
1798	t	337	533	134
1799	t	337	537	135
1800	t	337	541	136
1801	t	338	527	132
1802	t	338	529	133
1803	t	338	533	134
1804	t	338	537	135
1805	t	338	541	136
1806	t	339	546	137
1807	t	339	549	138
1808	t	339	553	139
1809	t	339	558	140
1810	t	339	561	141
1811	t	339	568	142
1812	t	340	572	143
1813	f	340	575	144
1814	f	340	579	145
1815	t	340	582	146
1816	t	340	588	147
1817	t	341	591	148
1818	t	341	596	149
1819	t	341	599	150
1820	t	341	601	151
1821	t	341	606	152
1822	t	342	610	153
1823	t	342	613	154
1824	t	342	618	155
1825	t	342	622	156
1826	t	342	628	157
1827	t	343	461	116
1828	t	343	467	117
1829	f	343	469	118
1830	t	343	476	119
1831	f	343	478	120
1832	t	343	481	121
1833	t	344	461	116
1834	t	344	467	117
1835	t	344	472	118
1836	f	344	474	119
1837	t	344	477	120
1838	f	344	482	121
1839	f	345	464	116
1840	t	345	467	117
1841	f	345	469	118
1842	t	345	476	119
1843	f	345	480	120
1844	t	345	481	121
1845	t	346	507	127
1846	t	346	509	128
1847	f	346	516	129
1848	t	346	520	130
1849	t	346	523	131
1850	t	347	507	127
1851	t	347	509	128
1852	f	347	515	129
1853	f	347	518	130
1854	f	347	521	131
1855	f	348	526	132
1856	f	348	532	133
1857	f	348	534	134
1858	f	348	538	135
1859	t	348	541	136
1860	f	349	547	137
1861	t	349	549	138
1862	f	349	556	139
1863	t	349	558	140
1864	f	349	562	141
1865	t	349	568	142
1866	t	350	572	143
1867	t	350	574	144
1868	t	350	577	145
1869	t	350	582	146
1870	f	350	585	147
1871	t	351	572	143
1872	f	351	575	144
1873	t	351	577	145
1874	f	351	583	146
1875	t	351	588	147
1876	t	352	591	148
1877	t	352	596	149
1878	t	352	599	150
1879	t	352	601	151
1880	t	352	606	152
1881	t	353	610	153
1882	t	353	613	154
1883	t	353	618	155
1884	f	353	624	156
1885	t	353	628	157
1886	f	354	612	153
1887	t	354	613	154
1888	t	354	618	155
1889	t	354	622	156
1890	t	354	628	157
1891	f	355	463	116
1892	t	355	467	117
1893	t	355	472	118
1894	t	355	476	119
1895	f	355	480	120
1896	f	355	483	121
1897	f	356	462	116
1898	t	356	467	117
1899	t	356	472	118
1900	t	356	476	119
1901	t	356	477	120
1902	f	356	483	121
1903	f	357	485	122
1904	f	357	490	123
1905	t	357	494	124
1906	f	357	498	125
1907	t	357	501	126
1908	t	358	507	127
1909	f	358	510	128
1910	f	358	514	129
1911	f	358	518	130
1912	f	358	524	131
1913	f	359	526	132
1914	t	359	529	133
1915	f	359	536	134
1916	f	359	540	135
1917	f	359	542	136
1918	f	360	547	137
1919	f	360	552	138
1920	t	360	553	139
1921	f	360	560	140
1922	t	360	561	141
1923	f	360	566	142
1924	f	361	569	143
1925	f	361	576	144
1926	f	361	579	145
1927	f	361	583	146
1928	t	361	588	147
1929	t	362	591	148
1930	t	362	596	149
1931	f	362	597	150
1932	f	362	602	151
1933	f	362	608	152
1934	t	363	610	153
1935	t	363	613	154
1936	f	363	619	155
1937	f	363	624	156
1938	f	363	625	157
1939	t	364	461	116
1940	t	364	467	117
1941	t	364	472	118
1942	t	364	476	119
1943	t	364	477	120
1944	t	364	481	121
1945	t	365	488	122
1946	t	365	492	123
1947	t	365	494	124
1948	t	365	499	125
1949	f	365	504	126
1950	t	366	507	127
1951	t	366	509	128
1952	t	366	513	129
1953	t	366	520	130
1954	t	366	523	131
1955	t	367	507	127
1956	t	367	509	128
1957	t	367	513	129
1958	t	367	520	130
1959	t	367	523	131
1960	t	368	507	127
1961	t	368	509	128
1962	t	368	513	129
1963	t	368	520	130
1964	t	368	523	131
1965	t	369	527	132
1966	t	369	529	133
1967	f	369	535	134
1968	t	369	537	135
1969	t	369	541	136
1970	f	370	547	137
1971	t	370	549	138
1972	t	370	553	139
1973	t	370	558	140
1974	t	370	561	141
1975	t	370	568	142
1976	t	371	572	143
1977	t	371	574	144
1978	t	371	577	145
1979	t	371	582	146
1980	t	371	588	147
1981	f	372	590	148
1982	t	372	596	149
1983	t	372	599	150
1984	t	372	601	151
1985	t	372	606	152
1986	f	373	464	116
1987	t	373	467	117
1988	f	373	470	118
1989	f	373	474	119
1990	t	373	477	120
1991	f	373	482	121
1992	f	374	463	116
1993	f	374	468	117
1994	t	374	472	118
1995	t	374	476	119
1996	t	374	477	120
1997	t	374	481	121
1998	t	375	507	127
1999	f	375	512	128
2000	t	375	513	129
2001	f	375	518	130
2002	t	375	523	131
2003	t	376	507	127
2004	t	376	509	128
2005	t	376	513	129
2006	t	376	520	130
2007	t	376	523	131
2008	t	377	507	127
2009	f	377	512	128
2010	t	377	513	129
2011	t	377	520	130
2012	t	377	523	131
2013	f	378	525	132
2014	f	378	532	133
2015	f	378	535	134
2016	t	378	537	135
2017	f	378	542	136
2018	t	379	546	137
2019	f	379	551	138
2020	t	379	553	139
2021	t	379	558	140
2022	f	379	562	141
2023	f	379	566	142
2024	t	380	546	137
2025	t	380	549	138
2026	f	380	556	139
2027	t	380	558	140
2028	t	380	561	141
2029	t	380	568	142
2030	t	381	572	143
2031	t	381	574	144
2032	t	381	577	145
2033	t	381	582	146
2034	t	381	588	147
2035	t	382	591	148
2036	t	382	596	149
2037	f	382	598	150
2038	t	382	601	151
2039	f	382	607	152
2040	t	383	591	148
2041	t	383	596	149
2042	t	383	599	150
2043	t	383	601	151
2044	t	383	606	152
2045	f	384	611	153
2046	f	384	614	154
2047	t	384	618	155
2048	f	384	624	156
2049	t	384	628	157
2050	t	385	610	153
2051	t	385	613	154
2052	t	385	618	155
2053	t	385	622	156
2054	f	385	626	157
2055	t	386	640	160
2056	t	386	642	161
2057	f	386	645	162
2058	t	386	650	163
2059	t	386	655	164
\.


--
-- Data for Name: learning_chatmessage; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_chatmessage (id, mode, language, role, content, created_at, user_id, topic_id) FROM stdin;
5	language	ru	user	good evening!	2026-12-03 12:59:41.616968+00	9	\N
6	language	ru	assistant	_(Demo rejim: AI kaliti ulanmagan. Javob manbadan kalit so'zlar bo'yicha olingan.)_\n\nGreat! Keep practicing. / Отлично! Продолжайте. — Haqiqiy suhbat uchun AI kalitini ulang.	2026-12-03 12:59:41.618828+00	9	\N
11	topic		user	Binar qidiruv nima uchun faqat saralangan massivda ishlaydi?	2026-11-24 19:23:19.601177+00	54	12
12	topic		assistant	Yaxshi savol! Binar qidiruv har qadamda **o'rtadagi element** bilan taqqoslaydi:\n\n1. Agar qidirilayotgan son o'rtadagidan kichik bo'lsa — chap yarmida qidiriladi.\n2. Katta bo'lsa — o'ng yarmida.\n\nBu mantiq faqat elementlar **tartiblangan** bo'lsagina to'g'ri ishlaydi. Manbada ham shunday deyilgan: «Binar qidiruv faqat saralangan massivda ishlaydi va uning murakkabligi O(log n) ga teng».	2026-11-24 19:10:19.601177+00	54	12
13	topic		user	O(log n) ni oddiy misolda tushuntirib bera olasizmi?	2026-11-24 19:57:19.601177+00	54	12
14	topic		assistant	Albatta. 1024 ta elementli saralangan massivni olaylik. Har qadamda qidiruv sohasi ikki marta kichrayadi:\n\n- 1024 → 512 → 256 → 128 → 64 → 32 → 16 → 8 → 4 → 2 → 1\n\nYa'ni ko'pi bilan **10 ta** taqqoslash yetadi, chunki 2¹⁰ = 1024. Chiziqli qidiruvda esa 1024 tagacha taqqoslash kerak bo'lardi.	2026-11-24 20:01:19.601177+00	54	12
15	language	en	user	hello bor whatsapp?	2026-12-03 13:42:52.54639+00	54	\N
16	language	en	assistant	_(Demo rejim: AI kaliti ulanmagan. Javob manbadan kalit so'zlar bo'yicha olingan.)_\n\nGreat! Keep practicing. / Отлично! Продолжайте. — Haqiqiy suhbat uchun AI kalitini ulang.	2026-12-03 13:42:52.551317+00	54	\N
17	general		user	salom	2026-12-03 13:51:58.764106+00	54	\N
18	general		assistant	_(Demo rejim: AI kaliti ulanmagan. Javob manbadan kalit so'zlar bo'yicha olingan.)_\n\nBu savolga javob berish uchun manba tanlanmagan. Mavzu sahifasidan savol bering.	2026-12-03 13:51:58.769379+00	54	\N
\.


--
-- Data for Name: learning_choice; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_choice (id, text, is_correct, "order", question_id) FROM stdin;
657	is	t	0	165
658	are	f	1	165
659	be	f	2	165
660	am	f	3	165
661	drinking	f	0	166
662	drank	f	1	166
663	drink	t	2	166
664	drinks	f	3	166
665	going	f	0	167
666	go	f	1	167
667	went	t	2	167
668	have gone	f	3	167
669	many	f	0	168
670	a	f	1	168
671	some	f	2	168
672	any	t	3	168
673	during	f	0	169
674	since	t	1	169
675	from	f	2	169
676	for	f	3	169
677	would stay	f	0	170
678	stayed	f	1	170
679	stay	f	2	170
680	will stay	t	3	170
681	didn't	t	0	171
682	don't	f	1	171
683	not	f	2	171
684	won't	f	3	171
685	finishes	f	0	172
686	had been finished	t	1	172
687	was finishing	f	2	172
688	has finished	f	3	172
689	cast	t	0	173
690	put	f	1	173
691	threw	f	2	173
692	made	f	3	173
693	Hardly	f	0	174
694	As soon	f	1	174
695	Scarcely	f	2	174
696	No sooner	t	3	174
225	is	t	0	57
226	am	f	1	57
227	be	f	2	57
228	are	f	3	57
229	drinking	f	0	58
230	drink	t	1	58
231	drinks	f	2	58
232	drank	f	3	58
233	some	f	0	59
234	any	t	1	59
235	a	f	2	59
236	many	f	3	59
237	go	f	0	60
238	went	t	1	60
239	going	f	2	60
240	have gone	f	3	60
241	stay	f	0	61
242	would stay	f	1	61
243	will stay	t	2	61
244	stayed	f	3	61
245	since	t	0	62
246	during	f	1	62
247	from	f	2	62
248	for	f	3	62
249	had been finished	t	0	63
250	finishes	f	1	63
251	was finishing	f	2	63
252	has finished	f	3	63
253	didn't	t	0	64
254	not	f	1	64
255	won't	f	2	64
256	don't	f	3	64
257	As soon	f	0	65
258	Hardly	f	1	65
259	No sooner	t	2	65
260	Scarcely	f	3	65
261	put	f	0	66
262	threw	f	1	66
263	cast	t	2	66
264	made	f	3	66
583	Restoran	f	2	146
584	Sayohat	f	3	146
585	o'zgarmaydi	f	0	147
586	kamayadi	f	1	147
587	nolga tushadi	f	2	147
588	ortadi	t	3	147
589	Soliq stavkasi	f	0	148
590	Valyuta kursi	f	1	148
591	Iste'mol narxlari indeksi	t	2	148
592	Ishsizlik darajasi	f	3	148
593	Retsessiya	f	0	149
594	Stagflyatsiya	f	1	149
595	Devalvatsiya	f	2	149
596	Deflyatsiya	t	3	149
597	Talab inflyatsiyasi	f	0	150
598	Yashirin inflyatsiya	f	1	150
599	Xarajatlar inflyatsiyasi	t	2	150
600	Giperinflyatsiya	f	3	150
601	Asosiy stavkani oshiradi	t	0	151
602	Ko'proq pul chiqaradi	f	1	151
603	Importni taqiqlaydi	f	2	151
604	Soliqlarni bekor qiladi	f	3	151
605	Ish haqi oshganda	f	0	152
606	Yillik inflyatsiya 100% dan oshganda	t	1	152
607	Narxlar tushganda	f	2	152
608	Yillik 5% bo'lganda	f	3	152
609	Fuqarolik kodeksi	f	0	153
610	Konstitutsiya	t	1	153
611	Prezident farmoni	f	2	153
612	Hukumat qarori	f	3	153
613	Uchta	t	0	154
614	Beshta	f	1	154
615	To'rtta	f	2	154
616	Ikkita	f	3	154
617	Saylovlarni bekor qilish	f	0	155
618	Hokimiyatning bir qo'lda to'planishining oldini olish	t	1	155
619	Soliqlarni kamaytirish	f	2	155
620	Sudlarni tugatish	f	3	155
621	ikkalasi teng kuchga ega	f	0	156
622	u qo'llanilmaydi	t	1	156
623	qonun ustun turadi	f	2	156
624	Konstitutsiya o'zgaradi	f	3	156
625	Qonun chiqarish	f	0	157
626	Saylovlarni o'tkazish	f	1	157
627	Ijro hokimiyatiga bo'ysunish	f	2	157
628	Mustaqillik	t	3	157
629	Yozma	t	0	158
630	Og'zaki	f	1	158
631	Faqat elektron	f	2	158
632	Ixtiyoriy	f	3	158
633	Xodim va kasaba uyushmasi	f	0	159
634	Ikki xodim	f	1	159
635	Ish beruvchi va sud	f	2	159
636	Xodim va ish beruvchi	t	3	159
637	go	f	0	160
638	going	f	1	160
639	have gone	f	2	160
640	went	t	3	160
641	some	f	0	161
642	any	t	1	161
643	a	f	2	161
644	many	f	3	161
645	during	f	0	162
646	from	f	1	162
647	since	t	2	162
648	for	f	3	162
649	was finishing	f	0	163
650	had been finished	t	1	163
651	has finished	f	2	163
652	finishes	f	3	163
653	won't	f	0	164
654	not	f	1	164
655	didn't	t	2	164
656	don't	f	3	164
461	Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga	t	0	116
462	Istalgan dasturlash tilidagi kodga	f	1	116
463	Kompyuterning qurilmasiga	f	2	116
464	Faqat matematik formulaga	f	3	116
465	Diskretlik	f	0	117
466	Ommaviylik	f	1	117
467	Natijaviylik	t	2	117
468	Tushunarlilik	f	3	117
469	To'rtburchak	f	0	118
470	Oval	f	1	118
471	Parallelogramm	f	2	118
472	Romb	t	3	118
473	O(n²)	f	0	119
474	O(1)	f	1	119
475	O(n)	f	2	119
476	O(log n)	t	3	119
477	Faqat saralangan massivda	t	0	120
478	Istalgan massivda	f	1	120
479	Faqat bo'sh massivda	f	2	120
480	Faqat satrlar massivida	f	3	120
481	Rekursiv	t	0	121
482	Tarmoqlanuvchi	f	1	121
483	Parallel	f	2	121
484	Chiziqli	f	3	121
485	Ustuvorlik bo'yicha	f	0	122
486	FIFO	f	1	122
487	Tasodifiy	f	2	122
488	LIFO	t	3	122
489	Saralangan tartibda	f	0	123
490	LIFO	f	1	123
491	LILO	f	2	123
492	FIFO	t	3	123
493	O(n²)	f	0	124
494	O(1)	t	1	124
495	O(n)	f	2	124
496	O(log n)	f	3	124
497	Navbat	f	0	125
498	Bog'langan ro'yxat	f	1	125
499	Xesh-jadval	t	2	125
500	Stek	f	3	125
501	Stek	t	0	126
502	Xesh-jadval	f	1	126
503	Navbat	f	2	126
504	Graf	f	3	126
505	Assembler	f	0	127
506	Kompilyator	f	1	127
507	Interpretator	t	2	127
508	Linker	f	3	127
509	Rekursiya	t	0	128
510	Vorislik	f	1	128
511	Inkapsulyatsiya	f	2	128
512	Polimorfizm	f	3	128
513	Vorislik	t	0	129
514	Inkapsulyatsiya	f	1	129
515	Abstraksiya	f	2	129
516	Kompilyatsiya	f	3	129
517	Interpretatsiya qilinadigan	f	0	130
518	So'rovlar tili	f	1	130
519	Belgilash tili	f	2	130
520	Kompilyatsiya qilinadigan	t	3	130
521	Shartlardan	f	0	131
522	O'zgaruvchilardan	f	1	131
523	Holat o'zgarishidan	t	2	131
524	Funksiyalardan	f	3	131
525	Indeks	f	0	132
526	Atribut	f	1	132
527	Birlamchi kalit	t	2	132
528	Tashqi kalit	f	3	132
529	Tashqi kalit	t	0	133
530	Birlamchi kalit	f	1	133
531	Satr	f	2	133
532	Trigger	f	3	133
533	Oraliq jadval orqali	t	0	134
534	Bitta ustun orqali	f	1	134
535	Indeks orqali	f	2	134
536	Ko'rinish (view) orqali	f	3	134
537	PostgreSQL	t	0	135
538	Redis	f	1	135
539	MongoDB	f	2	135
540	Elasticsearch	f	3	135
541	Atribut	t	0	136
542	Kalit	f	1	136
543	Sxema	f	2	136
544	Kortej	f	3	136
545	ORDER BY	f	0	137
546	HAVING	t	1	137
547	WHERE	f	2	137
548	LIMIT	f	3	137
549	LEFT JOIN	t	0	138
550	INNER JOIN	f	1	138
551	SELF JOIN	f	2	138
552	CROSS JOIN	f	3	138
553	UPPER	t	0	139
554	COUNT	f	1	139
555	AVG	f	2	139
556	MAX	f	3	139
557	ORDER BY ustun ASC	f	0	140
558	ORDER BY ustun DESC	t	1	140
559	SORT ustun DOWN	f	2	140
560	GROUP BY ustun DESC	f	3	140
561	UPDATE	t	0	141
562	SELECT	f	1	141
563	INSERT	f	2	141
564	ALTER	f	3	141
565	Faqat birinchi yozuvni	f	0	142
566	Ikkala jadvalning barcha yozuvlarini	f	1	142
567	Chap jadvalning barcha yozuvlarini	f	2	142
568	Faqat ikkala jadvalda mos keluvchi yozuvlarni	t	3	142
569	ikki baravar ortadi	f	0	143
570	ortadi	f	1	143
571	o'zgarmaydi	f	2	143
572	kamayadi	t	3	143
573	Taklif nolga teng bo'lganda	f	0	144
574	Talab va taklif miqdorlari teng bo'lganda	t	1	144
575	Narx eng past bo'lganda	f	2	144
576	Davlat narx belgilaganda	f	3	144
577	Taklif ortiqchaligi	t	0	145
578	Talab ortadi	f	1	145
579	Muvozanat	f	2	145
580	Tovar taqchilligi	f	3	145
581	Zargarlik buyumlari	f	0	146
582	Non	t	1	146
\.


--
-- Data for Name: learning_languageprofile; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_languageprofile (id, language, level, placement_score, lessons_completed, updated_at, user_id) FROM stdin;
15	ru	A2	31	1	2026-12-03 13:05:21.624448+00	54
16	ru	B2	63	4	2026-12-03 13:05:21.624575+00	55
17	en	B2	78	5	2026-12-03 13:05:21.624711+00	57
18	ru	C1	87	3	2026-12-03 13:05:21.624826+00	59
19	en	B1	52	6	2026-12-03 13:05:21.624947+00	60
20	en	C1	80	3	2026-12-03 13:05:21.625099+00	61
21	en	B2	63	0	2026-12-03 13:05:21.625213+00	62
22	ru	B2	69	1	2026-12-03 13:05:21.625323+00	63
23	ru	A2	31	2	2026-12-03 13:05:21.625435+00	64
24	en	B2	79	3	2026-12-03 13:05:21.625545+00	66
25	ru	B2	70	5	2026-12-03 13:05:21.62566+00	69
14	en	B2	70	4	2026-12-03 13:10:09.105062+00	54
\.


--
-- Data for Name: learning_material; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_material (id, title, kind, file, original_name, size, extracted_text, created_at, uploaded_by_id, topic_id) FROM stdin;
19	SQL asoslari — ma'ruza	lecture	materials/389496b1df7d450ea15c1f8ddca2d379.txt	sql_asoslari.txt	598	SQL asoslari\n\nSQL — relyatsion ma'lumotlar bazalari bilan ishlash uchun mo'ljallangan so'rovlar tili.\nSELECT operatori jadvaldan ma'lumotlarni tanlab olish uchun ishlatiladi.\nWHERE bandi yozuvlarni berilgan shart bo'yicha filtrlaydi.\nINNER JOIN ikki jadvaldan faqat mos keluvchi yozuvlarni qaytaradi.\nLEFT JOIN chap jadvalning barcha yozuvlarini va o'ng jadvaldagi mos yozuvlarni qaytaradi.\nGROUP BY yozuvlarni guruhlaydi, HAVING esa guruhlar bo'yicha shart qo'yadi.\nCOUNT, SUM, AVG, MIN va MAX agregat funksiyalar hisoblanadi.\nORDER BY natijani saralaydi, DESC esa kamayish tartibini bildiradi.\n	2026-10-29 09:02:19.601177+00	52	16
20	SQL buyruqlari — shpargalka	other	materials/d3b2f6ded16a4d6bb9f709ac704fc1fe.txt	sql_buyruqlari.txt	247	SELECT ustun FROM jadval WHERE shart ORDER BY ustun DESC;\nINSERT INTO jadval (a, b) VALUES (1, 2);\nUPDATE jadval SET a = 5 WHERE id = 1;\nDELETE FROM jadval WHERE id = 1;\nSELECT guruh, AVG(ball) FROM natijalar GROUP BY guruh HAVING AVG(ball) > 70;\n	2026-10-29 11:41:19.601177+00	52	16
21	Talab va taklif — ma'ruza	lecture	materials/519f01a349db4928a59eecc872a5803a.txt	talab_va_taklif.txt	654	Talab va taklif\n\nTalab — xaridorlarning ma'lum narxda tovar sotib olishga tayyorligi va imkoniyatidir.\nTalab qonuniga ko'ra, boshqa sharoitlar o'zgarmaganda narx oshsa, talab miqdori kamayadi.\nTaklif — sotuvchilarning ma'lum narxda tovarni sotishga tayyorligidir.\nTaklif qonuniga ko'ra narx oshsa, taklif miqdori ortadi.\nBozor muvozanati talab va taklif miqdorlari teng bo'lgan nuqtada yuzaga keladi.\nNarx muvozanatdan yuqori bo'lsa, bozorda ortiqcha tovar (taklif ortiqchaligi) paydo bo'ladi.\nNarx elastikligi talab miqdorining narx o'zgarishiga qanchalik sezgir ekanini ko'rsatadi.\nNon va dori kabi zarur tovarlarga talab odatda noelastik bo'ladi.\n	2026-10-28 11:27:19.601177+00	53	17
22	Inflyatsiya — ma'ruza	lecture	materials/f5ccd0fa851e4da4a47acef008df2f1c.txt	inflyatsiya.txt	570	Inflyatsiya\n\nInflyatsiya — narxlar umumiy darajasining uzoq muddat davomida barqaror o'sishidir.\nInflyatsiya iste'mol narxlari indeksi (INI) yordamida o'lchanadi.\nTalab inflyatsiyasi yalpi talab ishlab chiqarish imkoniyatlaridan oshib ketganda yuzaga keladi.\nXarajatlar inflyatsiyasi ishlab chiqarish xarajatlari, masalan, xomashyo narxi oshganda yuzaga keladi.\nYillik 100 foizdan yuqori inflyatsiya giperinflyatsiya deb ataladi.\nMarkaziy bank inflyatsiyani jilovlash uchun asosiy stavkani oshirishi mumkin.\nNarxlarning umumiy darajasi pasayishi deflyatsiya deyiladi.\n	2026-10-29 18:34:19.601177+00	53	18
14	Algoritmlar — ma'ruza matni	lecture	materials/aede7766c4754d3d866ffd2ded9fa8f6.txt	algoritmlar.txt	1580	Algoritm tushunchasi\n\nAlgoritm — bu aniq masalani hal qilish uchun bajariladigan chekli va tartiblangan amallar ketma-ketligidir.\nAlgoritmning asosiy xossalari: diskretlik, aniqlik, tushunarlilik, natijaviylik va ommaviylik.\nDiskretlik xossasi algoritm alohida qadamlardan iborat bo'lishini bildiradi.\nNatijaviylik xossasi algoritm chekli qadamdan so'ng albatta natijaga olib kelishini anglatadi.\nOmmaviylik xossasi algoritmni bir turdagi masalalarning butun sinfiga qo'llash mumkinligini bildiradi.\n\nAlgoritmlarni tasvirlash usullari\n\nAlgoritmlar so'zli, grafik (blok-sxema), psevdokod va dasturlash tili yordamida tasvirlanadi.\nBlok-sxemada oval shakl algoritmning boshlanishi va tugashini ko'rsatadi.\nRomb shakli blok-sxemada shart tekshirilishini, ya'ni tarmoqlanishni ifodalaydi.\nTo'rtburchak shakli blok-sxemada hisoblash yoki qiymat berish amalini bildiradi.\n\nAlgoritm turlari\n\nChiziqli algoritmda amallar hech qanday shartsiz ketma-ket bajariladi.\nTarmoqlanuvchi algoritmda shartga qarab turli amallar ketma-ketligi tanlanadi.\nTakrorlanuvchi algoritmda (sikl) ma'lum amallar bir necha marta qayta bajariladi.\nRekursiv algoritm o'zini o'zi chaqirish orqali masalani kichikroq qismlarga ajratib yechadi.\n\nAlgoritm murakkabligi\n\nAlgoritm samaradorligi vaqt murakkabligi va xotira murakkabligi bilan baholanadi.\nChiziqli qidiruvning vaqt murakkabligi O(n) ga teng, chunki har bir element tekshiriladi.\nBinar qidiruv faqat saralangan massivda ishlaydi va uning murakkabligi O(log n) ga teng.\nPufakchali saralash algoritmining eng yomon holatdagi murakkabligi O(n²) ga teng.\n	2026-10-28 10:56:19.601177+00	52	12
15	Ma'lumotlar tuzilmalari — ma'ruza	lecture	materials/ed8d1cbb8abb476bbda8fa67b2b13bd6.txt	ma'lumotlar_tuzilmalari.txt	850	Ma'lumotlar tuzilmalari\n\nMa'lumotlar tuzilmasi — ma'lumotlarni xotirada saqlash va ular ustida amallar bajarish usulidir.\nMassiv bir xil turdagi elementlarni ketma-ket xotira kataklarida saqlaydi va indeks orqali O(1) vaqtda murojaat qilish imkonini beradi.\nBog'langan ro'yxatda har bir element keyingi elementga ko'rsatkich saqlaydi, shuning uchun o'rtaga element qo'shish oson.\nStek LIFO tamoyili asosida ishlaydi: oxirgi qo'shilgan element birinchi bo'lib olinadi.\nNavbat FIFO tamoyili asosida ishlaydi: birinchi qo'shilgan element birinchi bo'lib olinadi.\nIkkilik qidiruv daraxtida chap shoxdagi qiymatlar tugundan kichik, o'ng shoxdagilar esa katta bo'ladi.\nXesh-jadval kalit bo'yicha qidirishni o'rtacha O(1) vaqtda bajaradi.\nGraf tugunlar va ularni bog'lovchi qirralardan iborat bo'lib, tarmoqlar va yo'llarni modellashtirishda ishlatiladi.\n	2026-10-29 14:59:19.601177+00	52	13
16	Stek va navbat — taqdimot	presentation	materials/5269e49a3bba4e97aa1d8891fbb86546.txt	stek_va_navbat.txt	294	--- Slayd 1 ---\nStek va navbat\n--- Slayd 2 ---\nStek: LIFO — Last In, First Out. Amallar: push, pop, peek.\n--- Slayd 3 ---\nNavbat: FIFO — First In, First Out. Amallar: enqueue, dequeue.\n--- Slayd 4 ---\nQo'llanilishi: brauzerda "orqaga" tugmasi stek, printer navbati esa navbat tuzilmasidir.\n	2026-10-29 14:51:19.601177+00	52	13
17	Dasturlash paradigmalari	lecture	materials/7b7a89b8dd12435e9666cc6881eb6ea3.txt	dasturlash_paradigmalari.txt	669	Dasturlash tillari\n\nKompilyator butun dastur matnini ishga tushirishdan oldin mashina kodiga o'giradi.\nInterpretator esa dastur buyruqlarini satrma-satr o'qib, darhol bajaradi.\nPython interpretatsiya qilinadigan, C++ esa kompilyatsiya qilinadigan tilga misoldir.\nObyektga yo'naltirilgan dasturlashning asosiy tamoyillari: inkapsulyatsiya, vorislik, polimorfizm va abstraksiya.\nInkapsulyatsiya ma'lumotlar va ular ustidagi amallarni bitta sinf ichida birlashtirib, tashqaridan yashiradi.\nVorislik yangi sinfga mavjud sinf xususiyatlarini meros qilib olish imkonini beradi.\nFunksional dasturlashda funksiyalar asosiy qurilish bloki bo'lib, holat o'zgarishidan qochiladi.\n	2026-10-30 10:25:19.601177+00	52	14
18	Relyatsion model — ma'ruza	lecture	materials/2084f79216c74ff98a71ba775a4eb617.txt	relyatsion_model.txt	556	Relyatsion model\n\nRelyatsion modelda ma'lumotlar jadvallar ko'rinishida saqlanadi.\nJadvalning har bir satri yozuv, har bir ustuni esa atribut deb ataladi.\nBirlamchi kalit jadvaldagi har bir yozuvni yagona tarzda aniqlaydi va takrorlanmaydi.\nTashqi kalit bir jadvalni boshqa jadvalning birlamchi kaliti bilan bog'laydi.\nJadvallar orasida birga-bir, birga-ko'p va ko'pga-ko'p bog'lanishlar bo'ladi.\nKo'pga-ko'p bog'lanish oraliq jadval yordamida amalga oshiriladi.\nPostgreSQL, MySQL va Oracle relyatsion ma'lumotlar bazasini boshqarish tizimlariga misoldir.\n	2026-10-28 15:30:19.601177+00	52	15
23	Konstitutsiyaviy huquq — ma'ruza	lecture	materials/fbcc681025ba4e71b4dce4cc96df4a9d.txt	konstitutsiyaviy_huquq.txt	506	Konstitutsiyaviy huquq\n\nKonstitutsiya davlatning oliy yuridik kuchga ega bo'lgan asosiy qonunidir.\nBoshqa barcha qonunlar va normativ hujjatlar Konstitutsiyaga zid bo'lishi mumkin emas.\nDavlat hokimiyati qonun chiqaruvchi, ijro etuvchi va sud hokimiyatiga bo'linadi.\nHokimiyatlar bo'linishi tamoyili hokimiyatni bir qo'lda to'planib qolishining oldini oladi.\nInson huquqlari va erkinliklari Konstitutsiya bilan kafolatlanadi.\nSud hokimiyati boshqa hokimiyat tarmoqlaridan mustaqil holda faoliyat yuritadi.\n	2026-10-28 11:38:19.601177+00	53	19
24	Konstitutsiyaviy normalar — tanlangan moddalar	law	materials/0ffedc1f0f8d48e8bf17ac2ac2d35aff.txt	konstitutsiyaviy_normalar.txt	329	Ushbu hujjat o'quv maqsadida tayyorlangan namunaviy matn bo'lib, rasmiy qonun matni emas.\nKonstitutsiya oliy yuridik kuchga ega.\nDavlat hokimiyati tizimi hokimiyatning qonun chiqaruvchi, ijro etuvchi va sud hokimiyatiga bo'linishi prinsipiga asoslanadi.\nHar kim sud orqali o'z huquq va erkinliklarini himoya qilish huquqiga ega.\n	2026-10-28 20:32:19.601177+00	53	19
25	Mehnat huquqi — ma'ruza	lecture	materials/86297458fee747e4a2d13a0bcdde1507.txt	mehnat_huquqi.txt	262	Mehnat huquqi\n\nMehnat shartnomasi xodim va ish beruvchi o'rtasidagi kelishuvdir.\nMehnat shartnomasi yozma shaklda tuziladi.\nIsh vaqti va dam olish vaqti qonun hujjatlari bilan tartibga solinadi.\nXodim har yili haq to'lanadigan mehnat ta'tili olish huquqiga ega.\n	2026-10-29 09:53:19.601177+00	53	20
\.


--
-- Data for Name: learning_question; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_question (id, text, explanation, "order", quiz_id) FROM stdin;
165	[A1] She ___ a student.	To'g'ri javob: is	0	31
166	[A1] I ___ coffee every morning.	To'g'ri javob: drink	1	31
167	[A2] We ___ to London last summer.	To'g'ri javob: went	2	31
168	[A2] There isn't ___ milk in the fridge.	To'g'ri javob: any	3	31
169	[B1] I have lived here ___ 2015.	To'g'ri javob: since	4	31
170	[B1] If it rains, we ___ at home.	To'g'ri javob: will stay	5	31
171	[B2] I'd rather you ___ smoke here.	To'g'ri javob: didn't	6	31
172	[B2] The report ___ by the time the manager arrived.	To'g'ri javob: had been finished	7	31
173	[C1] The findings ___ doubt on the original theory.	To'g'ri javob: cast	8	31
174	[C1] ___ had I arrived than the phone rang.	To'g'ri javob: No sooner	9	31
57	[A1] She ___ a student.	To'g'ri javob: is	0	10
58	[A1] I ___ coffee every morning.	To'g'ri javob: drink	1	10
59	[A2] There isn't ___ milk in the fridge.	To'g'ri javob: any	2	10
60	[A2] We ___ to London last summer.	To'g'ri javob: went	3	10
61	[B1] If it rains, we ___ at home.	To'g'ri javob: will stay	4	10
62	[B1] I have lived here ___ 2015.	To'g'ri javob: since	5	10
63	[B2] The report ___ by the time the manager arrived.	To'g'ri javob: had been finished	6	10
64	[B2] I'd rather you ___ smoke here.	To'g'ri javob: didn't	7	10
65	[C1] ___ had I arrived than the phone rang.	To'g'ri javob: No sooner	8	10
66	[C1] The findings ___ doubt on the original theory.	To'g'ri javob: cast	9	10
116	Algoritm deb nimaga aytiladi?	Algoritm — aniq masalani hal qilish uchun chekli va tartiblangan amallar ketma-ketligi.	0	21
117	Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?	Natijaviylik — algoritm albatta chekli qadamda natija beradi.	1	21
118	Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?	Romb tarmoqlanishni, ya'ni shart tekshirilishini bildiradi.	2	21
119	Binar qidiruvning vaqt murakkabligi qanday?	Har qadamda qidiruv sohasi ikki baravar qisqaradi, shuning uchun O(log n).	3	21
120	Binar qidiruv qanday massivda ishlaydi?	Binar qidiruv o'rtadagi element bilan taqqoslashga asoslanadi, bu faqat tartiblangan massivda ishlaydi.	4	21
121	O'zini o'zi chaqiruvchi algoritm qanday ataladi?	Rekursiv algoritm masalani o'zini chaqirish orqali kichik qismlarga bo'ladi.	5	21
122	Stek qaysi tamoyil asosida ishlaydi?	Stekda oxirgi qo'shilgan element birinchi olinadi — LIFO.	0	22
123	Navbat qaysi tamoyil asosida ishlaydi?	Navbatda birinchi kelgan birinchi xizmat qilinadi — FIFO.	1	22
124	Massiv elementiga indeks orqali murojaat qilish murakkabligi?	Massiv elementlari ketma-ket joylashgani uchun manzil darhol hisoblanadi.	2	22
125	Kalit bo'yicha o'rtacha O(1) vaqtda qidiruvchi tuzilma?	Xesh-funksiya kalitdan to'g'ridan-to'g'ri katak manzilini hisoblaydi.	3	22
126	Brauzerdagi "orqaga" tugmasi qaysi tuzilmaga misol?	Oxirgi ochilgan sahifaga birinchi qaytiladi — bu stek.	4	22
127	Dasturni satrma-satr o'qib bajaradigan dastur qanday ataladi?	Interpretator buyruqlarni birma-bir o'qib darhol bajaradi.	0	23
128	Quyidagilardan qaysi biri OOP tamoyili emas?	Rekursiya — algoritmik usul, OOP tamoyillari esa inkapsulyatsiya, vorislik, polimorfizm, abstraksiya.	1	23
129	Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?	Vorislik (inheritance) orqali yangi sinf ota sinf xususiyatlarini oladi.	2	23
130	C++ qanday tilga misol?	C++ dasturi ishga tushirishdan oldin mashina kodiga kompilyatsiya qilinadi.	3	23
131	Funksional dasturlashda nimadan qochiladi?	Funksional uslubda o'zgarmas ma'lumotlar va sof funksiyalar afzal ko'riladi.	4	23
132	Jadvaldagi yozuvni yagona aniqlaydigan ustun nima deyiladi?	Birlamchi kalit (primary key) takrorlanmaydi va yozuvni yagona aniqlaydi.	0	24
133	Ikki jadvalni bog'lovchi ustun nima deyiladi?	Tashqi kalit (foreign key) boshqa jadvalning birlamchi kalitiga ishora qiladi.	1	24
134	Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?	Ikki jadvalning kalitlarini saqlovchi oraliq jadval kerak bo'ladi.	2	24
135	Quyidagilardan qaysi biri relyatsion MBBT?	PostgreSQL — relyatsion, qolganlari NoSQL tizimlar.	3	24
136	Jadvalning ustuni yana qanday ataladi?	Satr — yozuv (kortej), ustun — atribut.	4	24
137	Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?	WHERE alohida yozuvlarni, HAVING esa GROUP BY dan keyingi guruhlarni filtrlaydi.	0	25
138	Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?	LEFT JOIN chap jadvaldagi har bir yozuvni, mos yozuv bo'lmasa NULL bilan qaytaradi.	1	25
139	Qaysi biri agregat funksiya emas?	UPPER — satr funksiyasi; COUNT, AVG, MAX — agregat funksiyalar.	2	25
140	Natijani kamayish tartibida saralash uchun nima yoziladi?	DESC — kamayish, ASC — o'sish tartibi.	3	25
141	Mavjud yozuvni o'zgartirish buyrug'i?	UPDATE yozuv qiymatlarini, ALTER esa jadval tuzilmasini o'zgartiradi.	4	25
142	INNER JOIN nimani qaytaradi?	INNER JOIN shartga mos keluvchi juftliklarnigina qaytaradi.	5	25
143	Talab qonuniga ko'ra narx oshsa, talab miqdori…	Narx va talab miqdori o'rtasida teskari bog'liqlik bor.	0	26
144	Bozor muvozanati qachon yuzaga keladi?	Muvozanat nuqtasida talab miqdori taklif miqdoriga teng.	1	26
145	Narx muvozanatdan yuqori bo'lsa nima yuz beradi?	Yuqori narxda sotuvchilar ko'p taklif qiladi, xaridorlar kam oladi.	2	26
146	Qaysi tovarga talab odatda noelastik?	Zarur tovarlar narxi oshsa ham iste'mol deyarli kamaymaydi.	3	26
147	Taklif qonuniga ko'ra narx oshsa, taklif miqdori…	Yuqori narx sotuvchilar uchun foydaliroq, shuning uchun taklif ortadi.	4	26
148	Inflyatsiya qaysi ko'rsatkich bilan o'lchanadi?	INI iste'mol savatchasi narxining o'zgarishini ko'rsatadi.	0	27
149	Narxlar umumiy darajasining pasayishi nima deyiladi?	Deflyatsiya — inflyatsiyaning teskarisi.	1	27
150	Xomashyo narxi oshishidan kelib chiqqan inflyatsiya turi?	Ishlab chiqarish xarajatlari oshsa, narxlar ham ko'tariladi.	2	27
151	Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?	Yuqori stavka kreditni qimmatlashtirib, talabni sovutadi.	3	27
152	Giperinflyatsiya qachon deyiladi?	Juda yuqori — yiliga 100% dan ortiq narx o'sishi giperinflyatsiya hisoblanadi.	4	27
153	Davlatning oliy yuridik kuchga ega asosiy qonuni?	Konstitutsiya boshqa barcha qonunlardan ustun turadi.	0	28
154	Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?	Qonun chiqaruvchi, ijro etuvchi va sud hokimiyati.	1	28
155	Hokimiyatlar bo'linishining asosiy maqsadi?	Tarmoqlar bir-birini o'zaro nazorat qiladi va muvozanatlaydi.	2	28
156	Qonun Konstitutsiyaga zid bo'lsa…	Konstitutsiyaning oliy yuridik kuchi shuni anglatadi.	3	28
157	Sud hokimiyatining asosiy xususiyati?	Sudlar mustaqil va faqat qonunga bo'ysunadi.	4	28
158	Mehnat shartnomasi qanday shaklda tuziladi?	Mehnat shartnomasi yozma shaklda tuziladi.	0	29
159	Mehnat shartnomasi kimlar o'rtasida tuziladi?	Shartnoma taraflari — xodim va ish beruvchi.	1	29
160	[A2] We ___ to London last summer.	To'g'ri javob: went	0	30
161	[A2] There isn't ___ milk in the fridge.	To'g'ri javob: any	1	30
162	[B1] I have lived here ___ 2015.	To'g'ri javob: since	2	30
163	[B2] The report ___ by the time the manager arrived.	To'g'ri javob: had been finished	3	30
164	[B2] I'd rather you ___ smoke here.	To'g'ri javob: didn't	4	30
\.


--
-- Data for Name: learning_quiz; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_quiz (id, title, kind, difficulty, status, language, level, lesson_text, ai_provider, created_at, published_at, created_by_id, source_material_id, topic_id) FROM stdin;
10	Ingliz tili — diagnostik test	lang_placement	medium	published	en			mock	2026-12-03 12:58:02.94447+00	\N	9	\N	\N
21	Algoritmlar — diagnostik test	teacher	medium	published					2026-12-03 13:05:21.501203+00	2026-10-30 12:57:19.601177+00	52	14	12
22	Ma'lumotlar tuzilmalari — test	teacher	medium	published					2026-12-03 13:05:21.506069+00	2026-10-31 15:47:19.601177+00	52	15	13
23	Dasturlash paradigmalari — test	teacher	easy	published					2026-12-03 13:05:21.509029+00	2026-11-01 18:35:19.601177+00	52	17	14
24	Relyatsion model — test	teacher	easy	published					2026-12-03 13:05:21.512279+00	2026-10-30 11:30:19.601177+00	52	18	15
25	SQL asoslari — test	teacher	hard	published					2026-12-03 13:05:21.516491+00	2026-10-31 18:29:19.601177+00	52	19	16
26	Talab va taklif — test	teacher	easy	published					2026-12-03 13:05:21.520135+00	2026-10-30 20:30:19.601177+00	53	21	17
27	Inflyatsiya — test	teacher	medium	published					2026-12-03 13:05:21.523115+00	2026-10-31 10:39:19.601177+00	53	22	18
28	Konstitutsiyaviy huquq — test	teacher	medium	published					2026-12-03 13:05:21.526621+00	2026-10-30 13:05:19.601177+00	53	23	19
29	Mehnat huquqi — test (qoralama)	teacher	easy	draft					2026-12-03 13:05:21.529776+00	\N	53	25	20
30	Ingliz tili — B1, 4-dars	lang_lesson	medium	published	en	B1	## Ingliz tili — B1 daraja, 4-dars\n\n_(Demo rejim: AI kaliti ulanmagan, dars namunaviy.)_\n\n### Grammatika\nGap tuzilishi va zamonlarni takrorlang: har bir zamon uchun 3 tadan misol yozing.\n\n### Lug'at\nBugungi mavzu bo'yicha 10 ta yangi so'z yozib oling va ular bilan gap tuzing.\n\n### Amaliyot\nAI yordamchi bilan shu tilda 5 daqiqa yozma suhbat qiling, so'ng dars testini topshiring.	mock	2026-12-03 13:05:21.625825+00	\N	54	\N	\N
31	Ingliz tili — diagnostik test	lang_placement	medium	published	en			mock	2026-12-03 13:08:51.90351+00	\N	54	\N	\N
\.


--
-- Data for Name: learning_subject; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_subject (id, name, description, "group", created_at, teacher_id) FROM stdin;
6	Informatika asoslari	1–2-kurs talabalari uchun asosiy fan: algoritmlar, ma'lumotlar tuzilmalari, dasturlash.		2026-10-24 19:55:19.601177+00	52
7	Ma'lumotlar bazalari	Relyatsion model, SQL va normallashtirish.		2026-10-24 20:39:19.601177+00	52
8	Iqtisodiyot nazariyasi	Bozor mexanizmi va makroiqtisodiy ko'rsatkichlar.		2026-10-24 16:59:19.601177+00	53
9	Huquqshunoslik asoslari	Konstitutsiyaviy va mehnat huquqi asoslari.		2026-10-24 16:37:19.601177+00	53
\.


--
-- Data for Name: learning_topic; Type: TABLE DATA; Schema: public; Owner: bilimai
--

COPY public.learning_topic (id, title, description, "order", ai_lesson, created_at, subject_id) FROM stdin;
12	Algoritmlar va ularning xossalari	Algoritm tushunchasi, xossalari, blok-sxemalar va murakkablik.	1	## Algoritmlar va ularning xossalari: bosqichma-bosqich\n\n### 1-qadam. Algoritm nima?\nAlgoritm — masalani yechish uchun **chekli va tartiblangan** amallar ketma-ketligi. Hayotiy misol: choy damlash retsepti — har bir qadam aniq va ketma-ket bajariladi.\n\n**O'zingizni tekshiring:** retseptda qadamlar tartibini almashtirsak nima bo'ladi?\n\n### 2-qadam. Algoritm xossalari\n- **Diskretlik** — algoritm alohida qadamlardan iborat.\n- **Aniqlik** — har bir qadam bir xil tushuniladi.\n- **Natijaviylik** — chekli qadamdan so'ng natija olinadi.\n- **Ommaviylik** — bir turdagi masalalar sinfi uchun ishlaydi.\n\n**O'zingizni tekshiring:** cheksiz takrorlanadigan amal qaysi xossani buzadi?\n\n### 3-qadam. Blok-sxemalar\n- Oval — boshlanish va tugash.\n- To'rtburchak — hisoblash, qiymat berish.\n- Romb — shart tekshirish (tarmoqlanish).\n\n### 4-qadam. Algoritm turlari\nChiziqli, tarmoqlanuvchi, takrorlanuvchi (sikl) va rekursiv. Masalan, 1 dan 10 gacha sonlar yig'indisi — **takrorlanuvchi** algoritm.\n\n### 5-qadam. Murakkablik\nChiziqli qidiruv — `O(n)`, binar qidiruv — `O(log n)` (faqat saralangan massivda!), pufakchali saralash — `O(n²)`.\n\n### Mustahkamlash\n1000 elementli saralangan massivda binar qidiruv ko'pi bilan nechta taqqoslash qiladi? (Maslahat: 2¹⁰ = 1024.)\n	2026-12-03 13:05:21.500064+00	6
13	Ma'lumotlar tuzilmalari	Massiv, ro'yxat, stek, navbat, daraxt va xesh-jadval.	2		2026-12-03 13:05:21.505161+00	6
14	Dasturlash tillari va paradigmalari	Kompilyator va interpretator, OOP va funksional dasturlash.	3		2026-12-03 13:05:21.508522+00	6
15	Relyatsion model	Jadval, kalitlar va bog'lanishlar.	1		2026-12-03 13:05:21.511675+00	7
16	SQL asoslari	SELECT, WHERE, JOIN, GROUP BY.	2		2026-12-03 13:05:21.515541+00	7
17	Talab va taklif	Bozor muvozanati va narx elastikligi.	1		2026-12-03 13:05:21.519679+00	8
18	Inflyatsiya	Inflyatsiya turlari, sabablari va o'lchash.	2		2026-12-03 13:05:21.522634+00	8
19	Konstitutsiyaviy huquq asoslari	Konstitutsiya, davlat hokimiyati tarmoqlari.	1		2026-12-03 13:05:21.525798+00	9
20	Mehnat huquqi asoslari	Mehnat shartnomasi, ish vaqti va dam olish.	2		2026-12-03 13:05:21.529249+00	9
\.


--
-- Name: accounts_parentlink_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.accounts_parentlink_id_seq', 8, true);


--
-- Name: accounts_user_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.accounts_user_groups_id_seq', 1, false);


--
-- Name: accounts_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.accounts_user_id_seq', 73, true);


--
-- Name: accounts_user_user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.accounts_user_user_permissions_id_seq', 1, false);


--
-- Name: auth_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.auth_group_id_seq', 1, false);


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.auth_group_permissions_id_seq', 1, false);


--
-- Name: auth_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.auth_permission_id_seq', 68, true);


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.django_admin_log_id_seq', 1, false);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 17, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 20, true);


--
-- Name: learning_attempt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_attempt_id_seq', 387, true);


--
-- Name: learning_attemptanswer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_attemptanswer_id_seq', 2069, true);


--
-- Name: learning_chatmessage_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_chatmessage_id_seq', 18, true);


--
-- Name: learning_choice_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_choice_id_seq', 696, true);


--
-- Name: learning_languageprofile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_languageprofile_id_seq', 25, true);


--
-- Name: learning_material_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_material_id_seq', 25, true);


--
-- Name: learning_question_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_question_id_seq', 174, true);


--
-- Name: learning_quiz_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_quiz_id_seq', 31, true);


--
-- Name: learning_subject_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_subject_id_seq', 9, true);


--
-- Name: learning_topic_id_seq; Type: SEQUENCE SET; Schema: public; Owner: bilimai
--

SELECT pg_catalog.setval('public.learning_topic_id_seq', 20, true);


--
-- Name: accounts_parentlink accounts_parentlink_parent_id_student_id_be12e877_uniq; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_parentlink
    ADD CONSTRAINT accounts_parentlink_parent_id_student_id_be12e877_uniq UNIQUE (parent_id, student_id);


--
-- Name: accounts_parentlink accounts_parentlink_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_parentlink
    ADD CONSTRAINT accounts_parentlink_pkey PRIMARY KEY (id);


--
-- Name: accounts_user_groups accounts_user_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user_groups
    ADD CONSTRAINT accounts_user_groups_pkey PRIMARY KEY (id);


--
-- Name: accounts_user_groups accounts_user_groups_user_id_group_id_59c0b32f_uniq; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user_groups
    ADD CONSTRAINT accounts_user_groups_user_id_group_id_59c0b32f_uniq UNIQUE (user_id, group_id);


--
-- Name: accounts_user accounts_user_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user
    ADD CONSTRAINT accounts_user_pkey PRIMARY KEY (id);


--
-- Name: accounts_user_user_permissions accounts_user_user_permi_user_id_permission_id_2ab516c2_uniq; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user_user_permissions
    ADD CONSTRAINT accounts_user_user_permi_user_id_permission_id_2ab516c2_uniq UNIQUE (user_id, permission_id);


--
-- Name: accounts_user_user_permissions accounts_user_user_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user_user_permissions
    ADD CONSTRAINT accounts_user_user_permissions_pkey PRIMARY KEY (id);


--
-- Name: accounts_user accounts_user_username_key; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user
    ADD CONSTRAINT accounts_user_username_key UNIQUE (username);


--
-- Name: auth_group auth_group_name_key; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_name_key UNIQUE (name);


--
-- Name: auth_group_permissions auth_group_permissions_group_id_permission_id_0cd325b0_uniq; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_permission_id_0cd325b0_uniq UNIQUE (group_id, permission_id);


--
-- Name: auth_group_permissions auth_group_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_group auth_group_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_pkey PRIMARY KEY (id);


--
-- Name: auth_permission auth_permission_content_type_id_codename_01ab375a_uniq; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_codename_01ab375a_uniq UNIQUE (content_type_id, codename);


--
-- Name: auth_permission auth_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_pkey PRIMARY KEY (id);


--
-- Name: django_admin_log django_admin_log_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_pkey PRIMARY KEY (id);


--
-- Name: django_content_type django_content_type_app_label_model_76bd3d3b_uniq; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_app_label_model_76bd3d3b_uniq UNIQUE (app_label, model);


--
-- Name: django_content_type django_content_type_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_pkey PRIMARY KEY (id);


--
-- Name: django_migrations django_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.django_migrations
    ADD CONSTRAINT django_migrations_pkey PRIMARY KEY (id);


--
-- Name: django_session django_session_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.django_session
    ADD CONSTRAINT django_session_pkey PRIMARY KEY (session_key);


--
-- Name: learning_attempt learning_attempt_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_attempt
    ADD CONSTRAINT learning_attempt_pkey PRIMARY KEY (id);


--
-- Name: learning_attemptanswer learning_attemptanswer_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_attemptanswer
    ADD CONSTRAINT learning_attemptanswer_pkey PRIMARY KEY (id);


--
-- Name: learning_chatmessage learning_chatmessage_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_chatmessage
    ADD CONSTRAINT learning_chatmessage_pkey PRIMARY KEY (id);


--
-- Name: learning_choice learning_choice_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_choice
    ADD CONSTRAINT learning_choice_pkey PRIMARY KEY (id);


--
-- Name: learning_languageprofile learning_languageprofile_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_languageprofile
    ADD CONSTRAINT learning_languageprofile_pkey PRIMARY KEY (id);


--
-- Name: learning_languageprofile learning_languageprofile_user_id_language_a91924cf_uniq; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_languageprofile
    ADD CONSTRAINT learning_languageprofile_user_id_language_a91924cf_uniq UNIQUE (user_id, language);


--
-- Name: learning_material learning_material_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_material
    ADD CONSTRAINT learning_material_pkey PRIMARY KEY (id);


--
-- Name: learning_question learning_question_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_question
    ADD CONSTRAINT learning_question_pkey PRIMARY KEY (id);


--
-- Name: learning_quiz learning_quiz_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_quiz
    ADD CONSTRAINT learning_quiz_pkey PRIMARY KEY (id);


--
-- Name: learning_subject learning_subject_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_subject
    ADD CONSTRAINT learning_subject_pkey PRIMARY KEY (id);


--
-- Name: learning_topic learning_topic_pkey; Type: CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_topic
    ADD CONSTRAINT learning_topic_pkey PRIMARY KEY (id);


--
-- Name: accounts_parentlink_parent_id_670389f8; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX accounts_parentlink_parent_id_670389f8 ON public.accounts_parentlink USING btree (parent_id);


--
-- Name: accounts_parentlink_student_id_10810d83; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX accounts_parentlink_student_id_10810d83 ON public.accounts_parentlink USING btree (student_id);


--
-- Name: accounts_user_groups_group_id_bd11a704; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX accounts_user_groups_group_id_bd11a704 ON public.accounts_user_groups USING btree (group_id);


--
-- Name: accounts_user_groups_user_id_52b62117; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX accounts_user_groups_user_id_52b62117 ON public.accounts_user_groups USING btree (user_id);


--
-- Name: accounts_user_user_permissions_permission_id_113bb443; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX accounts_user_user_permissions_permission_id_113bb443 ON public.accounts_user_user_permissions USING btree (permission_id);


--
-- Name: accounts_user_user_permissions_user_id_e4f0a161; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX accounts_user_user_permissions_user_id_e4f0a161 ON public.accounts_user_user_permissions USING btree (user_id);


--
-- Name: accounts_user_username_6088629e_like; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX accounts_user_username_6088629e_like ON public.accounts_user USING btree (username varchar_pattern_ops);


--
-- Name: auth_group_name_a6ea08ec_like; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX auth_group_name_a6ea08ec_like ON public.auth_group USING btree (name varchar_pattern_ops);


--
-- Name: auth_group_permissions_group_id_b120cbf9; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX auth_group_permissions_group_id_b120cbf9 ON public.auth_group_permissions USING btree (group_id);


--
-- Name: auth_group_permissions_permission_id_84c5c92e; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX auth_group_permissions_permission_id_84c5c92e ON public.auth_group_permissions USING btree (permission_id);


--
-- Name: auth_permission_content_type_id_2f476e4b; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX auth_permission_content_type_id_2f476e4b ON public.auth_permission USING btree (content_type_id);


--
-- Name: django_admin_log_content_type_id_c4bce8eb; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX django_admin_log_content_type_id_c4bce8eb ON public.django_admin_log USING btree (content_type_id);


--
-- Name: django_admin_log_user_id_c564eba6; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX django_admin_log_user_id_c564eba6 ON public.django_admin_log USING btree (user_id);


--
-- Name: django_session_expire_date_a5c62663; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX django_session_expire_date_a5c62663 ON public.django_session USING btree (expire_date);


--
-- Name: django_session_session_key_c0390e0f_like; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX django_session_session_key_c0390e0f_like ON public.django_session USING btree (session_key varchar_pattern_ops);


--
-- Name: learning_attempt_quiz_id_f722a252; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_attempt_quiz_id_f722a252 ON public.learning_attempt USING btree (quiz_id);


--
-- Name: learning_attempt_student_id_7c0cbb0a; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_attempt_student_id_7c0cbb0a ON public.learning_attempt USING btree (student_id);


--
-- Name: learning_attemptanswer_attempt_id_7133d8a2; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_attemptanswer_attempt_id_7133d8a2 ON public.learning_attemptanswer USING btree (attempt_id);


--
-- Name: learning_attemptanswer_choice_id_3ac73d8c; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_attemptanswer_choice_id_3ac73d8c ON public.learning_attemptanswer USING btree (choice_id);


--
-- Name: learning_attemptanswer_question_id_3fe81ca9; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_attemptanswer_question_id_3fe81ca9 ON public.learning_attemptanswer USING btree (question_id);


--
-- Name: learning_chatmessage_topic_id_bfad7bd3; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_chatmessage_topic_id_bfad7bd3 ON public.learning_chatmessage USING btree (topic_id);


--
-- Name: learning_chatmessage_user_id_187965c2; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_chatmessage_user_id_187965c2 ON public.learning_chatmessage USING btree (user_id);


--
-- Name: learning_choice_question_id_18dab741; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_choice_question_id_18dab741 ON public.learning_choice USING btree (question_id);


--
-- Name: learning_languageprofile_user_id_ee1cda5f; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_languageprofile_user_id_ee1cda5f ON public.learning_languageprofile USING btree (user_id);


--
-- Name: learning_material_topic_id_59e7b05a; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_material_topic_id_59e7b05a ON public.learning_material USING btree (topic_id);


--
-- Name: learning_material_uploaded_by_id_ffb6debd; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_material_uploaded_by_id_ffb6debd ON public.learning_material USING btree (uploaded_by_id);


--
-- Name: learning_question_quiz_id_ebebc8d1; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_question_quiz_id_ebebc8d1 ON public.learning_question USING btree (quiz_id);


--
-- Name: learning_quiz_created_by_id_5af7079e; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_quiz_created_by_id_5af7079e ON public.learning_quiz USING btree (created_by_id);


--
-- Name: learning_quiz_source_material_id_a0714c13; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_quiz_source_material_id_a0714c13 ON public.learning_quiz USING btree (source_material_id);


--
-- Name: learning_quiz_topic_id_d822e701; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_quiz_topic_id_d822e701 ON public.learning_quiz USING btree (topic_id);


--
-- Name: learning_subject_teacher_id_c8c7ae06; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_subject_teacher_id_c8c7ae06 ON public.learning_subject USING btree (teacher_id);


--
-- Name: learning_topic_subject_id_5b178a7c; Type: INDEX; Schema: public; Owner: bilimai
--

CREATE INDEX learning_topic_subject_id_5b178a7c ON public.learning_topic USING btree (subject_id);


--
-- Name: accounts_parentlink accounts_parentlink_parent_id_670389f8_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_parentlink
    ADD CONSTRAINT accounts_parentlink_parent_id_670389f8_fk_accounts_user_id FOREIGN KEY (parent_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_parentlink accounts_parentlink_student_id_10810d83_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_parentlink
    ADD CONSTRAINT accounts_parentlink_student_id_10810d83_fk_accounts_user_id FOREIGN KEY (student_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_user_groups accounts_user_groups_group_id_bd11a704_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user_groups
    ADD CONSTRAINT accounts_user_groups_group_id_bd11a704_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_user_groups accounts_user_groups_user_id_52b62117_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user_groups
    ADD CONSTRAINT accounts_user_groups_user_id_52b62117_fk_accounts_user_id FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_user_user_permissions accounts_user_user_p_permission_id_113bb443_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user_user_permissions
    ADD CONSTRAINT accounts_user_user_p_permission_id_113bb443_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: accounts_user_user_permissions accounts_user_user_p_user_id_e4f0a161_fk_accounts_; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.accounts_user_user_permissions
    ADD CONSTRAINT accounts_user_user_p_user_id_e4f0a161_fk_accounts_ FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissio_permission_id_84c5c92e_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissio_permission_id_84c5c92e_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissions_group_id_b120cbf9_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_b120cbf9_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_permission auth_permission_content_type_id_2f476e4b_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_2f476e4b_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_content_type_id_c4bce8eb_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_content_type_id_c4bce8eb_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_user_id_c564eba6_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_user_id_c564eba6_fk_accounts_user_id FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_attempt learning_attempt_quiz_id_f722a252_fk_learning_quiz_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_attempt
    ADD CONSTRAINT learning_attempt_quiz_id_f722a252_fk_learning_quiz_id FOREIGN KEY (quiz_id) REFERENCES public.learning_quiz(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_attempt learning_attempt_student_id_7c0cbb0a_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_attempt
    ADD CONSTRAINT learning_attempt_student_id_7c0cbb0a_fk_accounts_user_id FOREIGN KEY (student_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_attemptanswer learning_attemptansw_attempt_id_7133d8a2_fk_learning_; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_attemptanswer
    ADD CONSTRAINT learning_attemptansw_attempt_id_7133d8a2_fk_learning_ FOREIGN KEY (attempt_id) REFERENCES public.learning_attempt(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_attemptanswer learning_attemptansw_question_id_3fe81ca9_fk_learning_; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_attemptanswer
    ADD CONSTRAINT learning_attemptansw_question_id_3fe81ca9_fk_learning_ FOREIGN KEY (question_id) REFERENCES public.learning_question(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_attemptanswer learning_attemptanswer_choice_id_3ac73d8c_fk_learning_choice_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_attemptanswer
    ADD CONSTRAINT learning_attemptanswer_choice_id_3ac73d8c_fk_learning_choice_id FOREIGN KEY (choice_id) REFERENCES public.learning_choice(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_chatmessage learning_chatmessage_topic_id_bfad7bd3_fk_learning_topic_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_chatmessage
    ADD CONSTRAINT learning_chatmessage_topic_id_bfad7bd3_fk_learning_topic_id FOREIGN KEY (topic_id) REFERENCES public.learning_topic(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_chatmessage learning_chatmessage_user_id_187965c2_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_chatmessage
    ADD CONSTRAINT learning_chatmessage_user_id_187965c2_fk_accounts_user_id FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_choice learning_choice_question_id_18dab741_fk_learning_question_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_choice
    ADD CONSTRAINT learning_choice_question_id_18dab741_fk_learning_question_id FOREIGN KEY (question_id) REFERENCES public.learning_question(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_languageprofile learning_languageprofile_user_id_ee1cda5f_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_languageprofile
    ADD CONSTRAINT learning_languageprofile_user_id_ee1cda5f_fk_accounts_user_id FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_material learning_material_topic_id_59e7b05a_fk_learning_topic_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_material
    ADD CONSTRAINT learning_material_topic_id_59e7b05a_fk_learning_topic_id FOREIGN KEY (topic_id) REFERENCES public.learning_topic(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_material learning_material_uploaded_by_id_ffb6debd_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_material
    ADD CONSTRAINT learning_material_uploaded_by_id_ffb6debd_fk_accounts_user_id FOREIGN KEY (uploaded_by_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_question learning_question_quiz_id_ebebc8d1_fk_learning_quiz_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_question
    ADD CONSTRAINT learning_question_quiz_id_ebebc8d1_fk_learning_quiz_id FOREIGN KEY (quiz_id) REFERENCES public.learning_quiz(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_quiz learning_quiz_created_by_id_5af7079e_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_quiz
    ADD CONSTRAINT learning_quiz_created_by_id_5af7079e_fk_accounts_user_id FOREIGN KEY (created_by_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_quiz learning_quiz_source_material_id_a0714c13_fk_learning_; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_quiz
    ADD CONSTRAINT learning_quiz_source_material_id_a0714c13_fk_learning_ FOREIGN KEY (source_material_id) REFERENCES public.learning_material(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_quiz learning_quiz_topic_id_d822e701_fk_learning_topic_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_quiz
    ADD CONSTRAINT learning_quiz_topic_id_d822e701_fk_learning_topic_id FOREIGN KEY (topic_id) REFERENCES public.learning_topic(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_subject learning_subject_teacher_id_c8c7ae06_fk_accounts_user_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_subject
    ADD CONSTRAINT learning_subject_teacher_id_c8c7ae06_fk_accounts_user_id FOREIGN KEY (teacher_id) REFERENCES public.accounts_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: learning_topic learning_topic_subject_id_5b178a7c_fk_learning_subject_id; Type: FK CONSTRAINT; Schema: public; Owner: bilimai
--

ALTER TABLE ONLY public.learning_topic
    ADD CONSTRAINT learning_topic_subject_id_5b178a7c_fk_learning_subject_id FOREIGN KEY (subject_id) REFERENCES public.learning_subject(id) DEFERRABLE INITIALLY DEFERRED;


--
-- PostgreSQL database dump complete
--

\unrestrict gfTh4lWBCA0pm8jVDEc7efaxzAbsM2uUAHMd64PA5eBZlnAZyLz8cdcBwEFk6z5

