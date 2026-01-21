--
-- PostgreSQL database dump
--

\restrict 7OfyWVeFkTuiVtjaO7x6J2X02JDByZdw3VbfwVYC6xnVGLofWpxP54pigL1J0pW

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.0

-- Started on 2026-01-21 19:14:27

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
-- TOC entry 222 (class 1259 OID 16402)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    name text NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    category text,
    imageurl text,
    stock integer DEFAULT 10
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16401)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO postgres;

--
-- TOC entry 4923 (class 0 OID 0)
-- Dependencies: 221
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 220 (class 1259 OID 16390)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username text NOT NULL,
    password text NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16389)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 4924 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4761 (class 2604 OID 16405)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 4760 (class 2604 OID 16393)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4917 (class 0 OID 16402)
-- Dependencies: 222
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, name, description, price, category, imageurl, stock) FROM stdin;
12	MSI MAG 40" UWQHD 1440p 155Hz Gaming Monitor	40" Viewable - In-plane Switching (IPS) Technology - 3440 x 1440 - FreeSync Premium - 1 ms - 155 Hz Refresh Rate - USB Type-C - HDMI - DisplayPort - USB Hub, KVM Switch	391.95	Monitors	https://powergpu.com/cdn/shop/files/71R44_gJkwL._AC_SL1500_cbbf18ae-81fd-4cd3-bc8a-b8daf523916e.jpg?v=1762452812&width=533	10
13	MSI MAG 27" WQHD 1440p 240Hz Gaming OLED Monitor	26.5" Viewable - OLED - Quantum Dot OLED Backlight - 2560 x 1440 - 1.07 Billion Colors - Adaptive Sync - 250 Nit - 0.03 ms - 240Hz Refresh Rate - Swivel, Height, Pivot, Tilt - USB Type-C - HDMI - DisplayPort - VESA Mount Compatible	625.95	Monitors	https://powergpu.com/cdn/shop/files/813BhPV7kqL._AC_SL1500_-removebg-preview.png?v=1762452766&width=533	10
14	MSI MAG 27" Curved 1080p 280Hz Gaming Monitor	27" Viewable - Rapid Vertical Alignment (VA) - LED Backlight - 1920 x 1080 - 16.7 Million Colors - Adaptive Sync - 300 Nit - 0.50 ms - 280 Hz Refresh Rate - Tilt - HDMI - DisplayPort - VESA Mount Compatible\n	173.95	Monitors	https://powergpu.com/cdn/shop/files/71KSR9EaCfL._AC_SL1500_-removebg-preview.png?v=1762452681&width=533	10
15	22″ FHD 24/7 Touch Monitor	Unmatched 24/7 Durability\nAnti-Glare – Diffuses Light with Anti-Fingerprint – Reduces Fingerprints\nTRU-Flat Zero Bezel IP65 rated 10-Point Multi-Touch System\nSuper-Bright IPS 500+ NITS\n1920 x 1080 Full High-Definition Resolution\n3-Year Warranty\nSupported Operating Systems: Windows, OS X, Linux & Android	649.00	Monitors	https://touchscreenguru.com/wp-content/uploads/2024/10/22-24-833-1-500x394.webp	10
11	Desk Monitor 27" 	Black monitor with white base.\nPanel : IPS\nResolution : 1920x1080\nResponse Time : 4ms\nRefresh Rate : 60 Hz	82.50	Monitors	https://www.publicdomainpictures.net/pictures/20000/velka/computer-monitor-isolated-113001152897GC.jpg	10
16	Dell Computer Desk Monitor	Panel : IPS\nResolution : 1920x1080\nResponse Time : 5ms\nRefresh Rate : 60 Hz	55.40	Monitors	https://upload.wikimedia.org/wikipedia/commons/e/e1/Dell_Computer_Monitor.png	10
31	Verdant RTX 5070 Gaming PC	HYTE Y70 Mid-Tower Case- Matcha Milk\nMSI MAG Coreliquid A13 360MM Liquid CPU Cooler - Black\nAMD Ryzen 7 9700X Processor\nGIGABYTE X870 GAMING X WiFi7 Motherboard\nKINGSTON Fury Beast RGB 32GB (2x16GB) 6000MHz DDR5 C30 RAM - Black\nSAMSUNG 990 Pro 2TB Gen4 NVMe SSD\nGIGABYTE GeForce RTX 5070 WINDFORCE 12G\nMSI MAG A850GL PCIE5 ATX 3.1 80+ Gold Fully-Modular Power Supply\nWindows 11 Pro\n3 Year Standard Warranty w/ Lifetime Support	2348.95	PCs	https://powergpu.com/cdn/shop/files/B2AA5D79-AA3E-495B-B465-B2040EB8E4CC.png?v=1767396499&width=533	2
17	SteelSeries Aerox 5 Wireless RGB Gaming Mouse - Black	STUNNING RGB — Radiant 3-zone PrismSync RGB shines in 16.8 million configurable colors\nULTRA LIGHTWEIGHT — Purposefully designed holey shell reduces weight to 74g for effortless, fast gameplay\nAQUABARRIER — Mouse interiors are shielded from water splashes, dust, and dirt, technology rated IP54\n9 PROGRAMMABLE BUTTONS — Natural comfort with fully customizable buttons which include a side panel and an up/down flick switch\nPERFORMANCE TO OUTLAST YOU — Extensive 180-hour battery life enabled by lag-free Quantum 2.0 Wireless technology with 2.4GHz for gaming and Bluetooth 5.0 connection\nNEXT-GEN SWITCHES — Golden Micro IP54 switches last longer than a lifetime for crispy clicks, with added dust and water resistance\nPIXEL-PERFECT ACCURACY — Great TrueMove Air optical gaming sensor co-developed with PixArt	95.95	Mice	https://powergpu.com/cdn/shop/files/61Ibl7dJyUL._AC_SL1280_-removebg-preview.png?v=1762452935&width=533	10
18	LOGITECH G PRO X Superlight 2 Wireless Mouse - Black	Fast and Precise Wireless Gaming Mouse: A pro gaming icon—now faster and more precise; it is designed in collaboration with the world’s leading esports pros and engineered to win\nPro Precision: LIGHTFORCE hybrid optical-mechanical switches enable pro-level precision, reliability and ultralow latency optical actuation with a crisp, tactile click\nMost Advanced Optical Sensor in Gaming: HERO 2 features tracking over 500+ IPS, up to 32,000 DPI and precise sensor calibration with zero smoothing, acceleration or filtering\nBetter Performance: Our championship-winning, wireless mouse—made even better; now with 2K polling, USB-C charging, 95-hour battery life and POWERPLAY compatibility all at 60g\nZero-Additive PTFE Mouse Feet: Command a smooth glide and seamless connection to your game with Zero-additive PTFE mouse feet\nCommand a smooth glide and seamless connection to your game with Zero-additive PTFE mouse feet	173.95	Mice	https://powergpu.com/cdn/shop/files/image-removebg-preview_1.png?v=1762453142&width=533	10
19	Glorious Model O2 Lightweight Wireless Gaming Mouse - Black	BAMF 2.0 Sensor - Wireless - Matte Black\n	130.95	Mice	https://powergpu.com/cdn/shop/files/image-removebg-preview.png?v=1762453025&width=533	10
21	BEACN Mic - USB C Broadcast Dynamic Microphone - Light	USB Type C connectivity for modern applications \nBroadcast Dynamic Capsule – Smooth, rich sound with high off-axis rejection \nRGB Lighting – customizable lighting that can react to your audio, mute state and more \nStudio-quality Broadcast Effects – a full-suit of DSP Powered effects inside the microphone. Settings are saved on board and recalled instantly \nPatent-Pending Noise Suppression – Automatically remove steady state sounds in real time, including fans, air conditioning, and other environmental noises \nUS/EU Thread Mounting and easy to adjust swivel connector \nColor Options – choose a white microphone, or dark microphone \nPractical Cable Management – integrated clip helps keep your setup neat and tidy \nCables Included -–3M USB C cable, USB C to A adapter, 1M headphone extension cable \nCompatible with Windows PC, and Mac computers \nProduct applications and use best as streaming microphone, podcasting microphone, gaming microphone, video production microphones (YouTube microphone), broadcast microphone, as well as work-from-home applications including microphone for video calls in Zoom and Teams. 	304.95	Microphones	https://powergpu.com/cdn/shop/files/68d715b1295e7.webp?v=1758926286&width=533	10
23	Adesso Wireless Desktop Touchpad Keyboard	Adesso Wireless Desktop Touchpad Keyboard – Wireless Connectivity – RF – 30 ft – 2.40 GHz – USB Interface – 104 Key(s) – On/Off Switch Hot Key(s) – English (US) – QWERTY Layout – Desktop Computer – TouchPad – Membrane Keyswitch – AAA Battery Size Supported – Black\nWork without the limitations of cables, wires or line of sight receivers with the Adesso Wireless SlimTouch Desktop Touchpad Keyboard. This wireless keyboard is an all-in-one solution providing a full 104-key QWERTY keyboard layout, built-in touchpad, and multimedia and Internet hotkeys. In addition to your touchpad this keyboard also features a scroll pad and left and right mouse buttons so navigating documents and web pages is a breeze, without ever using a mouse! Now you can control every aspect of your PC from one convenient location. With its clean lines, elegant chrome accents, and piano finish design the SlimTouch keyboard adds style to any room at home or at the office.	92.65	Keyboards	https://kavcleaning.com/wp-content/uploads/2025/04/1018066026.jpg	10
24	Adesso 3-Color Illuminated Compact Multimedia Keyboard	Adesso 3-Color Illuminated Compact Multimedia Keyboard – Cable Connectivity – USB Interface – Backlight On/Off, Play/Pause, Mute, Volume Down, Volume Up, Illumination Key, Adjustable Brightness, Windows Key Hot Key(s) – English, French – Windows – Membrane Keyswitch – Black\n\nThe Adesso® AKB-120EB-3-Color Illuminated Compact Multimedia keyboard is the perfect keyboard for users who work late at night and love hotkeys. This stylishly designed keyboard features eye-soothing backlit illuminated keys in red, green, and blue – 3 colors which can be switched easily with one touch of a key! With letters printed in twice the size of that of regular keyboards, they are clear and easy to read, increasing productivity, especially in dim environments. Hotkeys also provide quick access to your media player controls, Internet, and other common applications. The Adesso® AKB-120EB is designed with membrane key switches that provide a quieter, faster response and stand up to long-term usage. Adesso® SlimTouch 120 is the perfect tool designed for use in any hour of the day!	43.97	Keyboards	https://kavcleaning.com/wp-content/uploads/2025/04/1027784809.jpg	10
26	Adesso Compact Mechanical Gaming Keyboard	Adesso Compact Mechanical Gaming Keyboard – Cable Connectivity – USB Interface – 87 Key(s) – Volume Down, Volume Up, Play/Pause, Stop, Mute, Next Track, Previous Track, Windows Lock Key Hot Key(s) – English (US) – QWERTY Layout – Computer – PC, Mac – Mechanical Keyswitch – Black\n\nThe mechanical key switch technology is a top design when it comes to keyboards. The tiny snap users feel through their fingertips and the click sound heard confirms each keystroke. It is the instant tactile and audible response in typing that improves accuracy, productivity and efficiency.	68.31	Keyboards	https://kavcleaning.com/wp-content/uploads/2025/04/1029658685.jpg	10
27	Canon imageRUNNER advance DX C3720i A3 MFD Photocopier Printer Scanner	The Canon imageRUNNER ADVANCE DX C3720i is great for a medium sized office, it is a full colour, laser, multifunctional printer. It is optimised for use in a workgroup setting. It offers quality print output with print speeds of up to 20 pages per minute.\n\nDimensions (w x d x h) mm:565 x 719 x 880\nHard Disk Capacity Gb:250\nHard Disk:Yes\nManufacturer:Canon\nMaximum system memory Mb:3000\nStandard system memory Mb:3000\nTechnology:Laser\nA3 mono speed:15A4 mono speed:20\n\nColour Printing:Full colour\nEnhanced resolution (Dpi):1200 X 1200\nStandard resolution (Dpi):600 X 600\nBypass capacity:100\nMain tray capacity:550\nMaximum copy size:A3\nMaximum paper capacity (with options):2300\nMaximum paper weight (gsm):220\nMinimum paper weight (gsm):52\nNumber of paper trays standard:2\nPaper size maximum:SRA3\nPaper size minimum:A5\nStandard paper capacity:1200\nStandard paper output:200\n\nThis Colour A3 multifunctional MFD printer is great for efficient colour document handling. It is available for copier rental, to lease or buy, with purchase price that will make you choose Copier King.	1750.00	Printers	https://www.copierking.co.uk/productimages/canon-imagimagerunner-advance-dx-c3720i-a3-colour-multifunction-printer.jpg	10
30	PowerStarter Intel RTX 5060 Gaming PC	Cooler Master Elite 301 Micro-ATX Case\nThermalright Assassin X120 Refined SE ARGB CPU Air Cooler\nIntel Core i5-12600KF Processor\nMSI PRO B760M VC WiFi DDR5 Micro-ATX Motherboard\nTEAMGROUP T-Force Vulcan DDR5 16GB (2x8GB) 6000MHz CL38 RAM - Black\nTEAMGROUP MP44L 1TB Gen4 NVMe SSD\nMSI SHADOW 2X OC GeForce RTX 5060 8GB\nThermaltake Smart SP 600W ATX Power Supply\nWindows 11 Pro\n3 Year Standard Warranty w/ Lifetime Support	1087.95	PCs	https://powergpu.com/cdn/shop/files/BlackFriday_Bundle.png?v=1762545595&width=800	13
28	Toshiba eStudio 409P A4 desktop printer	The Toshiba e-STUDIO 409P A4 Printer: The Perfect Desktop Office Printer\n\nLooking for a reliable and efficient A4 printer for your office? The Toshiba e-STUDIO 409P is the ideal choice. With a lightning-fast print speed of 40 pages per minute, a compact design perfect for any desk, and unbeatable running costs thanks to its high-capacity toner cartridge, this printer is designed for productivity and cost savings.\n\nAt Copier King, we go beyond just selling printers. Our print management service agreement ensures your Toshiba e-STUDIO 409P stays in top condition for years to come.\n\n\nContact us today at 01892 597150 or email info@copierking.co.uk to learn more about our printers and services. Upgrade your office printing with Toshiba today!\n\n	94.00	Printers	https://www.copierking.co.uk/productimages/eS409P_Copier_King.png	9
25	Adesso Antimicrobial Waterproof Flex Keyboard (Mini Size)	Adesso Antimicrobial Waterproof Flex Keyboard (Mini Size) – Cable Connectivity – USB Interface – 87 Key(s) – Media Player, Internet, Email Hot Key(s) – English (US) – QWERTY Layout – Computer – PC, Windows – Industrial Silicon Rubber Keyswitch – Black\n\nDesigned for outdoor or mobile settings, this hyper-flexible keyboard is easily packed away, cleaned with soap and water, and accessible whenever you need it. The keyboard is made with antimicrobial material that protects against germ buildups between washings. The keyboard has a USB interface that easily connects without having to install specific drivers. Aside from these practical features, the keyboard is made for smooth and quiet performance. (Solution: Health)	22.62	Keyboards	https://kavcleaning.com/wp-content/uploads/2025/04/1024722549.jpg	9
22	Adesso AKB-132 Multimedia Desktop Keyboard	Adesso AKB-132 Multimedia Desktop Keyboard – Cable Connectivity – PS/2 Interface – 104 Key(s) – Media Player, Volume Down, Volume Up, Mute, Play/Pause, Previous Track, Next Track, Stop, My Computer, Search, Calculator, … Hot Key(s) – English (US) – Computer – PC – Membrane Keyswitch – Black	15.70	Keyboards	https://kavcleaning.com/wp-content/uploads/2025/04/1025502867.jpg	8
20	BEACN Mic - USB C Broadcast Dynamic Microphone - Dark	USB Type C connectivity for modern applications \nBroadcast Dynamic Capsule – Smooth, rich sound with high off-axis rejection \nRGB Lighting – customizable lighting that can react to your audio, mute state and more \nStudio-quality Broadcast Effects – a full-suit of DSP Powered effects inside the microphone. Settings are saved on board and recalled instantly \nPatent-Pending Noise Suppression – Automatically remove steady state sounds in real time, including fans, air conditioning, and other environmental noises \nUS/EU Thread Mounting and easy to adjust swivel connector \nColor Options – choose a white microphone, or dark microphone \nPractical Cable Management – integrated clip helps keep your setup neat and tidy \nCables Included -–3M USB C cable, USB C to A adapter, 1M headphone extension cable \nCompatible with Windows PC, and Mac computers \nProduct applications and use best as streaming microphone, podcasting microphone, gaming microphone, video production microphones (YouTube microphone), broadcast microphone, as well as work-from-home applications including microphone for video calls in Zoom and Teams. 	303.95	Microphones	https://powergpu.com/cdn/shop/files/68d715b128cf8.webp?v=1758926281	9
29	Toshiba e-Studio 7516AC Colour MFP	Toshiba e-STUDIO 7516AC Photocopier is Toshiba’s next-generation e-BRIDGE architecture and features an embedded web browser, 4 GB RAM and the Toshiba secure hard disk drive enabling the MFP to easily drive Toshiba’s internally developed solutions or even third-party applications.\n\nCreate a lasting impression with high-quality document output in colour and monochrome with a resolution of up to 1200 dpi x 1200 dpi. A simple touch of a button is all it takes to start an automated workflow powered by the optional dual scan document feeder.\n\nThe Toshiba e-STUDIO 7516AC Photocopier features a large touch screen is your gateway to document handling which has never been easier. Size and order of icons as well as the background image can be customised. Enjoy the unique experience of working with a system that understands what you want.\n\nToshiba keeps the security of your business top of mind. Like a self-encrypting Toshiba Secure HDD that provides top level security. You can also add optional security functions to make the system compliant with IEEE2600.1 and meet the EAL3 Common Criteria requirements. IPsec is also available to securely encrypt data sent to and from the MFP.\n\nThe Toshiba e-STUDIO 7516AC Photocopier has the optional e-BRIDGE Plus connectors for Microsoft OneDrive, Google Drive and Dropbox let you send your documents directly to or print from these cloud services via the MFP. This MFD has been designed to accommodate a range of optional card readers, not only provides fast and convenient access to your print jobs but also increases data security.\n\nInnovation ensures that our environment is part of the equation, which is precisely what we do at Toshiba. This state-of-the-art MFP is RoHS compliant and uses recycled plastics and a low-power Super Sleep Mode to save resources.	7090.60	Printers	https://www.copierking.co.uk/productimages/Toshiba-e-Studio-7516AC-A3-colour-photocopier.jpg	0
\.


--
-- TOC entry 4915 (class 0 OID 16390)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, password) FROM stdin;
1	admin	password123
\.


--
-- TOC entry 4925 (class 0 OID 0)
-- Dependencies: 221
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 31, true);


--
-- TOC entry 4926 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- TOC entry 4766 (class 2606 OID 16412)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- TOC entry 4764 (class 2606 OID 16400)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


-- Completed on 2026-01-21 19:14:27

--
-- PostgreSQL database dump complete
--

\unrestrict 7OfyWVeFkTuiVtjaO7x6J2X02JDByZdw3VbfwVYC6xnVGLofWpxP54pigL1J0pW

