--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2025-06-07 14:54:37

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
-- TOC entry 224 (class 1259 OID 17012)
-- Name: attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attendance (
    attend_id integer NOT NULL,
    member_id integer NOT NULL,
    date date NOT NULL,
    check_in time without time zone,
    check_out time without time zone
);


ALTER TABLE public.attendance OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17011)
-- Name: attendance_attend_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attendance_attend_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.attendance_attend_id_seq OWNER TO postgres;

--
-- TOC entry 4986 (class 0 OID 0)
-- Dependencies: 223
-- Name: attendance_attend_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attendance_attend_id_seq OWNED BY public.attendance.attend_id;


--
-- TOC entry 228 (class 1259 OID 17036)
-- Name: equipment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.equipment (
    eq_id integer NOT NULL,
    eq_name character varying(30) NOT NULL,
    eq_type character varying(30) NOT NULL,
    purchase_date date NOT NULL,
    condition character varying(15) NOT NULL
);


ALTER TABLE public.equipment OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17035)
-- Name: equipment_eq_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.equipment_eq_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.equipment_eq_id_seq OWNER TO postgres;

--
-- TOC entry 4987 (class 0 OID 0)
-- Dependencies: 227
-- Name: equipment_eq_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.equipment_eq_id_seq OWNED BY public.equipment.eq_id;


--
-- TOC entry 222 (class 1259 OID 16995)
-- Name: members; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.members (
    member_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    sex character(1) NOT NULL,
    age integer NOT NULL,
    phone character varying(15) NOT NULL,
    email character varying(60) NOT NULL,
    town character varying(30) NOT NULL,
    join_date date NOT NULL,
    membership_type_id integer,
    CONSTRAINT members_age_check CHECK (((age > 9) AND (age < 100)))
);


ALTER TABLE public.members OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16994)
-- Name: members_member_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.members_member_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.members_member_id_seq OWNER TO postgres;

--
-- TOC entry 4988 (class 0 OID 0)
-- Dependencies: 221
-- Name: members_member_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.members_member_id_seq OWNED BY public.members.member_id;


--
-- TOC entry 218 (class 1259 OID 16975)
-- Name: membership_type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.membership_type (
    membership_type_id integer NOT NULL,
    tier character varying(30) NOT NULL,
    price numeric(10,2) NOT NULL,
    duration character varying(9) NOT NULL,
    CONSTRAINT membership_type_price_check CHECK ((price > (0)::numeric))
);


ALTER TABLE public.membership_type OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16974)
-- Name: membership_type_membership_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.membership_type_membership_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.membership_type_membership_type_id_seq OWNER TO postgres;

--
-- TOC entry 4989 (class 0 OID 0)
-- Dependencies: 217
-- Name: membership_type_membership_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.membership_type_membership_type_id_seq OWNED BY public.membership_type.membership_type_id;


--
-- TOC entry 226 (class 1259 OID 17024)
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    payment_id integer NOT NULL,
    member_id integer NOT NULL,
    payment_date date NOT NULL,
    payment_status character varying(10) NOT NULL,
    amount numeric(10,2) NOT NULL,
    payment_method character varying(10) NOT NULL
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17023)
-- Name: payment_payment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_payment_id_seq OWNER TO postgres;

--
-- TOC entry 4990 (class 0 OID 0)
-- Dependencies: 225
-- Name: payment_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_payment_id_seq OWNED BY public.payment.payment_id;


--
-- TOC entry 220 (class 1259 OID 16983)
-- Name: trainers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trainers (
    trainer_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    sex character(1) NOT NULL,
    age integer,
    phone character varying(15) NOT NULL,
    email character varying(60) NOT NULL,
    town character varying(30) NOT NULL,
    specialization character varying(20) NOT NULL,
    modality character varying(10) NOT NULL,
    hire_date date NOT NULL,
    CONSTRAINT trainers_age_check CHECK (((age > 9) AND (age < 100)))
);


ALTER TABLE public.trainers OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16982)
-- Name: trainers_trainer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.trainers_trainer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.trainers_trainer_id_seq OWNER TO postgres;

--
-- TOC entry 4991 (class 0 OID 0)
-- Dependencies: 219
-- Name: trainers_trainer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.trainers_trainer_id_seq OWNED BY public.trainers.trainer_id;


--
-- TOC entry 230 (class 1259 OID 17043)
-- Name: workout_plan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workout_plan (
    workplan_id integer NOT NULL,
    member_id integer NOT NULL,
    trainer_id integer NOT NULL,
    plan_name character varying(20) DEFAULT 'GYM Default'::character varying,
    goal character varying(15) NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL
);


ALTER TABLE public.workout_plan OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17042)
-- Name: workout_plan_workplan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.workout_plan_workplan_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.workout_plan_workplan_id_seq OWNER TO postgres;

--
-- TOC entry 4992 (class 0 OID 0)
-- Dependencies: 229
-- Name: workout_plan_workplan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.workout_plan_workplan_id_seq OWNED BY public.workout_plan.workplan_id;


--
-- TOC entry 232 (class 1259 OID 17061)
-- Name: workout_session; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workout_session (
    session_id integer NOT NULL,
    workplan_id integer NOT NULL,
    session_date date NOT NULL,
    timespan integer,
    CONSTRAINT workout_session_timespan_check CHECK (((timespan > '-1'::integer) AND (timespan < 181)))
);


ALTER TABLE public.workout_session OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17060)
-- Name: workout_session_session_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.workout_session_session_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.workout_session_session_id_seq OWNER TO postgres;

--
-- TOC entry 4993 (class 0 OID 0)
-- Dependencies: 231
-- Name: workout_session_session_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.workout_session_session_id_seq OWNED BY public.workout_session.session_id;


--
-- TOC entry 4780 (class 2604 OID 17015)
-- Name: attendance attend_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance ALTER COLUMN attend_id SET DEFAULT nextval('public.attendance_attend_id_seq'::regclass);


--
-- TOC entry 4782 (class 2604 OID 17039)
-- Name: equipment eq_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipment ALTER COLUMN eq_id SET DEFAULT nextval('public.equipment_eq_id_seq'::regclass);


--
-- TOC entry 4779 (class 2604 OID 16998)
-- Name: members member_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members ALTER COLUMN member_id SET DEFAULT nextval('public.members_member_id_seq'::regclass);


--
-- TOC entry 4777 (class 2604 OID 16978)
-- Name: membership_type membership_type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membership_type ALTER COLUMN membership_type_id SET DEFAULT nextval('public.membership_type_membership_type_id_seq'::regclass);


--
-- TOC entry 4781 (class 2604 OID 17027)
-- Name: payment payment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment ALTER COLUMN payment_id SET DEFAULT nextval('public.payment_payment_id_seq'::regclass);


--
-- TOC entry 4778 (class 2604 OID 16986)
-- Name: trainers trainer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trainers ALTER COLUMN trainer_id SET DEFAULT nextval('public.trainers_trainer_id_seq'::regclass);


--
-- TOC entry 4783 (class 2604 OID 17046)
-- Name: workout_plan workplan_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workout_plan ALTER COLUMN workplan_id SET DEFAULT nextval('public.workout_plan_workplan_id_seq'::regclass);


--
-- TOC entry 4785 (class 2604 OID 17064)
-- Name: workout_session session_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workout_session ALTER COLUMN session_id SET DEFAULT nextval('public.workout_session_session_id_seq'::regclass);


--
-- TOC entry 4972 (class 0 OID 17012)
-- Dependencies: 224
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attendance (attend_id, member_id, date, check_in, check_out) FROM stdin;
1	1	2023-01-12	08:00:00	10:30:00
2	1	2023-01-14	09:15:00	11:45:00
3	2	2023-02-16	\N	\N
4	3	2023-03-22	07:30:00	09:45:00
5	4	2023-04-07	16:00:00	18:15:00
6	5	2023-05-15	\N	\N
7	6	2023-06-20	12:00:00	14:30:00
8	7	2023-07-27	17:30:00	19:45:00
9	8	2023-09-01	\N	\N
10	9	2023-09-07	10:00:00	12:15:00
\.


--
-- TOC entry 4976 (class 0 OID 17036)
-- Dependencies: 228
-- Data for Name: equipment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.equipment (eq_id, eq_name, eq_type, purchase_date, condition) FROM stdin;
1	Treadmill	Cardio	2022-01-10	brand new
2	Dumbbell Set	Strength	2021-11-15	slightly used
3	Yoga Mat	Flexibility	2023-02-20	brand new
4	Elliptical	Cardio	2020-05-05	usable
5	Bench Press	Strength	2021-08-12	slightly used
6	Resistance Bands	Flexibility	2023-01-18	brand new
7	Stationary Bike	Cardio	2019-07-25	usable
8	Kettlebell Set	Strength	2022-04-30	slightly used
9	Pilates Reformer	Flexibility	2023-03-05	brand new
10	Rowing Machine	Cardio	2020-10-10	usable
\.


--
-- TOC entry 4970 (class 0 OID 16995)
-- Dependencies: 222
-- Data for Name: members; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.members (member_id, first_name, last_name, sex, age, phone, email, town, join_date, membership_type_id) FROM stdin;
2	Daniel	Gizachew	M	28	2233445566	daniel.gizachew@email.com	Dire Dawa	2023-02-15	2
3	Haile	Wodaje	M	35	3344556677	haile.wodaje@email.com	Bahir Dar	2023-03-20	3
4	Hayat	Abdi	F	19	4455667788	hayat.abdi@email.com	Hawassa	2023-04-05	4
5	Kaleab	Nega	M	27	5566778899	kaleab.nega@email.com	Addis Ababa	2023-05-12	5
6	Nahom	Eskinder	M	31	6677889900	nahom.eskinder@email.com	Gondar	2023-06-18	6
7	Kidist	Kebede	F	24	7788990011	kidist.kebede@email.com	Addis Ababa	2023-07-25	7
8	Amanuel	Feleke	M	40	8899001122	amanuel.feleke@email.com	Mekele	2023-08-30	8
9	Biruk	Abebe	M	29	9900112233	biruk.abebe@email.com	Addis Ababa	2023-09-05	9
10	Yohannes	Tilaye	M	45	0011223344	yohannes.tilaye@email.com	Addis Ababa	2023-10-10	10
1	Amen	Solomon	M	22	9998887777	amen.solomon@email.com	Addis Ababa	2023-01-10	1
11	Mekdes	Teshome	F	26	1002003000	mekdes.teshome@email.com	Adama	2025-05-18	2
\.


--
-- TOC entry 4966 (class 0 OID 16975)
-- Dependencies: 218
-- Data for Name: membership_type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.membership_type (membership_type_id, tier, price, duration) FROM stdin;
1	premium	99.99	6 months
2	standard	59.99	3 months
3	basic	29.99	1 month
4	premium	89.99	6 months
5	standard	49.99	3 months
6	basic	19.99	1 month
7	premium	109.99	12 months
8	standard	69.99	6 months
9	basic	39.99	3 months
10	premium	119.99	12 months
\.


--
-- TOC entry 4974 (class 0 OID 17024)
-- Dependencies: 226
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (payment_id, member_id, payment_date, payment_status, amount, payment_method) FROM stdin;
1	1	2023-01-10	completed	99.99	card
2	2	2023-02-15	completed	59.99	mobile
3	3	2023-03-20	pending	29.99	cash
4	4	2023-04-05	completed	89.99	card
5	5	2023-05-12	pending	49.99	card
6	6	2023-06-18	completed	19.99	mobile
7	7	2023-07-25	pending	109.99	cash
8	8	2023-08-30	completed	69.99	card
9	9	2023-09-05	completed	39.99	mobile
10	10	2023-10-10	completed	119.99	cash
\.


--
-- TOC entry 4968 (class 0 OID 16983)
-- Dependencies: 220
-- Data for Name: trainers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.trainers (trainer_id, first_name, last_name, sex, age, phone, email, town, specialization, modality, hire_date) FROM stdin;
1	Abel	Tesfaye	M	35	1234567890	abel.mesfin@email.com	Addis Ababa	cardio	group	2020-01-15
2	Kidus	Yohannes	M	28	2345678901	kidus.yohannes@email.com	Addis Ababa	weightlifting	personal	2021-03-22
3	Kalkidan	Belay	F	30	3456789012	kalkidan.amen@email.com	Dire Dawa	nutrition	group	2019-11-10
4	Soliyana	Alemu	F	25	4567890123	soliyana.nebyu@email.com	Bahir Dar	aerobics	group	2022-05-18
5	Nahom	Dawit	M	32	5678901234	nahom.yared@email.com	Hawassa	weightlifting	personal	2020-07-30
6	Helen	Assefa	F	27	6789012345	helen.eyoel@email.com	Addis Ababa	cardio	group	2021-09-12
7	Eyoel	Kidane	M	40	7890123456	eyoel.kaleab@email.com	Gondar	nutrition	personal	2018-04-05
8	Kidist	Solomon	F	29	8901234567	kidist.amen@email.com	Addis Ababa	aerobics	group	2022-01-20
9	Yohannes	Daniel	M	45	9012345678	yohannes.mesfin@email.com	Mekele	weightlifting	personal	2017-08-15
10	Helina	Alebachew	F	31	0123456789	helina.nebyu@email.com	Addis Ababa	cardio	group	2020-10-25
\.


--
-- TOC entry 4978 (class 0 OID 17043)
-- Dependencies: 230
-- Data for Name: workout_plan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workout_plan (workplan_id, member_id, trainer_id, plan_name, goal, start_date, end_date) FROM stdin;
1	1	1	Summer Plan	weight loss	2023-01-15	2023-04-15
2	2	2	GYM Default	muscle gain	2023-02-20	2023-05-20
3	3	3	Fit2023	flexibility	2023-03-25	2023-06-25
4	4	4	GYM Default	endurance	2023-04-10	2023-07-10
5	5	5	Beach Body	weight loss	2023-05-17	2023-08-17
6	6	6	GYM Default	muscle gain	2023-06-23	2023-09-23
7	7	7	New Year	flexibility	2023-07-30	2023-10-30
8	8	8	GYM Default	endurance	2023-09-05	2023-12-05
9	9	9	Winter Plan	weight loss	2023-09-10	2023-12-10
10	10	10	GYM Default	muscle gain	2023-10-15	2024-01-15
\.


--
-- TOC entry 4980 (class 0 OID 17061)
-- Dependencies: 232
-- Data for Name: workout_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workout_session (session_id, workplan_id, session_date, timespan) FROM stdin;
1	1	2023-01-16	60
2	1	2023-01-20	45
3	2	2023-02-22	90
4	3	2023-03-27	60
5	4	2023-04-12	120
6	5	2023-05-19	45
7	6	2023-06-25	90
8	7	2023-08-01	60
9	8	2023-09-07	120
\.


--
-- TOC entry 4994 (class 0 OID 0)
-- Dependencies: 223
-- Name: attendance_attend_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_attend_id_seq', 10, true);


--
-- TOC entry 4995 (class 0 OID 0)
-- Dependencies: 227
-- Name: equipment_eq_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.equipment_eq_id_seq', 10, true);


--
-- TOC entry 4996 (class 0 OID 0)
-- Dependencies: 221
-- Name: members_member_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.members_member_id_seq', 11, true);


--
-- TOC entry 4997 (class 0 OID 0)
-- Dependencies: 217
-- Name: membership_type_membership_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.membership_type_membership_type_id_seq', 10, true);


--
-- TOC entry 4998 (class 0 OID 0)
-- Dependencies: 225
-- Name: payment_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_payment_id_seq', 10, true);


--
-- TOC entry 4999 (class 0 OID 0)
-- Dependencies: 219
-- Name: trainers_trainer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.trainers_trainer_id_seq', 10, true);


--
-- TOC entry 5000 (class 0 OID 0)
-- Dependencies: 229
-- Name: workout_plan_workplan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workout_plan_workplan_id_seq', 10, true);


--
-- TOC entry 5001 (class 0 OID 0)
-- Dependencies: 231
-- Name: workout_session_session_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.workout_session_session_id_seq', 10, true);


--
-- TOC entry 4805 (class 2606 OID 17017)
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (attend_id);


--
-- TOC entry 4809 (class 2606 OID 17041)
-- Name: equipment equipment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.equipment
    ADD CONSTRAINT equipment_pkey PRIMARY KEY (eq_id);


--
-- TOC entry 4799 (class 2606 OID 17005)
-- Name: members members_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_email_key UNIQUE (email);


--
-- TOC entry 4801 (class 2606 OID 17003)
-- Name: members members_phone_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_phone_key UNIQUE (phone);


--
-- TOC entry 4803 (class 2606 OID 17001)
-- Name: members members_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_pkey PRIMARY KEY (member_id);


--
-- TOC entry 4791 (class 2606 OID 16981)
-- Name: membership_type membership_type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membership_type
    ADD CONSTRAINT membership_type_pkey PRIMARY KEY (membership_type_id);


--
-- TOC entry 4807 (class 2606 OID 17029)
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (payment_id);


--
-- TOC entry 4793 (class 2606 OID 16993)
-- Name: trainers trainers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trainers
    ADD CONSTRAINT trainers_email_key UNIQUE (email);


--
-- TOC entry 4795 (class 2606 OID 16991)
-- Name: trainers trainers_phone_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trainers
    ADD CONSTRAINT trainers_phone_key UNIQUE (phone);


--
-- TOC entry 4797 (class 2606 OID 16989)
-- Name: trainers trainers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trainers
    ADD CONSTRAINT trainers_pkey PRIMARY KEY (trainer_id);


--
-- TOC entry 4811 (class 2606 OID 17049)
-- Name: workout_plan workout_plan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workout_plan
    ADD CONSTRAINT workout_plan_pkey PRIMARY KEY (workplan_id);


--
-- TOC entry 4813 (class 2606 OID 17067)
-- Name: workout_session workout_session_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workout_session
    ADD CONSTRAINT workout_session_pkey PRIMARY KEY (session_id);


--
-- TOC entry 4815 (class 2606 OID 17018)
-- Name: attendance attendance_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_member_id_fkey FOREIGN KEY (member_id) REFERENCES public.members(member_id);


--
-- TOC entry 4814 (class 2606 OID 17006)
-- Name: members members_membership_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_membership_type_id_fkey FOREIGN KEY (membership_type_id) REFERENCES public.membership_type(membership_type_id);


--
-- TOC entry 4816 (class 2606 OID 17030)
-- Name: payment payment_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_member_id_fkey FOREIGN KEY (member_id) REFERENCES public.members(member_id);


--
-- TOC entry 4817 (class 2606 OID 17050)
-- Name: workout_plan workout_plan_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workout_plan
    ADD CONSTRAINT workout_plan_member_id_fkey FOREIGN KEY (member_id) REFERENCES public.members(member_id);


--
-- TOC entry 4818 (class 2606 OID 17055)
-- Name: workout_plan workout_plan_trainer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workout_plan
    ADD CONSTRAINT workout_plan_trainer_id_fkey FOREIGN KEY (trainer_id) REFERENCES public.trainers(trainer_id);


--
-- TOC entry 4819 (class 2606 OID 17068)
-- Name: workout_session workout_session_workplan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workout_session
    ADD CONSTRAINT workout_session_workplan_id_fkey FOREIGN KEY (workplan_id) REFERENCES public.workout_plan(workplan_id);


-- Completed on 2025-06-07 14:54:37

--
-- PostgreSQL database dump complete
--

