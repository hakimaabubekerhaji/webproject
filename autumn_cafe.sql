--
-- PostgreSQL database dump
--

\restrict dRBRy3OxDcJ5KWC6lbJDu32kQ0tnoZjqS1cx40EWKK0wCeLeMDPDe7EBJPzvVls

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2025-12-30 11:46:39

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
-- TOC entry 220 (class 1259 OID 16917)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(500),
    category character varying(100) NOT NULL,
    price double precision NOT NULL,
    image_url character varying(512),
    on_sale boolean DEFAULT false,
    discount_price double precision,
    featured boolean DEFAULT false,
    details text,
    sold_count integer DEFAULT 0
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16916)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- TOC entry 5016 (class 0 OID 0)
-- Dependencies: 219
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 4856 (class 2604 OID 16920)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 5010 (class 0 OID 16917)
-- Dependencies: 220
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, name, description, category, price, image_url, on_sale, discount_price, featured, details, sold_count) FROM stdin;
4	Strawberry Matcha	Matcha with strawberry flavor	drinks	5.5	/images/coffee/strawberry_matcha.jpg	t	4.8	f	Sweet strawberry matcha	0
6	Chocolate Cake	Rich chocolate cake slice	sweets	3.9	/images/sweets/chocolate_cake.jpg	f	\N	f	Moist chocolate cake	0
12	Honey Latte	Latte with honey sweetness	coffee	5.1	/images/coffee/honey_latte.jpg	f	\N	f	Smooth honey latte	0
14	Iced Caramel Latte	Cold caramel latte	coffee	5.4	/images/coffee/iced_caramel.jpg	t	4.9	f	Sweet caramel iced latte	0
15	Frappuccino	Blended iced coffee	coffee	5.8	/images/coffee/frappuccino.jpg	f	\N	f	Cold blended coffee	0
18	Iced Chocolate Latte	Chocolate iced latte	coffee	5.4	/images/coffee/iced_chocolate_latte.jpg	f	\N	f	Chocolate lovers drink	0
20	Strawberry Cheesecake	Strawberry cheesecake	sweets	4.5	/images/sweets/strawberry_cheesecake.jpg	f	\N	f	Fresh berries	0
21	Lemon Cake	Lemon flavored cake	sweets	3.8	/images/sweets/lemon_cake.jpg	f	\N	f	Citrus cake	0
22	New York Cheesecake	Classic cheesecake	sweets	4.8	/images/sweets/new_york_cheesecake.jpg	f	\N	f	Creamy classic	0
23	Caramel Cheesecake	Caramel cheesecake	sweets	4.9	/images/sweets/caramel_cheesecake.jpg	f	\N	f	Caramel delight	0
24	Croissant	Butter croissant	sweets	2.9	/images/sweets/croissant.jpg	f	\N	f	French pastry	0
25	Cinnamon Roll	Cinnamon roll	sweets	3.2	/images/sweets/cinnamon_roll.jpg	f	\N	f	Warm cinnamon	0
26	Chocolate Croissant	Chocolate filled croissant	sweets	3.4	/images/sweets/chocolate_croissant.jpg	f	\N	f	Chocolate inside	0
27	Tiramisu	Italian dessert	sweets	4.6	/images/sweets/tiramisu.jpg	f	\N	f	Coffee dessert	0
28	Donuts	Assorted donuts	sweets	3.5	/images/sweets/donuts.jpg	f	\N	f	Sweet donuts	0
30	Classic Mug	Classic white mug	brand	8.99	/images/products/classic-mug.jpg	f	\N	f	Minimal design	0
36	Strawberry Popa Tea	Strawberry bubble tea	drinks	5.9	/images/drinks/strawberry_popa_tea.jpg	f	\N	f	Fruity popa tea	0
37	Matcha Popa Tea	Matcha bubble tea	drinks	6.2	/images/drinks/matcha_popa_tea.jpg	f	\N	f	Creamy matcha popa	0
39	Purple Popa Drink	Berry popa drink	drinks	5.8	/images/drinks/purple_popa_drink.jpg	f	\N	f	Berry flavor	0
40	Mango Mint Soda	Mango soda with mint	drinks	4.8	/images/drinks/mango_mint_soda.jpg	f	\N	f	Fresh soda	0
41	Watermelon Soda	Watermelon soda	drinks	4.7	/images/drinks/watermelon_soda.jpg	f	\N	f	Summer soda	0
42	Cherry Soda	Cherry flavored soda	drinks	4.6	/images/drinks/cherry_soda.jpg	f	\N	f	Sweet cherry soda	0
43	Strawberry Soda	Strawberry soda	drinks	4.6	/images/drinks/strawberry_soda.jpg	f	\N	f	Fresh strawberry	0
44	Iced Orange Juice	Cold orange juice	drinks	4.2	/images/drinks/iced_orange.jpg	f	\N	f	Fresh citrus	0
45	Lemon Soda	Lemon soda	drinks	4.4	/images/drinks/lemon_soda.jpg	f	\N	f	Zesty lemon	0
35	Drip Set	Coffee drip set	brand	34.99	/images/products/drip-set.jpg	f	\N	f	Brew kit	0
46	Brownie	\N	sweets	3.5	/images/sweets/brownie.jpg	f	\N	f	\N	0
47	Soft Cake	\N	sweets	3.2	/images/sweets/soft_cake.jpg	f	\N	f	\N	0
34	Pour Kettle	Coffee pour kettle	brand	29.99	/images/products/pour-kettle.jpg	f	\N	f	Barista tool	0
54	Classic Popa Tea	Classic milk bubble tea	drinks	5.5	/images/drinks/popa_tea.jpg	f	\N	f	\N	0
29	Cozy Mug	Ceramic mug	brand	9.99	/images/products/cozy-mug.jpg	f	\N	f	Cafe mug	0
31	Love Mug	Heart themed mug	brand	10.5	/images/products/love-mug.jpg	f	\N	f	Gift mug	0
32	Couple Mug	Couple mugs set	brand	14.99	/images/products/couple-mug.jpg	f	\N	f	Couple set	0
9	Travel Thermos	Insulated travel thermos	brand	18.99	/images/products/travel-thermos.jpg	f	\N	f	Keeps drinks hot or cold	0
50	Signature Mug	Premium signature ceramic mug	brand	12.99	/images/products/signature-mug.jpg	f	\N	f	\N	0
51	White Mug	Minimal white ceramic mug	brand	8.99	/images/products/white-mug.jpg	f	\N	f	\N	0
52	Coffee T-Shirt	Coffee themed cotton t-shirt	brand	19.99	/images/products/coffee-tshirt.jpg	f	\N	f	\N	0
53	Canvas Tote	Reusable coffee canvas tote bag	brand	14.99	/images/products/canvas-tote.jpg	f	\N	f	\N	0
8	V60 Set	Pour-over coffee brewing set	brand	29.99	/images/products/v60_set.jpg	f	\N	f	Complete V60 pour-over set for specialty coffee lovers	0
5	Avocado Smoothie	Fresh avocado blended smoothie	drinks	5.5	/images/drinks/avocado_smoothie.jpg	f	\N	f	Creamy avocado smoothie made fresh	0
16	Caramel Latte	Latte with caramel	coffee	5.3	/images/coffee/caramel_latte.jpg	f	\N	t	Classic caramel latte	85
55	Americano	Classic espresso diluted with hot water	coffee	4	/images/coffee/americano.jpg	f	\N	f	Smooth and bold Americano coffee	0
56	Pumpkin Spice Latte	Espresso with pumpkin spice flavor	coffee	5.6	/images/coffee/pumpkin_spice.jpg	f	\N	f	Seasonal pumpkin spice latte	0
57	Hot Chocolate	Rich and creamy hot chocolate	coffee	4.8	/images/coffee/hot_chocolate.jpg	f	\N	f	Warm chocolate drink topped with foam	0
1	Cappuccino	Espresso with milk foam	coffee	4.5	/images/coffee/cappuccino.jpg	f	\N	t	Classic Italian cappuccino	120
2	Hazelnut Latte	Espresso with hazelnut flavor	coffee	5.2	/images/coffee/hazelnut_latte.jpg	f	\N	t	Smooth hazelnut latte	95
3	Iced Coffee	Cold brewed iced coffee	coffee	4.2	/images/coffee/iced_coffee.jpg	f	\N	t	Refreshing iced coffee	150
17	Iced Vanilla Latte	Vanilla iced latte	coffee	5.2	/images/coffee/iced_vanilla.jpg	f	\N	t	Smooth vanilla iced latte	70
\.


--
-- TOC entry 5017 (class 0 OID 0)
-- Dependencies: 219
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 57, true);


--
-- TOC entry 4861 (class 2606 OID 16930)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


-- Completed on 2025-12-30 11:46:39

--
-- PostgreSQL database dump complete
--

\unrestrict dRBRy3OxDcJ5KWC6lbJDu32kQ0tnoZjqS1cx40EWKK0wCeLeMDPDe7EBJPzvVls

