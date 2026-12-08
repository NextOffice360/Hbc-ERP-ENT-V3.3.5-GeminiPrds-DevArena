--
-- PostgreSQL database dump
--

-- Dumped from database version 16.2
-- Dumped by pg_dump version 16.2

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

--
-- Data for Name: cash_drops; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cash_drops (id, drop_id, shift_id, dropped_at, amount, dropped_by_party_id, dropped_by_name, reason, created_at, updated_at, synced_at) FROM stdin;
\.


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id, name, updated_at, image) FROM stdin;
\.


--
-- Data for Name: cloud_deleted_held_orders_watermark; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cloud_deleted_held_orders_watermark (id, last_pushed_at) FROM stdin;
1	1970-01-01 00:00:00
\.


--
-- Data for Name: deleted_cash_drops_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_cash_drops_log (drop_id, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_discount_campaigns_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_discount_campaigns_log (campaign_id, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_held_orders_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_held_orders_log (held_id, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_ledgers_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_ledgers_log (voucher_no, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_parties_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_parties_log (party_id, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_printer_area_links_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_printer_area_links_log (id, area_name, category_name, subcategory_name, parent_category_name, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_printer_areas_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_printer_areas_log (area_id, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_product_variants_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_product_variants_log (barcode, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_products_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_products_log (barcode, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_purchase_returns_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_purchase_returns_log (return_id, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_purchases_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_purchases_log (purchase_id, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_sales_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_sales_log (order_id, deleted_at) FROM stdin;
\.


--
-- Data for Name: deleted_shifts_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.deleted_shifts_log (shift_id, deleted_at) FROM stdin;
\.


--
-- Data for Name: discount_campaigns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.discount_campaigns (id, campaign_id, name, mode, value, cap_value, active, updated_at) FROM stdin;
\.


--
-- Data for Name: drawer_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.drawer_log (id, log_id, shift_id, opened_at, opened_by_party_id, opened_by_name, terminal_id, open_reason, sale_id, notes, created_at, updated_at, synced_at) FROM stdin;
\.


--
-- Data for Name: held_orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.held_orders (id, held_id, label, order_type, delivery_address, delivery_rider, delivery_cost, cart_json, note, table_id, kot_sent_json, daily_order_no, is_sequential_order_no, discount_amount, discount_mode, created_at, updated_at, cloud_synced_at, is_from_mobile, is_unread_from_mobile, kot_first_sent_at, waiter_name, kot_reprint_count, kot_reprint_log_json) FROM stdin;
\.


--
-- Data for Name: ledgers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ledgers (id, voucher_no, party_id, transaction_date, ref_type, ref_id, description, debit, credit, balance, created_at, synced_at, cloud_synced_at) FROM stdin;
\.


--
-- Data for Name: loyalty_accounts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.loyalty_accounts (id, loyalty_id, customer_id, customer_name, points_balance, total_earned, total_redeemed, loyalty_barcode, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: loyalty_transactions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.loyalty_transactions (id, txn_id, customer_id, order_id, txn_type, points, note, created_at) FROM stdin;
\.


--
-- Data for Name: osm_offline_shops; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.osm_offline_shops (id, shop_name, location, shop_logo, shop_note, shop_tagline, status, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: osm_offline_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.osm_offline_logs (id, shop_id, product_id, transaction_type, quantity, total_amount, notes, logged_at, created_at, updated_at, product_name) FROM stdin;
\.


--
-- Data for Name: osm_shop_inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.osm_shop_inventory (id, shop_id, barcode, product_name, category, price, cost, stock, low_stock_threshold, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: osm_stock_transfers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.osm_stock_transfers (id, shop_id, batch_id, barcode, product_name, quantity, status, transferred_at, updated_at) FROM stdin;
\.


--
-- Data for Name: parties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.parties (id, party_id, name, party_type, phone, email, address, city, company_name, tax_id, credit_limit, opening_balance, current_balance, status, notes, created_at, updated_at, pin_hash, pin_length, staff_role, can_login_terminal, base_salary, salary_date, synced_at, cloud_synced_at, image, is_tax_exempt, auto_discount_type, auto_discount_value, rfid_uid, party_role_name, commission_rate) FROM stdin;
\.


--
-- Data for Name: pos_terminal_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pos_terminal_data (id, terminal_id, terminal_role, os_username, db_port, status, installed_at, pos_user, heartbeat_unix, server_install_id) FROM stdin;
1	IamBigBoss	MAIN_SERVER	BigBoss	5432	ACTIVE	2026-12-07 21:36:17.152426	\N	1796667910	685e212e-6f88-455d-b5ed-2f29ecd48c7c
\.


--
-- Data for Name: pos_user_preferences; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pos_user_preferences (id, shop_id, fbr_mode_enabled, tax_enabled, inclusive_tax, tax_percentage, custom_payment_methods, shop_logo, shop_note, shop_name, shop_tagline, created_at, updated_at, business_type, currency_symbol, loyalty_enabled, loyalty_points_per_currency, loyalty_redemption_rate, loyalty_points_mode, real_fbr_enabled, real_fbr_sandbox_mode, real_fbr_ntn_cnic, real_fbr_business_name, real_fbr_province, real_fbr_address, real_fbr_bearer_token, tax_percentage_cash, tax_percentage_card, tax_authority, pra_enabled, pra_sandbox_mode, pra_ntn, pra_strn, pra_business_name, pra_address, pra_service_category, pra_pos_id, pra_api_token, pra_access_code, pra_branch_name, pra_branch_code, pra_cnic_username, pra_whitelisted_ip, pra_sandbox_pos_id, pra_sandbox_access_code, tax_dev_santa_string, tax_dev_reset_on_refresh, salesman_feature_enabled, country_profile, uae_trn) FROM stdin;
1	0	f	f	f	0	["CASH", "CARD"]					2026-12-07 21:42:03.368222	2026-12-07 21:42:03.368222	General	Rs.	f	1	10	price_wise	f	t						0	0	fbr	f	t																t	f	pakistan	
\.


--
-- Data for Name: printer_area_links; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.printer_area_links (id, area_name, category_name, subcategory_name, parent_category_name, updated_at) FROM stdin;
\.


--
-- Data for Name: printer_areas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.printer_areas (id, area_id, name, updated_at, created_at, cloud_synced_at) FROM stdin;
\.


--
-- Data for Name: subcategories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.subcategories (id, category_id, name, updated_at, image) FROM stdin;
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, barcode, name, category_id, subcategory_id, description, price, cost, discount, stock, is_available, image, total_sold, created_at, updated_at, product_type, is_standard, is_weighted, uom, allow_decimals, plu_code, scale_sync, barcode_type, scale_barcode_prefix, tare_weight, shrinkage_percent, track_expiry, expiry_days, additional_barcodes, batch_number, manufacturer, requires_prescription, composition, preparation_time_mins, print_to_kitchen, dietary_preference, low_stock_threshold, loyalty_points, synced_at, cloud_synced_at, real_fbr_hs_code, real_fbr_uom, real_fbr_rate, real_fbr_sale_type) FROM stdin;
\.


--
-- Data for Name: product_variants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_variants (id, product_id, barcode, option1_name, option1_value, option2_name, option2_value, price, cost, stock, created_at, updated_at, synced_at, cloud_synced_at, image) FROM stdin;
\.


--
-- Data for Name: purchases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.purchases (id, purchase_id, supplier_id, invoice_number, purchase_date, subtotal, discount, tax_amount, shipping_charges, grand_total, amount_paid, balance_due, payment_method, payment_status, status, notes, created_at, updated_at, synced_at, cloud_synced_at) FROM stdin;
\.


--
-- Data for Name: purchase_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.purchase_items (id, purchase_id, product_id, barcode, product_name, batch_number, expiry_date, quantity, bonus_quantity, unit_cost, discount_percent, tax_percent, net_cost, total_amount, retail_price, margin_percent, created_at, synced_at, cloud_synced_at) FROM stdin;
\.


--
-- Data for Name: purchase_returns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.purchase_returns (id, return_id, supplier_id, original_purchase_id, return_date, reason, subtotal, discount, grand_total, refund_mode, amount_refunded, status, notes, created_at, updated_at, synced_at, cloud_synced_at) FROM stdin;
\.


--
-- Data for Name: purchase_return_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.purchase_return_items (id, return_id, product_id, variant_id, ingredient_id, barcode, product_name, qty, unit_cost, total_amount, created_at, updated_at, synced_at, cloud_synced_at) FROM stdin;
\.


--
-- Data for Name: sales; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sales (id, order_id, payment_method, subtotal, tax, total, status, created_at, updated_at, employee_id, employee_name, terminal_id, discount, cash_given, change_amount, customer_id, customer_name, order_type, delivery_address, delivery_rider, delivery_cost, campaign_id, campaign_name, is_fake_tax_tx, real_fbr_invoice_number, pra_invoice_number, kpra_invoice_number, kpra_pos_id, synced_at, cloud_synced_at, extra_charges_json, daily_order_no, is_sequential_order_no, waiter_name, is_split, reprint_log_json, salesman_id, salesman_name, commission_rate, commission_amount, customer_trn, fta_credit_note_number) FROM stdin;
\.


--
-- Data for Name: sale_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sale_items (id, order_id, product_id, product_name, barcode, category, quantity, unit_price, unit_cost, total_price, created_at, updated_at, synced_at, cloud_synced_at, deal_id, deal_name, variant_id) FROM stdin;
\.


--
-- Data for Name: shifts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shifts (id, shift_id, opened_at, closed_at, opened_by_party_id, opened_by_name, terminal_id, float_amount, cash_drops_total, expected_balance, actual_balance, variance, status, notes, closed_by_party_id, closed_by_name, created_at, updated_at, synced_at, shift_name) FROM stdin;
\.


--
-- Data for Name: voided_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.voided_items (id, voided_at, order_id, product_id, product_name, barcode, category, unit_price, qty, employee_id, employee_name, terminal_id, reason, synced_at) FROM stdin;
\.


--
-- Name: cash_drops_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cash_drops_id_seq', 1, false);


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 1, false);


--
-- Name: deleted_printer_area_links_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.deleted_printer_area_links_log_id_seq', 1, false);


--
-- Name: discount_campaigns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.discount_campaigns_id_seq', 1, false);


--
-- Name: drawer_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.drawer_log_id_seq', 1, false);


--
-- Name: held_orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.held_orders_id_seq', 1, false);


--
-- Name: ledgers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ledgers_id_seq', 1, false);


--
-- Name: loyalty_accounts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.loyalty_accounts_id_seq', 1, false);


--
-- Name: loyalty_transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.loyalty_transactions_id_seq', 1, false);


--
-- Name: osm_offline_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.osm_offline_logs_id_seq', 1, false);


--
-- Name: osm_offline_shops_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.osm_offline_shops_id_seq', 1, false);


--
-- Name: osm_shop_inventory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.osm_shop_inventory_id_seq', 1, false);


--
-- Name: osm_stock_transfers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.osm_stock_transfers_id_seq', 1, false);


--
-- Name: parties_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.parties_id_seq', 1, false);


--
-- Name: pos_terminal_data_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pos_terminal_data_id_seq', 2, true);


--
-- Name: pos_user_preferences_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pos_user_preferences_id_seq', 1, false);


--
-- Name: printer_area_links_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.printer_area_links_id_seq', 1, false);


--
-- Name: printer_areas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.printer_areas_id_seq', 1, false);


--
-- Name: product_variants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_variants_id_seq', 1, false);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.products_id_seq', 1, false);


--
-- Name: purchase_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.purchase_items_id_seq', 1, false);


--
-- Name: purchase_return_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.purchase_return_items_id_seq', 1, false);


--
-- Name: purchase_returns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.purchase_returns_id_seq', 1, false);


--
-- Name: purchases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.purchases_id_seq', 1, false);


--
-- Name: sale_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sale_items_id_seq', 1, false);


--
-- Name: sales_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sales_id_seq', 1, false);


--
-- Name: shifts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.shifts_id_seq', 1, false);


--
-- Name: subcategories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.subcategories_id_seq', 1, false);


--
-- Name: voided_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.voided_items_id_seq', 1, false);


--
-- PostgreSQL database dump complete
--

