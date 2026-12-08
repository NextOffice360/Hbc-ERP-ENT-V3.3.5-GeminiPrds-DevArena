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
-- Name: log_deleted_cash_drop(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_cash_drop() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_cash_drops_log (drop_id, deleted_at)
                VALUES (OLD.drop_id, clock_timestamp())
                ON CONFLICT (drop_id) DO UPDATE SET deleted_at = clock_timestamp();
                IF TG_OP = 'DELETE' THEN RETURN OLD; ELSE RETURN NEW; END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_cash_drop() OWNER TO postgres;

--
-- Name: log_deleted_held_order(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_held_order() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_held_orders_log (held_id, deleted_at)
                VALUES (OLD.held_id, clock_timestamp())
                ON CONFLICT (held_id) DO UPDATE SET deleted_at = clock_timestamp();
                IF TG_OP = 'DELETE' THEN RETURN OLD; ELSE RETURN NEW; END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_held_order() OWNER TO postgres;

--
-- Name: log_deleted_ledger(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_ledger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_ledgers_log (voucher_no, deleted_at)
                VALUES (OLD.voucher_no, clock_timestamp())
                ON CONFLICT (voucher_no) DO UPDATE SET deleted_at = clock_timestamp();
                IF TG_OP = 'DELETE' THEN RETURN OLD; ELSE RETURN NEW; END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_ledger() OWNER TO postgres;

--
-- Name: log_deleted_party(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_party() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_parties_log (party_id, deleted_at)
                VALUES (OLD.party_id, clock_timestamp())
                ON CONFLICT (party_id) DO UPDATE SET deleted_at = clock_timestamp();
                IF TG_OP = 'DELETE' THEN RETURN OLD; ELSE RETURN NEW; END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_party() OWNER TO postgres;

--
-- Name: log_deleted_product(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_product() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_products_log (barcode, deleted_at)
                VALUES (OLD.barcode, clock_timestamp())
                ON CONFLICT (barcode) DO UPDATE SET deleted_at = clock_timestamp();

                IF TG_OP = 'DELETE' THEN
                    RETURN OLD;
                ELSE
                    RETURN NEW;
                END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_product() OWNER TO postgres;

--
-- Name: log_deleted_product_variant(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_product_variant() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_product_variants_log (barcode, deleted_at)
                VALUES (OLD.barcode, clock_timestamp())
                ON CONFLICT (barcode) DO UPDATE SET deleted_at = clock_timestamp();
                IF TG_OP = 'DELETE' THEN RETURN OLD; ELSE RETURN NEW; END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_product_variant() OWNER TO postgres;

--
-- Name: log_deleted_purchase(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_purchase() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_purchases_log (purchase_id, deleted_at)
                VALUES (OLD.purchase_id, clock_timestamp())
                ON CONFLICT (purchase_id) DO UPDATE SET deleted_at = clock_timestamp();
                IF TG_OP = 'DELETE' THEN RETURN OLD; ELSE RETURN NEW; END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_purchase() OWNER TO postgres;

--
-- Name: log_deleted_purchase_return(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_purchase_return() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_purchase_returns_log (return_id, deleted_at)
                VALUES (OLD.return_id, clock_timestamp())
                ON CONFLICT (return_id) DO UPDATE SET deleted_at = clock_timestamp();
                IF TG_OP = 'DELETE' THEN RETURN OLD; ELSE RETURN NEW; END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_purchase_return() OWNER TO postgres;

--
-- Name: log_deleted_sale(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_sale() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_sales_log (order_id, deleted_at)
                VALUES (OLD.order_id, clock_timestamp())
                ON CONFLICT (order_id) DO UPDATE SET deleted_at = clock_timestamp();

                IF TG_OP = 'DELETE' THEN
                    RETURN OLD;
                ELSE
                    RETURN NEW;
                END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_sale() OWNER TO postgres;

--
-- Name: log_deleted_shift(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.log_deleted_shift() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                INSERT INTO deleted_shifts_log (shift_id, deleted_at)
                VALUES (OLD.shift_id, clock_timestamp())
                ON CONFLICT (shift_id) DO UPDATE SET deleted_at = clock_timestamp();
                IF TG_OP = 'DELETE' THEN RETURN OLD; ELSE RETURN NEW; END IF;
            END;
            $$;


ALTER FUNCTION public.log_deleted_shift() OWNER TO postgres;

--
-- Name: update_modified_column(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_modified_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            DECLARE
                new_row jsonb := to_jsonb(NEW);
                old_row jsonb := to_jsonb(OLD);
                has_cloud_synced_at boolean := new_row ? 'cloud_synced_at';
                has_synced_at boolean := new_row ? 'synced_at';
                only_watermark_changed boolean := false;
            BEGIN
                -- Skip bumping updated_at when only watermark columns changed (cloud_synced_at, synced_at).
                -- This prevents the LAN sync pull from re-triggering on every cloud sync stamp.
                -- Defensive: only check the watermark columns if they actually exist on this table.
                IF (new_row->>'updated_at' IS NOT DISTINCT FROM old_row->>'updated_at') THEN
                    IF has_cloud_synced_at AND (new_row->>'cloud_synced_at' IS DISTINCT FROM old_row->>'cloud_synced_at') THEN
                        only_watermark_changed := true;
                    END IF;
                    IF has_synced_at AND (new_row->>'synced_at' IS DISTINCT FROM old_row->>'synced_at') THEN
                        only_watermark_changed := true;
                    END IF;
                END IF;

                IF only_watermark_changed THEN
                    RETURN NEW;
                END IF;
                NEW.updated_at = clock_timestamp();
                RETURN NEW;
            END;
            $$;


ALTER FUNCTION public.update_modified_column() OWNER TO postgres;

--
-- Name: vault_lock_terminal_data(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.vault_lock_terminal_data() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
            BEGIN
                IF current_setting('application_name') != 'mint_pos_backend' THEN
                    IF NEW.terminal_role IS DISTINCT FROM OLD.terminal_role THEN
                        RAISE EXCEPTION '🛡️ VAULT LOCK ACTIVE: Manual modification of terminal_role is prohibited.';
                    END IF;

                    IF NEW.terminal_id IS DISTINCT FROM OLD.terminal_id THEN
                        RAISE EXCEPTION '🛡️ VAULT LOCK ACTIVE: Manual modification of terminal_id is prohibited.';
                    END IF;
                END IF;

                RETURN NEW;
            END;
            $$;


ALTER FUNCTION public.vault_lock_terminal_data() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: cash_drops; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cash_drops (
    id integer NOT NULL,
    drop_id text NOT NULL,
    shift_id text DEFAULT ''::text NOT NULL,
    dropped_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    amount double precision DEFAULT 0.0,
    dropped_by_party_id text DEFAULT ''::text NOT NULL,
    dropped_by_name text DEFAULT ''::text NOT NULL,
    reason text DEFAULT ''::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone
);


ALTER TABLE public.cash_drops OWNER TO postgres;

--
-- Name: cash_drops_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cash_drops_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cash_drops_id_seq OWNER TO postgres;

--
-- Name: cash_drops_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cash_drops_id_seq OWNED BY public.cash_drops.id;


--
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name text NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    image text DEFAULT ''::text
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO postgres;

--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- Name: cloud_deleted_held_orders_watermark; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cloud_deleted_held_orders_watermark (
    id integer DEFAULT 1 NOT NULL,
    last_pushed_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone NOT NULL,
    CONSTRAINT single_row CHECK ((id = 1))
);


ALTER TABLE public.cloud_deleted_held_orders_watermark OWNER TO postgres;

--
-- Name: deleted_cash_drops_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_cash_drops_log (
    drop_id text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_cash_drops_log OWNER TO postgres;

--
-- Name: deleted_discount_campaigns_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_discount_campaigns_log (
    campaign_id text NOT NULL,
    deleted_at timestamp without time zone DEFAULT clock_timestamp()
);


ALTER TABLE public.deleted_discount_campaigns_log OWNER TO postgres;

--
-- Name: deleted_held_orders_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_held_orders_log (
    held_id text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_held_orders_log OWNER TO postgres;

--
-- Name: deleted_ledgers_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_ledgers_log (
    voucher_no text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_ledgers_log OWNER TO postgres;

--
-- Name: deleted_parties_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_parties_log (
    party_id text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_parties_log OWNER TO postgres;

--
-- Name: deleted_printer_area_links_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_printer_area_links_log (
    id integer NOT NULL,
    area_name text NOT NULL,
    category_name text,
    subcategory_name text,
    parent_category_name text,
    deleted_at timestamp without time zone DEFAULT clock_timestamp()
);


ALTER TABLE public.deleted_printer_area_links_log OWNER TO postgres;

--
-- Name: deleted_printer_area_links_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.deleted_printer_area_links_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.deleted_printer_area_links_log_id_seq OWNER TO postgres;

--
-- Name: deleted_printer_area_links_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.deleted_printer_area_links_log_id_seq OWNED BY public.deleted_printer_area_links_log.id;


--
-- Name: deleted_printer_areas_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_printer_areas_log (
    area_id text NOT NULL,
    deleted_at timestamp without time zone DEFAULT clock_timestamp()
);


ALTER TABLE public.deleted_printer_areas_log OWNER TO postgres;

--
-- Name: deleted_product_variants_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_product_variants_log (
    barcode text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_product_variants_log OWNER TO postgres;

--
-- Name: deleted_products_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_products_log (
    barcode text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_products_log OWNER TO postgres;

--
-- Name: deleted_purchase_returns_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_purchase_returns_log (
    return_id text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_purchase_returns_log OWNER TO postgres;

--
-- Name: deleted_purchases_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_purchases_log (
    purchase_id text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_purchases_log OWNER TO postgres;

--
-- Name: deleted_sales_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_sales_log (
    order_id text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_sales_log OWNER TO postgres;

--
-- Name: deleted_shifts_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.deleted_shifts_log (
    shift_id text NOT NULL,
    deleted_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.deleted_shifts_log OWNER TO postgres;

--
-- Name: discount_campaigns; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.discount_campaigns (
    id integer NOT NULL,
    campaign_id text DEFAULT ''::text NOT NULL,
    name text DEFAULT ''::text NOT NULL,
    mode text DEFAULT 'rs'::text NOT NULL,
    value double precision DEFAULT 0.0 NOT NULL,
    cap_value double precision,
    active boolean DEFAULT true NOT NULL,
    updated_at timestamp without time zone DEFAULT clock_timestamp()
);


ALTER TABLE public.discount_campaigns OWNER TO postgres;

--
-- Name: discount_campaigns_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.discount_campaigns_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.discount_campaigns_id_seq OWNER TO postgres;

--
-- Name: discount_campaigns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.discount_campaigns_id_seq OWNED BY public.discount_campaigns.id;


--
-- Name: drawer_log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.drawer_log (
    id integer NOT NULL,
    log_id text NOT NULL,
    shift_id text DEFAULT ''::text NOT NULL,
    opened_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    opened_by_party_id text DEFAULT ''::text NOT NULL,
    opened_by_name text DEFAULT ''::text NOT NULL,
    terminal_id text DEFAULT ''::text NOT NULL,
    open_reason text DEFAULT 'NO_SALE'::text,
    sale_id text,
    notes text DEFAULT ''::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone
);


ALTER TABLE public.drawer_log OWNER TO postgres;

--
-- Name: drawer_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.drawer_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.drawer_log_id_seq OWNER TO postgres;

--
-- Name: drawer_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.drawer_log_id_seq OWNED BY public.drawer_log.id;


--
-- Name: held_orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.held_orders (
    id integer NOT NULL,
    held_id text NOT NULL,
    label text DEFAULT ''::text NOT NULL,
    order_type text DEFAULT 'DINE_IN'::text NOT NULL,
    delivery_address text DEFAULT ''::text,
    delivery_rider text DEFAULT ''::text,
    delivery_cost double precision DEFAULT 0.0,
    cart_json text DEFAULT '[]'::text NOT NULL,
    note text DEFAULT ''::text,
    table_id text,
    kot_sent_json text,
    daily_order_no text DEFAULT ''::text,
    is_sequential_order_no boolean DEFAULT false,
    discount_amount double precision DEFAULT 0.0,
    discount_mode text DEFAULT 'percent'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    is_from_mobile boolean DEFAULT false NOT NULL,
    is_unread_from_mobile boolean DEFAULT false NOT NULL,
    kot_first_sent_at timestamp without time zone,
    waiter_name text DEFAULT ''::text,
    kot_reprint_count integer DEFAULT 0 NOT NULL,
    kot_reprint_log_json text DEFAULT '[]'::text NOT NULL
);


ALTER TABLE public.held_orders OWNER TO postgres;

--
-- Name: held_orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.held_orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.held_orders_id_seq OWNER TO postgres;

--
-- Name: held_orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.held_orders_id_seq OWNED BY public.held_orders.id;


--
-- Name: ledgers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ledgers (
    id integer NOT NULL,
    voucher_no text NOT NULL,
    party_id text NOT NULL,
    transaction_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    ref_type text NOT NULL,
    ref_id text DEFAULT ''::text,
    description text DEFAULT ''::text,
    debit double precision DEFAULT 0.0,
    credit double precision DEFAULT 0.0,
    balance double precision DEFAULT 0.0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone
);


ALTER TABLE public.ledgers OWNER TO postgres;

--
-- Name: ledgers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ledgers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ledgers_id_seq OWNER TO postgres;

--
-- Name: ledgers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ledgers_id_seq OWNED BY public.ledgers.id;


--
-- Name: loyalty_accounts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.loyalty_accounts (
    id integer NOT NULL,
    loyalty_id text NOT NULL,
    customer_id text NOT NULL,
    customer_name text DEFAULT ''::text,
    points_balance double precision DEFAULT 0.0,
    total_earned double precision DEFAULT 0.0,
    total_redeemed double precision DEFAULT 0.0,
    loyalty_barcode text DEFAULT ''::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.loyalty_accounts OWNER TO postgres;

--
-- Name: loyalty_accounts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.loyalty_accounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.loyalty_accounts_id_seq OWNER TO postgres;

--
-- Name: loyalty_accounts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.loyalty_accounts_id_seq OWNED BY public.loyalty_accounts.id;


--
-- Name: loyalty_transactions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.loyalty_transactions (
    id integer NOT NULL,
    txn_id text NOT NULL,
    customer_id text NOT NULL,
    order_id text,
    txn_type text DEFAULT 'EARN'::text NOT NULL,
    points double precision DEFAULT 0.0,
    note text DEFAULT ''::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.loyalty_transactions OWNER TO postgres;

--
-- Name: loyalty_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.loyalty_transactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.loyalty_transactions_id_seq OWNER TO postgres;

--
-- Name: loyalty_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.loyalty_transactions_id_seq OWNED BY public.loyalty_transactions.id;


--
-- Name: osm_offline_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.osm_offline_logs (
    id integer NOT NULL,
    shop_id integer NOT NULL,
    product_id integer,
    transaction_type text DEFAULT 'Sale'::text NOT NULL,
    quantity integer DEFAULT 1 NOT NULL,
    total_amount double precision DEFAULT 0.0 NOT NULL,
    notes text DEFAULT ''::text,
    logged_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    product_name text DEFAULT ''::text
);


ALTER TABLE public.osm_offline_logs OWNER TO postgres;

--
-- Name: osm_offline_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.osm_offline_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.osm_offline_logs_id_seq OWNER TO postgres;

--
-- Name: osm_offline_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.osm_offline_logs_id_seq OWNED BY public.osm_offline_logs.id;


--
-- Name: osm_offline_shops; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.osm_offline_shops (
    id integer NOT NULL,
    shop_name text DEFAULT 'Unnamed Shop'::text NOT NULL,
    location text DEFAULT ''::text,
    shop_logo text DEFAULT ''::text,
    shop_note text DEFAULT ''::text,
    shop_tagline text DEFAULT ''::text,
    status text DEFAULT 'ACTIVE'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.osm_offline_shops OWNER TO postgres;

--
-- Name: osm_offline_shops_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.osm_offline_shops_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.osm_offline_shops_id_seq OWNER TO postgres;

--
-- Name: osm_offline_shops_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.osm_offline_shops_id_seq OWNED BY public.osm_offline_shops.id;


--
-- Name: osm_shop_inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.osm_shop_inventory (
    id integer NOT NULL,
    shop_id integer NOT NULL,
    barcode text NOT NULL,
    product_name text DEFAULT 'Unknown'::text NOT NULL,
    category text DEFAULT 'Uncategorized'::text,
    price double precision DEFAULT 0.0 NOT NULL,
    cost double precision DEFAULT 0.0 NOT NULL,
    stock integer DEFAULT 0,
    low_stock_threshold integer DEFAULT 5,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.osm_shop_inventory OWNER TO postgres;

--
-- Name: osm_shop_inventory_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.osm_shop_inventory_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.osm_shop_inventory_id_seq OWNER TO postgres;

--
-- Name: osm_shop_inventory_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.osm_shop_inventory_id_seq OWNED BY public.osm_shop_inventory.id;


--
-- Name: osm_stock_transfers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.osm_stock_transfers (
    id integer NOT NULL,
    shop_id integer NOT NULL,
    batch_id text DEFAULT 'TX-000'::text NOT NULL,
    barcode text NOT NULL,
    product_name text NOT NULL,
    quantity integer DEFAULT 0 NOT NULL,
    status text DEFAULT 'COMPLETED'::text,
    transferred_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.osm_stock_transfers OWNER TO postgres;

--
-- Name: osm_stock_transfers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.osm_stock_transfers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.osm_stock_transfers_id_seq OWNER TO postgres;

--
-- Name: osm_stock_transfers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.osm_stock_transfers_id_seq OWNED BY public.osm_stock_transfers.id;


--
-- Name: parties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.parties (
    id integer NOT NULL,
    party_id text NOT NULL,
    name text NOT NULL,
    party_type text DEFAULT 'CUSTOMER'::text NOT NULL,
    phone text DEFAULT ''::text,
    email text DEFAULT ''::text,
    address text DEFAULT ''::text,
    city text DEFAULT ''::text,
    company_name text DEFAULT ''::text,
    tax_id text DEFAULT ''::text,
    credit_limit double precision DEFAULT 0.0,
    opening_balance double precision DEFAULT 0.0,
    current_balance double precision DEFAULT 0.0,
    status text DEFAULT 'ACTIVE'::text,
    notes text DEFAULT ''::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    pin_hash text DEFAULT ''::text,
    pin_length integer DEFAULT 0,
    staff_role text DEFAULT 'CASHIER'::text,
    can_login_terminal boolean DEFAULT false,
    base_salary double precision DEFAULT 0.0,
    salary_date integer DEFAULT 1,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    image text DEFAULT ''::text,
    is_tax_exempt boolean DEFAULT false,
    auto_discount_type text DEFAULT 'NONE'::text,
    auto_discount_value double precision DEFAULT 0.0,
    rfid_uid text,
    party_role_name text,
    commission_rate double precision DEFAULT 0.0
);


ALTER TABLE public.parties OWNER TO postgres;

--
-- Name: parties_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.parties_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.parties_id_seq OWNER TO postgres;

--
-- Name: parties_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.parties_id_seq OWNED BY public.parties.id;


--
-- Name: pos_terminal_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pos_terminal_data (
    id integer NOT NULL,
    terminal_id character varying(100) NOT NULL,
    terminal_role character varying(50) NOT NULL,
    os_username character varying(100),
    db_port character varying(10),
    status character varying(50) DEFAULT 'ACTIVE'::character varying,
    installed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    pos_user character varying(100),
    heartbeat_unix bigint DEFAULT (EXTRACT(epoch FROM now()))::bigint,
    server_install_id text
);


ALTER TABLE public.pos_terminal_data OWNER TO postgres;

--
-- Name: pos_terminal_data_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pos_terminal_data_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pos_terminal_data_id_seq OWNER TO postgres;

--
-- Name: pos_terminal_data_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pos_terminal_data_id_seq OWNED BY public.pos_terminal_data.id;


--
-- Name: pos_user_preferences; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pos_user_preferences (
    id integer NOT NULL,
    shop_id integer DEFAULT 0,
    fbr_mode_enabled boolean DEFAULT false,
    tax_enabled boolean DEFAULT false,
    inclusive_tax boolean DEFAULT false,
    tax_percentage double precision DEFAULT 0.0,
    custom_payment_methods text DEFAULT '["CASH", "CARD"]'::text,
    shop_logo text DEFAULT ''::text,
    shop_note text DEFAULT ''::text,
    shop_name text DEFAULT ''::text,
    shop_tagline text DEFAULT ''::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    business_type text DEFAULT 'General'::text,
    currency_symbol text DEFAULT 'Rs.'::text,
    loyalty_enabled boolean DEFAULT false,
    loyalty_points_per_currency double precision DEFAULT 1.0,
    loyalty_redemption_rate double precision DEFAULT 10.0,
    loyalty_points_mode text DEFAULT 'price_wise'::text,
    real_fbr_enabled boolean DEFAULT false,
    real_fbr_sandbox_mode boolean DEFAULT true,
    real_fbr_ntn_cnic text DEFAULT ''::text,
    real_fbr_business_name text DEFAULT ''::text,
    real_fbr_province text DEFAULT ''::text,
    real_fbr_address text DEFAULT ''::text,
    real_fbr_bearer_token text DEFAULT ''::text,
    tax_percentage_cash double precision DEFAULT 0.0,
    tax_percentage_card double precision DEFAULT 0.0,
    tax_authority text DEFAULT 'fbr'::text,
    pra_enabled boolean DEFAULT false,
    pra_sandbox_mode boolean DEFAULT true,
    pra_ntn text DEFAULT ''::text,
    pra_strn text DEFAULT ''::text,
    pra_business_name text DEFAULT ''::text,
    pra_address text DEFAULT ''::text,
    pra_service_category text DEFAULT ''::text,
    pra_pos_id text DEFAULT ''::text,
    pra_api_token text DEFAULT ''::text,
    pra_access_code text DEFAULT ''::text,
    pra_branch_name text DEFAULT ''::text,
    pra_branch_code text DEFAULT ''::text,
    pra_cnic_username text DEFAULT ''::text,
    pra_whitelisted_ip text DEFAULT ''::text,
    pra_sandbox_pos_id text DEFAULT ''::text,
    pra_sandbox_access_code text DEFAULT ''::text,
    tax_dev_santa_string text DEFAULT ''::text,
    tax_dev_reset_on_refresh boolean DEFAULT true,
    salesman_feature_enabled boolean DEFAULT false,
    country_profile text DEFAULT 'pakistan'::text,
    uae_trn text DEFAULT ''::text
);


ALTER TABLE public.pos_user_preferences OWNER TO postgres;

--
-- Name: pos_user_preferences_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pos_user_preferences_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pos_user_preferences_id_seq OWNER TO postgres;

--
-- Name: pos_user_preferences_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pos_user_preferences_id_seq OWNED BY public.pos_user_preferences.id;


--
-- Name: printer_area_links; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.printer_area_links (
    id integer NOT NULL,
    area_name text DEFAULT ''::text NOT NULL,
    category_name text,
    subcategory_name text,
    parent_category_name text,
    updated_at timestamp without time zone DEFAULT clock_timestamp()
);


ALTER TABLE public.printer_area_links OWNER TO postgres;

--
-- Name: printer_area_links_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.printer_area_links_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.printer_area_links_id_seq OWNER TO postgres;

--
-- Name: printer_area_links_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.printer_area_links_id_seq OWNED BY public.printer_area_links.id;


--
-- Name: printer_areas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.printer_areas (
    id integer NOT NULL,
    area_id text DEFAULT ''::text NOT NULL,
    name text DEFAULT ''::text NOT NULL,
    updated_at timestamp without time zone DEFAULT clock_timestamp(),
    created_at timestamp without time zone DEFAULT clock_timestamp(),
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone
);


ALTER TABLE public.printer_areas OWNER TO postgres;

--
-- Name: printer_areas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.printer_areas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.printer_areas_id_seq OWNER TO postgres;

--
-- Name: printer_areas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.printer_areas_id_seq OWNED BY public.printer_areas.id;


--
-- Name: product_variants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_variants (
    id integer NOT NULL,
    product_id integer NOT NULL,
    barcode text NOT NULL,
    option1_name text DEFAULT 'Size'::text NOT NULL,
    option1_value text DEFAULT ''::text NOT NULL,
    option2_name text,
    option2_value text,
    price double precision DEFAULT 0.0 NOT NULL,
    cost double precision DEFAULT 0.0 NOT NULL,
    stock integer DEFAULT 0 NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    image text DEFAULT ''::text
);


ALTER TABLE public.product_variants OWNER TO postgres;

--
-- Name: product_variants_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_variants_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_variants_id_seq OWNER TO postgres;

--
-- Name: product_variants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_variants_id_seq OWNED BY public.product_variants.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id integer NOT NULL,
    barcode text,
    name text DEFAULT 'Unnamed'::text NOT NULL,
    category_id integer,
    subcategory_id integer,
    description text DEFAULT ''::text,
    price double precision DEFAULT 0.0 NOT NULL,
    cost double precision DEFAULT 0.0 NOT NULL,
    discount double precision DEFAULT 0.0,
    stock integer DEFAULT 0,
    is_available boolean DEFAULT true,
    image text DEFAULT ''::text,
    total_sold integer DEFAULT 0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    product_type text DEFAULT 'Standard'::text,
    is_standard boolean DEFAULT true,
    is_weighted boolean DEFAULT false,
    uom text DEFAULT 'Pieces'::text,
    allow_decimals boolean DEFAULT false,
    plu_code text DEFAULT ''::text,
    scale_sync boolean DEFAULT false,
    barcode_type text DEFAULT 'Standard'::text,
    scale_barcode_prefix text DEFAULT ''::text,
    tare_weight double precision DEFAULT 0.0,
    shrinkage_percent double precision DEFAULT 0.0,
    track_expiry boolean DEFAULT false,
    expiry_days integer DEFAULT 0,
    additional_barcodes text DEFAULT '[]'::text,
    batch_number text DEFAULT ''::text,
    manufacturer text DEFAULT ''::text,
    requires_prescription boolean DEFAULT false,
    composition text DEFAULT ''::text,
    preparation_time_mins integer DEFAULT 0,
    print_to_kitchen boolean DEFAULT false,
    dietary_preference text DEFAULT 'None'::text,
    low_stock_threshold integer DEFAULT 0,
    loyalty_points integer DEFAULT 0,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    real_fbr_hs_code text DEFAULT ''::text,
    real_fbr_uom text DEFAULT 'Numbers, pieces, units'::text,
    real_fbr_rate text DEFAULT '18%'::text,
    real_fbr_sale_type text DEFAULT 'Goods at standard rate (default)'::text
);


ALTER TABLE public.products OWNER TO postgres;

--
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
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: purchase_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.purchase_items (
    id integer NOT NULL,
    purchase_id text NOT NULL,
    product_id integer,
    barcode text DEFAULT ''::text,
    product_name text DEFAULT ''::text,
    batch_number text DEFAULT ''::text,
    expiry_date date,
    quantity double precision DEFAULT 1,
    bonus_quantity double precision DEFAULT 0,
    unit_cost double precision DEFAULT 0.0,
    discount_percent double precision DEFAULT 0.0,
    tax_percent double precision DEFAULT 0.0,
    net_cost double precision DEFAULT 0.0,
    total_amount double precision DEFAULT 0.0,
    retail_price double precision DEFAULT 0.0,
    margin_percent double precision DEFAULT 0.0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone
);


ALTER TABLE public.purchase_items OWNER TO postgres;

--
-- Name: purchase_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.purchase_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.purchase_items_id_seq OWNER TO postgres;

--
-- Name: purchase_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.purchase_items_id_seq OWNED BY public.purchase_items.id;


--
-- Name: purchase_return_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.purchase_return_items (
    id integer NOT NULL,
    return_id text NOT NULL,
    product_id integer,
    variant_id integer,
    ingredient_id integer,
    barcode text DEFAULT ''::text,
    product_name text DEFAULT ''::text,
    qty double precision DEFAULT 0.0,
    unit_cost double precision DEFAULT 0.0,
    total_amount double precision DEFAULT 0.0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone
);


ALTER TABLE public.purchase_return_items OWNER TO postgres;

--
-- Name: purchase_return_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.purchase_return_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.purchase_return_items_id_seq OWNER TO postgres;

--
-- Name: purchase_return_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.purchase_return_items_id_seq OWNED BY public.purchase_return_items.id;


--
-- Name: purchase_returns; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.purchase_returns (
    id integer NOT NULL,
    return_id text NOT NULL,
    supplier_id text NOT NULL,
    original_purchase_id text,
    return_date date DEFAULT CURRENT_DATE,
    reason text DEFAULT ''::text,
    subtotal double precision DEFAULT 0.0,
    discount double precision DEFAULT 0.0,
    grand_total double precision DEFAULT 0.0,
    refund_mode text DEFAULT 'CREDIT_NOTE'::text,
    amount_refunded double precision DEFAULT 0.0,
    status text DEFAULT 'COMPLETED'::text,
    notes text DEFAULT ''::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone
);


ALTER TABLE public.purchase_returns OWNER TO postgres;

--
-- Name: purchase_returns_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.purchase_returns_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.purchase_returns_id_seq OWNER TO postgres;

--
-- Name: purchase_returns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.purchase_returns_id_seq OWNED BY public.purchase_returns.id;


--
-- Name: purchases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.purchases (
    id integer NOT NULL,
    purchase_id text NOT NULL,
    supplier_id text NOT NULL,
    invoice_number text DEFAULT ''::text,
    purchase_date date DEFAULT CURRENT_DATE,
    subtotal double precision DEFAULT 0.0,
    discount double precision DEFAULT 0.0,
    tax_amount double precision DEFAULT 0.0,
    shipping_charges double precision DEFAULT 0.0,
    grand_total double precision DEFAULT 0.0,
    amount_paid double precision DEFAULT 0.0,
    balance_due double precision DEFAULT 0.0,
    payment_method text DEFAULT 'CASH'::text,
    payment_status text DEFAULT 'UNPAID'::text,
    status text DEFAULT 'RECEIVED'::text,
    notes text DEFAULT ''::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone
);


ALTER TABLE public.purchases OWNER TO postgres;

--
-- Name: purchases_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.purchases_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.purchases_id_seq OWNER TO postgres;

--
-- Name: purchases_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.purchases_id_seq OWNED BY public.purchases.id;


--
-- Name: sale_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sale_items (
    id integer NOT NULL,
    order_id text NOT NULL,
    product_id integer,
    product_name text DEFAULT 'Unknown'::text NOT NULL,
    barcode text DEFAULT '000'::text NOT NULL,
    category text,
    quantity integer DEFAULT 1 NOT NULL,
    unit_price double precision DEFAULT 0.0 NOT NULL,
    unit_cost double precision DEFAULT 0.0 NOT NULL,
    total_price double precision DEFAULT 0.0 NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    deal_id integer,
    deal_name text,
    variant_id integer
);


ALTER TABLE public.sale_items OWNER TO postgres;

--
-- Name: sale_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sale_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sale_items_id_seq OWNER TO postgres;

--
-- Name: sale_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sale_items_id_seq OWNED BY public.sale_items.id;


--
-- Name: sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sales (
    id integer NOT NULL,
    order_id text NOT NULL,
    payment_method text DEFAULT 'CASH'::text NOT NULL,
    subtotal double precision DEFAULT 0.0 NOT NULL,
    tax double precision DEFAULT 0.0 NOT NULL,
    total double precision DEFAULT 0.0 NOT NULL,
    status text DEFAULT 'COMPLETED'::text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    employee_id text DEFAULT ''::text,
    employee_name text DEFAULT ''::text,
    terminal_id text DEFAULT ''::text,
    discount double precision DEFAULT 0.0 NOT NULL,
    cash_given double precision DEFAULT 0.0 NOT NULL,
    change_amount double precision DEFAULT 0.0 NOT NULL,
    customer_id text,
    customer_name text,
    order_type text DEFAULT 'DINE_IN'::text,
    delivery_address text DEFAULT ''::text,
    delivery_rider text DEFAULT ''::text,
    delivery_cost double precision DEFAULT 0.0 NOT NULL,
    campaign_id text,
    campaign_name text,
    is_fake_tax_tx boolean DEFAULT false,
    real_fbr_invoice_number text,
    pra_invoice_number text,
    kpra_invoice_number text,
    kpra_pos_id text,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    cloud_synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    extra_charges_json text DEFAULT '[]'::text,
    daily_order_no text DEFAULT ''::text,
    is_sequential_order_no boolean DEFAULT false,
    waiter_name text DEFAULT ''::text,
    is_split boolean DEFAULT false,
    reprint_log_json text DEFAULT '[]'::text NOT NULL,
    salesman_id text,
    salesman_name text,
    commission_rate double precision DEFAULT 0.0,
    commission_amount double precision DEFAULT 0.0,
    customer_trn text,
    fta_credit_note_number text
);


ALTER TABLE public.sales OWNER TO postgres;

--
-- Name: sales_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sales_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sales_id_seq OWNER TO postgres;

--
-- Name: sales_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sales_id_seq OWNED BY public.sales.id;


--
-- Name: shifts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shifts (
    id integer NOT NULL,
    shift_id text NOT NULL,
    opened_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    closed_at timestamp without time zone,
    opened_by_party_id text DEFAULT ''::text NOT NULL,
    opened_by_name text DEFAULT ''::text NOT NULL,
    terminal_id text DEFAULT ''::text NOT NULL,
    float_amount double precision DEFAULT 0.0,
    cash_drops_total double precision DEFAULT 0.0,
    expected_balance double precision DEFAULT 0.0,
    actual_balance double precision,
    variance double precision,
    status text DEFAULT 'OPEN'::text,
    notes text DEFAULT ''::text,
    closed_by_party_id text,
    closed_by_name text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone,
    shift_name text DEFAULT ''::text
);


ALTER TABLE public.shifts OWNER TO postgres;

--
-- Name: shifts_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.shifts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.shifts_id_seq OWNER TO postgres;

--
-- Name: shifts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.shifts_id_seq OWNED BY public.shifts.id;


--
-- Name: subcategories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subcategories (
    id integer NOT NULL,
    category_id integer NOT NULL,
    name text NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    image text DEFAULT ''::text
);


ALTER TABLE public.subcategories OWNER TO postgres;

--
-- Name: subcategories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.subcategories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.subcategories_id_seq OWNER TO postgres;

--
-- Name: subcategories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.subcategories_id_seq OWNED BY public.subcategories.id;


--
-- Name: voided_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.voided_items (
    id integer NOT NULL,
    voided_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    order_id text DEFAULT ''::text NOT NULL,
    product_id integer,
    product_name text DEFAULT ''::text NOT NULL,
    barcode text DEFAULT ''::text NOT NULL,
    category text DEFAULT ''::text NOT NULL,
    unit_price double precision DEFAULT 0.0 NOT NULL,
    qty double precision DEFAULT 1.0 NOT NULL,
    employee_id text DEFAULT ''::text NOT NULL,
    employee_name text DEFAULT ''::text NOT NULL,
    terminal_id text DEFAULT ''::text NOT NULL,
    reason text DEFAULT ''::text NOT NULL,
    synced_at timestamp without time zone DEFAULT '1970-01-01 00:00:00'::timestamp without time zone
);


ALTER TABLE public.voided_items OWNER TO postgres;

--
-- Name: voided_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.voided_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.voided_items_id_seq OWNER TO postgres;

--
-- Name: voided_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.voided_items_id_seq OWNED BY public.voided_items.id;


--
-- Name: cash_drops id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cash_drops ALTER COLUMN id SET DEFAULT nextval('public.cash_drops_id_seq'::regclass);


--
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- Name: deleted_printer_area_links_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_printer_area_links_log ALTER COLUMN id SET DEFAULT nextval('public.deleted_printer_area_links_log_id_seq'::regclass);


--
-- Name: discount_campaigns id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discount_campaigns ALTER COLUMN id SET DEFAULT nextval('public.discount_campaigns_id_seq'::regclass);


--
-- Name: drawer_log id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.drawer_log ALTER COLUMN id SET DEFAULT nextval('public.drawer_log_id_seq'::regclass);


--
-- Name: held_orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.held_orders ALTER COLUMN id SET DEFAULT nextval('public.held_orders_id_seq'::regclass);


--
-- Name: ledgers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ledgers ALTER COLUMN id SET DEFAULT nextval('public.ledgers_id_seq'::regclass);


--
-- Name: loyalty_accounts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty_accounts ALTER COLUMN id SET DEFAULT nextval('public.loyalty_accounts_id_seq'::regclass);


--
-- Name: loyalty_transactions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty_transactions ALTER COLUMN id SET DEFAULT nextval('public.loyalty_transactions_id_seq'::regclass);


--
-- Name: osm_offline_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_offline_logs ALTER COLUMN id SET DEFAULT nextval('public.osm_offline_logs_id_seq'::regclass);


--
-- Name: osm_offline_shops id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_offline_shops ALTER COLUMN id SET DEFAULT nextval('public.osm_offline_shops_id_seq'::regclass);


--
-- Name: osm_shop_inventory id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_shop_inventory ALTER COLUMN id SET DEFAULT nextval('public.osm_shop_inventory_id_seq'::regclass);


--
-- Name: osm_stock_transfers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_stock_transfers ALTER COLUMN id SET DEFAULT nextval('public.osm_stock_transfers_id_seq'::regclass);


--
-- Name: parties id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parties ALTER COLUMN id SET DEFAULT nextval('public.parties_id_seq'::regclass);


--
-- Name: pos_terminal_data id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pos_terminal_data ALTER COLUMN id SET DEFAULT nextval('public.pos_terminal_data_id_seq'::regclass);


--
-- Name: pos_user_preferences id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pos_user_preferences ALTER COLUMN id SET DEFAULT nextval('public.pos_user_preferences_id_seq'::regclass);


--
-- Name: printer_area_links id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.printer_area_links ALTER COLUMN id SET DEFAULT nextval('public.printer_area_links_id_seq'::regclass);


--
-- Name: printer_areas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.printer_areas ALTER COLUMN id SET DEFAULT nextval('public.printer_areas_id_seq'::regclass);


--
-- Name: product_variants id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_variants ALTER COLUMN id SET DEFAULT nextval('public.product_variants_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: purchase_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase_items ALTER COLUMN id SET DEFAULT nextval('public.purchase_items_id_seq'::regclass);


--
-- Name: purchase_return_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase_return_items ALTER COLUMN id SET DEFAULT nextval('public.purchase_return_items_id_seq'::regclass);


--
-- Name: purchase_returns id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase_returns ALTER COLUMN id SET DEFAULT nextval('public.purchase_returns_id_seq'::regclass);


--
-- Name: purchases id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchases ALTER COLUMN id SET DEFAULT nextval('public.purchases_id_seq'::regclass);


--
-- Name: sale_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sale_items ALTER COLUMN id SET DEFAULT nextval('public.sale_items_id_seq'::regclass);


--
-- Name: sales id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales ALTER COLUMN id SET DEFAULT nextval('public.sales_id_seq'::regclass);


--
-- Name: shifts id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts ALTER COLUMN id SET DEFAULT nextval('public.shifts_id_seq'::regclass);


--
-- Name: subcategories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategories ALTER COLUMN id SET DEFAULT nextval('public.subcategories_id_seq'::regclass);


--
-- Name: voided_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voided_items ALTER COLUMN id SET DEFAULT nextval('public.voided_items_id_seq'::regclass);


--
-- Name: cash_drops cash_drops_drop_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cash_drops
    ADD CONSTRAINT cash_drops_drop_id_key UNIQUE (drop_id);


--
-- Name: cash_drops cash_drops_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cash_drops
    ADD CONSTRAINT cash_drops_pkey PRIMARY KEY (id);


--
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: cloud_deleted_held_orders_watermark cloud_deleted_held_orders_watermark_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cloud_deleted_held_orders_watermark
    ADD CONSTRAINT cloud_deleted_held_orders_watermark_pkey PRIMARY KEY (id);


--
-- Name: deleted_cash_drops_log deleted_cash_drops_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_cash_drops_log
    ADD CONSTRAINT deleted_cash_drops_log_pkey PRIMARY KEY (drop_id);


--
-- Name: deleted_discount_campaigns_log deleted_discount_campaigns_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_discount_campaigns_log
    ADD CONSTRAINT deleted_discount_campaigns_log_pkey PRIMARY KEY (campaign_id);


--
-- Name: deleted_held_orders_log deleted_held_orders_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_held_orders_log
    ADD CONSTRAINT deleted_held_orders_log_pkey PRIMARY KEY (held_id);


--
-- Name: deleted_ledgers_log deleted_ledgers_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_ledgers_log
    ADD CONSTRAINT deleted_ledgers_log_pkey PRIMARY KEY (voucher_no);


--
-- Name: deleted_parties_log deleted_parties_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_parties_log
    ADD CONSTRAINT deleted_parties_log_pkey PRIMARY KEY (party_id);


--
-- Name: deleted_printer_area_links_log deleted_printer_area_links_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_printer_area_links_log
    ADD CONSTRAINT deleted_printer_area_links_log_pkey PRIMARY KEY (id);


--
-- Name: deleted_printer_areas_log deleted_printer_areas_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_printer_areas_log
    ADD CONSTRAINT deleted_printer_areas_log_pkey PRIMARY KEY (area_id);


--
-- Name: deleted_product_variants_log deleted_product_variants_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_product_variants_log
    ADD CONSTRAINT deleted_product_variants_log_pkey PRIMARY KEY (barcode);


--
-- Name: deleted_products_log deleted_products_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_products_log
    ADD CONSTRAINT deleted_products_log_pkey PRIMARY KEY (barcode);


--
-- Name: deleted_purchase_returns_log deleted_purchase_returns_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_purchase_returns_log
    ADD CONSTRAINT deleted_purchase_returns_log_pkey PRIMARY KEY (return_id);


--
-- Name: deleted_purchases_log deleted_purchases_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_purchases_log
    ADD CONSTRAINT deleted_purchases_log_pkey PRIMARY KEY (purchase_id);


--
-- Name: deleted_sales_log deleted_sales_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_sales_log
    ADD CONSTRAINT deleted_sales_log_pkey PRIMARY KEY (order_id);


--
-- Name: deleted_shifts_log deleted_shifts_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.deleted_shifts_log
    ADD CONSTRAINT deleted_shifts_log_pkey PRIMARY KEY (shift_id);


--
-- Name: discount_campaigns discount_campaigns_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discount_campaigns
    ADD CONSTRAINT discount_campaigns_pkey PRIMARY KEY (id);


--
-- Name: drawer_log drawer_log_log_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.drawer_log
    ADD CONSTRAINT drawer_log_log_id_key UNIQUE (log_id);


--
-- Name: drawer_log drawer_log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.drawer_log
    ADD CONSTRAINT drawer_log_pkey PRIMARY KEY (id);


--
-- Name: held_orders held_orders_held_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.held_orders
    ADD CONSTRAINT held_orders_held_id_key UNIQUE (held_id);


--
-- Name: held_orders held_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.held_orders
    ADD CONSTRAINT held_orders_pkey PRIMARY KEY (id);


--
-- Name: ledgers ledgers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ledgers
    ADD CONSTRAINT ledgers_pkey PRIMARY KEY (id);


--
-- Name: ledgers ledgers_voucher_no_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ledgers
    ADD CONSTRAINT ledgers_voucher_no_key UNIQUE (voucher_no);


--
-- Name: loyalty_accounts loyalty_accounts_customer_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty_accounts
    ADD CONSTRAINT loyalty_accounts_customer_id_key UNIQUE (customer_id);


--
-- Name: loyalty_accounts loyalty_accounts_loyalty_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty_accounts
    ADD CONSTRAINT loyalty_accounts_loyalty_id_key UNIQUE (loyalty_id);


--
-- Name: loyalty_accounts loyalty_accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty_accounts
    ADD CONSTRAINT loyalty_accounts_pkey PRIMARY KEY (id);


--
-- Name: loyalty_transactions loyalty_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty_transactions
    ADD CONSTRAINT loyalty_transactions_pkey PRIMARY KEY (id);


--
-- Name: loyalty_transactions loyalty_transactions_txn_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loyalty_transactions
    ADD CONSTRAINT loyalty_transactions_txn_id_key UNIQUE (txn_id);


--
-- Name: osm_shop_inventory osm_inventory_shop_barcode_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_shop_inventory
    ADD CONSTRAINT osm_inventory_shop_barcode_unique UNIQUE (shop_id, barcode);


--
-- Name: osm_offline_logs osm_offline_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_offline_logs
    ADD CONSTRAINT osm_offline_logs_pkey PRIMARY KEY (id);


--
-- Name: osm_offline_shops osm_offline_shops_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_offline_shops
    ADD CONSTRAINT osm_offline_shops_pkey PRIMARY KEY (id);


--
-- Name: osm_shop_inventory osm_shop_inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_shop_inventory
    ADD CONSTRAINT osm_shop_inventory_pkey PRIMARY KEY (id);


--
-- Name: osm_stock_transfers osm_stock_transfers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_stock_transfers
    ADD CONSTRAINT osm_stock_transfers_pkey PRIMARY KEY (id);


--
-- Name: parties parties_party_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parties
    ADD CONSTRAINT parties_party_id_key UNIQUE (party_id);


--
-- Name: parties parties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parties
    ADD CONSTRAINT parties_pkey PRIMARY KEY (id);


--
-- Name: pos_terminal_data pos_terminal_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pos_terminal_data
    ADD CONSTRAINT pos_terminal_data_pkey PRIMARY KEY (id);


--
-- Name: pos_terminal_data pos_terminal_data_terminal_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pos_terminal_data
    ADD CONSTRAINT pos_terminal_data_terminal_id_key UNIQUE (terminal_id);


--
-- Name: pos_user_preferences pos_user_preferences_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pos_user_preferences
    ADD CONSTRAINT pos_user_preferences_pkey PRIMARY KEY (id);


--
-- Name: printer_area_links printer_area_links_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.printer_area_links
    ADD CONSTRAINT printer_area_links_pkey PRIMARY KEY (id);


--
-- Name: printer_areas printer_areas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.printer_areas
    ADD CONSTRAINT printer_areas_pkey PRIMARY KEY (id);


--
-- Name: product_variants product_variants_barcode_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT product_variants_barcode_key UNIQUE (barcode);


--
-- Name: product_variants product_variants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT product_variants_pkey PRIMARY KEY (id);


--
-- Name: products products_barcode_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_barcode_key UNIQUE (barcode);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: purchase_items purchase_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase_items
    ADD CONSTRAINT purchase_items_pkey PRIMARY KEY (id);


--
-- Name: purchase_return_items purchase_return_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase_return_items
    ADD CONSTRAINT purchase_return_items_pkey PRIMARY KEY (id);


--
-- Name: purchase_returns purchase_returns_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase_returns
    ADD CONSTRAINT purchase_returns_pkey PRIMARY KEY (id);


--
-- Name: purchase_returns purchase_returns_return_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase_returns
    ADD CONSTRAINT purchase_returns_return_id_key UNIQUE (return_id);


--
-- Name: purchases purchases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchases
    ADD CONSTRAINT purchases_pkey PRIMARY KEY (id);


--
-- Name: purchases purchases_purchase_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchases
    ADD CONSTRAINT purchases_purchase_id_key UNIQUE (purchase_id);


--
-- Name: sale_items sale_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sale_items
    ADD CONSTRAINT sale_items_pkey PRIMARY KEY (id);


--
-- Name: sales sales_order_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT sales_order_id_key UNIQUE (order_id);


--
-- Name: sales sales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT sales_pkey PRIMARY KEY (id);


--
-- Name: shifts shifts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_pkey PRIMARY KEY (id);


--
-- Name: shifts shifts_shift_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shifts
    ADD CONSTRAINT shifts_shift_id_key UNIQUE (shift_id);


--
-- Name: subcategories subcategories_cat_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_cat_name_unique UNIQUE (category_id, name);


--
-- Name: subcategories subcategories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_pkey PRIMARY KEY (id);


--
-- Name: voided_items voided_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voided_items
    ADD CONSTRAINT voided_items_pkey PRIMARY KEY (id);


--
-- Name: idx_discount_campaigns_campaign_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX idx_discount_campaigns_campaign_id ON public.discount_campaigns USING btree (campaign_id);


--
-- Name: idx_loyalty_accounts_barcode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_loyalty_accounts_barcode ON public.loyalty_accounts USING btree (loyalty_barcode);


--
-- Name: idx_loyalty_accounts_customer; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_loyalty_accounts_customer ON public.loyalty_accounts USING btree (customer_id);


--
-- Name: idx_loyalty_txn_customer; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_loyalty_txn_customer ON public.loyalty_transactions USING btree (customer_id);


--
-- Name: idx_printer_area_links_cat; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX idx_printer_area_links_cat ON public.printer_area_links USING btree (area_name, category_name) WHERE (category_name IS NOT NULL);


--
-- Name: idx_printer_area_links_subcat; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX idx_printer_area_links_subcat ON public.printer_area_links USING btree (area_name, subcategory_name, parent_category_name) WHERE (subcategory_name IS NOT NULL);


--
-- Name: idx_printer_areas_area_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX idx_printer_areas_area_id ON public.printer_areas USING btree (area_id);


--
-- Name: cash_drops cash_drop_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER cash_drop_delete_trigger AFTER DELETE OR UPDATE OF drop_id ON public.cash_drops FOR EACH ROW EXECUTE FUNCTION public.log_deleted_cash_drop();


--
-- Name: held_orders held_order_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER held_order_delete_trigger AFTER DELETE OR UPDATE OF held_id ON public.held_orders FOR EACH ROW EXECUTE FUNCTION public.log_deleted_held_order();


--
-- Name: ledgers ledger_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ledger_delete_trigger AFTER DELETE OR UPDATE OF voucher_no ON public.ledgers FOR EACH ROW EXECUTE FUNCTION public.log_deleted_ledger();


--
-- Name: parties party_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER party_delete_trigger AFTER DELETE OR UPDATE OF party_id ON public.parties FOR EACH ROW EXECUTE FUNCTION public.log_deleted_party();


--
-- Name: products product_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER product_delete_trigger AFTER DELETE OR UPDATE OF barcode ON public.products FOR EACH ROW EXECUTE FUNCTION public.log_deleted_product();


--
-- Name: product_variants product_variant_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER product_variant_delete_trigger AFTER DELETE OR UPDATE OF barcode ON public.product_variants FOR EACH ROW EXECUTE FUNCTION public.log_deleted_product_variant();


--
-- Name: purchases purchase_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER purchase_delete_trigger AFTER DELETE OR UPDATE OF purchase_id ON public.purchases FOR EACH ROW EXECUTE FUNCTION public.log_deleted_purchase();


--
-- Name: purchase_returns purchase_return_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER purchase_return_delete_trigger AFTER DELETE OR UPDATE OF return_id ON public.purchase_returns FOR EACH ROW EXECUTE FUNCTION public.log_deleted_purchase_return();


--
-- Name: sales sale_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER sale_delete_trigger AFTER DELETE OR UPDATE OF order_id ON public.sales FOR EACH ROW EXECUTE FUNCTION public.log_deleted_sale();


--
-- Name: shifts shift_delete_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER shift_delete_trigger AFTER DELETE OR UPDATE OF shift_id ON public.shifts FOR EACH ROW EXECUTE FUNCTION public.log_deleted_shift();


--
-- Name: cash_drops trigger_auto_update_cash_drops_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_cash_drops_timestamp BEFORE UPDATE ON public.cash_drops FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: drawer_log trigger_auto_update_drawer_log_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_drawer_log_timestamp BEFORE UPDATE ON public.drawer_log FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: held_orders trigger_auto_update_held_orders_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_held_orders_timestamp BEFORE UPDATE ON public.held_orders FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: loyalty_accounts trigger_auto_update_loyalty_accounts_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_loyalty_accounts_timestamp BEFORE UPDATE ON public.loyalty_accounts FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: osm_shop_inventory trigger_auto_update_osm_inventory_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_osm_inventory_timestamp BEFORE UPDATE ON public.osm_shop_inventory FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: osm_offline_logs trigger_auto_update_osm_logs_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_osm_logs_timestamp BEFORE UPDATE ON public.osm_offline_logs FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: osm_offline_shops trigger_auto_update_osm_shops_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_osm_shops_timestamp BEFORE UPDATE ON public.osm_offline_shops FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: osm_stock_transfers trigger_auto_update_osm_transfers_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_osm_transfers_timestamp BEFORE UPDATE ON public.osm_stock_transfers FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: parties trigger_auto_update_parties_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_parties_timestamp BEFORE UPDATE ON public.parties FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: pos_user_preferences trigger_auto_update_preferences_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_preferences_timestamp BEFORE UPDATE ON public.pos_user_preferences FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: product_variants trigger_auto_update_product_variants_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_product_variants_timestamp BEFORE UPDATE ON public.product_variants FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: products trigger_auto_update_products_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_products_timestamp BEFORE UPDATE ON public.products FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: purchases trigger_auto_update_purchases_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_purchases_timestamp BEFORE UPDATE ON public.purchases FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: sales trigger_auto_update_sales_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_sales_timestamp BEFORE UPDATE ON public.sales FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: shifts trigger_auto_update_shifts_timestamp; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_auto_update_shifts_timestamp BEFORE UPDATE ON public.shifts FOR EACH ROW EXECUTE FUNCTION public.update_modified_column();


--
-- Name: pos_terminal_data trigger_vault_lock_terminal; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_vault_lock_terminal BEFORE UPDATE ON public.pos_terminal_data FOR EACH ROW EXECUTE FUNCTION public.vault_lock_terminal_data();


--
-- Name: osm_offline_logs osm_offline_logs_shop_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_offline_logs
    ADD CONSTRAINT osm_offline_logs_shop_id_fkey FOREIGN KEY (shop_id) REFERENCES public.osm_offline_shops(id) ON DELETE CASCADE;


--
-- Name: osm_shop_inventory osm_shop_inventory_shop_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_shop_inventory
    ADD CONSTRAINT osm_shop_inventory_shop_id_fkey FOREIGN KEY (shop_id) REFERENCES public.osm_offline_shops(id) ON DELETE CASCADE;


--
-- Name: osm_stock_transfers osm_stock_transfers_shop_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.osm_stock_transfers
    ADD CONSTRAINT osm_stock_transfers_shop_id_fkey FOREIGN KEY (shop_id) REFERENCES public.osm_offline_shops(id) ON DELETE CASCADE;


--
-- Name: product_variants product_variants_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_variants
    ADD CONSTRAINT product_variants_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE SET NULL;


--
-- Name: products products_subcategory_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_subcategory_id_fkey FOREIGN KEY (subcategory_id) REFERENCES public.subcategories(id) ON DELETE SET NULL;


--
-- Name: purchase_items purchase_items_purchase_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase_items
    ADD CONSTRAINT purchase_items_purchase_id_fkey FOREIGN KEY (purchase_id) REFERENCES public.purchases(purchase_id) ON DELETE CASCADE;


--
-- Name: purchase_return_items purchase_return_items_return_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase_return_items
    ADD CONSTRAINT purchase_return_items_return_id_fkey FOREIGN KEY (return_id) REFERENCES public.purchase_returns(return_id) ON DELETE CASCADE;


--
-- Name: sale_items sale_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sale_items
    ADD CONSTRAINT sale_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.sales(order_id) ON DELETE CASCADE;


--
-- Name: subcategories subcategories_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subcategories
    ADD CONSTRAINT subcategories_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

