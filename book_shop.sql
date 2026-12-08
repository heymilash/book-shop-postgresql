--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2026-12-08 20:12:59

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
-- TOC entry 2 (class 3079 OID 50217)
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA public;


--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 221 (class 1259 OID 33538)
-- Name: authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.authors (
    author_id integer NOT NULL,
    first_name character varying(60) NOT NULL,
    last_name character varying(60) NOT NULL,
    country character varying(80)
);


ALTER TABLE public.authors OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 33537)
-- Name: authors_author_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.authors_author_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.authors_author_id_seq OWNER TO postgres;

--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 220
-- Name: authors_author_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.authors_author_id_seq OWNED BY public.authors.author_id;


--
-- TOC entry 232 (class 1259 OID 33597)
-- Name: book_authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.book_authors (
    book_id integer NOT NULL,
    author_id integer NOT NULL,
    author_order smallint DEFAULT 1 NOT NULL
);


ALTER TABLE public.book_authors OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 33613)
-- Name: book_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.book_categories (
    book_id integer NOT NULL,
    category_id integer NOT NULL
);


ALTER TABLE public.book_categories OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 33554)
-- Name: books; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.books (
    book_id integer NOT NULL,
    title character varying(200) NOT NULL,
    isbn character varying(17) NOT NULL,
    publisher_id integer NOT NULL,
    publication_year smallint NOT NULL,
    language character varying(40) NOT NULL,
    page_count integer NOT NULL,
    price numeric(10,2) NOT NULL,
    CONSTRAINT books_page_count_check CHECK ((page_count > 0)),
    CONSTRAINT books_price_check CHECK ((price >= (0)::numeric))
);


ALTER TABLE public.books OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 33553)
-- Name: books_book_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.books_book_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.books_book_id_seq OWNER TO postgres;

--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 224
-- Name: books_book_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.books_book_id_seq OWNED BY public.books.book_id;


--
-- TOC entry 223 (class 1259 OID 33545)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    category_id integer NOT NULL,
    category_name character varying(80) NOT NULL,
    description character varying(250)
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 33544)
-- Name: categories_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_category_id_seq OWNER TO postgres;

--
-- TOC entry 5082 (class 0 OID 0)
-- Dependencies: 222
-- Name: categories_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_category_id_seq OWNED BY public.categories.category_id;


--
-- TOC entry 227 (class 1259 OID 33570)
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    customer_id integer NOT NULL,
    first_name character varying(60) NOT NULL,
    last_name character varying(60) NOT NULL,
    email character varying(150) NOT NULL,
    phone character varying(30),
    registered_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.customers OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 33569)
-- Name: customers_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customers_customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customers_customer_id_seq OWNER TO postgres;

--
-- TOC entry 5084 (class 0 OID 0)
-- Dependencies: 226
-- Name: customers_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customers_customer_id_seq OWNED BY public.customers.customer_id;


--
-- TOC entry 241 (class 1259 OID 33695)
-- Name: deliveries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deliveries (
    delivery_id integer NOT NULL,
    order_id integer NOT NULL,
    courier_name character varying(100) NOT NULL,
    tracking_number character varying(80) NOT NULL,
    shipped_date date,
    delivered_date date,
    status character varying(20) NOT NULL,
    CONSTRAINT deliveries_check CHECK (((delivered_date IS NULL) OR (shipped_date IS NULL) OR (delivered_date >= shipped_date)))
);


ALTER TABLE public.deliveries OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 33694)
-- Name: deliveries_delivery_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.deliveries_delivery_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.deliveries_delivery_id_seq OWNER TO postgres;

--
-- TOC entry 5087 (class 0 OID 0)
-- Dependencies: 240
-- Name: deliveries_delivery_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.deliveries_delivery_id_seq OWNED BY public.deliveries.delivery_id;


--
-- TOC entry 229 (class 1259 OID 33580)
-- Name: employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employees (
    employee_id integer NOT NULL,
    first_name character varying(60) NOT NULL,
    last_name character varying(60) NOT NULL,
    "position" character varying(80) NOT NULL,
    email character varying(150) NOT NULL,
    hired_on date NOT NULL
);


ALTER TABLE public.employees OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 33579)
-- Name: employees_employee_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.employees_employee_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.employees_employee_id_seq OWNER TO postgres;

--
-- TOC entry 5089 (class 0 OID 0)
-- Dependencies: 228
-- Name: employees_employee_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.employees_employee_id_seq OWNED BY public.employees.employee_id;


--
-- TOC entry 234 (class 1259 OID 33628)
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    book_id integer NOT NULL,
    supplier_id integer NOT NULL,
    quantity integer NOT NULL,
    reorder_level integer NOT NULL,
    last_restocked date NOT NULL,
    CONSTRAINT inventory_quantity_check CHECK ((quantity >= 0)),
    CONSTRAINT inventory_reorder_level_check CHECK ((reorder_level >= 0))
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 33662)
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    order_id integer NOT NULL,
    book_id integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(10,2) NOT NULL,
    discount_percent numeric(5,2) DEFAULT 0 NOT NULL,
    CONSTRAINT order_items_discount_percent_check CHECK (((discount_percent >= (0)::numeric) AND (discount_percent <= (100)::numeric))),
    CONSTRAINT order_items_quantity_check CHECK ((quantity > 0)),
    CONSTRAINT order_items_unit_price_check CHECK ((unit_price >= (0)::numeric))
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 33646)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    customer_id integer NOT NULL,
    employee_id integer NOT NULL,
    order_date timestamp without time zone NOT NULL,
    status character varying(20) NOT NULL,
    shipping_address character varying(250) NOT NULL
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 33645)
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_order_id_seq OWNER TO postgres;

--
-- TOC entry 5093 (class 0 OID 0)
-- Dependencies: 235
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders.order_id;


--
-- TOC entry 239 (class 1259 OID 33682)
-- Name: payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments (
    payment_id integer NOT NULL,
    order_id integer NOT NULL,
    payment_date timestamp without time zone NOT NULL,
    amount numeric(12,2) NOT NULL,
    payment_method character varying(20) NOT NULL,
    status character varying(20) NOT NULL,
    CONSTRAINT payments_amount_check CHECK ((amount > (0)::numeric))
);


ALTER TABLE public.payments OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 33681)
-- Name: payments_payment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payments_payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payments_payment_id_seq OWNER TO postgres;

--
-- TOC entry 5096 (class 0 OID 0)
-- Dependencies: 238
-- Name: payments_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payments_payment_id_seq OWNED BY public.payments.payment_id;


--
-- TOC entry 219 (class 1259 OID 33529)
-- Name: publishers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publishers (
    publisher_id integer NOT NULL,
    publisher_name character varying(120) NOT NULL,
    country character varying(80) NOT NULL,
    phone character varying(30)
);


ALTER TABLE public.publishers OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 33528)
-- Name: publishers_publisher_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.publishers_publisher_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.publishers_publisher_id_seq OWNER TO postgres;

--
-- TOC entry 5099 (class 0 OID 0)
-- Dependencies: 218
-- Name: publishers_publisher_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.publishers_publisher_id_seq OWNED BY public.publishers.publisher_id;


--
-- TOC entry 231 (class 1259 OID 33589)
-- Name: suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliers (
    supplier_id integer NOT NULL,
    supplier_name character varying(120) NOT NULL,
    email character varying(150) NOT NULL,
    phone character varying(30)
);


ALTER TABLE public.suppliers OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 33588)
-- Name: suppliers_supplier_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.suppliers_supplier_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliers_supplier_id_seq OWNER TO postgres;

--
-- TOC entry 5101 (class 0 OID 0)
-- Dependencies: 230
-- Name: suppliers_supplier_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.suppliers_supplier_id_seq OWNED BY public.suppliers.supplier_id;


--
-- TOC entry 4814 (class 2604 OID 33541)
-- Name: authors author_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors ALTER COLUMN author_id SET DEFAULT nextval('public.authors_author_id_seq'::regclass);


--
-- TOC entry 4816 (class 2604 OID 33557)
-- Name: books book_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books ALTER COLUMN book_id SET DEFAULT nextval('public.books_book_id_seq'::regclass);


--
-- TOC entry 4815 (class 2604 OID 33548)
-- Name: categories category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN category_id SET DEFAULT nextval('public.categories_category_id_seq'::regclass);


--
-- TOC entry 4817 (class 2604 OID 33573)
-- Name: customers customer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers ALTER COLUMN customer_id SET DEFAULT nextval('public.customers_customer_id_seq'::regclass);


--
-- TOC entry 4825 (class 2604 OID 33698)
-- Name: deliveries delivery_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries ALTER COLUMN delivery_id SET DEFAULT nextval('public.deliveries_delivery_id_seq'::regclass);


--
-- TOC entry 4819 (class 2604 OID 33583)
-- Name: employees employee_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees ALTER COLUMN employee_id SET DEFAULT nextval('public.employees_employee_id_seq'::regclass);


--
-- TOC entry 4822 (class 2604 OID 33649)
-- Name: orders order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN order_id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);


--
-- TOC entry 4824 (class 2604 OID 33685)
-- Name: payments payment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments ALTER COLUMN payment_id SET DEFAULT nextval('public.payments_payment_id_seq'::regclass);


--
-- TOC entry 4813 (class 2604 OID 33532)
-- Name: publishers publisher_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publishers ALTER COLUMN publisher_id SET DEFAULT nextval('public.publishers_publisher_id_seq'::regclass);


--
-- TOC entry 4820 (class 2604 OID 33592)
-- Name: suppliers supplier_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN supplier_id SET DEFAULT nextval('public.suppliers_supplier_id_seq'::regclass);


--
-- TOC entry 5047 (class 0 OID 33538)
-- Dependencies: 221
-- Data for Name: authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.authors (author_id, first_name, last_name, country) FROM stdin;
1	George	Orwell	United Kingdom
2	Jane	Austen	United Kingdom
3	Mukhtar	Auezov	Kazakhstan
\.


--
-- TOC entry 5058 (class 0 OID 33597)
-- Dependencies: 232
-- Data for Name: book_authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.book_authors (book_id, author_id, author_order) FROM stdin;
1	1	1
2	2	1
3	3	1
\.


--
-- TOC entry 5059 (class 0 OID 33613)
-- Dependencies: 233
-- Data for Name: book_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.book_categories (book_id, category_id) FROM stdin;
1	1
1	2
2	1
2	2
3	2
3	3
\.


--
-- TOC entry 5051 (class 0 OID 33554)
-- Dependencies: 225
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.books (book_id, title, isbn, publisher_id, publication_year, language, page_count, price) FROM stdin;
1	1984	978-0-452-28423-4	1	1949	English	328	12.99
2	Pride and Prejudice	978-0-14-143951-8	2	1813	English	432	10.50
3	The Path of Abai	978-601-01-1234-5	3	1942	Kazakh	480	15.90
\.


--
-- TOC entry 5049 (class 0 OID 33545)
-- Dependencies: 223
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (category_id, category_name, description) FROM stdin;
1	Fiction	Novels and fictional literature
2	Classic Literature	Recognized works of classic literature
3	Kazakh Literature	Literature written by Kazakh authors
\.


--
-- TOC entry 5053 (class 0 OID 33570)
-- Dependencies: 227
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (customer_id, first_name, last_name, email, phone, registered_at) FROM stdin;
1	Aruzhan	Sarsenova	aruzhan@example.com	+7-701-111-2233	2026-08-01 10:00:00
2	Dias	Nurgaliyev	dias@example.com	+7-702-222-3344	2026-08-05 12:30:00
3	Amina	Tulegenova	amina@example.com	+7-705-333-4455	2026-08-10 15:45:00
\.


--
-- TOC entry 5067 (class 0 OID 33695)
-- Dependencies: 241
-- Data for Name: deliveries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deliveries (delivery_id, order_id, courier_name, tracking_number, shipped_date, delivered_date, status) FROM stdin;
1	1	CDEK	TRK-10001	2026-08-26	2026-08-27	Delivered
2	2	Kazpost	TRK-10002	2026-08-28	\N	In Transit
3	3	Local Courier	TRK-10003	\N	\N	Preparing
\.


--
-- TOC entry 5055 (class 0 OID 33580)
-- Dependencies: 229
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employees (employee_id, first_name, last_name, "position", email, hired_on) FROM stdin;
1	Dana	Akhmetova	Manager	dana@bookshop.kz	2024-01-15
2	Timur	Omarov	Sales Assistant	timur@bookshop.kz	2025-03-10
3	Aliya	Bekova	Warehouse Specialist	aliya@bookshop.kz	2025-06-01
\.


--
-- TOC entry 5060 (class 0 OID 33628)
-- Dependencies: 234
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory (book_id, supplier_id, quantity, reorder_level, last_restocked) FROM stdin;
2	2	18	5	2026-08-22
3	3	30	10	2026-08-25
1	1	23	5	2026-08-20
\.


--
-- TOC entry 5063 (class 0 OID 33662)
-- Dependencies: 237
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (order_id, book_id, quantity, unit_price, discount_percent) FROM stdin;
1	1	2	12.99	0.00
2	2	1	10.50	10.00
3	3	3	15.90	5.00
4	1	2	12.99	0.00
\.


--
-- TOC entry 5062 (class 0 OID 33646)
-- Dependencies: 236
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, customer_id, employee_id, order_date, status, shipping_address) FROM stdin;
1	1	1	2026-08-26 10:30:00	Delivered	Almaty, Abay Avenue 10
2	2	2	2026-08-27 14:15:00	Shipped	Astana, Republic Avenue 25
3	3	1	2026-08-28 16:45:00	Processing	Shymkent, Tauke Khan Avenue 15
4	1	1	2026-12-08 16:31:48.255073	Processing	Almaty, Abay Avenue 10
\.


--
-- TOC entry 5065 (class 0 OID 33682)
-- Dependencies: 239
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments (payment_id, order_id, payment_date, amount, payment_method, status) FROM stdin;
1	1	2026-08-26 10:35:00	25.98	Card	Completed
2	2	2026-08-27 14:20:00	9.45	Card	Completed
3	3	2026-08-28 16:50:00	45.32	Cash	Pending
4	4	2026-12-08 16:31:48.255073	25.98	Card	Completed
\.


--
-- TOC entry 5045 (class 0 OID 33529)
-- Dependencies: 219
-- Data for Name: publishers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.publishers (publisher_id, publisher_name, country, phone) FROM stdin;
1	Penguin Books	United Kingdom	+44-20-1234-5678
2	HarperCollins	United States	+1-212-207-7000
3	Meloman Publishing	Kazakhstan	+7-727-123-4567
\.


--
-- TOC entry 5057 (class 0 OID 33589)
-- Dependencies: 231
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.suppliers (supplier_id, supplier_name, email, phone) FROM stdin;
1	Book Distribution KZ	sales@bdk.kz	+7-727-111-1111
2	Global Books Supply	orders@gbs.com	+44-20-2222-3333
3	Qazaq Kitap	info@qazaqkitap.kz	+7-7172-444-555
\.


--
-- TOC entry 5103 (class 0 OID 0)
-- Dependencies: 220
-- Name: authors_author_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.authors_author_id_seq', 3, true);


--
-- TOC entry 5104 (class 0 OID 0)
-- Dependencies: 224
-- Name: books_book_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.books_book_id_seq', 3, true);


--
-- TOC entry 5105 (class 0 OID 0)
-- Dependencies: 222
-- Name: categories_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_category_id_seq', 3, true);


--
-- TOC entry 5106 (class 0 OID 0)
-- Dependencies: 226
-- Name: customers_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customers_customer_id_seq', 3, true);


--
-- TOC entry 5107 (class 0 OID 0)
-- Dependencies: 240
-- Name: deliveries_delivery_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.deliveries_delivery_id_seq', 3, true);


--
-- TOC entry 5108 (class 0 OID 0)
-- Dependencies: 228
-- Name: employees_employee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.employees_employee_id_seq', 3, true);


--
-- TOC entry 5109 (class 0 OID 0)
-- Dependencies: 235
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 4, true);


--
-- TOC entry 5110 (class 0 OID 0)
-- Dependencies: 238
-- Name: payments_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payments_payment_id_seq', 4, true);


--
-- TOC entry 5111 (class 0 OID 0)
-- Dependencies: 218
-- Name: publishers_publisher_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publishers_publisher_id_seq', 3, true);


--
-- TOC entry 5112 (class 0 OID 0)
-- Dependencies: 230
-- Name: suppliers_supplier_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.suppliers_supplier_id_seq', 3, true);


--
-- TOC entry 4840 (class 2606 OID 33543)
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (author_id);


--
-- TOC entry 4866 (class 2606 OID 33602)
-- Name: book_authors book_authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_authors
    ADD CONSTRAINT book_authors_pkey PRIMARY KEY (book_id, author_id);


--
-- TOC entry 4868 (class 2606 OID 33617)
-- Name: book_categories book_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_categories
    ADD CONSTRAINT book_categories_pkey PRIMARY KEY (book_id, category_id);


--
-- TOC entry 4846 (class 2606 OID 33563)
-- Name: books books_isbn_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_isbn_key UNIQUE (isbn);


--
-- TOC entry 4848 (class 2606 OID 33561)
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (book_id);


--
-- TOC entry 4842 (class 2606 OID 33552)
-- Name: categories categories_category_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_category_name_key UNIQUE (category_name);


--
-- TOC entry 4844 (class 2606 OID 33550)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (category_id);


--
-- TOC entry 4854 (class 2606 OID 33578)
-- Name: customers customers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_email_key UNIQUE (email);


--
-- TOC entry 4856 (class 2606 OID 33576)
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);


--
-- TOC entry 4879 (class 2606 OID 33703)
-- Name: deliveries deliveries_order_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_order_id_key UNIQUE (order_id);


--
-- TOC entry 4881 (class 2606 OID 33701)
-- Name: deliveries deliveries_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_pkey PRIMARY KEY (delivery_id);


--
-- TOC entry 4883 (class 2606 OID 33705)
-- Name: deliveries deliveries_tracking_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_tracking_number_key UNIQUE (tracking_number);


--
-- TOC entry 4858 (class 2606 OID 33587)
-- Name: employees employees_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_email_key UNIQUE (email);


--
-- TOC entry 4860 (class 2606 OID 33585)
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (employee_id);


--
-- TOC entry 4870 (class 2606 OID 33634)
-- Name: inventory inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_pkey PRIMARY KEY (book_id, supplier_id);


--
-- TOC entry 4875 (class 2606 OID 33670)
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (order_id, book_id);


--
-- TOC entry 4873 (class 2606 OID 33651)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- TOC entry 4877 (class 2606 OID 33688)
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (payment_id);


--
-- TOC entry 4836 (class 2606 OID 33534)
-- Name: publishers publishers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publishers
    ADD CONSTRAINT publishers_pkey PRIMARY KEY (publisher_id);


--
-- TOC entry 4838 (class 2606 OID 33536)
-- Name: publishers publishers_publisher_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publishers
    ADD CONSTRAINT publishers_publisher_name_key UNIQUE (publisher_name);


--
-- TOC entry 4862 (class 2606 OID 33594)
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (supplier_id);


--
-- TOC entry 4864 (class 2606 OID 33596)
-- Name: suppliers suppliers_supplier_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_supplier_name_key UNIQUE (supplier_name);


--
-- TOC entry 4849 (class 1259 OID 50213)
-- Name: idx_books_language_book_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_books_language_book_id ON public.books USING btree (language, book_id);


--
-- TOC entry 4850 (class 1259 OID 50214)
-- Name: idx_books_price_desc_book_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_books_price_desc_book_id ON public.books USING btree (price DESC, book_id);


--
-- TOC entry 4851 (class 1259 OID 50212)
-- Name: idx_books_price_desc_title; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_books_price_desc_title ON public.books USING btree (price DESC, title);


--
-- TOC entry 4852 (class 1259 OID 50215)
-- Name: idx_books_publication_century; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_books_publication_century ON public.books USING btree (((((publication_year - 1) / 100) + 1)) DESC);


--
-- TOC entry 4871 (class 1259 OID 50216)
-- Name: idx_orders_customer_order_desc; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_customer_order_desc ON public.orders USING btree (customer_id, order_id DESC);


--
-- TOC entry 4885 (class 2606 OID 33608)
-- Name: book_authors book_authors_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_authors
    ADD CONSTRAINT book_authors_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.authors(author_id);


--
-- TOC entry 4886 (class 2606 OID 33603)
-- Name: book_authors book_authors_book_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_authors
    ADD CONSTRAINT book_authors_book_id_fkey FOREIGN KEY (book_id) REFERENCES public.books(book_id);


--
-- TOC entry 4887 (class 2606 OID 33618)
-- Name: book_categories book_categories_book_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_categories
    ADD CONSTRAINT book_categories_book_id_fkey FOREIGN KEY (book_id) REFERENCES public.books(book_id);


--
-- TOC entry 4888 (class 2606 OID 33623)
-- Name: book_categories book_categories_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_categories
    ADD CONSTRAINT book_categories_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(category_id);


--
-- TOC entry 4884 (class 2606 OID 33564)
-- Name: books books_publisher_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_publisher_id_fkey FOREIGN KEY (publisher_id) REFERENCES public.publishers(publisher_id);


--
-- TOC entry 4896 (class 2606 OID 33706)
-- Name: deliveries deliveries_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deliveries
    ADD CONSTRAINT deliveries_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id);


--
-- TOC entry 4889 (class 2606 OID 33635)
-- Name: inventory inventory_book_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_book_id_fkey FOREIGN KEY (book_id) REFERENCES public.books(book_id);


--
-- TOC entry 4890 (class 2606 OID 33640)
-- Name: inventory inventory_supplier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES public.suppliers(supplier_id);


--
-- TOC entry 4893 (class 2606 OID 33676)
-- Name: order_items order_items_book_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_book_id_fkey FOREIGN KEY (book_id) REFERENCES public.books(book_id);


--
-- TOC entry 4894 (class 2606 OID 33671)
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id);


--
-- TOC entry 4891 (class 2606 OID 33652)
-- Name: orders orders_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id);


--
-- TOC entry 4892 (class 2606 OID 33657)
-- Name: orders orders_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(employee_id);


--
-- TOC entry 4895 (class 2606 OID 33689)
-- Name: payments payments_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id);


--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 6
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_roles WHERE rolname = 'book_shop_inventory_managers'
    ) THEN
        CREATE ROLE book_shop_inventory_managers NOLOGIN;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_roles WHERE rolname = 'book_shop_sellers'
    ) THEN
        CREATE ROLE book_shop_sellers NOLOGIN;
    END IF;
END;
$$;

GRANT USAGE ON SCHEMA public TO book_shop_inventory_managers;
GRANT USAGE ON SCHEMA public TO book_shop_sellers;


--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 221
-- Name: TABLE authors; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.authors TO book_shop_sellers;


--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 232
-- Name: TABLE book_authors; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.book_authors TO book_shop_sellers;


--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 233
-- Name: TABLE book_categories; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.book_categories TO book_shop_sellers;


--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 225
-- Name: TABLE books; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.books TO book_shop_inventory_managers;
GRANT SELECT ON TABLE public.books TO book_shop_sellers;


--
-- TOC entry 5081 (class 0 OID 0)
-- Dependencies: 223
-- Name: TABLE categories; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.categories TO book_shop_sellers;


--
-- TOC entry 5083 (class 0 OID 0)
-- Dependencies: 227
-- Name: TABLE customers; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.customers TO book_shop_sellers;


--
-- TOC entry 5085 (class 0 OID 0)
-- Dependencies: 226
-- Name: SEQUENCE customers_customer_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT USAGE ON SEQUENCE public.customers_customer_id_seq TO book_shop_sellers;


--
-- TOC entry 5086 (class 0 OID 0)
-- Dependencies: 241
-- Name: TABLE deliveries; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.deliveries TO book_shop_sellers;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.deliveries TO book_shop_inventory_managers;


--
-- TOC entry 5088 (class 0 OID 0)
-- Dependencies: 240
-- Name: SEQUENCE deliveries_delivery_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT USAGE ON SEQUENCE public.deliveries_delivery_id_seq TO book_shop_sellers;
GRANT USAGE ON SEQUENCE public.deliveries_delivery_id_seq TO book_shop_inventory_managers;


--
-- TOC entry 5090 (class 0 OID 0)
-- Dependencies: 234
-- Name: TABLE inventory; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.inventory TO book_shop_sellers;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.inventory TO book_shop_inventory_managers;


--
-- TOC entry 5091 (class 0 OID 0)
-- Dependencies: 237
-- Name: TABLE order_items; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.order_items TO book_shop_sellers;
GRANT SELECT ON TABLE public.order_items TO book_shop_inventory_managers;


--
-- TOC entry 5092 (class 0 OID 0)
-- Dependencies: 236
-- Name: TABLE orders; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.orders TO book_shop_sellers;
GRANT SELECT ON TABLE public.orders TO book_shop_inventory_managers;


--
-- TOC entry 5094 (class 0 OID 0)
-- Dependencies: 235
-- Name: SEQUENCE orders_order_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT USAGE ON SEQUENCE public.orders_order_id_seq TO book_shop_sellers;


--
-- TOC entry 5095 (class 0 OID 0)
-- Dependencies: 239
-- Name: TABLE payments; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.payments TO book_shop_sellers;


--
-- TOC entry 5097 (class 0 OID 0)
-- Dependencies: 238
-- Name: SEQUENCE payments_payment_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT USAGE ON SEQUENCE public.payments_payment_id_seq TO book_shop_sellers;


--
-- TOC entry 5098 (class 0 OID 0)
-- Dependencies: 219
-- Name: TABLE publishers; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.publishers TO book_shop_sellers;
GRANT SELECT ON TABLE public.publishers TO book_shop_inventory_managers;


--
-- TOC entry 5100 (class 0 OID 0)
-- Dependencies: 231
-- Name: TABLE suppliers; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.suppliers TO book_shop_inventory_managers;


--
-- TOC entry 5102 (class 0 OID 0)
-- Dependencies: 230
-- Name: SEQUENCE suppliers_supplier_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT USAGE ON SEQUENCE public.suppliers_supplier_id_seq TO book_shop_inventory_managers;


-- Completed on 2026-12-08 20:12:59

--
-- PostgreSQL database dump complete
--

