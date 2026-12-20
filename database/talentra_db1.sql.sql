--
-- PostgreSQL database dump
--

\restrict 7KDH3d37KGEC6VmI3r91uIojF7AGmoscpwYGw2tsPZ2PqNhMwPAl62Og9u5bmMz

-- Dumped from database version 17.12
-- Dumped by pg_dump version 19.0

-- Started on 2026-12-20 12:07:30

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
-- TOC entry 28 (class 2615 OID 17656)
-- Name: analytics; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA analytics;


ALTER SCHEMA analytics OWNER TO postgres;

--
-- TOC entry 31 (class 2615 OID 19277)
-- Name: app_private; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA app_private;


ALTER SCHEMA app_private OWNER TO postgres;

--
-- TOC entry 29 (class 2615 OID 16494)
-- Name: auth; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA auth;


ALTER SCHEMA auth OWNER TO supabase_admin;

--
-- TOC entry 25 (class 2615 OID 17657)
-- Name: candidate_recruitment; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA candidate_recruitment;


ALTER SCHEMA candidate_recruitment OWNER TO postgres;

--
-- TOC entry 23 (class 2615 OID 17658)
-- Name: common; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA common;


ALTER SCHEMA common OWNER TO postgres;

--
-- TOC entry 11 (class 2615 OID 17659)
-- Name: constraint_management; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA constraint_management;


ALTER SCHEMA constraint_management OWNER TO postgres;

--
-- TOC entry 16 (class 2615 OID 16388)
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA extensions;


ALTER SCHEMA extensions OWNER TO postgres;

--
-- TOC entry 12 (class 2615 OID 17660)
-- Name: finance; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA finance;


ALTER SCHEMA finance OWNER TO postgres;

--
-- TOC entry 13 (class 2615 OID 17661)
-- Name: gig_marketplace; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA gig_marketplace;


ALTER SCHEMA gig_marketplace OWNER TO postgres;

--
-- TOC entry 27 (class 2615 OID 16574)
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql;


ALTER SCHEMA graphql OWNER TO supabase_admin;

--
-- TOC entry 26 (class 2615 OID 16563)
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql_public;


ALTER SCHEMA graphql_public OWNER TO supabase_admin;

--
-- TOC entry 14 (class 2615 OID 17662)
-- Name: index_management; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA index_management;


ALTER SCHEMA index_management OWNER TO postgres;

--
-- TOC entry 15 (class 2615 OID 17663)
-- Name: master_data; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA master_data;


ALTER SCHEMA master_data OWNER TO postgres;

--
-- TOC entry 17 (class 2615 OID 17664)
-- Name: notifications; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA notifications;


ALTER SCHEMA notifications OWNER TO postgres;

--
-- TOC entry 18 (class 2615 OID 17665)
-- Name: organisation_security; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA organisation_security;


ALTER SCHEMA organisation_security OWNER TO postgres;

--
-- TOC entry 10 (class 2615 OID 16386)
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: pgbouncer
--

CREATE SCHEMA pgbouncer;


ALTER SCHEMA pgbouncer OWNER TO pgbouncer;

--
-- TOC entry 9 (class 2615 OID 16555)
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA realtime;


ALTER SCHEMA realtime OWNER TO supabase_admin;

--
-- TOC entry 19 (class 2615 OID 17666)
-- Name: reporting_views; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA reporting_views;


ALTER SCHEMA reporting_views OWNER TO postgres;

--
-- TOC entry 30 (class 2615 OID 16542)
-- Name: storage; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA storage;


ALTER SCHEMA storage OWNER TO supabase_admin;

--
-- TOC entry 20 (class 2615 OID 17667)
-- Name: stored_procedures; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA stored_procedures;


ALTER SCHEMA stored_procedures OWNER TO postgres;

--
-- TOC entry 21 (class 2615 OID 17668)
-- Name: subscriptions_licences; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA subscriptions_licences;


ALTER SCHEMA subscriptions_licences OWNER TO postgres;

--
-- TOC entry 24 (class 2615 OID 16603)
-- Name: vault; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA vault;


ALTER SCHEMA vault OWNER TO supabase_admin;

--
-- TOC entry 4 (class 3079 OID 16389)
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- TOC entry 5357 (class 0 OID 0)
-- Dependencies: 4
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- TOC entry 2 (class 3079 OID 16443)
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- TOC entry 5358 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- TOC entry 5 (class 3079 OID 16604)
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- TOC entry 5359 (class 0 OID 0)
-- Dependencies: 5
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- TOC entry 3 (class 3079 OID 16432)
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- TOC entry 5360 (class 0 OID 0)
-- Dependencies: 3
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- TOC entry 1228 (class 1247 OID 16746)
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


ALTER TYPE auth.aal_level OWNER TO supabase_auth_admin;

--
-- TOC entry 1252 (class 1247 OID 16887)
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


ALTER TYPE auth.code_challenge_method OWNER TO supabase_auth_admin;

--
-- TOC entry 1225 (class 1247 OID 16740)
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


ALTER TYPE auth.factor_status OWNER TO supabase_auth_admin;

--
-- TOC entry 1222 (class 1247 OID 16734)
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone',
    'recovery_code'
);


ALTER TYPE auth.factor_type OWNER TO supabase_auth_admin;

--
-- TOC entry 1270 (class 1247 OID 16990)
-- Name: oauth_authorization_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_authorization_status AS ENUM (
    'pending',
    'approved',
    'denied',
    'expired'
);


ALTER TYPE auth.oauth_authorization_status OWNER TO supabase_auth_admin;

--
-- TOC entry 1282 (class 1247 OID 17063)
-- Name: oauth_client_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_client_type AS ENUM (
    'public',
    'confidential'
);


ALTER TYPE auth.oauth_client_type OWNER TO supabase_auth_admin;

--
-- TOC entry 1264 (class 1247 OID 16968)
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


ALTER TYPE auth.oauth_registration_type OWNER TO supabase_auth_admin;

--
-- TOC entry 1273 (class 1247 OID 17000)
-- Name: oauth_response_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_response_type AS ENUM (
    'code'
);


ALTER TYPE auth.oauth_response_type OWNER TO supabase_auth_admin;

--
-- TOC entry 1258 (class 1247 OID 16929)
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


ALTER TYPE auth.one_time_token_type OWNER TO supabase_auth_admin;

--
-- TOC entry 1309 (class 1247 OID 17279)
-- Name: action; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


ALTER TYPE realtime.action OWNER TO supabase_realtime_admin;

--
-- TOC entry 1312 (class 1247 OID 17290)
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in',
    'like',
    'ilike',
    'is',
    'match',
    'imatch',
    'isdistinct'
);


ALTER TYPE realtime.equality_op OWNER TO supabase_realtime_admin;

--
-- TOC entry 1315 (class 1247 OID 17319)
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text,
	negate boolean
);


ALTER TYPE realtime.user_defined_filter OWNER TO supabase_realtime_admin;

--
-- TOC entry 1318 (class 1247 OID 17322)
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


ALTER TYPE realtime.wal_column OWNER TO supabase_realtime_admin;

--
-- TOC entry 1321 (class 1247 OID 17325)
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


ALTER TYPE realtime.wal_rls OWNER TO supabase_realtime_admin;

--
-- TOC entry 1348 (class 1247 OID 17519)
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS',
    'VECTOR'
);


ALTER TYPE storage.buckettype OWNER TO supabase_storage_admin;

--
-- TOC entry 570 (class 1255 OID 19283)
-- Name: can_access_application(bigint); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.can_access_application(p_application_id bigint) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
    SELECT EXISTS (
        SELECT 1
        FROM candidate_recruitment.job_applications ja
        JOIN candidate_recruitment.candidate_profiles cp
          ON cp.candidate_id = ja.candidate_id
        WHERE ja.application_id = p_application_id
          AND cp.user_id = app_private.current_user_id()
    )
    OR (
        app_private.is_active_organisation_member()
        AND EXISTS (
            SELECT 1
            FROM candidate_recruitment.job_applications ja
            JOIN candidate_recruitment.job_postings jp
              ON jp.job_id = ja.job_id
            WHERE ja.application_id = p_application_id
              AND jp.organisation_id =
                  app_private.current_organisation_id()
        )
    );
$$;


ALTER FUNCTION app_private.can_access_application(p_application_id bigint) OWNER TO postgres;

--
-- TOC entry 569 (class 1255 OID 19282)
-- Name: can_access_candidate(bigint); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.can_access_candidate(p_candidate_id bigint) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
    SELECT EXISTS (
        SELECT 1
        FROM candidate_recruitment.candidate_profiles cp
        WHERE cp.candidate_id = p_candidate_id
          AND cp.user_id = app_private.current_user_id()
    )
    OR (
        app_private.is_active_organisation_member()
        AND EXISTS (
            SELECT 1
            FROM candidate_recruitment.job_applications ja
            JOIN candidate_recruitment.job_postings jp
              ON jp.job_id = ja.job_id
            WHERE ja.candidate_id = p_candidate_id
              AND jp.organisation_id =
                  app_private.current_organisation_id()
        )
    );
$$;


ALTER FUNCTION app_private.can_access_candidate(p_candidate_id bigint) OWNER TO postgres;

--
-- TOC entry 572 (class 1255 OID 19318)
-- Name: can_manage_application(bigint); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.can_manage_application(p_application_id bigint) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
    SELECT
        app_private.has_organisation_role(
            ARRAY[
                'employer',
                'recruiter',
                'admin',
                'account_admin'
            ]::TEXT[]
        )
        AND EXISTS (
            SELECT 1
            FROM candidate_recruitment.job_applications ja
            JOIN candidate_recruitment.job_postings jp
              ON jp.job_id = ja.job_id
            WHERE ja.application_id = p_application_id
              AND jp.organisation_id =
                  app_private.current_organisation_id()
        );
$$;


ALTER FUNCTION app_private.can_manage_application(p_application_id bigint) OWNER TO postgres;

--
-- TOC entry 566 (class 1255 OID 19279)
-- Name: current_organisation_id(); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.current_organisation_id() RETURNS bigint
    LANGUAGE sql STABLE
    SET search_path TO 'pg_catalog'
    AS $$
    SELECT NULLIF(
        current_setting('app.organisation_id', true),
        ''
    )::BIGINT;
$$;


ALTER FUNCTION app_private.current_organisation_id() OWNER TO postgres;

--
-- TOC entry 565 (class 1255 OID 19278)
-- Name: current_user_id(); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.current_user_id() RETURNS bigint
    LANGUAGE sql STABLE
    SET search_path TO 'pg_catalog'
    AS $$
    SELECT NULLIF(
        current_setting('app.user_id', true),
        ''
    )::BIGINT;
$$;


ALTER FUNCTION app_private.current_user_id() OWNER TO postgres;

--
-- TOC entry 575 (class 1255 OID 19337)
-- Name: has_organisation_permission(text); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.has_organisation_permission(p_permission_code text) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $_$
    SELECT
        CASE
            WHEN $1 IS NULL OR btrim($1) = '' THEN FALSE
            ELSE EXISTS (
                SELECT 1
                FROM public.organisation_memberships m

                JOIN public.roles r
                    ON r.role_id = m.role_id

                JOIN public.role_permissions rp
                    ON rp.role_id = r.role_id

                JOIN public.permissions p
                    ON p.permission_id = rp.permission_id

                WHERE m.user_id =
                    app_private.current_user_id()

                  AND m.organisation_id =
                    app_private.current_organisation_id()

                  AND m.membership_status = 'active'

                  AND p.code = $1
            )
        END;
$_$;


ALTER FUNCTION app_private.has_organisation_permission(p_permission_code text) OWNER TO postgres;

--
-- TOC entry 568 (class 1255 OID 19281)
-- Name: has_organisation_role(text[]); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.has_organisation_role(p_roles text[]) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
    SELECT EXISTS (
        SELECT 1
        FROM public.organisation_memberships m
        JOIN public.roles r
          ON r.role_id = m.role_id
        WHERE m.user_id = app_private.current_user_id()
          AND m.organisation_id =
              app_private.current_organisation_id()
          AND m.membership_status = 'active'
          AND r.code = ANY(p_roles)
    );
$$;


ALTER FUNCTION app_private.has_organisation_role(p_roles text[]) OWNER TO postgres;

--
-- TOC entry 567 (class 1255 OID 19280)
-- Name: is_active_organisation_member(); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.is_active_organisation_member() RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
    SELECT EXISTS (
        SELECT 1
        FROM public.organisation_memberships m
        WHERE m.user_id = app_private.current_user_id()
          AND m.organisation_id =
              app_private.current_organisation_id()
          AND m.membership_status = 'active'
    );
$$;


ALTER FUNCTION app_private.is_active_organisation_member() OWNER TO postgres;

--
-- TOC entry 573 (class 1255 OID 19331)
-- Name: is_candidate_user(); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.is_candidate_user() RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
    SELECT EXISTS (
        SELECT 1
        FROM candidate_recruitment.candidate_profiles cp
        WHERE cp.user_id = app_private.current_user_id()
    );
$$;


ALTER FUNCTION app_private.is_candidate_user() OWNER TO postgres;

--
-- TOC entry 571 (class 1255 OID 19317)
-- Name: is_own_candidate(bigint); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.is_own_candidate(p_candidate_id bigint) RETURNS boolean
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
    SELECT EXISTS (
        SELECT 1
        FROM candidate_recruitment.candidate_profiles cp
        WHERE cp.candidate_id = p_candidate_id
          AND cp.user_id = app_private.current_user_id()
    );
$$;


ALTER FUNCTION app_private.is_own_candidate(p_candidate_id bigint) OWNER TO postgres;

--
-- TOC entry 574 (class 1255 OID 19334)
-- Name: validate_application_change(); Type: FUNCTION; Schema: app_private; Owner: postgres
--

CREATE FUNCTION app_private.validate_application_change() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
DECLARE
    v_stage_name TEXT;
BEGIN

    -- New application
    IF TG_OP = 'INSERT' THEN

        IF NOT app_private.is_own_candidate(NEW.candidate_id) THEN
            RAISE EXCEPTION 'You can only apply using your own profile.';
        END IF;

        IF NEW.application_status <> 'submitted' THEN
            RAISE EXCEPTION 'New applications must be submitted.';
        END IF;

        IF NOT EXISTS (
            SELECT 1
            FROM candidate_recruitment.job_postings jp
            WHERE jp.job_id = NEW.job_id
              AND jp.job_status = 'published'
        ) THEN
            RAISE EXCEPTION 'Job is not published.';
        END IF;

        SELECT rs.stage_name
        INTO v_stage_name
        FROM candidate_recruitment.recruitment_stages rs
        WHERE rs.stage_id = NEW.stage_id
          AND rs.is_active = TRUE;

        IF v_stage_name IS DISTINCT FROM 'Applied' THEN
            RAISE EXCEPTION 'Initial stage must be Applied.';
        END IF;

        RETURN NEW;
    END IF;


    -- Prevent changing application ownership
    IF NEW.candidate_id IS DISTINCT FROM OLD.candidate_id
       OR NEW.job_id IS DISTINCT FROM OLD.job_id THEN
        RAISE EXCEPTION 'Application ownership cannot be changed.';
    END IF;


    -- Candidate withdrawal
    IF OLD.application_status = 'submitted'
       AND NEW.application_status = 'withdrawn'
       AND app_private.is_own_candidate(OLD.candidate_id) THEN

        IF NEW.stage_id IS DISTINCT FROM OLD.stage_id
           OR (
               to_jsonb(NEW) - ARRAY[
                   'application_status', 'updated_at', 'updated_by'
               ]
           ) IS DISTINCT FROM (
               to_jsonb(OLD) - ARRAY[
                   'application_status', 'updated_at', 'updated_by'
               ]
           ) THEN
            RAISE EXCEPTION 'Candidates can only withdraw their application.';
        END IF;

        RETURN NEW;
    END IF;


    -- Recruiter / organisation authorisation
    IF NOT app_private.can_manage_application(OLD.application_id) THEN
        RAISE EXCEPTION 'Not authorised to update this application.';
    END IF;


    -- Validate allowed status transitions
    IF NEW.application_status IS DISTINCT FROM OLD.application_status THEN

        IF NOT (
            (OLD.application_status = 'submitted'
                AND NEW.application_status = 'under_review')

            OR

            (OLD.application_status = 'under_review'
                AND NEW.application_status IN ('shortlisted', 'rejected'))

            OR

            (OLD.application_status = 'shortlisted'
                AND NEW.application_status IN ('selected', 'rejected'))
        ) THEN
            RAISE EXCEPTION
                'Invalid application status transition: % to %',
                OLD.application_status,
                NEW.application_status;
        END IF;
    END IF;


    -- Validate status and stage consistency
    SELECT rs.stage_name
    INTO v_stage_name
    FROM candidate_recruitment.recruitment_stages rs
    WHERE rs.stage_id = NEW.stage_id;

    IF NEW.application_status = 'submitted'
       AND v_stage_name IS DISTINCT FROM 'Applied' THEN
        RAISE EXCEPTION 'Submitted status requires Applied stage.';

    ELSIF NEW.application_status = 'under_review'
       AND v_stage_name IS DISTINCT FROM 'Under Review' THEN
        RAISE EXCEPTION 'Under Review status requires Under Review stage.';

    ELSIF NEW.application_status = 'shortlisted'
       AND v_stage_name NOT IN ('Shortlisted', 'Interview') THEN
        RAISE EXCEPTION
            'Shortlisted applications can be in Shortlisted or Interview stage.';

    ELSIF NEW.application_status = 'selected'
       AND v_stage_name IS DISTINCT FROM 'Selected' THEN
        RAISE EXCEPTION 'Selected status requires Selected stage.';

    ELSIF NEW.application_status = 'rejected'
       AND v_stage_name IS DISTINCT FROM 'Rejected' THEN
        RAISE EXCEPTION 'Rejected status requires Rejected stage.';

    ELSIF NEW.application_status = 'withdrawn' THEN
        RAISE EXCEPTION 'Only the candidate can withdraw an application.';
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION app_private.validate_application_change() OWNER TO postgres;

--
-- TOC entry 505 (class 1255 OID 16540)
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


ALTER FUNCTION auth.email() OWNER TO supabase_auth_admin;

--
-- TOC entry 5372 (class 0 OID 0)
-- Dependencies: 505
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- TOC entry 519 (class 1255 OID 16716)
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select 
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


ALTER FUNCTION auth.jwt() OWNER TO supabase_auth_admin;

--
-- TOC entry 504 (class 1255 OID 16539)
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


ALTER FUNCTION auth.role() OWNER TO supabase_auth_admin;

--
-- TOC entry 5375 (class 0 OID 0)
-- Dependencies: 504
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- TOC entry 503 (class 1255 OID 16538)
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


ALTER FUNCTION auth.uid() OWNER TO supabase_auth_admin;

--
-- TOC entry 5377 (class 0 OID 0)
-- Dependencies: 503
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- TOC entry 563 (class 1255 OID 17669)
-- Name: set_updated_at(); Type: FUNCTION; Schema: candidate_recruitment; Owner: postgres
--

CREATE FUNCTION candidate_recruitment.set_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;


ALTER FUNCTION candidate_recruitment.set_updated_at() OWNER TO postgres;

--
-- TOC entry 518 (class 1255 OID 16663)
-- Name: apply_pg_net_grants(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.apply_pg_net_grants() RETURNS void
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $_$
declare
    http_functions regprocedure[];
    http_function regprocedure;
    api_role name;
begin
    if not exists (select from pg_extension where extname = 'pg_net') then
        return;
    end if;

    -- When postgres is a superuser, Postgres records its GRANTs as made by the object owner, i.e.
    -- supabase_admin, so every grant below would get the wrong grantor and step 2 would then
    -- remove the only grant a role has. This is the state during restore and during pg_upgrade.
    -- Do nothing: the migration replay after restore and complete.sh after pg_upgrade run this
    -- again once postgres is demoted.
    if exists (select from pg_roles where rolname = 'postgres' and rolsuper) then
        raise warning 'apply_pg_net_grants: postgres is a superuser, nothing changed';
        return;
    end if;

    -- The http functions are found by name. Earlier the script found them by argument list, which
    -- breaks when pg_net changes one.
    select coalesce(array_agg(p.oid::regprocedure order by p.proname), '{}')
    into http_functions
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'net'
      and p.proname in ('http_get', 'http_post', 'http_delete');

    -- 1. postgres gets USAGE on the schema and EXECUTE on the http functions with grant option,
    --    so it can grant them onward and revoke them.
    grant usage on schema net to postgres with grant option;
    foreach http_function in array http_functions loop
        execute format('grant execute on function %s to postgres with grant option', http_function);
    end loop;

    --    pg_upgrade used to make http_get and http_post SECURITY DEFINER with search_path = net, so
    --    the API roles could queue a request on a pg_net that gave PUBLIC nothing on its tables.
    --    From 0.12.0 PUBLIC holds the table and sequence grants, so the functions run as the
    --    caller like on every other project, and a trigger on the queue no longer runs as the
    --    extension owner.
    if (select string_to_array(extversion, '.')::int[] >= array[0, 12, 0]
        from pg_extension where extname = 'pg_net') then
        foreach http_function in array http_functions loop
            execute format('alter function %s security invoker reset search_path', http_function);
        end loop;
    end if;

    --    pg_net 1.0.0 stops granting worker_restart to PUBLIC and leaves it to the extension owner.
    --    Here the owner is supabase_admin, and the customer administers pg_net as postgres: changes
    --    a setting, restarts the worker, brings it back when it died. So postgres gets it the same
    --    way as the http functions, with grant option, so it can hand it to its own roles.
    if to_regprocedure('net.worker_restart()') is not null then
        grant execute on function net.worker_restart() to postgres with grant option;
    end if;

    --    pg_net grants ALL on its tables to PUBLIC, including TRIGGER. A trigger on the queue runs
    --    as the worker, which connects as postgres, so no role other than postgres may create one.
    revoke trigger, references, truncate on all tables in schema net from public;
    grant trigger, truncate on all tables in schema net to postgres with grant option;

    -- 2. The three API roles get their grants from postgres.
    --
    --    This function runs as supabase_admin, and to make the grant work it should ideally be made
    --    by postgres. SET ROLE postgres will not work, as SET ROLE is not allowed inside CREATE
    --    EXTENSION on the Supabase platform. This restriction is added by supautils.
    --    So another way is a SECURITY DEFINER function. One owned by postgres can run there, and
    --    its grants are recorded as made by postgres. It is dropped and created on every run, so
    --    that a superuser never calls a function body the customer may have changed.
    drop function if exists extensions.grant_pg_net_api_access(name, regprocedure[]);
    create function extensions.grant_pg_net_api_access(api_role name, http_functions regprocedure[])
        returns void
        language plpgsql
        security definer
        set search_path to pg_catalog, pg_temp
    as $helper$
    begin
        execute format('grant usage on schema net to %I', api_role);
        if http_functions <> '{}' then
            execute format('grant execute on function %s to %I', array_to_string(http_functions, ', '), api_role);
        end if;
    end;
    $helper$;
    alter function extensions.grant_pg_net_api_access(name, regprocedure[]) owner to postgres;
    revoke execute on function extensions.grant_pg_net_api_access(name, regprocedure[]) from public;

    --    Fresh install: give the three roles USAGE as supabase_admin first, so the conversion below
    --    treats a new project exactly like an old one. pg_event_trigger_ddl_commands() works only
    --    inside an event trigger and raises anywhere else, which is how this block knows it runs
    --    for CREATE EXTENSION pg_net. In any other place a role without USAGE should stay without
    --    it, as support or the customer may have revoked it on purpose.
    begin
        perform from pg_event_trigger_ddl_commands() ev
        join pg_extension e on e.oid = ev.objid
        where ev.command_tag = 'CREATE EXTENSION' and e.extname = 'pg_net';
        if found then
            grant usage on schema net to anon, authenticated, service_role;
        end if;
    exception when event_trigger_protocol_violated then
        null;
    end;

    --    Conversion. Every API role that holds USAGE on net, from supabase_admin on an old project
    --    or from postgres on one already converted, gets USAGE and EXECUTE on the http functions
    --    from postgres. A role that holds no USAGE gets nothing. Running this on every extension
    --    update is what restores EXECUTE on a function the update recreated.
    for api_role in
        select distinct g.rolname
        from pg_namespace n
        cross join lateral aclexplode(n.nspacl) a
        join pg_roles g on g.oid = a.grantee
        where n.nspname = 'net'
          and a.privilege_type = 'USAGE'
          and a.grantor in ('supabase_admin'::regrole, 'postgres'::regrole)
          and g.rolname in ('anon', 'authenticated', 'service_role')
        order by g.rolname
    loop
        perform extensions.grant_pg_net_api_access(api_role, http_functions);
    end loop;
    --    Remove the supabase_admin grants. The grants from postgres added above stay, so the role
    --    keeps only what the customer can revoke.
    revoke usage on schema net from anon, authenticated, service_role;
    foreach http_function in array http_functions loop
        execute format('revoke execute on function %s from anon, authenticated, service_role', http_function);
    end loop;

    -- 3. Database Webhooks run as supabase_functions_admin. It keeps getting its grants from
    --    supabase_admin, so a customer cannot break webhooks by revoking them.
    if exists (select from pg_roles where rolname = 'supabase_functions_admin') then
        grant usage on schema net to supabase_functions_admin;
        foreach http_function in array http_functions loop
            execute format('grant execute on function %s to supabase_functions_admin', http_function);
        end loop;
    end if;
end;
$_$;


ALTER FUNCTION extensions.apply_pg_net_grants() OWNER TO supabase_admin;

--
-- TOC entry 506 (class 1255 OID 16547)
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
    revoke trigger on cron.job_run_details from postgres cascade;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_cron_access() OWNER TO supabase_admin;

--
-- TOC entry 5395 (class 0 OID 0)
-- Dependencies: 506
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- TOC entry 510 (class 1255 OID 16568)
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $_$
begin
    if not exists (
        select 1
        from pg_catalog.pg_event_trigger_ddl_commands() ev
        join pg_catalog.pg_extension e on ev.objid = e.oid
        where e.extname = 'pg_graphql'
    ) then
        return;
    end if;

    drop function if exists graphql_public.graphql;
    create or replace function graphql_public.graphql(
        "operationName" text default null,
        query text default null,
        variables jsonb default null,
        extensions jsonb default null
    )
        returns jsonb
        language sql
    as $$
        select graphql.resolve(
            query := query,
            variables := coalesce(variables, '{}'),
            "operationName" := "operationName",
            extensions := extensions
        );
    $$;

    -- Attach the wrapper to the extension so DROP EXTENSION cascades to it,
    -- which in turn triggers set_graphql_placeholder to reinstall the "not enabled" stub.
    alter extension pg_graphql add function graphql_public.graphql(text, text, jsonb, jsonb);

    grant usage on schema graphql to postgres, anon, authenticated, service_role;
    grant execute on function graphql.resolve to postgres, anon, authenticated, service_role;
    grant usage on schema graphql to postgres with grant option;
    grant usage on schema graphql_public to postgres with grant option;
end;
$_$;


ALTER FUNCTION extensions.grant_pg_graphql_access() OWNER TO supabase_admin;

--
-- TOC entry 5397 (class 0 OID 0)
-- Dependencies: 510
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- TOC entry 507 (class 1255 OID 16549)
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
begin
    if not exists (
        select from pg_event_trigger_ddl_commands() ev
        join pg_extension e on ev.objid = e.oid
        where e.extname = 'pg_net'
    ) then
        return;
    end if;

    if not exists (select from pg_roles where rolname = 'supabase_functions_admin') then
        create user supabase_functions_admin noinherit createrole login noreplication;
    end if;

    perform extensions.apply_pg_net_grants();
end;
$$;


ALTER FUNCTION extensions.grant_pg_net_access() OWNER TO supabase_admin;

--
-- TOC entry 5399 (class 0 OID 0)
-- Dependencies: 507
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- TOC entry 508 (class 1255 OID 16559)
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
  cmd record;
  obj_schema text;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    -- triggers and rules have no schema of their own (schema_name is NULL),
    -- so use the schema of the table they belong to
    obj_schema := CASE
      WHEN cmd.object_type IN ('trigger', 'rule')
        THEN (pg_identify_object_as_address(cmd.classid, cmd.objid, cmd.objsubid)).object_names[1]
      ELSE cmd.schema_name
    END;

    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    -- also exclude any objects inside Supabase schemas
    AND COALESCE(obj_schema, '') NOT IN ('pg_temp', 'auth', 'realtime', '_realtime', 'storage')
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_ddl_watch() OWNER TO supabase_admin;

--
-- TOC entry 509 (class 1255 OID 16560)
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $$
DECLARE
  obj record;
  obj_schema text;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    -- triggers and rules have no schema of their own (schema_name is NULL),
    -- so use the schema of the table they belonged to
    obj_schema := CASE
      WHEN obj.object_type IN ('trigger', 'rule') THEN obj.address_names[1]
      ELSE obj.schema_name
    END;

    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    -- also exclude any objects inside Supabase schemas
    AND COALESCE(obj_schema, '') NOT IN ('pg_temp', 'auth', 'realtime', '_realtime', 'storage')
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_drop_watch() OWNER TO supabase_admin;

--
-- TOC entry 511 (class 1255 OID 16570)
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog', 'pg_temp'
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
            set search_path to ''
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


ALTER FUNCTION extensions.set_graphql_placeholder() OWNER TO supabase_admin;

--
-- TOC entry 5428 (class 0 OID 0)
-- Dependencies: 511
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- TOC entry 564 (class 1255 OID 18561)
-- Name: prevent_ledger_modification(); Type: FUNCTION; Schema: finance; Owner: postgres
--

CREATE FUNCTION finance.prevent_ledger_modification() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    RAISE EXCEPTION 'finance.financial_transactions is append-only; UPDATE and DELETE are not allowed.';
END;
$$;


ALTER FUNCTION finance.prevent_ledger_modification() OWNER TO postgres;

--
-- TOC entry 517 (class 1255 OID 16661)
-- Name: graphql(text, text, jsonb, jsonb); Type: FUNCTION; Schema: graphql_public; Owner: supabase_admin
--

CREATE FUNCTION graphql_public.graphql("operationName" text DEFAULT NULL::text, query text DEFAULT NULL::text, variables jsonb DEFAULT NULL::jsonb, extensions jsonb DEFAULT NULL::jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;


ALTER FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) OWNER TO supabase_admin;

--
-- TOC entry 453 (class 1255 OID 16387)
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: supabase_admin
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
  BEGIN
      RAISE DEBUG 'PgBouncer auth request: %', p_usename;

      RETURN QUERY
      SELECT
          rolname::text,
          CASE WHEN rolvaliduntil < now()
              THEN null
              ELSE rolpassword::text
          END
      FROM pg_authid
      WHERE rolname=$1 and rolcanlogin;
  END;
  $_$;


ALTER FUNCTION pgbouncer.get_auth(p_usename text) OWNER TO supabase_admin;

--
-- TOC entry 520 (class 1255 OID 17326)
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
    -- Regclass of the table e.g. public.notes
    entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

    -- I, U, D, T: insert, update ...
    action realtime.action = (
        case wal ->> 'action'
            when 'I' then 'INSERT'
            when 'U' then 'UPDATE'
            when 'D' then 'DELETE'
            else 'ERROR'
        end
    );

    -- Is row level security enabled for the table
    is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

    subscriptions realtime.subscription[] = array_agg(subs)
        from
            realtime.subscription subs
        where
            subs.entity = entity_
            -- Filter by action early - only get subscriptions interested in this action
            -- action_filter column can be: '*' (all), 'INSERT', 'UPDATE', or 'DELETE'
            and (subs.action_filter = '*' or subs.action_filter = action::text);

    -- Subscription vars
    working_role regrole;
    working_selected_columns text[];
    claimed_role regrole;

    sub realtime.subscription;
    subscription_has_access bool;
    visible_to_subscription_ids uuid[] = '{}';

    -- structured info for wal's columns
    columns realtime.wal_column[];
    -- previous identity values for update/delete
    old_columns realtime.wal_column[];

    -- the same values as wal2json sent them, which is what filters compare against
    raw_columns realtime.wal_column[] =
        array_agg((x->>'name', x->>'type', x->>'typeoid', x->'value', null, null)::realtime.wal_column)
        from jsonb_array_elements(wal -> 'columns') x;
    raw_old_columns realtime.wal_column[] =
        array_agg((x->>'name', x->>'type', x->>'typeoid', x->'value', null, null)::realtime.wal_column)
        from jsonb_array_elements(wal -> 'identity') x;

    error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

    -- Primary jsonb output for record
    output jsonb;

    -- Loop record for iterating unique roles (outer loop)
    role_record record;
    -- Loop record for iterating unique selected_columns within a role (inner loop)
    cols_record record;
    -- Subscriptions visible at the role level (before fanning out by selected_columns)
    visible_role_subs realtime.subscription[] = '{}';

begin
    perform set_config('role', null, true);

    columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'columns') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    old_columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'identity') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    for role_record in
        select claims_role
        from (select distinct claims_role from unnest(subscriptions)) t
        order by claims_role::text
    loop
        working_role := role_record.claims_role;

        -- Update `is_selectable` for columns and old_columns (once per role)
        columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(columns) c;

        old_columns =
                array_agg(
                    (
                        c.name,
                        c.type_name,
                        c.type_oid,
                        c.value,
                        c.is_pkey,
                        pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                    )::realtime.wal_column
                )
                from
                    unnest(old_columns) c;

        if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
            -- Fan out 400 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 400: Bad Request, no primary key']
                )::realtime.wal_rls;
            end loop;

        -- The claims role does not have SELECT permission to the primary key of entity
        elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
            -- Fan out 401 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 401: Unauthorized']
                )::realtime.wal_rls;
            end loop;

        else
            -- Create the prepared statement (once per role)
            if is_rls_enabled and action <> 'DELETE' then
                if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                    deallocate walrus_rls_stmt;
                end if;
                execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
            end if;

            -- Collect all visible subscriptions for this role (filter check + RLS check)
            visible_role_subs = '{}';

            for sub in (
                    select
                        subs.*
                    from
                        unnest(subscriptions) subs
                    where
                        subs.entity = entity_
                        and subs.claims_role = working_role
                        and (
                            realtime.is_visible_through_filters(raw_columns, subs.filters)
                            or (
                              action = 'DELETE'
                              and realtime.is_visible_through_filters(raw_old_columns, subs.filters)
                            )
                        )
            ) loop

                if not is_rls_enabled or action = 'DELETE' then
                    visible_role_subs = visible_role_subs || sub;
                else
                    -- Check if RLS allows the role to see the record
                    perform
                        -- Trim leading and trailing quotes from working_role because set_config
                        -- doesn't recognize the role as valid if they are included
                        set_config('role', trim(both '"' from working_role::text), true),
                        set_config('request.jwt.claims', sub.claims::text, true);

                    execute 'execute walrus_rls_stmt' into subscription_has_access;

                    -- Reset the role on every FOR..LOOP batch execution.
                    -- The first batch of 10 rows is pre-fetched using the current connection role (PG internal behaviour)
                    -- then we have to reset it again otherwise it would use the role defined in the `set_config` above
                    -- to fetch the remaining rows when rows>10, which could be a user-defined role that lacks execution grants.
                    -- The flow is:
                    --   1. run batch with conn role
                    --   2. set_config working_role
                    --   3. execute walrus
                    --   4. reset role (revert)
                    --   5. repeat
                    perform set_config('role', null, true);

                    if subscription_has_access then
                        visible_role_subs = visible_role_subs || sub;
                    end if;
                end if;
            end loop;

            perform set_config('role', null, true);

            -- Inner loop: per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;

                output = jsonb_build_object(
                    'schema', wal ->> 'schema',
                    'table', wal ->> 'table',
                    'type', action,
                    'commit_timestamp', to_char(
                        ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                        'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
                    ),
                    'columns', (
                        select
                            jsonb_agg(
                                jsonb_build_object(
                                    'name', pa.attname,
                                    'type', pt.typname
                                )
                                order by pa.attnum asc
                            )
                        from
                            pg_attribute pa
                            join pg_type pt
                                on pa.atttypid = pt.oid
                            left join (
                                select unnest(conkey) as pkey_attnum
                                from pg_constraint
                                where conrelid = entity_ and contype = 'p'
                            ) pk on pk.pkey_attnum = pa.attnum
                        where
                            attrelid = entity_
                            and attnum > 0
                            and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
                            and (working_selected_columns is null or pa.attname = any(working_selected_columns) or pk.pkey_attnum is not null)
                    )
                )
                -- Add "record" key for insert and update
                || case
                    when action in ('INSERT', 'UPDATE') then
                        jsonb_build_object(
                            'record',
                            (
                                select
                                    jsonb_object_agg(
                                        -- if unchanged toast, get column name and value from old record
                                        coalesce((c).name, (oc).name),
                                        case
                                            when (c).name is null then (oc).value
                                            else (c).value
                                        end
                                    )
                                from
                                    unnest(columns) c
                                    full outer join unnest(old_columns) oc
                                        on (c).name = (oc).name
                                where
                                    coalesce((c).is_selectable, (oc).is_selectable)
                                    and (working_selected_columns is null or coalesce((c).name, (oc).name) = any(working_selected_columns) or coalesce((c).is_pkey, (oc).is_pkey))
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            )
                        )
                    else '{}'::jsonb
                end
                -- Add "old_record" key for update and delete
                || case
                    when action = 'UPDATE' then
                        jsonb_build_object(
                                'old_record',
                                (
                                    select jsonb_object_agg((c).name, (c).value)
                                    from unnest(old_columns) c
                                    where
                                        (c).is_selectable
                                        and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                        and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                )
                            )
                    when action = 'DELETE' then
                        jsonb_build_object(
                            'old_record',
                            (
                                select jsonb_object_agg((c).name, (c).value)
                                from unnest(old_columns) c
                                where
                                    (c).is_selectable
                                    and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                    and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                            )
                        )
                    else '{}'::jsonb
                end;

                -- Visible subscriptions of the current selected_columns group
                visible_to_subscription_ids = coalesce(
                    (
                        select array_agg(s.subscription_id)
                        from unnest(visible_role_subs) s
                        where s.selected_columns is not distinct from working_selected_columns
                    ),
                    '{}'::uuid[]
                );

                return next (
                    output,
                    is_rls_enabled,
                    visible_to_subscription_ids,
                    case
                        when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                        else '{}'
                    end
                )::realtime.wal_rls;
            end loop;

        end if;
    end loop;

    perform set_config('role', null, true);
end;
$$;


ALTER FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) OWNER TO supabase_realtime_admin;

--
-- TOC entry 521 (class 1255 OID 17329)
-- Name: authorize(text, text, text, text, text, text[], text[]); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.authorize(role_name text, topic_name text, claims text, sub text, headers text, read_extensions text[], write_extensions text[], OUT read_allowed boolean[], OUT write_allowed boolean[]) RETURNS record
    LANGUAGE plpgsql
    AS $$
declare
  probe_ids uuid[];
  probe_inserted_at timestamp := now() at time zone 'utc';
  visible_ids uuid[];
  ext text;
  allowed boolean;
begin
  -- The probe inserts are rolled back, but they still give the transaction an xid, so it ends
  -- in a commit. Nothing durable was written, so skip waiting on the WAL flush and sync standbys.
  -- Set outside the block below, whose rollback would undo it.
  perform set_config('synchronous_commit', 'off', true);

  -- The RAISE at the end of this block rolls back everything in it.
  begin
    probe_ids := array(select gen_random_uuid() from unnest(read_extensions));

    insert into realtime.messages (id, topic, extension, inserted_at, updated_at)
    select p.id, topic_name, p.extension, probe_inserted_at, probe_inserted_at
    from unnest(probe_ids, read_extensions) as p(id, extension);

    perform set_config('role', role_name, true),
            set_config('realtime.topic', topic_name, true),
            set_config('request.jwt.claims', claims, true),
            set_config('request.jwt.claim.sub', sub, true),
            set_config('request.jwt.claim.role', role_name, true),
            set_config('request.headers', headers, true);

    -- One lookup for every probe, by the full primary key. Skipped without probes, so the
    -- SELECT policies are not planned for a write.
    if cardinality(probe_ids) > 0 then
      visible_ids := array(
        select m.id
        from realtime.messages m
        where m.inserted_at = probe_inserted_at
          and m.id = any(probe_ids));
    end if;

    read_allowed := array(
      select p.id = any(visible_ids)
      from unnest(probe_ids) with ordinality as p(id, n)
      order by p.n);

    write_allowed := '{}';

    foreach ext in array write_extensions loop
      begin
        insert into realtime.messages (topic, extension, inserted_at, updated_at)
        values (topic_name, ext, now() at time zone 'utc', now() at time zone 'utc');

        allowed := true;
      exception when insufficient_privilege then
        allowed := false;
      end;

      write_allowed := write_allowed || allowed;
    end loop;

    raise sqlstate 'RTA01';
  exception when sqlstate 'RTA01' then
    null;
  end;
end;
$$;


ALTER FUNCTION realtime.authorize(role_name text, topic_name text, claims text, sub text, headers text, read_extensions text[], write_extensions text[], OUT read_allowed boolean[], OUT write_allowed boolean[]) OWNER TO supabase_realtime_admin;

--
-- TOC entry 522 (class 1255 OID 17330)
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


ALTER FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) OWNER TO supabase_realtime_admin;

--
-- TOC entry 523 (class 1255 OID 17331)
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


ALTER FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) OWNER TO supabase_realtime_admin;

--
-- TOC entry 524 (class 1255 OID 17332)
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
declare
  res jsonb;
begin
  if type_::text = 'bytea' then
    return to_jsonb(val);
  end if;
  execute format('select to_jsonb(%L::'|| pg_catalog.format_type(type_, -1) || ')', val) into res;
  return res;
end
$$;


ALTER FUNCTION realtime."cast"(val text, type_ regtype) OWNER TO supabase_realtime_admin;

--
-- TOC entry 525 (class 1255 OID 17333)
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
/*
Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
*/
declare
    type_name text = pg_catalog.format_type(type_, -1);
    op_symbol text = (
        case
            when op = 'eq' then '='
            when op = 'neq' then '!='
            when op = 'lt' then '<'
            when op = 'lte' then '<='
            when op = 'gt' then '>'
            when op = 'gte' then '>='
            when op = 'in' then '= any'
            else 'UNKNOWN OP'
        end
    );
    res boolean;
begin
    execute format(
        'select %L::'|| type_name || ' ' || op_symbol
        || ' ( %L::'
        || (
            case
                when op = 'in' then type_name || '[]'
                else type_name end
        )
        || ')', val_1, val_2) into res;
    return res;
end;
$$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) OWNER TO supabase_realtime_admin;

--
-- TOC entry 526 (class 1255 OID 17334)
-- Name: check_equality_op(realtime.equality_op, regtype, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) RETURNS boolean
    LANGUAGE plpgsql STABLE
    AS $$
declare
    type_name text = pg_catalog.format_type(type_, -1);
    op_symbol text;
    res boolean;
begin
    -- IS DISTINCT FROM / IS NOT DISTINCT FROM: infix, both sides typed literals
    if op = 'isdistinct' then
        execute format(
            'select %L::%s %s %L::%s',
            val_1,
            type_name,
            case when negate then 'IS NOT DISTINCT FROM' else 'IS DISTINCT FROM' end,
            val_2,
            type_name
        ) into res;
        return res;
    end if;

    -- IS requires a keyword RHS (NULL, TRUE, FALSE, UNKNOWN), not a typed literal
    if op = 'is' then
        if val_2 not in ('null', 'true', 'false', 'unknown') then
            raise exception 'invalid value for is filter: must be null, true, false, or unknown';
        end if;
        execute format(
            'select %L::%s %s %s',
            val_1,
            type_name,
            case when negate then 'IS NOT' else 'IS' end,
            upper(val_2)
        ) into res;
        return res;
    end if;

    op_symbol = case
        when op = 'eq'    then '='
        when op = 'neq'   then '!='
        when op = 'lt'    then '<'
        when op = 'lte'   then '<='
        when op = 'gt'    then '>'
        when op = 'gte'   then '>='
        when op = 'in'    then '= any'
        when op = 'like'   then 'LIKE'
        when op = 'ilike'  then 'ILIKE'
        when op = 'match'  then '~'
        when op = 'imatch' then '~*'
        else null
    end;

    if op_symbol is null then
        raise exception 'unsupported equality operator: %', op::text;
    end if;

    execute format(
        'select %L::%s %s (%L::%s)',
        val_1,
        type_name,
        op_symbol,
        val_2,
        case when op = 'in' then type_name || '[]' else type_name end
    ) into res;

    return case when negate then not res else res end;
end;
$$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) OWNER TO supabase_realtime_admin;

--
-- TOC entry 527 (class 1255 OID 17335)
-- Name: filters_hash(realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.filters_hash(filters realtime.user_defined_filter[]) RETURNS bytea
    LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
    AS $$
  select pg_catalog.int8send(pg_catalog.hash_array_extended(filters, 0))
      || pg_catalog.int8send(pg_catalog.hash_array_extended(filters, 1))
$$;


ALTER FUNCTION realtime.filters_hash(filters realtime.user_defined_filter[]) OWNER TO supabase_realtime_admin;

--
-- TOC entry 528 (class 1255 OID 17336)
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
    select
        filters is null
        or array_length(filters, 1) is null
        or coalesce(
            count(col.name) = count(1)
            and sum(
                realtime.check_equality_op(
                    op:=f.op,
                    type_:=coalesce(col.type_oid::regtype, col.type_name::regtype),
                    val_1:=col.value #>> '{}',
                    val_2:=f.value,
                    negate:=coalesce(f.negate, false)
                )::int
            ) filter (where col.name is not null) = count(col.name),
            false
        )
    from
        unnest(filters) f
        left join unnest(columns) col
            on f.column_name = col.name;
$$;


ALTER FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) OWNER TO supabase_realtime_admin;

--
-- TOC entry 529 (class 1255 OID 17337)
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.wal2json_escape_identifier(schemaname::text)
          || '.'
          || realtime.wal2json_escape_identifier(tablename::text),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures pg_logical_slot_get_changes is called exactly once
  w2j AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         pg_logical_slot_get_changes(
           slot_name, null, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM w2j
    WHERE w2j.w2j_add_tables <> ''
  ),
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM w2j,
         realtime.apply_rls(
           wal := w2j.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE w2j.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


ALTER FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) OWNER TO supabase_realtime_admin;

--
-- TOC entry 530 (class 1255 OID 17338)
-- Name: list_changes_sync(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.list_changes_sync(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.wal2json_escape_identifier(schemaname::text)
          || '.'
          || realtime.wal2json_escape_identifier(tablename::text),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures the slot is read exactly once.
  consumed AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         realtime.settled_changes(
           slot_name, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM consumed
    WHERE consumed.w2j_add_tables <> ''
  ),
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM consumed,
         realtime.apply_rls(
           wal := consumed.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE consumed.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


ALTER FUNCTION realtime.list_changes_sync(publication name, slot_name name, max_changes integer, max_record_bytes integer) OWNER TO supabase_realtime_admin;

--
-- TOC entry 531 (class 1255 OID 17339)
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  SELECT
    realtime.wal2json_escape_identifier(nsp.nspname::text)
    || '.'
    || realtime.wal2json_escape_identifier(pc.relname::text)
  FROM pg_class pc
  JOIN pg_namespace nsp ON pc.relnamespace = nsp.oid
  WHERE pc.oid = entity
$$;


ALTER FUNCTION realtime.quote_wal2json(entity regclass) OWNER TO supabase_realtime_admin;

--
-- TOC entry 532 (class 1255 OID 17340)
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
  final_payload jsonb;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    -- Add the generated UUID as 'id' to object payloads that don't have one
    IF jsonb_typeof(payload) <> 'object' OR payload ? 'id' THEN
      final_payload := payload;
    ELSE
      final_payload := jsonb_set(payload, '{id}', to_jsonb(generated_id));
    END IF;

    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, payload, event, topic, private, extension)
    VALUES (generated_id, final_payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) OWNER TO supabase_realtime_admin;

--
-- TOC entry 533 (class 1255 OID 17341)
-- Name: send_binary(bytea, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, binary_payload, event, topic, private, extension)
    VALUES (generated_id, payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) OWNER TO supabase_realtime_admin;

--
-- TOC entry 534 (class 1255 OID 17342)
-- Name: settled_changes(name, integer, text[]); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.settled_changes(slot_name name, max_changes integer, VARIADIC opts text[]) RETURNS TABLE(lsn pg_lsn, xid xid, data text)
    LANGUAGE plpgsql
    AS $$
declare
  upto pg_lsn;
  total bigint;
  xids xid[];
  starts bigint[];
  snapshot pg_snapshot;
  running_xids xid[];
  xmax_age int;
  cut bigint;
begin
  -- Each statement in a volatile function takes its own snapshot, which is what lets the
  -- check below see a writer that was still in flight when the peek ran. Under REPEATABLE
  -- READ the snapshot never advances, so a deferred change would never be released.
  if current_setting('transaction_isolation') <> 'read committed' then
    raise exception 'realtime.settled_changes requires READ COMMITTED';
  end if;

  -- The peek and the read below cover the same WAL, so the read cannot reach a commit the
  -- check never saw.
  upto := pg_current_wal_flush_lsn();

  -- One entry per transaction, in commit order: its xid and the position of its first
  -- change. The peek uses the caller's own options, so max_changes counts exactly what the
  -- read counts. A non-transactional logical message is emitted as soon as it is decoded,
  -- tagged with the xid of whatever transaction wrote it, so it does not mark where that
  -- transaction starts.
  select coalesce(sum(g.n), 0),
         array_agg(g.x order by g.first) filter (where g.first is not null),
         array_agg(g.first order by g.first) filter (where g.first is not null)
    into total, xids, starts
    from (
      select p.xid as x, count(*) as n,
             min(p.ord) filter (where not case
               when starts_with(p.data, '{"action":"M"') then (p.data::jsonb->>'transactional')::boolean is false
               else false
             end) as first
      from pg_logical_slot_peek_changes(slot_name, upto, max_changes, variadic opts)
           with ordinality as p(lsn, xid, data, ord)
      group by p.xid
    ) g;

  -- Nothing for the caller, but the slot still has to move past what the peek covered.
  if total = 0 then
    perform pg_replication_slot_advance(slot_name, upto);
    return;
  end if;

  if xids is not null then
    -- Taken after the peek is materialized, so a writer that was still in flight during
    -- decoding is guaranteed to show up here.
    snapshot := pg_current_snapshot();

    -- A commit record reaches the WAL before the writer leaves the proc array, so a change
    -- can be decoded while its row is invisible. apply_rls would resolve a policy against a
    -- row it cannot see and authorize it for nobody, while the read consumed it regardless.
    --
    -- xip lists transactions running when the snapshot was taken. It does not cover a writer
    -- whose xid sits at or beyond xmax, which never appears there, so the horizon is checked
    -- too. age() counts backwards from the current xid and so compares correctly across
    -- wraparound.
    select coalesce(array_agg(running.x::xid), array[]::xid[])
      into running_xids
      from pg_snapshot_xip(snapshot) running(x);
    xmax_age := age(pg_snapshot_xmax(snapshot)::xid);

    select min(u.s) into cut
      from unnest(xids, starts) as u(x, s)
      where u.x = any(running_xids) or age(u.x) <= xmax_age;
  end if;

  -- The read stops right after the commit that brings its count to upto_nchanges, so the
  -- count of changes in front of the first unsettled transaction stops it just before that
  -- transaction.
  if cut is null then
    return query
      select p.* from pg_logical_slot_get_changes(slot_name, upto, max_changes, variadic opts) p;
  elsif cut > 1 then
    return query
      select p.* from pg_logical_slot_get_changes(slot_name, upto, (cut - 1)::int, variadic opts) p;
  end if;
end;
$$;


ALTER FUNCTION realtime.settled_changes(slot_name name, max_changes integer, VARIADIC opts text[]) OWNER TO supabase_realtime_admin;

--
-- TOC entry 535 (class 1255 OID 17345)
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
    col_names text[] = coalesce(
            array_agg(a.attname order by a.attnum),
            '{}'::text[]
        )
        from
            pg_catalog.pg_attribute a
        where
            a.attrelid = new.entity
            and a.attnum > 0
            and not a.attisdropped
            and pg_catalog.has_column_privilege(
                (new.claims ->> 'role'),
                a.attrelid,
                a.attnum,
                'SELECT'
            );
    filter realtime.user_defined_filter;
    col_type regtype;
    in_val jsonb;
    selected_col text;
begin
    for filter in select * from unnest(new.filters) loop
        if not filter.column_name = any(col_names) then
            raise exception 'invalid column for filter %', filter.column_name;
        end if;

        col_type = (
            select atttypid::regtype
            from pg_catalog.pg_attribute
            where attrelid = new.entity
                  and attname = filter.column_name
        );
        if col_type is null then
            raise exception 'failed to lookup type for column %', filter.column_name;
        end if;

        if filter.op = 'in'::realtime.equality_op then
            in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
            if coalesce(jsonb_array_length(in_val), 0) > 100 then
                raise exception 'too many values for `in` filter. Maximum 100';
            end if;
        elsif filter.op = 'is'::realtime.equality_op then
            -- `is` requires a keyword RHS rather than a typed literal
            if filter.value not in ('null', 'true', 'false', 'unknown') then
                raise exception 'invalid value for is filter: must be null, true, false, or unknown';
            end if;
            -- IS NULL works for any type, but IS TRUE/FALSE/UNKNOWN require a boolean
            -- operand. Reject the non-null keywords on non-boolean columns here so they
            -- don't abort apply_rls at WAL time.
            if filter.value <> 'null' and col_type <> 'boolean'::regtype then
                raise exception 'is % filter requires a boolean column, got %', filter.value, col_type::text;
            end if;
        elsif filter.op in ('like'::realtime.equality_op, 'ilike'::realtime.equality_op) then
            -- like/ilike apply the text pattern operator (~~); reject column types that
            -- have no such operator instead of failing at WAL time
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = '~~' and oprleft = col_type
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
        elsif filter.op in ('match'::realtime.equality_op, 'imatch'::realtime.equality_op) then
            -- match/imatch apply the regex operators ~ / ~*; reject column types that have
            -- no such operator (e.g. integer) instead of failing at WAL time, mirroring the
            -- like/ilike guard above.
            if not exists (
                select 1 from pg_catalog.pg_operator
                where oprname = case when filter.op = 'imatch'::realtime.equality_op then '~*' else '~' end
                  and oprleft = col_type
                  and oprright = col_type
                  and oprresult = 'boolean'::regtype
            ) then
                raise exception 'operator % requires a text-compatible column type, got %', filter.op::text, col_type::text;
            end if;
            -- validate the regex eagerly so a bad pattern is rejected here, not inside
            -- apply_rls where it would abort the WAL stream for the entity
            begin
                perform '' ~ filter.value;
            exception when others then
                raise exception 'invalid regular expression for % filter: %', filter.op::text, sqlerrm;
            end;
        else
            -- eq/neq/lt/lte/gt/gte: value must be coercable to the type
            perform realtime.cast(filter.value, col_type);
        end if;
    end loop;

    if new.selected_columns is not null then
        for selected_col in select * from unnest(new.selected_columns) loop
            if not selected_col = any(col_names) then
                raise exception 'invalid column for select %', selected_col;
            end if;
        end loop;
    end if;

    -- Apply consistent order to filters so the unique constraint can't be tricked by a
    -- different filter order. negate is part of the sort key.
    new.filters = coalesce(
        array_agg(f order by f.column_name, f.op, f.value, f.negate),
        '{}'
    ) from unnest(new.filters) f;

    -- Normalize selected_columns order so ARRAY['a','b'] and ARRAY['b','a'] are treated
    -- as the same subscription group in apply_rls. Preserve an empty array as '{}'
    -- ("primary keys only") so it stays distinct from NULL ("all columns"); array_agg
    -- over an empty set would otherwise collapse '{}' back to NULL.
    if new.selected_columns is not null then
        new.selected_columns = coalesce(
            (
                select array_agg(c order by c)
                from unnest(new.selected_columns) c
            ),
            '{}'::text[]
        );
    end if;

    return new;
end;
$$;


ALTER FUNCTION realtime.subscription_check_filters() OWNER TO supabase_realtime_admin;

--
-- TOC entry 536 (class 1255 OID 17348)
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


ALTER FUNCTION realtime.to_regrole(role_name text) OWNER TO supabase_realtime_admin;

--
-- TOC entry 537 (class 1255 OID 17349)
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


ALTER FUNCTION realtime.topic() OWNER TO supabase_realtime_admin;

--
-- TOC entry 538 (class 1255 OID 17350)
-- Name: wal2json_escape_identifier(text); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.wal2json_escape_identifier(name text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  -- Prefix `\`, `,`, `.`, and any whitespace with `\`
  SELECT regexp_replace(name, '([\\,.[:space:]])', '\\\1', 'g')
$$;


ALTER FUNCTION realtime.wal2json_escape_identifier(name text) OWNER TO supabase_realtime_admin;

--
-- TOC entry 549 (class 1255 OID 17584)
-- Name: allow_any_operation(text[]); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_any_operation(expected_operations text[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT CASE
      WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
      ELSE raw_operation
    END AS current_operation
    FROM current_operation
  )
  SELECT EXISTS (
    SELECT 1
    FROM normalized n
    CROSS JOIN LATERAL unnest(expected_operations) AS expected_operation
    WHERE expected_operation IS NOT NULL
      AND expected_operation <> ''
      AND n.current_operation = CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END
  );
$$;


ALTER FUNCTION storage.allow_any_operation(expected_operations text[]) OWNER TO supabase_storage_admin;

--
-- TOC entry 548 (class 1255 OID 17583)
-- Name: allow_only_operation(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_only_operation(expected_operation text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT
      CASE
        WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
        ELSE raw_operation
      END AS current_operation,
      CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END AS requested_operation
    FROM current_operation
  )
  SELECT CASE
    WHEN requested_operation IS NULL OR requested_operation = '' THEN FALSE
    ELSE COALESCE(current_operation = requested_operation, FALSE)
  END
  FROM normalized;
$$;


ALTER FUNCTION storage.allow_only_operation(expected_operation text) OWNER TO supabase_storage_admin;

--
-- TOC entry 543 (class 1255 OID 17460)
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


ALTER FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) OWNER TO supabase_storage_admin;

--
-- TOC entry 562 (class 1255 OID 17641)
-- Name: delete_lifecycle_objects(uuid[]); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.delete_lifecycle_objects(object_ids uuid[]) RETURNS TABLE(id uuid, is_delete_marker boolean, metadata jsonb)
    LANGUAGE plpgsql
    AS $$
DECLARE
    object_id uuid;
    deleted_row storage.objects%ROWTYPE;
    deleted_ids uuid[];
    deleted_markers boolean[];
    deleted_metadata jsonb[];
    bulk_deleted boolean := false;
BEGIN
    -- Surface pre-existing deferred violations instead of treating them as blocked rows.
    SET CONSTRAINTS ALL IMMEDIATE;
    PERFORM set_config('storage.allow_delete_query', 'true', true);

    -- One subxact keeps the subxid cache from overflowing; rows return only once it commits.
    BEGIN
        WITH deleted AS (
            DELETE FROM storage.objects AS object_row
              WHERE object_row.id = ANY(object_ids) AND object_row.archived_at IS NOT NULL
              RETURNING object_row.id, object_row.is_delete_marker, object_row.metadata
        )
        SELECT array_agg(deleted.id), array_agg(deleted.is_delete_marker), array_agg(deleted.metadata)
          INTO deleted_ids, deleted_markers, deleted_metadata
          FROM deleted;
        bulk_deleted := true;
    EXCEPTION
        WHEN OTHERS THEN
            -- User triggers may use insufficient_privilege to block a row.
            IF SQLSTATE <> '42501' AND left(SQLSTATE, 2) IN ('08', '40', '42', '53', '55', '57', '58', 'XX') THEN
                RAISE;
            END IF;
    END;
    IF bulk_deleted THEN
        RETURN QUERY SELECT * FROM unnest(deleted_ids, deleted_markers, deleted_metadata);
        RETURN;
    END IF;

    FOREACH object_id IN ARRAY object_ids LOOP
        BEGIN
            DELETE FROM storage.objects AS object_row
              WHERE object_row.id = object_id AND object_row.archived_at IS NOT NULL
              RETURNING object_row.* INTO deleted_row;
            IF FOUND THEN
                id := deleted_row.id;
                is_delete_marker := deleted_row.is_delete_marker;
                metadata := deleted_row.metadata;
                RETURN NEXT;
            END IF;
        EXCEPTION
            WHEN OTHERS THEN
                IF SQLSTATE <> '42501' AND left(SQLSTATE, 2) IN ('08', '40', '42', '53', '55', '57', '58', 'XX') THEN
                    RAISE;
                END IF;
        END;
    END LOOP;
END;
$$;


ALTER FUNCTION storage.delete_lifecycle_objects(object_ids uuid[]) OWNER TO supabase_storage_admin;

--
-- TOC entry 551 (class 1255 OID 17598)
-- Name: enforce_bucket_lifecycle_service_role(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.enforce_bucket_lifecycle_service_role() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog'
    AS $$
BEGIN
  IF current_user::text IS DISTINCT FROM TG_ARGV[0] THEN
    -- Keep this check AFTER caller RLS accepts the proposed row. The API
    -- recognizes this exact signal after rolling back its permission probe.
    RAISE EXCEPTION 'bucket control columns may only be changed by the configured storage service role'
      USING ERRCODE = 'PST01',
            SCHEMA = TG_TABLE_SCHEMA,
            TABLE = TG_TABLE_NAME,
            CONSTRAINT = TG_NAME;
  END IF;

  RETURN NULL;
END;
$$;


ALTER FUNCTION storage.enforce_bucket_lifecycle_service_role() OWNER TO supabase_storage_admin;

--
-- TOC entry 545 (class 1255 OID 17516)
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


ALTER FUNCTION storage.enforce_bucket_name_length() OWNER TO supabase_storage_admin;

--
-- TOC entry 558 (class 1255 OID 17612)
-- Name: enforce_versioning_status_transition(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.enforce_versioning_status_transition() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NEW.versioning_status = OLD.versioning_status THEN
        RETURN NEW;
    END IF;

    IF NEW.versioning_status = 'DISABLED' OR
       (OLD.versioning_status = 'DISABLED' AND NEW.versioning_status = 'SUSPENDED') THEN
        RAISE EXCEPTION 'Cannot transition bucket versioning status from % to %',
            OLD.versioning_status, NEW.versioning_status;
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION storage.enforce_versioning_status_transition() OWNER TO supabase_storage_admin;

--
-- TOC entry 541 (class 1255 OID 17435)
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE sql IMMUTABLE PARALLEL SAFE
    AS $$
    SELECT reverse(split_part(reverse((string_to_array(name, '/'))[array_length(string_to_array(name, '/'), 1)]), '.', 1))
$$;


ALTER FUNCTION storage.extension(name text) OWNER TO supabase_storage_admin;

--
-- TOC entry 540 (class 1255 OID 17434)
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE sql IMMUTABLE PARALLEL SAFE
    AS $$
    SELECT (string_to_array(name, '/'))[array_length(string_to_array(name, '/'), 1)]
$$;


ALTER FUNCTION storage.filename(name text) OWNER TO supabase_storage_admin;

--
-- TOC entry 539 (class 1255 OID 17433)
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE sql IMMUTABLE PARALLEL SAFE
    AS $$
    SELECT (string_to_array(name, '/'))[1 : array_length(string_to_array(name, '/'), 1) - 1]
$$;


ALTER FUNCTION storage.foldername(name text) OWNER TO supabase_storage_admin;

--
-- TOC entry 546 (class 1255 OID 17572)
-- Name: get_common_prefix(text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
SELECT CASE
    WHEN p_delimiter <> ''
         AND position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)) > 0
    THEN left(
        p_key,
        length(p_prefix)
            + position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1))
            + length(p_delimiter) - 1
    )
    ELSE NULL
END;
$$;


ALTER FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) OWNER TO supabase_storage_admin;

--
-- TOC entry 557 (class 1255 OID 17610)
-- Name: get_size_by_bucket(text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_size_by_bucket(noncurrent_versions text DEFAULT 'include'::text, delete_markers text DEFAULT 'include'::text) RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    -- COALESCE first: NULL NOT IN (...) evaluates to NULL (not TRUE), so a
    -- bare NOT IN check silently leaves an explicit NULL argument unreset.
    noncurrent_versions := COALESCE(noncurrent_versions, 'include');
    delete_markers := COALESCE(delete_markers, 'include');
    IF noncurrent_versions NOT IN ('exclude', 'only', 'include') THEN
        noncurrent_versions := 'include';
    END IF;
    IF delete_markers NOT IN ('exclude', 'only', 'include') THEN
        delete_markers := 'include';
    END IF;

    return query
        select sum((metadata->>'size')::bigint)::bigint as size, obj.bucket_id
        from "storage".objects as obj
        where (noncurrent_versions != 'exclude' OR obj.archived_at IS NULL)
          and (noncurrent_versions != 'only' OR obj.archived_at IS NOT NULL)
          and (delete_markers != 'exclude' OR NOT obj.is_delete_marker)
          and (delete_markers != 'only' OR obj.is_delete_marker)
        group by obj.bucket_id;
END
$$;


ALTER FUNCTION storage.get_size_by_bucket(noncurrent_versions text, delete_markers text) OWNER TO supabase_storage_admin;

--
-- TOC entry 552 (class 1255 OID 17602)
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text, raw_prefix_param text DEFAULT NULL::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE sql STABLE
    AS $_$
WITH candidates AS (
    SELECT
        upload.key AS object_key,
        CASE
            WHEN position($3 IN substring(upload.key FROM length(coalesce($7, $2)) + 1)) > 0
            THEN left(
                upload.key,
                length(coalesce($7, $2))
                    + position($3 IN substring(upload.key FROM length(coalesce($7, $2)) + 1))
                    + length($3) - 1
            )
            ELSE upload.key
        END AS result_key,
        upload.id,
        upload.created_at,
        position($3 IN substring(upload.key FROM length(coalesce($7, $2)) + 1)) > 0 AS is_common_prefix
    FROM storage.s3_multipart_uploads AS upload
    WHERE upload.bucket_id = $1
      AND upload.key COLLATE "C" LIKE $2 || '%'
), filtered AS (
    SELECT candidate.*
    FROM candidates AS candidate
    WHERE $5 = ''
       OR candidate.result_key COLLATE "C" > $5
       OR (
           candidate.result_key COLLATE "C" = $5
           AND NOT candidate.is_common_prefix
           AND $6 <> ''
           -- A completed or aborted marker repeats the remaining same-key uploads.
           AND COALESCE(
               (candidate.created_at, candidate.id COLLATE "C") > (
                   SELECT marker.created_at, marker.id COLLATE "C"
                   FROM storage.s3_multipart_uploads AS marker
                   WHERE marker.bucket_id = $1
                     AND marker.key COLLATE "C" = $5
                     AND marker.id = $6
               ),
               TRUE
           )
       )
), ranked AS (
    SELECT
        filtered.*,
        row_number() OVER (
            PARTITION BY filtered.result_key COLLATE "C"
            ORDER BY filtered.created_at, filtered.id COLLATE "C"
        ) AS prefix_rank
    FROM filtered
)
SELECT ranked.result_key, ranked.id, ranked.created_at
FROM ranked
WHERE NOT ranked.is_common_prefix OR ranked.prefix_rank = 1
ORDER BY ranked.result_key COLLATE "C", ranked.created_at, ranked.id COLLATE "C"
LIMIT $4;
$_$;


ALTER FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, next_key_token text, next_upload_token text, raw_prefix_param text) OWNER TO supabase_storage_admin;

--
-- TOC entry 553 (class 1255 OID 17603)
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text, text, text, text, timestamp with time zone, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, noncurrent_versions text DEFAULT 'exclude'::text, delete_markers text DEFAULT 'exclude'::text, next_token_archived_at timestamp with time zone DEFAULT NULL::timestamp with time zone, next_token_version text DEFAULT ''::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, version text, archived_at timestamp with time zone, is_delete_marker boolean, is_versioned boolean)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;

    -- Configuration
    v_is_asc BOOLEAN;
    v_prefix TEXT;
    v_start TEXT;
    v_start_relative TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;
    v_version_filter TEXT;

    -- true when noncurrent_versions can return >1 row per name; keeps them
    -- ordered most-recent-first and lets pagination resume mid-key
    v_multi_row BOOLEAN;
    v_name_order TEXT;
    v_exact_range_predicate TEXT;
    v_strict_range_predicate TEXT;
    v_inclusive_range_predicate TEXT;

    -- Seek state for the current name. archived_at is normalized to JavaScript's
    -- millisecond precision and version breaks ties within the same millisecond.
    -- Current rows use 'infinity'; NULL means no tiebreak has been established.
    v_next_seek TEXT;
    v_next_seek_at TIMESTAMPTZ;
    v_next_seek_version TEXT;
    v_next_seek_strict BOOLEAN := false;
    v_cursor_is_folder BOOLEAN;
    v_count INT := 0;
    v_previous_seek TEXT;
    v_previous_seek_at TIMESTAMPTZ;
    v_previous_seek_version TEXT;
    v_previous_count INT;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;
    v_batch_query_strict TEXT;
    v_delete_marker_peek_query TEXT;
    v_delete_marker_peek_query_strict TEXT;

BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_is_asc := lower(coalesce(sort_order, 'asc')) = 'asc';
    v_prefix := coalesce(prefix_param, '');
    v_start := CASE WHEN coalesce(next_token, '') <> '' THEN next_token ELSE coalesce(start_after, '') END;
    v_file_batch_size := LEAST(GREATEST(max_keys * 2, 100), 1000);
    v_next_seek_at := NULL;
    v_next_seek_version := '';

    -- COALESCE first: NULL NOT IN (...) evaluates to NULL (not TRUE), so a
    -- bare NOT IN check silently leaves an explicit NULL argument unreset.
    noncurrent_versions := COALESCE(noncurrent_versions, 'exclude');
    delete_markers := COALESCE(delete_markers, 'exclude');
    IF noncurrent_versions NOT IN ('exclude', 'only', 'include') THEN
        noncurrent_versions := 'exclude';
    END IF;
    IF delete_markers NOT IN ('exclude', 'only', 'include') THEN
        delete_markers := 'exclude';
    END IF;

    v_multi_row := noncurrent_versions IN ('only', 'include');
    v_name_order := CASE WHEN v_is_asc THEN 'ASC' ELSE 'DESC' END;

    v_version_filter := '';
    IF noncurrent_versions = 'exclude' THEN
        v_version_filter := v_version_filter || ' AND o.archived_at IS NULL';
    ELSIF noncurrent_versions = 'only' THEN
        v_version_filter := v_version_filter || ' AND o.archived_at IS NOT NULL';
    END IF;
    IF delete_markers = 'exclude' THEN
        v_version_filter := v_version_filter || ' AND NOT o.is_delete_marker';
    ELSIF delete_markers = 'only' THEN
        v_version_filter := v_version_filter || ' AND o.is_delete_marker';
    END IF;

    -- Calculate upper bound for prefix filtering (bytewise, using COLLATE "C")
    IF v_prefix = '' THEN
        v_upper_bound := NULL;
    ELSE
        v_upper_bound := left(v_prefix, -1) || chr(ascii(right(v_prefix, 1)) + 1);
    END IF;

    -- Keep caller-provided cursors inside the requested prefix range.
    IF v_start <> '' AND v_upper_bound IS NOT NULL THEN
        IF v_is_asc THEN
            IF v_start COLLATE "C" < v_prefix COLLATE "C" THEN
                v_start := '';
            ELSIF v_start COLLATE "C" >= v_upper_bound COLLATE "C" THEN
                RETURN;
            END IF;
        ELSE
            IF v_start COLLATE "C" < v_prefix COLLATE "C" THEN
                RETURN;
            ELSIF v_start COLLATE "C" >= v_upper_bound COLLATE "C" THEN
                v_start := '';
            END IF;
        END IF;
    END IF;

    v_start_relative := substring(v_start FROM length(v_prefix) + 1);

    -- Direction affects only the indexed name range and its ordering. Cursor
    -- state transitions and within-key version ordering stay shared.
    IF v_is_asc THEN
        v_exact_range_predicate := 'TRUE';
        v_strict_range_predicate := 'o.name COLLATE "C" > $2';
        v_inclusive_range_predicate := 'o.name COLLATE "C" >= $2';
        IF v_upper_bound IS NOT NULL THEN
            v_exact_range_predicate := 'o.name COLLATE "C" < $3';
            v_strict_range_predicate := v_strict_range_predicate || ' AND o.name COLLATE "C" < $3';
            v_inclusive_range_predicate := v_inclusive_range_predicate || ' AND o.name COLLATE "C" < $3';
        END IF;
    ELSE
        v_exact_range_predicate := 'TRUE';
        v_strict_range_predicate := 'o.name COLLATE "C" < $2';
        v_inclusive_range_predicate := 'o.name COLLATE "C" < $2';
        IF v_prefix <> '' THEN
            v_exact_range_predicate := 'o.name COLLATE "C" >= $3';
            v_strict_range_predicate := v_strict_range_predicate || ' AND o.name COLLATE "C" >= $3';
            v_inclusive_range_predicate := v_inclusive_range_predicate || ' AND o.name COLLATE "C" >= $3';
        END IF;
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    -- The multi-row order matches the externally serialized cursor exactly:
    -- archived_at at millisecond precision, then version as the final tiebreak.
    --
    -- When v_multi_row, the seek is a keyset tuple comparison ("name > $2 OR
    -- (name = $2 AND tiebreak)") - Postgres won't split that OR into indexable
    -- form (confirmed even with fully literal values), so as one WHERE clause
    -- it forces a full bucket scan filtered row-by-row. Splitting it into two
    -- independently-indexable branches (exact name match with the tiebreak
    -- filter, vs. strictly-past names) combined with UNION ALL lets each
    -- branch keep name as a real index condition; the outer ORDER BY/LIMIT
    -- re-merges them into the same page the single query used to produce.
    IF v_multi_row THEN
        v_batch_query := format(
            $sql$
            SELECT *
            FROM (
                (
                    SELECT o.name, o.id, o.updated_at, o.created_at,
                           o.last_accessed_at, o.metadata, o.version,
                           o.archived_at, o.is_delete_marker, o.is_versioned
                    FROM storage.objects o
                    WHERE o.bucket_id = $1
                      AND o.name COLLATE "C" = $2
                      AND %s
                      AND NOT $7::boolean
                      AND (
                          $5::timestamptz IS NULL
                          OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < $5
                          OR (
                              COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = $5
                              AND COALESCE(o.version, '') > $6
                          )
                      )
                      %s
                    ORDER BY
                        COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC,
                        COALESCE(o.version, '') ASC
                    LIMIT $4
                )
                UNION ALL
                (
                    SELECT o.name, o.id, o.updated_at, o.created_at,
                           o.last_accessed_at, o.metadata, o.version,
                           o.archived_at, o.is_delete_marker, o.is_versioned
                    FROM storage.objects o
                    WHERE o.bucket_id = $1
                      AND %s
                      %s
                    ORDER BY
                        o.name COLLATE "C" %s,
                        COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC,
                        COALESCE(o.version, '') ASC
                    LIMIT $4
                )
            ) sub
            ORDER BY
                sub.name COLLATE "C" %s,
                COALESCE(date_trunc('milliseconds', sub.archived_at), 'infinity'::timestamptz) DESC,
                COALESCE(sub.version, '') ASC
            LIMIT $4
            $sql$,
            v_exact_range_predicate,
            v_version_filter,
            v_strict_range_predicate,
            v_version_filter,
            v_name_order,
            v_name_order
        );
    ELSE
        v_batch_query := format(
            $sql$
            SELECT o.name, o.id, o.updated_at, o.created_at,
                   o.last_accessed_at, o.metadata, o.version,
                   o.archived_at, o.is_delete_marker, o.is_versioned
            FROM storage.objects o
            WHERE o.bucket_id = $1
              AND %s
              %s
            ORDER BY o.name COLLATE "C" %s, o.archived_at DESC
            LIMIT $4
            $sql$,
            v_inclusive_range_predicate,
            v_version_filter,
            v_name_order
        );

        -- Strict counterpart of the query above: used once the single-row
        -- ASC batch advance (below) has left v_next_seek pointing at the
        -- last row already emitted, so an inclusive predicate would
        -- re-match it forever. Only single-row mode ever sets strict mode,
        -- so this variant is never needed when v_multi_row.
        v_batch_query_strict := format(
            $sql$
            SELECT o.name, o.id, o.updated_at, o.created_at,
                   o.last_accessed_at, o.metadata, o.version,
                   o.archived_at, o.is_delete_marker, o.is_versioned
            FROM storage.objects o
            WHERE o.bucket_id = $1
              AND %s
              %s
            ORDER BY o.name COLLATE "C" %s, o.archived_at DESC
            LIMIT $4
            $sql$,
            v_strict_range_predicate,
            v_version_filter,
            v_name_order
        );
    END IF;

    -- The static peek predicates cannot use the partial delete-marker index
    -- once PL/pgSQL switches to a generic plan because whether
    -- is_delete_marker is required remains parameter-dependent. Reuse the
    -- already-specialized batch query with a one-row limit for this sparse
    -- filter so the plan sees a literal `o.is_delete_marker` predicate.
    IF delete_markers = 'only' THEN
        v_delete_marker_peek_query :=
            'SELECT marker_page.name FROM (' || v_batch_query || ') marker_page LIMIT 1';
        IF NOT v_multi_row THEN
            v_delete_marker_peek_query_strict :=
                'SELECT marker_page.name FROM (' || v_batch_query_strict || ') marker_page LIMIT 1';
        END IF;
    END IF;

    -- ========================================================================
    -- SEEK INITIALIZATION: Determine starting position
    -- ========================================================================
    IF v_start = '' THEN
        IF v_is_asc THEN
            v_next_seek := v_prefix;
        ELSE
            -- DESC without cursor performs one specialized initial seek so
            -- partial current-version and delete-marker indexes remain available.
            EXECUTE format(
                'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1%s%s ORDER BY o.name COLLATE "C" DESC LIMIT 1',
                CASE WHEN v_upper_bound IS NOT NULL
                    THEN ' AND o.name COLLATE "C" >= $2 AND o.name COLLATE "C" < $3'
                    ELSE ''
                END,
                v_version_filter
            )
            INTO v_next_seek
            USING _bucket_id, v_prefix, v_upper_bound;

            IF v_next_seek IS NOT NULL THEN
                v_next_seek := v_next_seek || delimiter_param;
            ELSE
                RETURN;
            END IF;
        END IF;
    ELSE
        -- Folder continuation tokens retain their trailing delimiter. A
        -- delimiter-less startAfter is always a literal key boundary.
        v_cursor_is_folder := delimiter_param <> ''
            AND v_start_relative <> ''
            AND right(v_start_relative, length(delimiter_param)) = delimiter_param;

        IF v_cursor_is_folder THEN
            v_next_seek := CASE
                WHEN right(v_start, length(delimiter_param)) = delimiter_param
                    THEN v_start
                ELSE v_start || delimiter_param
            END;
            IF v_is_asc THEN
                v_next_seek := left(v_next_seek, -1)
                    || chr(ascii(right(v_next_seek, 1)) + 1);
            END IF;
            v_next_seek_strict := NOT v_is_asc;
        ELSE
            -- leaf object: when v_multi_row, stay on v_start with the
            -- caller-supplied tiebreak so a page boundary mid-key resumes
            -- that key's remaining rows instead of skipping them. Truncate
            -- to milliseconds like every other v_next_seek_at assignment -
            -- harmless today since object.ts's cursor always round-trips
            -- through JS Date first, but this shouldn't rely on that.
            IF v_multi_row THEN
                v_next_seek := v_start;
                v_next_seek_at := date_trunc('milliseconds', next_token_archived_at);
                v_next_seek_version := coalesce(next_token_version, '');
                v_next_seek_strict := coalesce(next_token, '') = '';
            ELSIF v_is_asc THEN
                v_next_seek := v_start;
                v_next_seek_strict := true;
            ELSE
                v_next_seek := v_start;
            END IF;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= max_keys;

        v_previous_seek := v_next_seek;
        v_previous_seek_at := v_next_seek_at;
        v_previous_seek_version := v_next_seek_version;
        v_previous_count := v_count;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        -- v_multi_row is branched here (rather than folded into the WHERE
        -- clause as a bound parameter) so each concrete query keeps an
        -- unconditional seek predicate - once PL/pgSQL switches to its
        -- cached generic plan (after 5 calls), a parameter-gated
        -- "(NOT v_multi_row AND name >= $x) OR (v_multi_row AND ...)"
        -- predicate stops the planner from using name as an index
        -- condition at all, degrading every subsequent peek to a full
        -- index scan filtered row-by-row instead of a bounded range scan.
        -- v_multi_row's seek predicate is a keyset tuple comparison
        -- ("name > x OR (name = x AND tiebreak)") - Postgres does not
        -- split this OR into indexable form even with fully literal
        -- values, so it falls back to a full scan filtered row-by-row.
        -- Splitting it into two independently-indexable branches (exact
        -- name match with the tiebreak filter, vs. strictly-past name)
        -- combined with UNION ALL lets each branch keep name as a real
        -- index condition; the outer ORDER BY/LIMIT picks whichever of
        -- the (at most 2) rows sorts first.
        IF delete_markers = 'only' THEN
            EXECUTE CASE WHEN v_next_seek_strict AND NOT v_multi_row
                THEN v_delete_marker_peek_query_strict
                ELSE v_delete_marker_peek_query
            END
                INTO v_peek_name
                USING _bucket_id, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END,
                    1, v_next_seek_at, v_next_seek_version, v_next_seek_strict;
        ELSIF v_multi_row THEN
            IF v_is_asc THEN
                IF v_upper_bound IS NOT NULL THEN
                    SELECT sub.name INTO v_peek_name FROM (
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" = v_next_seek
                           AND o.name COLLATE "C" < v_upper_bound
                           AND NOT v_next_seek_strict
                           AND (v_next_seek_at IS NULL
                                OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < v_next_seek_at
                                OR (COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = v_next_seek_at
                                    AND COALESCE(o.version, '') > v_next_seek_version))
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC, COALESCE(o.version, '') ASC LIMIT 1)
                        UNION ALL
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" > v_next_seek AND o.name COLLATE "C" < v_upper_bound
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY o.name COLLATE "C" ASC LIMIT 1)
                    ) sub ORDER BY sub.name COLLATE "C" ASC LIMIT 1;
                ELSE
                    SELECT sub.name INTO v_peek_name FROM (
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" = v_next_seek
                           AND NOT v_next_seek_strict
                           AND (v_next_seek_at IS NULL
                                OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < v_next_seek_at
                                OR (COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = v_next_seek_at
                                    AND COALESCE(o.version, '') > v_next_seek_version))
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC, COALESCE(o.version, '') ASC LIMIT 1)
                        UNION ALL
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" > v_next_seek
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY o.name COLLATE "C" ASC LIMIT 1)
                    ) sub ORDER BY sub.name COLLATE "C" ASC LIMIT 1;
                END IF;
            ELSE
                IF v_upper_bound IS NOT NULL THEN
                    SELECT sub.name INTO v_peek_name FROM (
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" = v_next_seek
                           AND o.name COLLATE "C" >= v_prefix
                           AND NOT v_next_seek_strict
                           AND (v_next_seek_at IS NULL
                                OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < v_next_seek_at
                                OR (COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = v_next_seek_at
                                    AND COALESCE(o.version, '') > v_next_seek_version))
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC, COALESCE(o.version, '') ASC LIMIT 1)
                        UNION ALL
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY o.name COLLATE "C" DESC LIMIT 1)
                    ) sub ORDER BY sub.name COLLATE "C" DESC LIMIT 1;
                ELSE
                    SELECT sub.name INTO v_peek_name FROM (
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" = v_next_seek
                           AND NOT v_next_seek_strict
                           AND (v_next_seek_at IS NULL
                                OR COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) < v_next_seek_at
                                OR (COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) = v_next_seek_at
                                    AND COALESCE(o.version, '') > v_next_seek_version))
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY COALESCE(date_trunc('milliseconds', o.archived_at), 'infinity'::timestamptz) DESC, COALESCE(o.version, '') ASC LIMIT 1)
                        UNION ALL
                        (SELECT o.name FROM storage.objects o
                         WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek
                           AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                           AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                           AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                           AND (delete_markers != 'only' OR o.is_delete_marker)
                         ORDER BY o.name COLLATE "C" DESC LIMIT 1)
                    ) sub ORDER BY sub.name COLLATE "C" DESC LIMIT 1;
                END IF;
            END IF;
        ELSE
            -- Single-row mode is always noncurrent_versions='exclude'. Keep
            -- this predicate literal so generic plans use the current index.
            IF v_is_asc THEN
                IF v_next_seek_strict AND v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" > v_next_seek
                      AND o.name COLLATE "C" < v_upper_bound
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" ASC LIMIT 1;
                ELSIF v_next_seek_strict THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" > v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" ASC LIMIT 1;
                ELSIF v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" >= v_next_seek
                      AND o.name COLLATE "C" < v_upper_bound
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" ASC LIMIT 1;
                ELSE
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" >= v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" ASC LIMIT 1;
                END IF;
            ELSE
                IF v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" < v_next_seek
                      AND o.name COLLATE "C" >= v_prefix
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" DESC LIMIT 1;
                ELSE
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = _bucket_id
                      AND o.name COLLATE "C" < v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                      AND (delete_markers != 'only' OR o.is_delete_marker)
                    ORDER BY o.name COLLATE "C" DESC LIMIT 1;
                END IF;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(v_peek_name, v_prefix, delimiter_param);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Emit and skip to next folder (no heap access needed)
            name := v_common_prefix;
            id := NULL;
            updated_at := NULL;
            created_at := NULL;
            last_accessed_at := NULL;
            metadata := NULL;
            version := NULL;
            archived_at := NULL;
            is_delete_marker := NULL;
            is_versioned := NULL;
            RETURN NEXT;
            v_count := v_count + 1;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := left(v_common_prefix, -1)
                    || chr(ascii(right(v_common_prefix, 1)) + 1);
            ELSE
                v_next_seek := v_common_prefix;
            END IF;
            v_next_seek_at := NULL;
            v_next_seek_version := '';
            v_next_seek_strict := NOT v_is_asc;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE CASE WHEN v_next_seek_strict AND NOT v_multi_row THEN v_batch_query_strict ELSE v_batch_query END
                USING _bucket_id, v_next_seek,
                CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END, v_file_batch_size, v_next_seek_at, v_next_seek_version,
                v_next_seek_strict
            LOOP
                v_common_prefix := storage.get_common_prefix(v_current.name, v_prefix, delimiter_param);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it. Reset
                    -- strict mode too it may have been set by an earlier
                    -- row in this same batch (see the single-row ASC advance
                    -- below), and v_next_seek here is the folder-triggering
                    -- row's own name, which the next peek must find inclusively.
                    v_next_seek := CASE
                        WHEN v_is_asc THEN v_current.name
                        ELSE v_current.name || delimiter_param
                    END;
                    v_next_seek_at := NULL;
                    v_next_seek_version := '';
                    v_next_seek_strict := false;
                    EXIT;
                END IF;

                -- Emit file
                name := v_current.name;
                id := v_current.id;
                updated_at := v_current.updated_at;
                created_at := v_current.created_at;
                last_accessed_at := v_current.last_accessed_at;
                metadata := v_current.metadata;
                version := v_current.version;
                archived_at := v_current.archived_at;
                is_delete_marker := v_current.is_delete_marker;
                is_versioned := v_current.is_versioned;
                RETURN NEXT;
                v_count := v_count + 1;

                -- when v_multi_row, stay on this name and record its
                -- archived_at as the new tiebreak so remaining rows for the
                -- same key are picked up before moving to the next name
                IF v_multi_row THEN
                    v_next_seek := v_current.name;
                    v_next_seek_at := COALESCE(date_trunc('milliseconds', v_current.archived_at), 'infinity'::timestamptz);
                    v_next_seek_version := COALESCE(v_current.version, '');
                    v_next_seek_strict := false;
                ELSIF v_is_asc THEN
                    -- Appending the delimiter as a fake lexical successor
                    -- would skip a real key like `name || '!'` (or any
                    -- character sorting below the delimiter), which sorts
                    -- between `name` and `name || delimiter`. Track the real
                    -- name and mark the next comparison strict instead.
                    v_next_seek := v_current.name;
                    v_next_seek_strict := true;
                ELSE
                    v_next_seek := v_current.name;
                END IF;

                EXIT WHEN v_count >= max_keys;
            END LOOP;
        END IF;

        IF v_count = v_previous_count
           AND v_next_seek IS NOT DISTINCT FROM v_previous_seek
           AND v_next_seek_at IS NOT DISTINCT FROM v_previous_seek_at
           AND v_next_seek_version IS NOT DISTINCT FROM v_previous_seek_version THEN
            RAISE EXCEPTION 'storage.list_objects_with_delimiter made no progress at seek (%, %, %)',
                v_next_seek, v_next_seek_at, v_next_seek_version;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer, start_after text, next_token text, sort_order text, noncurrent_versions text, delete_markers text, next_token_archived_at timestamp with time zone, next_token_version text) OWNER TO supabase_storage_admin;

--
-- TOC entry 544 (class 1255 OID 17515)
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


ALTER FUNCTION storage.operation() OWNER TO supabase_storage_admin;

--
-- TOC entry 559 (class 1255 OID 17635)
-- Name: protect_active_lifecycle_states(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.protect_active_lifecycle_states() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM storage.bucket_lifecycle_states
        WHERE bucket_id = OLD.id
          AND NOT (
              continuation IS NULL
              OR (continuation @> '{"continuationVersion": 1}' AND continuation #> '{batch,inFlight}' IS NULL)
          )
    ) THEN
        RAISE EXCEPTION 'update or delete on table "buckets" violates foreign key constraint "bucket_lifecycle_states_bucket_id_fkey" on table "bucket_lifecycle_states"'
            USING ERRCODE = 'foreign_key_violation',
                  DETAIL = format('Key (id)=(%s) is still referenced from table "bucket_lifecycle_states".', OLD.id),
                  SCHEMA = 'storage',
                  TABLE = 'bucket_lifecycle_states',
                  CONSTRAINT = 'bucket_lifecycle_states_bucket_id_fkey';
    END IF;
    RETURN OLD;
END;
$$;


ALTER FUNCTION storage.protect_active_lifecycle_states() OWNER TO supabase_storage_admin;

--
-- TOC entry 550 (class 1255 OID 17597)
-- Name: protect_bucket_control_columns(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.protect_bucket_control_columns() RETURNS trigger
    LANGUAGE plpgsql
    SET search_path TO 'pg_catalog'
    AS $$
DECLARE
  configuration_changed boolean;
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW.lifecycle_configuration IS NOT NULL
       OR NEW.lifecycle_configuration_generation IS NOT NULL THEN
      IF NOT pg_has_role(current_user, TG_ARGV[0], 'MEMBER') THEN
        RAISE EXCEPTION 'only members of the configured storage service role may insert lifecycle policy state'
          USING ERRCODE = '42501',
                HINT = format(
                  'Insert with both lifecycle columns NULL and configure lifecycle through the Storage API afterward, or insert as a member of %I.',
                  TG_ARGV[0]
                );
      END IF;
    END IF;

    RETURN NEW;
  END IF;

  configuration_changed =
    OLD.lifecycle_configuration IS DISTINCT FROM NEW.lifecycle_configuration
    OR OLD.lifecycle_configuration_generation IS DISTINCT FROM NEW.lifecycle_configuration_generation;

  IF NOT configuration_changed THEN
    RETURN NEW;
  END IF;

  IF NEW.type IS DISTINCT FROM 'STANDARD' THEN
    RAISE EXCEPTION 'bucket versioning and lifecycle controls require a Standard bucket'
      USING ERRCODE = '0A000';
  END IF;

  IF NEW.lifecycle_configuration IS NULL
     AND NEW.lifecycle_configuration_generation IS NULL THEN
    RETURN NEW;
  END IF;

  IF NEW.lifecycle_configuration IS NULL
     OR NEW.lifecycle_configuration_generation IS NULL
     OR OLD.lifecycle_configuration IS NOT DISTINCT FROM NEW.lifecycle_configuration
     OR OLD.lifecycle_configuration_generation IS NOT DISTINCT FROM NEW.lifecycle_configuration_generation THEN
    RAISE EXCEPTION 'a changed lifecycle policy requires a new non-null generation'
      USING ERRCODE = '22023';
  END IF;

  RETURN NEW;
END;
$$;


ALTER FUNCTION storage.protect_bucket_control_columns() OWNER TO supabase_storage_admin;

--
-- TOC entry 547 (class 1255 OID 17579)
-- Name: protect_delete(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.protect_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Check if storage.allow_delete_query is set to 'true'
    IF COALESCE(current_setting('storage.allow_delete_query', true), 'false') != 'true' THEN
        RAISE EXCEPTION 'Direct deletion from storage tables is not allowed. Use the Storage API instead.'
            USING HINT = 'This prevents accidental data loss from orphaned objects.',
                  ERRCODE = '42501';
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION storage.protect_delete() OWNER TO supabase_storage_admin;

--
-- TOC entry 560 (class 1255 OID 17637)
-- Name: reconcile_lifecycle_state(text, boolean); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.reconcile_lifecycle_state(target_bucket_id text, policy_changed boolean) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
DECLARE
    bucket storage.buckets%ROWTYPE;
    active boolean;
    idle boolean;
    state_generation uuid;
BEGIN
    SELECT * INTO bucket FROM storage.buckets WHERE id = target_bucket_id FOR NO KEY UPDATE;
    IF NOT FOUND THEN
        RETURN;
    END IF;

    SELECT continuation IS NULL OR (
               continuation @> '{"continuationVersion": 1}'
               AND continuation #> '{batch,inFlight}' IS NULL
           ), generation
    INTO idle, state_generation
    FROM storage.bucket_lifecycle_states
    WHERE bucket_id = target_bucket_id
    FOR UPDATE;

    IF bucket.lifecycle_configuration IS NULL THEN
        DELETE FROM storage.bucket_lifecycle_states
        WHERE bucket_id = target_bucket_id
          AND idle IS TRUE;

        UPDATE storage.bucket_lifecycle_states
        SET next_run_at = clock_timestamp(), updated_at = clock_timestamp()
        WHERE bucket_id = target_bucket_id
          AND idle IS NOT TRUE;
        RETURN;
    END IF;

    active := bucket.versioning_status <> 'DISABLED'
        AND bucket.lifecycle_configuration @> '{"rules":[{"status":"Enabled"}]}'::jsonb;

    -- The state row records the generation it was reconciled with so callers need not detect
    -- policy changes. Rows without a recorded generation keep their work.
    policy_changed := policy_changed OR (
        state_generation IS NOT NULL AND state_generation <> bucket.lifecycle_configuration_generation
    );

    INSERT INTO storage.bucket_lifecycle_states AS state (bucket_id, generation, next_run_at)
    VALUES (bucket.id, bucket.lifecycle_configuration_generation, CASE WHEN active THEN clock_timestamp() END)
    ON CONFLICT (bucket_id) DO UPDATE
    SET next_run_at = CASE
            WHEN policy_changed THEN
                CASE WHEN active OR idle IS NOT TRUE THEN clock_timestamp() END
            ELSE EXCLUDED.next_run_at
        END,
        generation = EXCLUDED.generation,
        claim_id = CASE WHEN policy_changed AND idle IS TRUE
                        THEN NULL ELSE state.claim_id END,
        claim_until = CASE WHEN policy_changed AND idle IS TRUE
                           THEN NULL ELSE state.claim_until END,
        continuation = CASE WHEN policy_changed AND idle IS TRUE
                            THEN NULL ELSE state.continuation END,
        failure_count = CASE WHEN policy_changed AND idle IS TRUE
                             THEN 0 ELSE state.failure_count END,
        last_error = CASE WHEN policy_changed AND idle IS TRUE
                          THEN NULL ELSE state.last_error END,
        updated_at = clock_timestamp()
    WHERE policy_changed OR (state.next_run_at IS NULL AND EXCLUDED.next_run_at IS NOT NULL);
END;
$$;


ALTER FUNCTION storage.reconcile_lifecycle_state(target_bucket_id text, policy_changed boolean) OWNER TO supabase_storage_admin;

--
-- TOC entry 554 (class 1255 OID 17605)
-- Name: search(text, text, integer, integer, integer, text, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text, noncurrent_versions text DEFAULT 'exclude'::text, delete_markers text DEFAULT 'exclude'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb, version text, archived_at timestamp with time zone, is_delete_marker boolean, is_versioned boolean)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;
    v_delimiter CONSTANT TEXT := '/';

    -- Configuration
    v_limit INT;
    v_prefix TEXT;
    v_prefix_lower TEXT;
    v_prefix_len INT;
    v_prefix_start INT;
    v_combined_levels INT;
    v_is_asc BOOLEAN;
    v_order_by TEXT;
    v_sort_order TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;
    v_version_filter TEXT;
    v_multi_row BOOLEAN;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;
    v_delete_marker_peek_query TEXT;
    v_delete_marker_peek_query_strict TEXT;

    -- Seek state
    v_next_seek TEXT;
    v_next_seek_at TIMESTAMPTZ;
    v_next_seek_version TEXT;
    v_next_seek_strict BOOLEAN := false;
    v_count INT := 0;
    v_skipped INT := 0;
    v_previous_seek TEXT;
    v_previous_seek_at TIMESTAMPTZ;
    v_previous_seek_version TEXT;
    v_previous_count INT;
    v_previous_skipped INT;
BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_limit := LEAST(coalesce(limits, 100), 1500);
    v_prefix := coalesce(prefix, '') || coalesce(search, '');
    v_prefix_lower := lower(v_prefix);
    v_prefix_len := length(coalesce(prefix, ''));
    v_prefix_start := coalesce(array_length(string_to_array(coalesce(prefix, ''), v_delimiter), 1), 1);
    v_combined_levels := coalesce(array_length(string_to_array(v_prefix, v_delimiter), 1), 1);
    v_is_asc := lower(coalesce(sortorder, 'asc')) = 'asc';
    v_file_batch_size := LEAST(GREATEST(v_limit * 2, 100), 1000);
    v_next_seek_at := NULL;
    v_next_seek_version := '';

    -- COALESCE first: NULL NOT IN (...) evaluates to NULL (not TRUE), so a
    -- bare NOT IN check silently leaves an explicit NULL argument unreset.
    noncurrent_versions := COALESCE(noncurrent_versions, 'exclude');
    delete_markers := COALESCE(delete_markers, 'exclude');
    IF noncurrent_versions NOT IN ('exclude', 'only', 'include') THEN
        noncurrent_versions := 'exclude';
    END IF;
    IF delete_markers NOT IN ('exclude', 'only', 'include') THEN
        delete_markers := 'exclude';
    END IF;

    v_multi_row := noncurrent_versions IN ('only', 'include');

    v_version_filter := '';
    IF noncurrent_versions = 'exclude' THEN
        v_version_filter := v_version_filter || ' AND o.archived_at IS NULL';
    ELSIF noncurrent_versions = 'only' THEN
        v_version_filter := v_version_filter || ' AND o.archived_at IS NOT NULL';
    END IF;
    IF delete_markers = 'exclude' THEN
        v_version_filter := v_version_filter || ' AND NOT o.is_delete_marker';
    ELSIF delete_markers = 'only' THEN
        v_version_filter := v_version_filter || ' AND o.is_delete_marker';
    END IF;

    -- Validate sort column
    CASE lower(coalesce(sortcolumn, 'name'))
        WHEN 'name' THEN v_order_by := 'name';
        WHEN 'updated_at' THEN v_order_by := 'updated_at';
        WHEN 'created_at' THEN v_order_by := 'created_at';
        WHEN 'last_accessed_at' THEN v_order_by := 'last_accessed_at';
        ELSE v_order_by := 'name';
    END CASE;

    v_sort_order := CASE WHEN v_is_asc THEN 'asc' ELSE 'desc' END;

    -- ========================================================================
    -- NON-NAME SORTING: Use path_tokens approach
    -- ========================================================================
    IF v_order_by != 'name' THEN
        RETURN QUERY EXECUTE format(
            $sql$
            WITH folders AS (
                SELECT array_to_string(path_tokens[$1:$2], '/') AS folder
                FROM storage.objects
                WHERE objects.name ILIKE $3 || '%%'
                  AND bucket_id = $4
                  AND array_length(objects.path_tokens, 1) <> $2
                  AND ($7 != 'exclude' OR objects.archived_at IS NULL)
                  AND ($7 != 'only' OR objects.archived_at IS NOT NULL)
                  AND ($8 != 'exclude' OR NOT objects.is_delete_marker)
                  AND ($8 != 'only' OR objects.is_delete_marker)
                GROUP BY folder
                ORDER BY folder %s
            )
            (SELECT folder AS "name",
                   NULL::uuid AS id,
                   NULL::timestamptz AS updated_at,
                   NULL::timestamptz AS created_at,
                   NULL::timestamptz AS last_accessed_at,
                   NULL::jsonb AS metadata,
                   NULL::text AS version,
                   NULL::timestamptz AS archived_at,
                   NULL::boolean AS is_delete_marker,
                   NULL::boolean AS is_versioned FROM folders)
            UNION ALL
            (SELECT array_to_string(path_tokens[$1:$2], '/') AS "name",
                   id, updated_at, created_at, last_accessed_at, metadata,
                   version, archived_at, is_delete_marker, is_versioned
             FROM storage.objects
             WHERE objects.name ILIKE $3 || '%%'
               AND bucket_id = $4
               AND array_length(objects.path_tokens, 1) = $2
               AND ($7 != 'exclude' OR objects.archived_at IS NULL)
               AND ($7 != 'only' OR objects.archived_at IS NOT NULL)
               AND ($8 != 'exclude' OR NOT objects.is_delete_marker)
               AND ($8 != 'only' OR objects.is_delete_marker)
             -- name, then version, as tiebreaks so two versions of the same
             -- key tying on the sort column still sort deterministically
             ORDER BY %I %s, name COLLATE "C" %s, COALESCE(version, '') %s)
            LIMIT $5 OFFSET $6
            $sql$, v_sort_order, v_order_by, v_sort_order, v_sort_order, v_sort_order
        ) USING v_prefix_start, v_combined_levels, v_prefix, bucketname, v_limit, offsets, noncurrent_versions, delete_markers;
        RETURN;
    END IF;

    -- ========================================================================
    -- NAME SORTING: Hybrid skip-scan with batch optimization
    -- ========================================================================

    -- Calculate upper bound for prefix filtering
    IF v_prefix_lower = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix_lower, 1) = v_delimiter THEN
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(v_delimiter) + 1);
    ELSE
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(right(v_prefix_lower, 1)) + 1);
    END IF;

    -- Build a resume-safe batch query. The exact-name branch returns remaining
    -- versions after the current (archived_at, version) boundary; the strict
    -- name branch returns subsequent keys. UNION ALL keeps both predicates
    -- independently indexable.
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT * FROM (' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" = $2 AND ($5::timestamptz IS NULL OR COALESCE(o.archived_at, ''infinity''::timestamptz) < $5 OR (COALESCE(o.archived_at, ''infinity''::timestamptz) = $5 AND COALESCE(o.version, '''') > $6))' ||
                v_version_filter || ' ORDER BY COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4) UNION ALL ' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" > $2 AND lower(o.name) COLLATE "C" < $3' || v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" ASC, COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4)' ||
                ') sub ORDER BY lower(sub.name) COLLATE "C" ASC, COALESCE(sub.archived_at, ''infinity''::timestamptz) DESC, COALESCE(sub.version, '''') ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT * FROM (' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" = $2 AND ($5::timestamptz IS NULL OR COALESCE(o.archived_at, ''infinity''::timestamptz) < $5 OR (COALESCE(o.archived_at, ''infinity''::timestamptz) = $5 AND COALESCE(o.version, '''') > $6))' ||
                v_version_filter || ' ORDER BY COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4) UNION ALL ' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" > $2' || v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" ASC, COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4)' ||
                ') sub ORDER BY lower(sub.name) COLLATE "C" ASC, COALESCE(sub.archived_at, ''infinity''::timestamptz) DESC, COALESCE(sub.version, '''') ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT * FROM (' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" = $2 AND ($5::timestamptz IS NULL OR COALESCE(o.archived_at, ''infinity''::timestamptz) < $5 OR (COALESCE(o.archived_at, ''infinity''::timestamptz) = $5 AND COALESCE(o.version, '''') > $6))' ||
                v_version_filter || ' ORDER BY COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4) UNION ALL ' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 AND lower(o.name) COLLATE "C" >= $3' || v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" DESC, COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4)' ||
                ') sub ORDER BY lower(sub.name) COLLATE "C" DESC, COALESCE(sub.archived_at, ''infinity''::timestamptz) DESC, COALESCE(sub.version, '''') ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT * FROM (' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" = $2 AND ($5::timestamptz IS NULL OR COALESCE(o.archived_at, ''infinity''::timestamptz) < $5 OR (COALESCE(o.archived_at, ''infinity''::timestamptz) = $5 AND COALESCE(o.version, '''') > $6))' ||
                v_version_filter || ' ORDER BY COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4) UNION ALL ' ||
                '(SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata, o.version, o.archived_at, o.is_delete_marker, o.is_versioned FROM storage.objects o ' ||
                'WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2' || v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" DESC, COALESCE(o.archived_at, ''infinity''::timestamptz) DESC, COALESCE(o.version, '''') ASC LIMIT $4)' ||
                ') sub ORDER BY lower(sub.name) COLLATE "C" DESC, COALESCE(sub.archived_at, ''infinity''::timestamptz) DESC, COALESCE(sub.version, '''') ASC LIMIT $4';
        END IF;
    END IF;

    -- Keep the delete-marker predicate literal so the cached generic
    -- plan can use idx_objects_delete_markers during the main-loop peek.
    IF delete_markers = 'only' THEN
        IF v_multi_row THEN
            v_delete_marker_peek_query :=
                'SELECT marker_page.name FROM (' || v_batch_query || ') marker_page LIMIT 1';
        ELSIF v_is_asc THEN
            -- Two separate literal query strings, not one gated by a bound
            -- boolean: folding "$n AND op1 OR NOT $n AND op2" into a single
            -- query defeats the generic plan's ability to push either
            -- comparison into the index. Branching in PL/pgSQL control flow
            -- instead keeps each query's index condition intact.
            v_delete_marker_peek_query :=
                'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1 ' ||
                'AND lower(o.name) COLLATE "C" >= $2' ||
                CASE WHEN v_upper_bound IS NOT NULL
                    THEN ' AND lower(o.name) COLLATE "C" < $3'
                    ELSE ''
                END ||
                v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1';
            -- Strict variant: used once the single-row ASC batch advance
            -- (below) has left v_next_seek pointing at the last row already
            -- emitted, so a plain >= would re-match it forever.
            v_delete_marker_peek_query_strict :=
                'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1 ' ||
                'AND lower(o.name) COLLATE "C" > $2' ||
                CASE WHEN v_upper_bound IS NOT NULL
                    THEN ' AND lower(o.name) COLLATE "C" < $3'
                    ELSE ''
                END ||
                v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1';
        ELSE
            v_delete_marker_peek_query :=
                'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1 ' ||
                'AND lower(o.name) COLLATE "C" < $2' ||
                CASE WHEN v_upper_bound IS NOT NULL
                    THEN ' AND lower(o.name) COLLATE "C" >= $3'
                    ELSE ''
                END ||
                v_version_filter ||
                ' ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1';
        END IF;
    END IF;

    -- Initialize seek position
    IF v_is_asc THEN
        v_next_seek := v_prefix_lower;
    ELSE
        -- DESC performs one specialized initial seek so partial current-version
        -- and delete-marker indexes remain available.
        EXECUTE format(
            'SELECT o.name FROM storage.objects o WHERE o.bucket_id = $1%s%s ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1',
            CASE WHEN v_upper_bound IS NOT NULL
                THEN ' AND lower(o.name) COLLATE "C" >= $2 AND lower(o.name) COLLATE "C" < $3'
                ELSE ''
            END,
            v_version_filter
        )
        INTO v_peek_name
        USING bucketname, v_prefix_lower, v_upper_bound;

        IF v_peek_name IS NOT NULL THEN
            v_next_seek := lower(v_peek_name) || v_delimiter;
        ELSE
            RETURN;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch and
    -- the delete-marker-only path
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= v_limit;

        v_previous_seek := v_next_seek;
        v_previous_seek_at := v_next_seek_at;
        v_previous_seek_version := v_next_seek_version;
        v_previous_count := v_count;
        v_previous_skipped := v_skipped;

        -- STEP 1: PEEK
        v_peek_name := NULL;
        IF delete_markers = 'only' THEN
            EXECUTE CASE WHEN v_next_seek_strict
                THEN v_delete_marker_peek_query_strict
                ELSE v_delete_marker_peek_query
            END
                INTO v_peek_name
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END,
                    1, v_next_seek_at, v_next_seek_version;
        ELSIF v_multi_row AND v_next_seek_at IS NOT NULL THEN
            SELECT o.name INTO v_peek_name
            FROM storage.objects o
            WHERE o.bucket_id = bucketname
              AND lower(o.name) COLLATE "C" = v_next_seek
              AND (COALESCE(o.archived_at, 'infinity'::timestamptz) < v_next_seek_at
                   OR (COALESCE(o.archived_at, 'infinity'::timestamptz) = v_next_seek_at
                       AND COALESCE(o.version, '') > v_next_seek_version))
              AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
              AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
              AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
              AND (delete_markers != 'only' OR o.is_delete_marker)
            ORDER BY COALESCE(o.archived_at, 'infinity'::timestamptz) DESC,
                     COALESCE(o.version, '') ASC
            LIMIT 1;

            -- The current key is exhausted. Clear its version boundary and
            -- make the following ASC name peek strict. Appending '/' is not a
            -- valid lexical successor because keys ending in characters such
            -- as '!' sort between the exhausted name and name || '/'.
            IF v_peek_name IS NULL THEN
                IF v_is_asc THEN
                    v_next_seek_strict := true;
                END IF;
                v_next_seek_at := NULL;
                v_next_seek_version := '';
            END IF;
        END IF;

        -- Single-row mode is always noncurrent_versions='exclude'. Keep the
        -- current-row predicate literal so generic plans use the current index.
        IF delete_markers != 'only' AND v_peek_name IS NULL AND NOT v_multi_row THEN
            IF v_is_asc THEN
                IF v_next_seek_strict AND v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" > v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                    ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
                ELSIF v_next_seek_strict THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" > v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                    ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
                ELSIF v_upper_bound IS NOT NULL THEN
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                    ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
                ELSE
                    SELECT o.name INTO v_peek_name FROM storage.objects o
                    WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                      AND o.archived_at IS NULL
                      AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                    ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
                END IF;
            ELSIF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                  AND o.archived_at IS NULL
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                  AND o.archived_at IS NULL
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        ELSIF delete_markers != 'only' AND v_peek_name IS NULL AND v_is_asc THEN
            IF v_next_seek_strict AND v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" > v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSIF v_next_seek_strict THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" > v_next_seek
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSIF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSIF delete_markers != 'only' AND v_peek_name IS NULL THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                  AND (noncurrent_versions != 'exclude' OR o.archived_at IS NULL)
                  AND (noncurrent_versions != 'only' OR o.archived_at IS NOT NULL)
                  AND (delete_markers != 'exclude' OR NOT o.is_delete_marker)
                  AND (delete_markers != 'only' OR o.is_delete_marker)
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- If the peek landed on a different key than we were tracking, any
        -- version boundary belongs to the OLD key and must not leak into the
        -- new one - e.g. the deleteMarkers='only' peek doesn't know or care
        -- whether it's continuing the same key or jumping to a new one, so
        -- it never clears these itself.
        IF lower(v_peek_name) IS DISTINCT FROM v_next_seek THEN
            v_next_seek_at := NULL;
            v_next_seek_version := '';
        END IF;

        -- The peek is authoritative for the next key to process. This is
        -- especially important after exhausting a multi-version key: the
        -- version boundary has been cleared, so executing the batch against
        -- a stale v_next_seek would replay every version of that old key.
        v_next_seek := lower(v_peek_name);
        v_next_seek_strict := false;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(lower(v_peek_name), v_prefix_lower, v_delimiter);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Handle offset, emit if needed, skip to next folder
            IF v_skipped < offsets THEN
                v_skipped := v_skipped + 1;
            ELSE
                name := substring(rtrim(storage.get_common_prefix(v_peek_name, v_prefix, v_delimiter), v_delimiter) from v_prefix_len + 1);
                id := NULL;
                updated_at := NULL;
                created_at := NULL;
                last_accessed_at := NULL;
                metadata := NULL;
                version := NULL;
                archived_at := NULL;
                is_delete_marker := NULL;
                is_versioned := NULL;
                RETURN NEXT;
                v_count := v_count + 1;
            END IF;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := lower(left(v_common_prefix, -1)) || chr(ascii(v_delimiter) + 1);
            ELSE
                v_next_seek := lower(v_common_prefix);
            END IF;
            v_next_seek_at := NULL;
            v_next_seek_version := '';
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix_lower is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END, v_file_batch_size,
                    v_next_seek_at, v_next_seek_version
            LOOP
                v_common_prefix := storage.get_common_prefix(lower(v_current.name), v_prefix_lower, v_delimiter);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it. Reset
                    -- strict mode too - it may have been set by an earlier
                    -- row in this same batch (see the single-row ASC advance
                    -- below), and v_next_seek here is the folder-triggering
                    -- row's own name, which the next peek must find inclusively.
                    v_next_seek := CASE
                        WHEN v_is_asc THEN lower(v_current.name)
                        ELSE lower(v_current.name) || v_delimiter
                    END;
                    v_next_seek_at := NULL;
                    v_next_seek_version := '';
                    v_next_seek_strict := false;
                    EXIT;
                END IF;

                -- Handle offset skipping
                IF v_skipped < offsets THEN
                    v_skipped := v_skipped + 1;
                ELSE
                    -- Emit file
                    name := substring(v_current.name from v_prefix_len + 1);
                    id := v_current.id;
                    updated_at := v_current.updated_at;
                    created_at := v_current.created_at;
                    last_accessed_at := v_current.last_accessed_at;
                    metadata := v_current.metadata;
                    version := v_current.version;
                    archived_at := v_current.archived_at;
                    is_delete_marker := v_current.is_delete_marker;
                    is_versioned := v_current.is_versioned;
                    RETURN NEXT;
                    v_count := v_count + 1;
                END IF;

                -- Multi-row mode must remain on this key until all of its
                -- versions have crossed the internal batch boundary.
                IF v_multi_row THEN
                    v_next_seek := lower(v_current.name);
                    v_next_seek_at := COALESCE(v_current.archived_at, 'infinity'::timestamptz);
                    v_next_seek_version := COALESCE(v_current.version, '');
                ELSIF v_is_asc THEN
                    -- Appending the delimiter as a fake lexical successor would
                    -- skip a real key like `name || '!'` (or any character
                    -- sorting below the delimiter), which sorts between `name`
                    -- and `name || delimiter`. Track the real name and mark the
                    -- next comparison strict instead - same fix as the
                    -- exhausted-key case above.
                    v_next_seek := lower(v_current.name);
                    v_next_seek_strict := true;
                ELSE
                    v_next_seek := lower(v_current.name);
                END IF;

                EXIT WHEN v_count >= v_limit;
            END LOOP;
        END IF;

        IF v_count = v_previous_count
           AND v_skipped = v_previous_skipped
           AND v_next_seek IS NOT DISTINCT FROM v_previous_seek
           AND v_next_seek_at IS NOT DISTINCT FROM v_previous_seek_at
           AND v_next_seek_version IS NOT DISTINCT FROM v_previous_seek_version THEN
            RAISE EXCEPTION 'storage.search made no progress at seek (%, %, %)',
                v_next_seek, v_next_seek_at, v_next_seek_version;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.search(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text, noncurrent_versions text, delete_markers text) OWNER TO supabase_storage_admin;

--
-- TOC entry 555 (class 1255 OID 17607)
-- Name: search_by_timestamp(text, text, integer, integer, text, text, text, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text, noncurrent_versions text DEFAULT 'exclude'::text, delete_markers text DEFAULT 'exclude'::text, p_start_after_version text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb, version text, archived_at timestamp with time zone, is_delete_marker boolean, is_versioned boolean)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_cursor_op text;
    v_query text;
    v_prefix text;
    v_prefix_pattern text;
    v_sort_order text;
    v_sort_column text;
    v_version_tiebreak text;
BEGIN
    v_prefix := coalesce(p_prefix, '');
    -- Keep the raw prefix for common-prefix calculations and escape only LIKE metacharacters.
    v_prefix_pattern := replace(v_prefix, chr(92), chr(92) || chr(92));
    v_prefix_pattern := replace(v_prefix_pattern, '%', chr(92) || '%');
    v_prefix_pattern := replace(v_prefix_pattern, '_', chr(92) || '_');

    -- COALESCE first: NULL NOT IN (...) evaluates to NULL (not TRUE), so a
    -- bare NOT IN check silently leaves an explicit NULL argument unreset.
    noncurrent_versions := COALESCE(noncurrent_versions, 'exclude');
    delete_markers := COALESCE(delete_markers, 'exclude');
    IF noncurrent_versions NOT IN ('exclude', 'only', 'include') THEN
        noncurrent_versions := 'exclude';
    END IF;
    IF delete_markers NOT IN ('exclude', 'only', 'include') THEN
        delete_markers := 'exclude';
    END IF;

    -- $9 is only populated in multi-row mode; it's always '' otherwise, so
    -- only use each row's real version as a tiebreak in multi-row mode.
    v_version_tiebreak := CASE WHEN noncurrent_versions IN ('only', 'include') THEN 'COALESCE(version, '''')' ELSE '''''' END;

    -- Defense-in-depth: this function is independently reachable and must
    -- not trust p_sort_order/p_sort_column to already be validated by a
    -- caller. Normalize to the same strict allow-list storage.search_v2
    -- uses before interpolating anything into dynamic SQL below.
    v_sort_order := lower(coalesce(p_sort_order, 'asc'));
    IF v_sort_order NOT IN ('asc', 'desc') THEN
        v_sort_order := 'asc';
    END IF;

    v_sort_column := lower(coalesce(p_sort_column, 'updated_at'));
    IF v_sort_column NOT IN ('updated_at', 'created_at') THEN
        v_sort_column := 'updated_at';
    END IF;

    IF v_sort_order = 'asc' THEN
        v_cursor_op := '>';
    ELSE
        v_cursor_op := '<';
    END IF;

    v_query := format($sql$
        WITH raw_objects AS (
            SELECT
                o.name AS obj_name,
                o.id AS obj_id,
                o.updated_at AS obj_updated_at,
                o.created_at AS obj_created_at,
                o.last_accessed_at AS obj_last_accessed_at,
                o.metadata AS obj_metadata,
                o.version AS obj_version,
                o.archived_at AS obj_archived_at,
                o.is_delete_marker AS obj_is_delete_marker,
                o.is_versioned AS obj_is_versioned,
                storage.get_common_prefix(o.name, $1, '/') AS common_prefix
            FROM storage.objects o
            WHERE o.bucket_id = $2
              AND o.name COLLATE "C" LIKE $10 || '%%'
              AND ($7 != 'exclude' OR o.archived_at IS NULL)
              AND ($7 != 'only' OR o.archived_at IS NOT NULL)
              AND ($8 != 'exclude' OR NOT o.is_delete_marker)
              AND ($8 != 'only' OR o.is_delete_marker)
        ),
        -- Aggregate common prefixes (folders)
        -- Both created_at and updated_at use MIN(obj_created_at) to match the old prefixes table behavior
        aggregated_prefixes AS (
            SELECT
                common_prefix AS name,
                NULL::uuid AS id,
                MIN(obj_created_at) AS updated_at,
                MIN(obj_created_at) AS created_at,
                NULL::timestamptz AS last_accessed_at,
                NULL::jsonb AS metadata,
                NULL::text AS version,
                NULL::timestamptz AS archived_at,
                NULL::boolean AS is_delete_marker,
                NULL::boolean AS is_versioned,
                TRUE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NOT NULL
            GROUP BY common_prefix
        ),
        leaf_objects AS (
            SELECT
                obj_name AS name,
                obj_id AS id,
                obj_updated_at AS updated_at,
                obj_created_at AS created_at,
                obj_last_accessed_at AS last_accessed_at,
                obj_metadata AS metadata,
                obj_version AS version,
                obj_archived_at AS archived_at,
                obj_is_delete_marker AS is_delete_marker,
                obj_is_versioned AS is_versioned,
                FALSE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NULL
        ),
        combined AS (
            SELECT * FROM aggregated_prefixes
            UNION ALL
            SELECT * FROM leaf_objects
        ),
        filtered AS (
            SELECT *
            FROM combined
            WHERE (
                $5 = ''
                OR ROW(
                    COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz),
                    name COLLATE "C",
                    %s
                ) %s ROW(
                    -- truncated the same way as the stored value above
                    date_trunc('milliseconds', COALESCE(NULLIF($6, '')::timestamptz, 'epoch'::timestamptz)),
                    $5,
                    $9
                )
            )
        )
        SELECT
            split_part(name, '/', $3) AS key,
            name,
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata,
            version,
            archived_at,
            is_delete_marker,
            is_versioned
        FROM filtered
        ORDER BY
            COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz) %s,
            name COLLATE "C" %s,
            COALESCE(version, '') %s
        LIMIT $4
    $sql$,
        v_sort_column,
        v_version_tiebreak,
        v_cursor_op,
        v_sort_column,
        v_sort_order,
        v_sort_order,
        v_sort_order
    );

    -- version is the third tiebreak component for two versions of the same
    -- key tying on both timestamp and name (see filtered CTE / ORDER BY above)
    RETURN QUERY EXECUTE v_query
    USING v_prefix, p_bucket_id, p_level, p_limit, p_start_after, p_sort_column_after, noncurrent_versions, delete_markers, coalesce(p_start_after_version, ''), v_prefix_pattern;
END;
$_$;


ALTER FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text, noncurrent_versions text, delete_markers text, p_start_after_version text) OWNER TO supabase_storage_admin;

--
-- TOC entry 556 (class 1255 OID 17609)
-- Name: search_v2(text, text, integer, integer, text, text, text, text, text, text, timestamp with time zone, text, boolean); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, sort_column text DEFAULT 'name'::text, sort_column_after text DEFAULT ''::text, noncurrent_versions text DEFAULT 'exclude'::text, delete_markers text DEFAULT 'exclude'::text, start_after_archived_at timestamp with time zone DEFAULT NULL::timestamp with time zone, start_after_version text DEFAULT ''::text, start_after_is_continuation boolean DEFAULT false) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb, version text, archived_at timestamp with time zone, is_delete_marker boolean, is_versioned boolean)
    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
    v_sort_col text;
    v_sort_ord text;
    v_limit int;
BEGIN
    -- Cap limit to maximum of 1500 records
    v_limit := LEAST(coalesce(limits, 100), 1500);

    -- Validate and normalize sort_order
    v_sort_ord := lower(coalesce(sort_order, 'asc'));
    IF v_sort_ord NOT IN ('asc', 'desc') THEN
        v_sort_ord := 'asc';
    END IF;

    -- Validate and normalize sort_column
    v_sort_col := lower(coalesce(sort_column, 'name'));
    IF v_sort_col NOT IN ('name', 'updated_at', 'created_at') THEN
        v_sort_col := 'name';
    END IF;

    -- Route to appropriate implementation
    IF v_sort_col = 'name' THEN
        -- Use list_objects_with_delimiter for name sorting (most efficient: O(k * log n))
        RETURN QUERY
        SELECT
            split_part(l.name, '/', levels) AS key,
            l.name AS name,
            l.id,
            l.updated_at,
            l.created_at,
            l.last_accessed_at,
            l.metadata,
            l.version,
            l.archived_at,
            l.is_delete_marker,
            l.is_versioned
        FROM storage.list_objects_with_delimiter(
            bucket_name,
            coalesce(prefix, ''),
            '/',
            v_limit,
            CASE WHEN start_after_is_continuation THEN '' ELSE start_after END,
            CASE WHEN start_after_is_continuation THEN start_after ELSE '' END,
            v_sort_ord,
            noncurrent_versions,
            delete_markers,
            start_after_archived_at,
            start_after_version
        ) l;
    ELSE
        -- Use aggregation approach for timestamp sorting
        -- Not efficient for large datasets but supports correct pagination
        RETURN QUERY SELECT * FROM storage.search_by_timestamp(
            prefix, bucket_name, v_limit, levels, start_after,
            v_sort_ord, v_sort_col, sort_column_after,
            noncurrent_versions, delete_markers, start_after_version
        );
    END IF;
END;
$$;


ALTER FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer, levels integer, start_after text, sort_order text, sort_column text, sort_column_after text, noncurrent_versions text, delete_markers text, start_after_archived_at timestamp with time zone, start_after_version text, start_after_is_continuation boolean) OWNER TO supabase_storage_admin;

--
-- TOC entry 542 (class 1255 OID 17450)
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


ALTER FUNCTION storage.update_updated_at_column() OWNER TO supabase_storage_admin;

--
-- TOC entry 561 (class 1255 OID 17638)
-- Name: wake_lifecycle_state(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.wake_lifecycle_state() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
BEGIN
    IF TG_OP = 'INSERT' AND NEW.lifecycle_configuration IS NULL THEN
        RETURN NEW;
    END IF;

    PERFORM storage.reconcile_lifecycle_state(NEW.id, false);
    RETURN NEW;
END;
$$;


ALTER FUNCTION storage.wake_lifecycle_state() OWNER TO supabase_storage_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 391 (class 1259 OID 18802)
-- Name: dim_candidate; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_candidate (
    candidate_key bigint NOT NULL,
    candidate_id bigint NOT NULL,
    location_key bigint
);


ALTER TABLE analytics.dim_candidate OWNER TO postgres;

--
-- TOC entry 390 (class 1259 OID 18801)
-- Name: dim_candidate_candidate_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.dim_candidate ALTER COLUMN candidate_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.dim_candidate_candidate_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 385 (class 1259 OID 18778)
-- Name: dim_currency; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_currency (
    currency_key bigint NOT NULL,
    currency_id bigint NOT NULL,
    currency_code character varying(10),
    currency_name character varying(100),
    currency_symbol character varying(10)
);


ALTER TABLE analytics.dim_currency OWNER TO postgres;

--
-- TOC entry 384 (class 1259 OID 18777)
-- Name: dim_currency_currency_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.dim_currency ALTER COLUMN currency_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.dim_currency_currency_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 381 (class 1259 OID 18762)
-- Name: dim_date; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_date (
    date_key integer NOT NULL,
    full_date date NOT NULL,
    day_number integer NOT NULL,
    day_name character varying(15) NOT NULL,
    week_number integer NOT NULL,
    month_number integer NOT NULL,
    month_name character varying(15) NOT NULL,
    quarter_number integer NOT NULL,
    year_number integer NOT NULL,
    is_weekend boolean NOT NULL
);


ALTER TABLE analytics.dim_date OWNER TO postgres;

--
-- TOC entry 393 (class 1259 OID 18815)
-- Name: dim_freelancer; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_freelancer (
    freelancer_key bigint NOT NULL,
    freelancer_id bigint NOT NULL,
    user_key bigint,
    candidate_key bigint,
    professional_title character varying(255),
    experience_years numeric(5,2),
    availability_status character varying(50)
);


ALTER TABLE analytics.dim_freelancer OWNER TO postgres;

--
-- TOC entry 392 (class 1259 OID 18814)
-- Name: dim_freelancer_freelancer_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.dim_freelancer ALTER COLUMN freelancer_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.dim_freelancer_freelancer_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 397 (class 1259 OID 18858)
-- Name: dim_gig; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_gig (
    gig_key bigint NOT NULL,
    gig_id bigint NOT NULL,
    organisation_key bigint,
    currency_key bigint,
    gig_title character varying(255),
    category_name character varying(150),
    gig_status character varying(50)
);


ALTER TABLE analytics.dim_gig OWNER TO postgres;

--
-- TOC entry 396 (class 1259 OID 18857)
-- Name: dim_gig_gig_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.dim_gig ALTER COLUMN gig_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.dim_gig_gig_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 395 (class 1259 OID 18833)
-- Name: dim_job; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_job (
    job_key bigint NOT NULL,
    job_id bigint NOT NULL,
    organisation_key bigint,
    currency_key bigint,
    location_key bigint,
    job_title character varying(255),
    department character varying(150),
    employment_type character varying(100),
    work_mode character varying(100),
    job_status character varying(50),
    openings integer
);


ALTER TABLE analytics.dim_job OWNER TO postgres;

--
-- TOC entry 394 (class 1259 OID 18832)
-- Name: dim_job_job_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.dim_job ALTER COLUMN job_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.dim_job_job_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 387 (class 1259 OID 18786)
-- Name: dim_location; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_location (
    location_key bigint NOT NULL,
    city_id bigint,
    city_name character varying(150),
    state_name character varying(150),
    country_name character varying(150)
);


ALTER TABLE analytics.dim_location OWNER TO postgres;

--
-- TOC entry 386 (class 1259 OID 18785)
-- Name: dim_location_location_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.dim_location ALTER COLUMN location_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.dim_location_location_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 383 (class 1259 OID 18770)
-- Name: dim_organisation; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_organisation (
    organisation_key bigint NOT NULL,
    organisation_id bigint NOT NULL,
    organisation_name character varying(255),
    organisation_type character varying(100),
    verification_status character varying(50),
    organisation_status character varying(50)
);


ALTER TABLE analytics.dim_organisation OWNER TO postgres;

--
-- TOC entry 382 (class 1259 OID 18769)
-- Name: dim_organisation_organisation_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.dim_organisation ALTER COLUMN organisation_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.dim_organisation_organisation_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 399 (class 1259 OID 18876)
-- Name: dim_subscription_plan; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_subscription_plan (
    plan_key bigint NOT NULL,
    plan_id bigint NOT NULL,
    plan_name character varying(150),
    billing_interval character varying(50),
    price numeric(15,2),
    currency_key bigint,
    is_active boolean
);


ALTER TABLE analytics.dim_subscription_plan OWNER TO postgres;

--
-- TOC entry 398 (class 1259 OID 18875)
-- Name: dim_subscription_plan_plan_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.dim_subscription_plan ALTER COLUMN plan_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.dim_subscription_plan_plan_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 389 (class 1259 OID 18794)
-- Name: dim_user; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.dim_user (
    user_key bigint NOT NULL,
    user_id bigint NOT NULL,
    account_status character varying(50)
);


ALTER TABLE analytics.dim_user OWNER TO postgres;

--
-- TOC entry 388 (class 1259 OID 18793)
-- Name: dim_user_user_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.dim_user ALTER COLUMN user_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.dim_user_user_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 403 (class 1259 OID 18913)
-- Name: fact_application_status_history; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_application_status_history (
    history_fact_key bigint NOT NULL,
    history_id bigint NOT NULL,
    application_id bigint NOT NULL,
    changed_date_key integer,
    previous_status character varying(100),
    new_status character varying(100),
    change_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_application_status_history OWNER TO postgres;

--
-- TOC entry 402 (class 1259 OID 18912)
-- Name: fact_application_status_history_history_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_application_status_history ALTER COLUMN history_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_application_status_history_history_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 401 (class 1259 OID 18889)
-- Name: fact_applications; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_applications (
    application_fact_key bigint NOT NULL,
    application_id bigint NOT NULL,
    candidate_key bigint,
    job_key bigint,
    applied_date_key integer,
    application_status character varying(100),
    stage_id bigint,
    application_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_applications OWNER TO postgres;

--
-- TOC entry 400 (class 1259 OID 18888)
-- Name: fact_applications_application_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_applications ALTER COLUMN application_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_applications_application_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 415 (class 1259 OID 19052)
-- Name: fact_financial_transactions; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_financial_transactions (
    transaction_fact_key bigint NOT NULL,
    financial_transaction_id bigint NOT NULL,
    user_key bigint,
    payment_id bigint,
    currency_key bigint,
    transaction_date_key integer,
    transaction_type character varying(100),
    amount numeric(15,2),
    transaction_status character varying(100),
    transaction_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_financial_transactions OWNER TO postgres;

--
-- TOC entry 414 (class 1259 OID 19051)
-- Name: fact_financial_transactions_transaction_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_financial_transactions ALTER COLUMN transaction_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_financial_transactions_transaction_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 417 (class 1259 OID 19076)
-- Name: fact_freelancer_payouts; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_freelancer_payouts (
    payout_fact_key bigint NOT NULL,
    payout_id bigint NOT NULL,
    freelancer_key bigint,
    currency_key bigint,
    payout_date_key integer,
    amount numeric(15,2),
    payout_status character varying(100),
    payout_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_freelancer_payouts OWNER TO postgres;

--
-- TOC entry 416 (class 1259 OID 19075)
-- Name: fact_freelancer_payouts_payout_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_freelancer_payouts ALTER COLUMN payout_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_freelancer_payouts_payout_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 409 (class 1259 OID 18970)
-- Name: fact_gig_contracts; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_gig_contracts (
    contract_fact_key bigint NOT NULL,
    contract_id bigint NOT NULL,
    gig_key bigint,
    freelancer_key bigint,
    client_user_key bigint,
    currency_key bigint,
    start_date_key integer,
    end_date_key integer,
    contract_amount numeric(15,2),
    contract_status character varying(100),
    contract_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_gig_contracts OWNER TO postgres;

--
-- TOC entry 408 (class 1259 OID 18969)
-- Name: fact_gig_contracts_contract_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_gig_contracts ALTER COLUMN contract_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_gig_contracts_contract_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 411 (class 1259 OID 19009)
-- Name: fact_gig_milestones; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_gig_milestones (
    milestone_fact_key bigint NOT NULL,
    milestone_id bigint NOT NULL,
    contract_id bigint NOT NULL,
    due_date_key integer,
    amount numeric(15,2),
    milestone_status character varying(100),
    milestone_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_gig_milestones OWNER TO postgres;

--
-- TOC entry 410 (class 1259 OID 19008)
-- Name: fact_gig_milestones_milestone_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_gig_milestones ALTER COLUMN milestone_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_gig_milestones_milestone_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 407 (class 1259 OID 18941)
-- Name: fact_gig_proposals; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_gig_proposals (
    proposal_fact_key bigint NOT NULL,
    proposal_id bigint NOT NULL,
    gig_key bigint,
    freelancer_key bigint,
    currency_key bigint,
    submitted_date_key integer,
    proposed_amount numeric(15,2),
    estimated_days integer,
    proposal_status character varying(100),
    proposal_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_gig_proposals OWNER TO postgres;

--
-- TOC entry 406 (class 1259 OID 18940)
-- Name: fact_gig_proposals_proposal_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_gig_proposals ALTER COLUMN proposal_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_gig_proposals_proposal_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 405 (class 1259 OID 18927)
-- Name: fact_interviews; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_interviews (
    interview_fact_key bigint NOT NULL,
    interview_id bigint NOT NULL,
    application_id bigint NOT NULL,
    scheduled_date_key integer,
    duration_minutes integer,
    interview_status character varying(100),
    rating numeric(5,2),
    interview_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_interviews OWNER TO postgres;

--
-- TOC entry 404 (class 1259 OID 18926)
-- Name: fact_interviews_interview_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_interviews ALTER COLUMN interview_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_interviews_interview_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 413 (class 1259 OID 19023)
-- Name: fact_payments; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_payments (
    payment_fact_key bigint NOT NULL,
    payment_id bigint NOT NULL,
    contract_id bigint,
    payer_user_key bigint,
    payee_user_key bigint,
    currency_key bigint,
    transaction_date_key integer,
    amount numeric(15,2),
    payment_method character varying(100),
    payment_status character varying(100),
    payment_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_payments OWNER TO postgres;

--
-- TOC entry 412 (class 1259 OID 19022)
-- Name: fact_payments_payment_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_payments ALTER COLUMN payment_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_payments_payment_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 419 (class 1259 OID 19100)
-- Name: fact_subscriptions; Type: TABLE; Schema: analytics; Owner: postgres
--

CREATE TABLE analytics.fact_subscriptions (
    subscription_fact_key bigint NOT NULL,
    subscription_id bigint NOT NULL,
    user_key bigint,
    plan_key bigint,
    start_date_key integer,
    end_date_key integer,
    subscription_status character varying(100),
    auto_renew boolean,
    subscription_count integer DEFAULT 1
);


ALTER TABLE analytics.fact_subscriptions OWNER TO postgres;

--
-- TOC entry 418 (class 1259 OID 19099)
-- Name: fact_subscriptions_subscription_fact_key_seq; Type: SEQUENCE; Schema: analytics; Owner: postgres
--

ALTER TABLE analytics.fact_subscriptions ALTER COLUMN subscription_fact_key ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME analytics.fact_subscriptions_subscription_fact_key_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 429 (class 1259 OID 19171)
-- Name: v_financial_transaction_analytics; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_financial_transaction_analytics WITH (security_invoker='true') AS
 SELECT c.currency_code,
    f.transaction_type,
    f.transaction_status,
    count(*) AS total_transactions,
    COALESCE(sum(f.amount), (0)::numeric) AS total_transaction_amount
   FROM (analytics.fact_financial_transactions f
     LEFT JOIN analytics.dim_currency c ON ((f.currency_key = c.currency_key)))
  GROUP BY c.currency_code, f.transaction_type, f.transaction_status;


ALTER VIEW analytics.v_financial_transaction_analytics OWNER TO postgres;

--
-- TOC entry 427 (class 1259 OID 19161)
-- Name: v_freelancer_payout_analytics; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_freelancer_payout_analytics WITH (security_invoker='true') AS
 SELECT f.freelancer_id,
    f.professional_title,
    c.currency_code,
    p.payout_status,
    count(*) AS total_payouts,
    COALESCE(sum(p.amount), (0)::numeric) AS total_payout_amount
   FROM ((analytics.fact_freelancer_payouts p
     LEFT JOIN analytics.dim_freelancer f ON ((p.freelancer_key = f.freelancer_key)))
     LEFT JOIN analytics.dim_currency c ON ((p.currency_key = c.currency_key)))
  GROUP BY f.freelancer_id, f.professional_title, c.currency_code, p.payout_status;


ALTER VIEW analytics.v_freelancer_payout_analytics OWNER TO postgres;

--
-- TOC entry 440 (class 1259 OID 19224)
-- Name: v_freelancer_payout_currency_analytics; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_freelancer_payout_currency_analytics WITH (security_invoker='true') AS
 SELECT c.currency_code,
    c.currency_name,
    c.currency_symbol,
    count(p.payout_fact_key) AS total_payouts,
    COALESCE(sum(p.amount), (0)::numeric) AS total_payout_amount
   FROM (analytics.fact_freelancer_payouts p
     LEFT JOIN analytics.dim_currency c ON ((p.currency_key = c.currency_key)))
  GROUP BY c.currency_key, c.currency_code, c.currency_name, c.currency_symbol;


ALTER VIEW analytics.v_freelancer_payout_currency_analytics OWNER TO postgres;

--
-- TOC entry 439 (class 1259 OID 19219)
-- Name: v_gig_contract_currency_analytics; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_gig_contract_currency_analytics WITH (security_invoker='true') AS
 SELECT c.currency_code,
    c.currency_name,
    c.currency_symbol,
    count(g.contract_fact_key) AS total_contracts,
    COALESCE(sum(g.contract_amount), (0)::numeric) AS total_contract_value
   FROM (analytics.fact_gig_contracts g
     LEFT JOIN analytics.dim_currency c ON ((g.currency_key = c.currency_key)))
  GROUP BY c.currency_key, c.currency_code, c.currency_name, c.currency_symbol;


ALTER VIEW analytics.v_gig_contract_currency_analytics OWNER TO postgres;

--
-- TOC entry 424 (class 1259 OID 19147)
-- Name: v_gig_contract_summary; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_gig_contract_summary WITH (security_invoker='true') AS
 SELECT g.gig_id,
    g.gig_title,
    c.contract_status,
    count(c.contract_id) AS total_contracts,
    COALESCE(sum(c.contract_amount), (0)::numeric) AS total_contract_value
   FROM (analytics.dim_gig g
     LEFT JOIN analytics.fact_gig_contracts c ON ((g.gig_key = c.gig_key)))
  GROUP BY g.gig_id, g.gig_title, c.contract_status;


ALTER VIEW analytics.v_gig_contract_summary OWNER TO postgres;

--
-- TOC entry 425 (class 1259 OID 19152)
-- Name: v_gig_milestone_summary; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_gig_milestone_summary WITH (security_invoker='true') AS
 SELECT milestone_status,
    count(*) AS total_milestones,
    COALESCE(sum(amount), (0)::numeric) AS total_milestone_amount,
    round(avg(amount), 2) AS average_milestone_amount
   FROM analytics.fact_gig_milestones
  GROUP BY milestone_status;


ALTER VIEW analytics.v_gig_milestone_summary OWNER TO postgres;

--
-- TOC entry 423 (class 1259 OID 19142)
-- Name: v_gig_proposal_summary; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_gig_proposal_summary WITH (security_invoker='true') AS
 SELECT g.gig_id,
    g.gig_title,
    count(p.proposal_id) AS total_proposals,
    count(*) FILTER (WHERE (lower((p.proposal_status)::text) = 'accepted'::text)) AS accepted_proposals,
    count(*) FILTER (WHERE (lower((p.proposal_status)::text) = 'rejected'::text)) AS rejected_proposals,
    round(avg(p.proposed_amount), 2) AS average_proposed_amount
   FROM (analytics.dim_gig g
     LEFT JOIN analytics.fact_gig_proposals p ON ((g.gig_key = p.gig_key)))
  GROUP BY g.gig_id, g.gig_title;


ALTER VIEW analytics.v_gig_proposal_summary OWNER TO postgres;

--
-- TOC entry 422 (class 1259 OID 19138)
-- Name: v_interview_performance; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_interview_performance WITH (security_invoker='true') AS
 SELECT interview_status,
    count(*) AS total_interviews,
    round(avg(rating), 2) AS average_rating,
    round(avg(duration_minutes), 2) AS average_duration_minutes,
    count(*) FILTER (WHERE (rating IS NOT NULL)) AS rated_interviews
   FROM analytics.fact_interviews
  GROUP BY interview_status;


ALTER VIEW analytics.v_interview_performance OWNER TO postgres;

--
-- TOC entry 420 (class 1259 OID 19128)
-- Name: v_job_application_summary; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_job_application_summary WITH (security_invoker='true') AS
 SELECT j.job_id,
    j.job_title,
    o.organisation_name,
    count(a.application_id) AS total_applications,
    count(a.application_id) FILTER (WHERE (lower((a.application_status)::text) = 'accepted'::text)) AS accepted_applications,
    count(a.application_id) FILTER (WHERE (lower((a.application_status)::text) = 'rejected'::text)) AS rejected_applications,
    count(a.application_id) FILTER (WHERE (lower((a.application_status)::text) = 'pending'::text)) AS pending_applications,
    count(a.application_id) FILTER (WHERE (lower((a.application_status)::text) = 'withdrawn'::text)) AS withdrawn_applications
   FROM ((analytics.dim_job j
     LEFT JOIN analytics.dim_organisation o ON ((j.organisation_key = o.organisation_key)))
     LEFT JOIN analytics.fact_applications a ON ((j.job_key = a.job_key)))
  GROUP BY j.job_id, j.job_title, o.organisation_name;


ALTER VIEW analytics.v_job_application_summary OWNER TO postgres;

--
-- TOC entry 434 (class 1259 OID 19194)
-- Name: v_kpi_finance; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_kpi_finance WITH (security_invoker='true') AS
 SELECT count(*) AS total_payments,
    COALESCE(sum(amount), (0)::numeric) AS total_payment_amount,
    count(*) FILTER (WHERE (lower((payment_status)::text) = 'succeeded'::text)) AS completed_payments,
    count(*) FILTER (WHERE (lower((payment_status)::text) = 'failed'::text)) AS failed_payments
   FROM analytics.fact_payments;


ALTER VIEW analytics.v_kpi_finance OWNER TO postgres;

--
-- TOC entry 435 (class 1259 OID 19198)
-- Name: v_kpi_freelancers; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_kpi_freelancers WITH (security_invoker='true') AS
 SELECT count(*) AS total_payout_records,
    count(DISTINCT freelancer_key) AS freelancers_with_payouts,
    COALESCE(sum(amount), (0)::numeric) AS total_payout_amount,
    count(*) FILTER (WHERE (lower((payout_status)::text) = 'completed'::text)) AS completed_payouts
   FROM analytics.fact_freelancer_payouts;


ALTER VIEW analytics.v_kpi_freelancers OWNER TO postgres;

--
-- TOC entry 433 (class 1259 OID 19190)
-- Name: v_kpi_gig_marketplace; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_kpi_gig_marketplace WITH (security_invoker='true') AS
 SELECT ( SELECT count(*) AS count
           FROM analytics.fact_gig_proposals) AS total_proposals,
    ( SELECT count(*) AS count
           FROM analytics.fact_gig_contracts) AS total_contracts,
    ( SELECT count(*) AS count
           FROM analytics.fact_gig_milestones) AS total_milestones,
    ( SELECT COALESCE(sum(fact_gig_contracts.contract_amount), (0)::numeric) AS "coalesce"
           FROM analytics.fact_gig_contracts) AS total_contract_value;


ALTER VIEW analytics.v_kpi_gig_marketplace OWNER TO postgres;

--
-- TOC entry 436 (class 1259 OID 19206)
-- Name: v_kpi_platform_overview; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_kpi_platform_overview WITH (security_invoker='true') AS
 SELECT ( SELECT count(*) AS count
           FROM analytics.dim_organisation) AS total_organisations,
    ( SELECT count(*) AS count
           FROM analytics.dim_user) AS total_users,
    ( SELECT count(*) AS count
           FROM analytics.dim_candidate) AS total_candidates,
    ( SELECT count(*) AS count
           FROM analytics.dim_freelancer) AS total_freelancers,
    ( SELECT count(*) AS count
           FROM analytics.dim_job) AS total_jobs,
    ( SELECT count(*) AS count
           FROM analytics.dim_gig) AS total_gigs,
    ( SELECT count(*) AS count
           FROM analytics.fact_applications) AS total_applications,
    ( SELECT count(*) AS count
           FROM analytics.fact_payments) AS total_payments;


ALTER VIEW analytics.v_kpi_platform_overview OWNER TO postgres;

--
-- TOC entry 432 (class 1259 OID 19186)
-- Name: v_kpi_recruitment; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_kpi_recruitment WITH (security_invoker='true') AS
 SELECT count(*) AS total_applications,
    count(DISTINCT candidate_key) AS unique_candidates,
    count(DISTINCT job_key) AS jobs_with_applications,
    count(*) FILTER (WHERE (lower((application_status)::text) = 'selected'::text)) AS accepted_applications,
    count(*) FILTER (WHERE (lower((application_status)::text) = 'rejected'::text)) AS rejected_applications
   FROM analytics.fact_applications;


ALTER VIEW analytics.v_kpi_recruitment OWNER TO postgres;

--
-- TOC entry 437 (class 1259 OID 19210)
-- Name: v_kpi_subscriptions; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_kpi_subscriptions WITH (security_invoker='true') AS
 SELECT count(*) AS total_subscriptions,
    count(*) FILTER (WHERE (lower((subscription_status)::text) = 'active'::text)) AS active_subscriptions,
    count(*) FILTER (WHERE (lower((subscription_status)::text) = 'expired'::text)) AS expired_subscriptions,
    count(*) FILTER (WHERE (lower((subscription_status)::text) = 'cancelled'::text)) AS cancelled_subscriptions,
    count(*) FILTER (WHERE (lower((subscription_status)::text) = 'trial'::text)) AS trial_subscriptions,
    count(*) FILTER (WHERE (auto_renew = true)) AS auto_renew_subscriptions
   FROM analytics.fact_subscriptions;


ALTER VIEW analytics.v_kpi_subscriptions OWNER TO postgres;

--
-- TOC entry 430 (class 1259 OID 19176)
-- Name: v_monthly_application_trend; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_monthly_application_trend WITH (security_invoker='true') AS
 SELECT d.year_number,
    d.month_number,
    d.month_name,
    count(*) AS total_applications
   FROM (analytics.fact_applications a
     JOIN analytics.dim_date d ON ((a.applied_date_key = d.date_key)))
  GROUP BY d.year_number, d.month_number, d.month_name
  ORDER BY d.year_number, d.month_number;


ALTER VIEW analytics.v_monthly_application_trend OWNER TO postgres;

--
-- TOC entry 431 (class 1259 OID 19181)
-- Name: v_monthly_payment_trend; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_monthly_payment_trend WITH (security_invoker='true') AS
 SELECT d.year_number,
    d.month_number,
    d.month_name,
    c.currency_code,
    count(*) AS total_payments,
    COALESCE(sum(p.amount), (0)::numeric) AS total_payment_amount
   FROM ((analytics.fact_payments p
     JOIN analytics.dim_date d ON ((p.transaction_date_key = d.date_key)))
     LEFT JOIN analytics.dim_currency c ON ((p.currency_key = c.currency_key)))
  GROUP BY d.year_number, d.month_number, d.month_name, c.currency_code
  ORDER BY d.year_number, d.month_number, c.currency_code;


ALTER VIEW analytics.v_monthly_payment_trend OWNER TO postgres;

--
-- TOC entry 426 (class 1259 OID 19156)
-- Name: v_payment_analytics; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_payment_analytics WITH (security_invoker='true') AS
 SELECT c.currency_code,
    p.payment_status,
    p.payment_method,
    count(*) AS total_payments,
    COALESCE(sum(p.amount), (0)::numeric) AS total_payment_amount,
    round(avg(p.amount), 2) AS average_payment_amount
   FROM (analytics.fact_payments p
     LEFT JOIN analytics.dim_currency c ON ((p.currency_key = c.currency_key)))
  GROUP BY c.currency_code, p.payment_status, p.payment_method;


ALTER VIEW analytics.v_payment_analytics OWNER TO postgres;

--
-- TOC entry 438 (class 1259 OID 19214)
-- Name: v_payment_currency_analytics; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_payment_currency_analytics WITH (security_invoker='true') AS
 SELECT c.currency_code,
    c.currency_name,
    c.currency_symbol,
    count(p.payment_fact_key) AS total_payments,
    COALESCE(sum(p.amount), (0)::numeric) AS total_amount
   FROM (analytics.fact_payments p
     LEFT JOIN analytics.dim_currency c ON ((p.currency_key = c.currency_key)))
  GROUP BY c.currency_key, c.currency_code, c.currency_name, c.currency_symbol;


ALTER VIEW analytics.v_payment_currency_analytics OWNER TO postgres;

--
-- TOC entry 312 (class 1259 OID 17762)
-- Name: recruitment_stages; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.recruitment_stages (
    stage_id bigint NOT NULL,
    stage_name character varying(100) NOT NULL,
    stage_order integer NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE candidate_recruitment.recruitment_stages OWNER TO postgres;

--
-- TOC entry 421 (class 1259 OID 19133)
-- Name: v_recruitment_pipeline; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_recruitment_pipeline WITH (security_invoker='true') AS
 SELECT rs.stage_id,
    rs.stage_name,
    rs.stage_order,
    count(f.application_id) AS total_applications,
    count(*) FILTER (WHERE (lower((f.application_status)::text) = 'accepted'::text)) AS accepted_applications,
    count(*) FILTER (WHERE (lower((f.application_status)::text) = 'rejected'::text)) AS rejected_applications
   FROM (candidate_recruitment.recruitment_stages rs
     LEFT JOIN analytics.fact_applications f ON ((rs.stage_id = f.stage_id)))
  GROUP BY rs.stage_id, rs.stage_name, rs.stage_order
  ORDER BY rs.stage_order;


ALTER VIEW analytics.v_recruitment_pipeline OWNER TO postgres;

--
-- TOC entry 428 (class 1259 OID 19166)
-- Name: v_subscription_analytics; Type: VIEW; Schema: analytics; Owner: postgres
--

CREATE VIEW analytics.v_subscription_analytics WITH (security_invoker='true') AS
 SELECT sp.plan_name,
    sp.billing_interval,
    s.subscription_status,
    count(*) AS total_subscriptions,
    count(*) FILTER (WHERE (s.auto_renew = true)) AS auto_renew_subscriptions,
    count(*) FILTER (WHERE (s.auto_renew = false)) AS non_auto_renew_subscriptions
   FROM (analytics.fact_subscriptions s
     LEFT JOIN analytics.dim_subscription_plan sp ON ((s.plan_key = sp.plan_key)))
  GROUP BY sp.plan_name, sp.billing_interval, s.subscription_status;


ALTER VIEW analytics.v_subscription_analytics OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 16525)
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE auth.audit_log_entries OWNER TO supabase_auth_admin;

--
-- TOC entry 5492 (class 0 OID 0)
-- Dependencies: 249
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- TOC entry 268 (class 1259 OID 17086)
-- Name: custom_oauth_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.custom_oauth_providers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    provider_type text NOT NULL,
    identifier text NOT NULL,
    name text NOT NULL,
    client_id text NOT NULL,
    client_secret text NOT NULL,
    acceptable_client_ids text[] DEFAULT '{}'::text[] NOT NULL,
    scopes text[] DEFAULT '{}'::text[] NOT NULL,
    pkce_enabled boolean DEFAULT true NOT NULL,
    attribute_mapping jsonb DEFAULT '{}'::jsonb NOT NULL,
    authorization_params jsonb DEFAULT '{}'::jsonb NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    email_optional boolean DEFAULT false NOT NULL,
    issuer text,
    discovery_url text,
    skip_nonce_check boolean DEFAULT false NOT NULL,
    cached_discovery jsonb,
    discovery_cached_at timestamp with time zone,
    authorization_url text,
    token_url text,
    userinfo_url text,
    jwks_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    custom_claims_allowlist text[] DEFAULT '{}'::text[] NOT NULL,
    client_auth_method text DEFAULT 'client_secret'::text NOT NULL,
    client_assertion_audience text,
    CONSTRAINT custom_oauth_providers_authorization_url_https CHECK (((authorization_url IS NULL) OR (authorization_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_authorization_url_length CHECK (((authorization_url IS NULL) OR (char_length(authorization_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_client_id_length CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 512))),
    CONSTRAINT custom_oauth_providers_discovery_url_length CHECK (((discovery_url IS NULL) OR (char_length(discovery_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_identifier_format CHECK ((identifier ~ '^[a-z0-9][a-z0-9:-]{0,48}[a-z0-9]$'::text)),
    CONSTRAINT custom_oauth_providers_issuer_length CHECK (((issuer IS NULL) OR ((char_length(issuer) >= 1) AND (char_length(issuer) <= 2048)))),
    CONSTRAINT custom_oauth_providers_jwks_uri_https CHECK (((jwks_uri IS NULL) OR (jwks_uri ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_jwks_uri_length CHECK (((jwks_uri IS NULL) OR (char_length(jwks_uri) <= 2048))),
    CONSTRAINT custom_oauth_providers_name_length CHECK (((char_length(name) >= 1) AND (char_length(name) <= 100))),
    CONSTRAINT custom_oauth_providers_oauth2_requires_endpoints CHECK (((provider_type <> 'oauth2'::text) OR ((authorization_url IS NOT NULL) AND (token_url IS NOT NULL) AND (userinfo_url IS NOT NULL)))),
    CONSTRAINT custom_oauth_providers_oidc_discovery_url_https CHECK (((provider_type <> 'oidc'::text) OR (discovery_url IS NULL) OR (discovery_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_issuer_https CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NULL) OR (issuer ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_requires_issuer CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NOT NULL))),
    CONSTRAINT custom_oauth_providers_provider_type_check CHECK ((provider_type = ANY (ARRAY['oauth2'::text, 'oidc'::text]))),
    CONSTRAINT custom_oauth_providers_token_url_https CHECK (((token_url IS NULL) OR (token_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_token_url_length CHECK (((token_url IS NULL) OR (char_length(token_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_userinfo_url_https CHECK (((userinfo_url IS NULL) OR (userinfo_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_userinfo_url_length CHECK (((userinfo_url IS NULL) OR (char_length(userinfo_url) <= 2048)))
);


ALTER TABLE auth.custom_oauth_providers OWNER TO supabase_auth_admin;

--
-- TOC entry 262 (class 1259 OID 16891)
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text,
    code_challenge_method auth.code_challenge_method,
    code_challenge text,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone,
    invite_token text,
    referrer text,
    oauth_client_state_id uuid,
    linking_target_id uuid,
    email_optional boolean DEFAULT false NOT NULL
);


ALTER TABLE auth.flow_state OWNER TO supabase_auth_admin;

--
-- TOC entry 5495 (class 0 OID 0)
-- Dependencies: 262
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.flow_state IS 'Stores metadata for all OAuth/SSO login flows';


--
-- TOC entry 253 (class 1259 OID 16688)
-- Name: identities; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE auth.identities OWNER TO supabase_auth_admin;

--
-- TOC entry 5497 (class 0 OID 0)
-- Dependencies: 253
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- TOC entry 5498 (class 0 OID 0)
-- Dependencies: 253
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- TOC entry 248 (class 1259 OID 16518)
-- Name: instances; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


ALTER TABLE auth.instances OWNER TO supabase_auth_admin;

--
-- TOC entry 5500 (class 0 OID 0)
-- Dependencies: 248
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- TOC entry 257 (class 1259 OID 16778)
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


ALTER TABLE auth.mfa_amr_claims OWNER TO supabase_auth_admin;

--
-- TOC entry 5502 (class 0 OID 0)
-- Dependencies: 257
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- TOC entry 256 (class 1259 OID 16766)
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


ALTER TABLE auth.mfa_challenges OWNER TO supabase_auth_admin;

--
-- TOC entry 5504 (class 0 OID 0)
-- Dependencies: 256
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- TOC entry 255 (class 1259 OID 16753)
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid,
    last_webauthn_challenge_data jsonb
);


ALTER TABLE auth.mfa_factors OWNER TO supabase_auth_admin;

--
-- TOC entry 5506 (class 0 OID 0)
-- Dependencies: 255
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- TOC entry 5507 (class 0 OID 0)
-- Dependencies: 255
-- Name: COLUMN mfa_factors.last_webauthn_challenge_data; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.mfa_factors.last_webauthn_challenge_data IS 'Stores the latest WebAuthn challenge data including attestation/assertion for customer verification';


--
-- TOC entry 273 (class 1259 OID 17221)
-- Name: mfa_recovery_code_sets; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_recovery_code_sets (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    mfa_factor_id uuid NOT NULL,
    failed_verification_count integer DEFAULT 0 NOT NULL,
    verification_locked_until timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT mfa_recovery_code_sets_failed_verification_count_check CHECK ((failed_verification_count >= 0))
);


ALTER TABLE auth.mfa_recovery_code_sets OWNER TO supabase_auth_admin;

--
-- TOC entry 274 (class 1259 OID 17244)
-- Name: mfa_recovery_codes; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_recovery_codes (
    id uuid NOT NULL,
    mfa_recovery_code_set_id uuid NOT NULL,
    code_hash text NOT NULL,
    consumed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE auth.mfa_recovery_codes OWNER TO supabase_auth_admin;

--
-- TOC entry 265 (class 1259 OID 17003)
-- Name: oauth_authorizations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_authorizations (
    id uuid NOT NULL,
    authorization_id text NOT NULL,
    client_id uuid NOT NULL,
    user_id uuid,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    state text,
    resource text,
    code_challenge text,
    code_challenge_method auth.code_challenge_method,
    response_type auth.oauth_response_type DEFAULT 'code'::auth.oauth_response_type NOT NULL,
    status auth.oauth_authorization_status DEFAULT 'pending'::auth.oauth_authorization_status NOT NULL,
    authorization_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone DEFAULT (now() + '00:03:00'::interval) NOT NULL,
    approved_at timestamp with time zone,
    nonce text,
    CONSTRAINT oauth_authorizations_authorization_code_length CHECK ((char_length(authorization_code) <= 255)),
    CONSTRAINT oauth_authorizations_code_challenge_length CHECK ((char_length(code_challenge) <= 128)),
    CONSTRAINT oauth_authorizations_expires_at_future CHECK ((expires_at > created_at)),
    CONSTRAINT oauth_authorizations_nonce_length CHECK ((char_length(nonce) <= 255)),
    CONSTRAINT oauth_authorizations_redirect_uri_length CHECK ((char_length(redirect_uri) <= 2048)),
    CONSTRAINT oauth_authorizations_resource_length CHECK ((char_length(resource) <= 2048)),
    CONSTRAINT oauth_authorizations_scope_length CHECK ((char_length(scope) <= 4096)),
    CONSTRAINT oauth_authorizations_state_length CHECK ((char_length(state) <= 4096))
);


ALTER TABLE auth.oauth_authorizations OWNER TO supabase_auth_admin;

--
-- TOC entry 267 (class 1259 OID 17076)
-- Name: oauth_client_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_client_states (
    id uuid NOT NULL,
    provider_type text NOT NULL,
    code_verifier text,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE auth.oauth_client_states OWNER TO supabase_auth_admin;

--
-- TOC entry 5512 (class 0 OID 0)
-- Dependencies: 267
-- Name: TABLE oauth_client_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.oauth_client_states IS 'Stores OAuth states for third-party provider authentication flows where Supabase acts as the OAuth client.';


--
-- TOC entry 264 (class 1259 OID 16973)
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_secret_hash text,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    client_type auth.oauth_client_type DEFAULT 'confidential'::auth.oauth_client_type NOT NULL,
    token_endpoint_auth_method text NOT NULL,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048)),
    CONSTRAINT oauth_clients_token_endpoint_auth_method_check CHECK ((token_endpoint_auth_method = ANY (ARRAY['client_secret_basic'::text, 'client_secret_post'::text, 'none'::text])))
);


ALTER TABLE auth.oauth_clients OWNER TO supabase_auth_admin;

--
-- TOC entry 266 (class 1259 OID 17036)
-- Name: oauth_consents; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_consents (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    client_id uuid NOT NULL,
    scopes text NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT oauth_consents_revoked_after_granted CHECK (((revoked_at IS NULL) OR (revoked_at >= granted_at))),
    CONSTRAINT oauth_consents_scopes_length CHECK ((char_length(scopes) <= 2048)),
    CONSTRAINT oauth_consents_scopes_not_empty CHECK ((char_length(TRIM(BOTH FROM scopes)) > 0))
);


ALTER TABLE auth.oauth_consents OWNER TO supabase_auth_admin;

--
-- TOC entry 263 (class 1259 OID 16941)
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    link_token_hash text,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


ALTER TABLE auth.one_time_tokens OWNER TO supabase_auth_admin;

--
-- TOC entry 247 (class 1259 OID 16507)
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


ALTER TABLE auth.refresh_tokens OWNER TO supabase_auth_admin;

--
-- TOC entry 5517 (class 0 OID 0)
-- Dependencies: 247
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- TOC entry 246 (class 1259 OID 16506)
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: supabase_auth_admin
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE auth.refresh_tokens_id_seq OWNER TO supabase_auth_admin;

--
-- TOC entry 5519 (class 0 OID 0)
-- Dependencies: 246
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: supabase_auth_admin
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- TOC entry 260 (class 1259 OID 16820)
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    dedicated_scope boolean,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


ALTER TABLE auth.saml_providers OWNER TO supabase_auth_admin;

--
-- TOC entry 5521 (class 0 OID 0)
-- Dependencies: 260
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- TOC entry 261 (class 1259 OID 16838)
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


ALTER TABLE auth.saml_relay_states OWNER TO supabase_auth_admin;

--
-- TOC entry 5523 (class 0 OID 0)
-- Dependencies: 261
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- TOC entry 250 (class 1259 OID 16533)
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


ALTER TABLE auth.schema_migrations OWNER TO supabase_auth_admin;

--
-- TOC entry 5525 (class 0 OID 0)
-- Dependencies: 250
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- TOC entry 272 (class 1259 OID 17200)
-- Name: scim_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.scim_tokens (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    token_hash text NOT NULL,
    prefix text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    revoked_at timestamp with time zone,
    last_used_at timestamp with time zone,
    CONSTRAINT scim_tokens_expires_at_future CHECK (((expires_at IS NULL) OR (expires_at > created_at))),
    CONSTRAINT scim_tokens_revoked_after_created CHECK (((revoked_at IS NULL) OR (revoked_at >= created_at))),
    CONSTRAINT scim_tokens_token_hash_check CHECK ((token_hash ~ '^[0-9a-f]{64}$'::text))
);


ALTER TABLE auth.scim_tokens OWNER TO supabase_auth_admin;

--
-- TOC entry 271 (class 1259 OID 17169)
-- Name: scim_users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.scim_users (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    user_id uuid,
    resource jsonb NOT NULL,
    user_name text GENERATED ALWAYS AS (lower((resource ->> 'userName'::text))) STORED NOT NULL,
    external_id text GENERATED ALWAYS AS ((resource ->> 'externalId'::text)) STORED,
    active boolean GENERATED ALWAYS AS (COALESCE(((resource ->> 'active'::text))::boolean, true)) STORED NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE auth.scim_users OWNER TO supabase_auth_admin;

--
-- TOC entry 254 (class 1259 OID 16718)
-- Name: sessions; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text,
    oauth_client_id uuid,
    refresh_token_hmac_key text,
    refresh_token_counter bigint,
    scopes text,
    CONSTRAINT sessions_scopes_length CHECK ((char_length(scopes) <= 4096))
);


ALTER TABLE auth.sessions OWNER TO supabase_auth_admin;

--
-- TOC entry 5529 (class 0 OID 0)
-- Dependencies: 254
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- TOC entry 5530 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- TOC entry 5531 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN sessions.refresh_token_hmac_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_hmac_key IS 'Holds a HMAC-SHA256 key used to sign refresh tokens for this session.';


--
-- TOC entry 5532 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN sessions.refresh_token_counter; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_counter IS 'Holds the ID (counter) of the last issued refresh token.';


--
-- TOC entry 259 (class 1259 OID 16805)
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


ALTER TABLE auth.sso_domains OWNER TO supabase_auth_admin;

--
-- TOC entry 5534 (class 0 OID 0)
-- Dependencies: 259
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- TOC entry 258 (class 1259 OID 16796)
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


ALTER TABLE auth.sso_providers OWNER TO supabase_auth_admin;

--
-- TOC entry 5536 (class 0 OID 0)
-- Dependencies: 258
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- TOC entry 5537 (class 0 OID 0)
-- Dependencies: 258
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- TOC entry 245 (class 1259 OID 16495)
-- Name: users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


ALTER TABLE auth.users OWNER TO supabase_auth_admin;

--
-- TOC entry 5539 (class 0 OID 0)
-- Dependencies: 245
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- TOC entry 5540 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- TOC entry 270 (class 1259 OID 17151)
-- Name: webauthn_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_challenges (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    challenge_type text NOT NULL,
    session_data jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    CONSTRAINT webauthn_challenges_challenge_type_check CHECK ((challenge_type = ANY (ARRAY['signup'::text, 'registration'::text, 'authentication'::text])))
);


ALTER TABLE auth.webauthn_challenges OWNER TO supabase_auth_admin;

--
-- TOC entry 269 (class 1259 OID 17128)
-- Name: webauthn_credentials; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_credentials (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    credential_id bytea NOT NULL,
    public_key bytea NOT NULL,
    attestation_type text DEFAULT ''::text NOT NULL,
    aaguid uuid,
    sign_count bigint DEFAULT 0 NOT NULL,
    transports jsonb DEFAULT '[]'::jsonb NOT NULL,
    backup_eligible boolean DEFAULT false NOT NULL,
    backed_up boolean DEFAULT false NOT NULL,
    friendly_name text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


ALTER TABLE auth.webauthn_credentials OWNER TO supabase_auth_admin;

--
-- TOC entry 292 (class 1259 OID 17670)
-- Name: application_status_history; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.application_status_history (
    history_id bigint NOT NULL,
    application_id bigint NOT NULL,
    previous_status character varying(30),
    new_status character varying(30) NOT NULL,
    changed_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    remarks text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT application_status_history_new_status_check CHECK (((new_status)::text = ANY (ARRAY[('submitted'::character varying)::text, ('under_review'::character varying)::text, ('shortlisted'::character varying)::text, ('rejected'::character varying)::text, ('selected'::character varying)::text, ('withdrawn'::character varying)::text])))
);


ALTER TABLE candidate_recruitment.application_status_history OWNER TO postgres;

--
-- TOC entry 293 (class 1259 OID 17677)
-- Name: application_status_history_history_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.application_status_history ALTER COLUMN history_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.application_status_history_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 294 (class 1259 OID 17678)
-- Name: candidate_education; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.candidate_education (
    education_id bigint NOT NULL,
    candidate_id bigint NOT NULL,
    institution_name character varying(255) NOT NULL,
    degree character varying(150) NOT NULL,
    specialization character varying(150),
    start_date date,
    end_date date,
    grade character varying(50),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT candidate_education_check CHECK (((end_date IS NULL) OR (start_date IS NULL) OR (end_date >= start_date)))
);


ALTER TABLE candidate_recruitment.candidate_education OWNER TO postgres;

--
-- TOC entry 295 (class 1259 OID 17685)
-- Name: candidate_education_education_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_education ALTER COLUMN education_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.candidate_education_education_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 296 (class 1259 OID 17686)
-- Name: candidate_experience; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.candidate_experience (
    experience_id bigint NOT NULL,
    candidate_id bigint NOT NULL,
    company_name character varying(255) NOT NULL,
    job_title character varying(150) NOT NULL,
    employment_type character varying(50),
    start_date date,
    end_date date,
    is_current boolean DEFAULT false NOT NULL,
    description text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT candidate_experience_check CHECK (((end_date IS NULL) OR (start_date IS NULL) OR (end_date >= start_date))),
    CONSTRAINT candidate_experience_check1 CHECK (((NOT is_current) OR (end_date IS NULL)))
);


ALTER TABLE candidate_recruitment.candidate_experience OWNER TO postgres;

--
-- TOC entry 297 (class 1259 OID 17695)
-- Name: candidate_experience_experience_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_experience ALTER COLUMN experience_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.candidate_experience_experience_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 298 (class 1259 OID 17696)
-- Name: candidate_profiles; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.candidate_profiles (
    candidate_id bigint NOT NULL,
    first_name character varying(100) NOT NULL,
    last_name character varying(100),
    email character varying(255) NOT NULL,
    phone character varying(20),
    date_of_birth date,
    city_id bigint,
    professional_summary text,
    linkedin_url character varying(500),
    github_url character varying(500),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    user_id bigint,
    created_by bigint,
    updated_by bigint
);


ALTER TABLE candidate_recruitment.candidate_profiles OWNER TO postgres;

--
-- TOC entry 5550 (class 0 OID 0)
-- Dependencies: 298
-- Name: COLUMN candidate_profiles.email; Type: COMMENT; Schema: candidate_recruitment; Owner: postgres
--

COMMENT ON COLUMN candidate_recruitment.candidate_profiles.email IS 'Sensitivity: Personal - Confidential';


--
-- TOC entry 5551 (class 0 OID 0)
-- Dependencies: 298
-- Name: COLUMN candidate_profiles.phone; Type: COMMENT; Schema: candidate_recruitment; Owner: postgres
--

COMMENT ON COLUMN candidate_recruitment.candidate_profiles.phone IS 'Sensitivity: Personal - Confidential';


--
-- TOC entry 5552 (class 0 OID 0)
-- Dependencies: 298
-- Name: COLUMN candidate_profiles.date_of_birth; Type: COMMENT; Schema: candidate_recruitment; Owner: postgres
--

COMMENT ON COLUMN candidate_recruitment.candidate_profiles.date_of_birth IS 'Sensitivity: Personal - Restricted';


--
-- TOC entry 299 (class 1259 OID 17703)
-- Name: candidate_profiles_candidate_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_profiles ALTER COLUMN candidate_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.candidate_profiles_candidate_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 300 (class 1259 OID 17704)
-- Name: candidate_projects; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.candidate_projects (
    project_id bigint NOT NULL,
    candidate_id bigint NOT NULL,
    project_title character varying(255) NOT NULL,
    project_description text,
    technologies_used text,
    project_url character varying(500),
    start_date date,
    end_date date,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT candidate_projects_check CHECK (((end_date IS NULL) OR (start_date IS NULL) OR (end_date >= start_date)))
);


ALTER TABLE candidate_recruitment.candidate_projects OWNER TO postgres;

--
-- TOC entry 301 (class 1259 OID 17711)
-- Name: candidate_projects_project_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_projects ALTER COLUMN project_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.candidate_projects_project_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 302 (class 1259 OID 17712)
-- Name: candidate_resumes; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.candidate_resumes (
    resume_id bigint NOT NULL,
    candidate_id bigint NOT NULL,
    file_name character varying(255) NOT NULL,
    file_type character varying(50) NOT NULL,
    file_size_bytes bigint,
    storage_provider character varying(50),
    storage_path text NOT NULL,
    is_primary boolean DEFAULT false NOT NULL,
    uploaded_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT candidate_resumes_file_size_bytes_check CHECK (((file_size_bytes IS NULL) OR (file_size_bytes >= 0)))
);


ALTER TABLE candidate_recruitment.candidate_resumes OWNER TO postgres;

--
-- TOC entry 5557 (class 0 OID 0)
-- Dependencies: 302
-- Name: COLUMN candidate_resumes.resume_id; Type: COMMENT; Schema: candidate_recruitment; Owner: postgres
--

COMMENT ON COLUMN candidate_recruitment.candidate_resumes.resume_id IS 'Sensitivity: Internal - Resume record identifier';


--
-- TOC entry 303 (class 1259 OID 17720)
-- Name: candidate_resumes_resume_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_resumes ALTER COLUMN resume_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.candidate_resumes_resume_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 304 (class 1259 OID 17721)
-- Name: candidate_skills; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.candidate_skills (
    candidate_skill_id bigint NOT NULL,
    candidate_id bigint NOT NULL,
    skill_id bigint NOT NULL,
    proficiency_level character varying(30),
    years_of_experience numeric(4,1),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT candidate_skills_years_of_experience_check CHECK (((years_of_experience IS NULL) OR (years_of_experience >= (0)::numeric)))
);


ALTER TABLE candidate_recruitment.candidate_skills OWNER TO postgres;

--
-- TOC entry 305 (class 1259 OID 17725)
-- Name: candidate_skills_candidate_skill_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_skills ALTER COLUMN candidate_skill_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.candidate_skills_candidate_skill_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 306 (class 1259 OID 17726)
-- Name: interviews; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.interviews (
    interview_id bigint NOT NULL,
    application_id bigint NOT NULL,
    interview_round integer DEFAULT 1 NOT NULL,
    interview_type character varying(50),
    interviewer_name character varying(150),
    scheduled_at timestamp with time zone NOT NULL,
    duration_minutes integer,
    meeting_link text,
    interview_status character varying(30) DEFAULT 'scheduled'::character varying NOT NULL,
    feedback text,
    rating numeric(3,1),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT interviews_duration_minutes_check CHECK (((duration_minutes IS NULL) OR (duration_minutes > 0))),
    CONSTRAINT interviews_interview_round_check CHECK ((interview_round > 0)),
    CONSTRAINT interviews_interview_status_check CHECK (((interview_status)::text = ANY (ARRAY[('scheduled'::character varying)::text, ('completed'::character varying)::text, ('cancelled'::character varying)::text, ('rescheduled'::character varying)::text]))),
    CONSTRAINT interviews_rating_check CHECK (((rating IS NULL) OR ((rating >= (0)::numeric) AND (rating <= (10)::numeric))))
);


ALTER TABLE candidate_recruitment.interviews OWNER TO postgres;

--
-- TOC entry 307 (class 1259 OID 17738)
-- Name: interviews_interview_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.interviews ALTER COLUMN interview_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.interviews_interview_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 308 (class 1259 OID 17739)
-- Name: job_applications; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.job_applications (
    application_id bigint NOT NULL,
    candidate_id bigint NOT NULL,
    job_id bigint NOT NULL,
    stage_id bigint,
    application_status character varying(30) DEFAULT 'submitted'::character varying NOT NULL,
    applied_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT job_applications_application_status_check CHECK (((application_status)::text = ANY (ARRAY[('submitted'::character varying)::text, ('under_review'::character varying)::text, ('shortlisted'::character varying)::text, ('rejected'::character varying)::text, ('selected'::character varying)::text, ('withdrawn'::character varying)::text])))
);


ALTER TABLE candidate_recruitment.job_applications OWNER TO postgres;

--
-- TOC entry 309 (class 1259 OID 17746)
-- Name: job_applications_application_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.job_applications ALTER COLUMN application_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.job_applications_application_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 310 (class 1259 OID 17747)
-- Name: job_postings; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.job_postings (
    job_id bigint NOT NULL,
    organisation_id bigint NOT NULL,
    job_title character varying(200) NOT NULL,
    department character varying(150),
    job_description text NOT NULL,
    employment_type character varying(50),
    work_mode character varying(30),
    location character varying(200),
    minimum_salary numeric(12,2),
    maximum_salary numeric(12,2),
    openings integer DEFAULT 1 NOT NULL,
    job_status character varying(30) DEFAULT 'draft'::character varying NOT NULL,
    posted_at timestamp with time zone,
    closing_date date,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    currency_id bigint,
    CONSTRAINT job_postings_check CHECK (((minimum_salary IS NULL) OR (maximum_salary IS NULL) OR (maximum_salary >= minimum_salary))),
    CONSTRAINT job_postings_job_status_check CHECK (((job_status)::text = ANY (ARRAY[('draft'::character varying)::text, ('published'::character varying)::text, ('closed'::character varying)::text, ('cancelled'::character varying)::text]))),
    CONSTRAINT job_postings_maximum_salary_check CHECK (((maximum_salary IS NULL) OR (maximum_salary >= (0)::numeric))),
    CONSTRAINT job_postings_minimum_salary_check CHECK (((minimum_salary IS NULL) OR (minimum_salary >= (0)::numeric))),
    CONSTRAINT job_postings_openings_check CHECK ((openings > 0)),
    CONSTRAINT job_postings_salary_currency_check CHECK ((((minimum_salary IS NULL) AND (maximum_salary IS NULL)) OR (currency_id IS NOT NULL))),
    CONSTRAINT job_postings_work_mode_check CHECK (((work_mode IS NULL) OR ((work_mode)::text = ANY (ARRAY[('onsite'::character varying)::text, ('remote'::character varying)::text, ('hybrid'::character varying)::text]))))
);


ALTER TABLE candidate_recruitment.job_postings OWNER TO postgres;

--
-- TOC entry 311 (class 1259 OID 17761)
-- Name: job_postings_job_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.job_postings ALTER COLUMN job_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.job_postings_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 313 (class 1259 OID 17766)
-- Name: recruitment_stages_stage_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.recruitment_stages ALTER COLUMN stage_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.recruitment_stages_stage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 314 (class 1259 OID 17767)
-- Name: skills; Type: TABLE; Schema: candidate_recruitment; Owner: postgres
--

CREATE TABLE candidate_recruitment.skills (
    skill_id bigint NOT NULL,
    skill_name character varying(100) NOT NULL,
    skill_category character varying(100),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE candidate_recruitment.skills OWNER TO postgres;

--
-- TOC entry 315 (class 1259 OID 17770)
-- Name: skills_skill_id_seq; Type: SEQUENCE; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.skills ALTER COLUMN skill_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME candidate_recruitment.skills_skill_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 316 (class 1259 OID 17771)
-- Name: v_application_tracking; Type: VIEW; Schema: candidate_recruitment; Owner: postgres
--

CREATE VIEW candidate_recruitment.v_application_tracking WITH (security_invoker='true') AS
 SELECT ja.application_id,
    cp.first_name,
    cp.last_name,
    cp.email,
    jp.job_title,
    ja.application_status,
    rs.stage_name,
    ( SELECT count(*) AS count
           FROM candidate_recruitment.application_status_history h
          WHERE (h.application_id = ja.application_id)) AS history_records,
    ( SELECT count(*) AS count
           FROM candidate_recruitment.interviews i
          WHERE (i.application_id = ja.application_id)) AS interview_count
   FROM (((candidate_recruitment.job_applications ja
     JOIN candidate_recruitment.candidate_profiles cp ON ((ja.candidate_id = cp.candidate_id)))
     JOIN candidate_recruitment.job_postings jp ON ((ja.job_id = jp.job_id)))
     JOIN candidate_recruitment.recruitment_stages rs ON ((ja.stage_id = rs.stage_id)));


ALTER VIEW candidate_recruitment.v_application_tracking OWNER TO postgres;

--
-- TOC entry 317 (class 1259 OID 17776)
-- Name: v_candidate_profile_report; Type: VIEW; Schema: candidate_recruitment; Owner: postgres
--

CREATE VIEW candidate_recruitment.v_candidate_profile_report WITH (security_invoker='true') AS
 SELECT cp.candidate_id,
    cp.first_name,
    cp.last_name,
    cp.email,
    cp.phone,
    cp.professional_summary,
    ce.institution_name,
    ce.degree,
    ce.specialization,
    exp.company_name,
    exp.job_title,
    s.skill_name,
    cs.proficiency_level
   FROM ((((candidate_recruitment.candidate_profiles cp
     LEFT JOIN candidate_recruitment.candidate_education ce ON ((cp.candidate_id = ce.candidate_id)))
     LEFT JOIN candidate_recruitment.candidate_experience exp ON ((cp.candidate_id = exp.candidate_id)))
     LEFT JOIN candidate_recruitment.candidate_skills cs ON ((cp.candidate_id = cs.candidate_id)))
     LEFT JOIN candidate_recruitment.skills s ON ((cs.skill_id = s.skill_id)));


ALTER VIEW candidate_recruitment.v_candidate_profile_report OWNER TO postgres;

--
-- TOC entry 318 (class 1259 OID 17781)
-- Name: v_interview_schedule; Type: VIEW; Schema: candidate_recruitment; Owner: postgres
--

CREATE VIEW candidate_recruitment.v_interview_schedule WITH (security_invoker='true') AS
 SELECT i.interview_id,
    cp.first_name,
    cp.last_name,
    cp.email,
    jp.job_title,
    i.interview_round,
    i.interview_type,
    i.interviewer_name,
    i.scheduled_at,
    i.duration_minutes,
    i.interview_status,
    i.meeting_link
   FROM (((candidate_recruitment.interviews i
     JOIN candidate_recruitment.job_applications ja ON ((i.application_id = ja.application_id)))
     JOIN candidate_recruitment.candidate_profiles cp ON ((ja.candidate_id = cp.candidate_id)))
     JOIN candidate_recruitment.job_postings jp ON ((ja.job_id = jp.job_id)));


ALTER VIEW candidate_recruitment.v_interview_schedule OWNER TO postgres;

--
-- TOC entry 319 (class 1259 OID 17786)
-- Name: v_recruitment_pipeline; Type: VIEW; Schema: candidate_recruitment; Owner: postgres
--

CREATE VIEW candidate_recruitment.v_recruitment_pipeline WITH (security_invoker='true') AS
 SELECT rs.stage_id,
    rs.stage_name,
    rs.stage_order,
    count(ja.application_id) AS total_applications
   FROM (candidate_recruitment.recruitment_stages rs
     LEFT JOIN candidate_recruitment.job_applications ja ON ((rs.stage_id = ja.stage_id)))
  GROUP BY rs.stage_id, rs.stage_name, rs.stage_order
  ORDER BY rs.stage_order;


ALTER VIEW candidate_recruitment.v_recruitment_pipeline OWNER TO postgres;

--
-- TOC entry 320 (class 1259 OID 17790)
-- Name: cities; Type: TABLE; Schema: common; Owner: postgres
--

CREATE TABLE common.cities (
    city_id bigint NOT NULL,
    state_id bigint NOT NULL,
    city_name character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE common.cities OWNER TO postgres;

--
-- TOC entry 321 (class 1259 OID 17794)
-- Name: cities_city_id_seq; Type: SEQUENCE; Schema: common; Owner: postgres
--

ALTER TABLE common.cities ALTER COLUMN city_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME common.cities_city_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 322 (class 1259 OID 17795)
-- Name: countries; Type: TABLE; Schema: common; Owner: postgres
--

CREATE TABLE common.countries (
    country_id bigint NOT NULL,
    country_name character varying(100) NOT NULL,
    country_code character(2) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE common.countries OWNER TO postgres;

--
-- TOC entry 323 (class 1259 OID 17799)
-- Name: countries_country_id_seq; Type: SEQUENCE; Schema: common; Owner: postgres
--

ALTER TABLE common.countries ALTER COLUMN country_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME common.countries_country_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 324 (class 1259 OID 17800)
-- Name: currencies; Type: TABLE; Schema: common; Owner: postgres
--

CREATE TABLE common.currencies (
    currency_id bigint NOT NULL,
    currency_code character(3) NOT NULL,
    currency_name character varying(100) NOT NULL,
    currency_symbol character varying(10),
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE common.currencies OWNER TO postgres;

--
-- TOC entry 325 (class 1259 OID 17803)
-- Name: currencies_currency_id_seq; Type: SEQUENCE; Schema: common; Owner: postgres
--

ALTER TABLE common.currencies ALTER COLUMN currency_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME common.currencies_currency_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 326 (class 1259 OID 17804)
-- Name: languages; Type: TABLE; Schema: common; Owner: postgres
--

CREATE TABLE common.languages (
    language_id bigint NOT NULL,
    language_name character varying(100) NOT NULL,
    language_code character varying(10) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE common.languages OWNER TO postgres;

--
-- TOC entry 327 (class 1259 OID 17807)
-- Name: languages_language_id_seq; Type: SEQUENCE; Schema: common; Owner: postgres
--

ALTER TABLE common.languages ALTER COLUMN language_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME common.languages_language_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 328 (class 1259 OID 17808)
-- Name: states; Type: TABLE; Schema: common; Owner: postgres
--

CREATE TABLE common.states (
    state_id bigint NOT NULL,
    country_id bigint NOT NULL,
    state_name character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE common.states OWNER TO postgres;

--
-- TOC entry 329 (class 1259 OID 17812)
-- Name: states_state_id_seq; Type: SEQUENCE; Schema: common; Owner: postgres
--

ALTER TABLE common.states ALTER COLUMN state_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME common.states_state_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 371 (class 1259 OID 18518)
-- Name: financial_transactions; Type: TABLE; Schema: finance; Owner: postgres
--

CREATE TABLE finance.financial_transactions (
    financial_transaction_id bigint NOT NULL,
    user_id bigint NOT NULL,
    payment_id bigint,
    transaction_type character varying(30) NOT NULL,
    amount numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    transaction_status character varying(25) NOT NULL,
    reference_number character varying(120) NOT NULL,
    description character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT financial_transactions_amount_check CHECK ((amount >= (0)::numeric)),
    CONSTRAINT financial_transactions_transaction_status_check CHECK (((transaction_status)::text = ANY ((ARRAY['pending'::character varying, 'completed'::character varying, 'failed'::character varying, 'reversed'::character varying])::text[]))),
    CONSTRAINT financial_transactions_transaction_type_check CHECK (((transaction_type)::text = ANY ((ARRAY['payment'::character varying, 'commission'::character varying, 'payout'::character varying, 'refund'::character varying, 'subscription'::character varying, 'adjustment'::character varying])::text[])))
);


ALTER TABLE finance.financial_transactions OWNER TO postgres;

--
-- TOC entry 370 (class 1259 OID 18517)
-- Name: financial_transactions_financial_transaction_id_seq; Type: SEQUENCE; Schema: finance; Owner: postgres
--

ALTER TABLE finance.financial_transactions ALTER COLUMN financial_transaction_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME finance.financial_transactions_financial_transaction_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 361 (class 1259 OID 18408)
-- Name: freelancer_payouts; Type: TABLE; Schema: finance; Owner: postgres
--

CREATE TABLE finance.freelancer_payouts (
    payout_id bigint NOT NULL,
    freelancer_id bigint NOT NULL,
    payment_id bigint NOT NULL,
    amount numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    payout_status character varying(25) DEFAULT 'scheduled'::character varying NOT NULL,
    payout_reference character varying(120),
    payout_date timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT freelancer_payouts_amount_check CHECK ((amount > (0)::numeric)),
    CONSTRAINT freelancer_payouts_payout_status_check CHECK (((payout_status)::text = ANY ((ARRAY['scheduled'::character varying, 'processing'::character varying, 'completed'::character varying, 'failed'::character varying, 'on_hold'::character varying])::text[])))
);


ALTER TABLE finance.freelancer_payouts OWNER TO postgres;

--
-- TOC entry 360 (class 1259 OID 18407)
-- Name: freelancer_payouts_payout_id_seq; Type: SEQUENCE; Schema: finance; Owner: postgres
--

ALTER TABLE finance.freelancer_payouts ALTER COLUMN payout_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME finance.freelancer_payouts_payout_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 359 (class 1259 OID 18371)
-- Name: invoices; Type: TABLE; Schema: finance; Owner: postgres
--

CREATE TABLE finance.invoices (
    invoice_id bigint NOT NULL,
    invoice_number character varying(50) NOT NULL,
    contract_id bigint NOT NULL,
    payer_user_id bigint NOT NULL,
    payee_user_id bigint NOT NULL,
    subtotal numeric(12,2) NOT NULL,
    tax_amount numeric(12,2) DEFAULT 0 NOT NULL,
    total_amount numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    invoice_status character varying(25) DEFAULT 'issued'::character varying NOT NULL,
    issue_date date DEFAULT CURRENT_DATE NOT NULL,
    due_date date NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_invoices_dates CHECK ((due_date >= issue_date)),
    CONSTRAINT invoices_check CHECK ((total_amount = (subtotal + tax_amount))),
    CONSTRAINT invoices_invoice_status_check CHECK (((invoice_status)::text = ANY ((ARRAY['draft'::character varying, 'issued'::character varying, 'paid'::character varying, 'overdue'::character varying, 'void'::character varying])::text[]))),
    CONSTRAINT invoices_subtotal_check CHECK ((subtotal >= (0)::numeric)),
    CONSTRAINT invoices_tax_amount_check CHECK ((tax_amount >= (0)::numeric))
);


ALTER TABLE finance.invoices OWNER TO postgres;

--
-- TOC entry 358 (class 1259 OID 18370)
-- Name: invoices_invoice_id_seq; Type: SEQUENCE; Schema: finance; Owner: postgres
--

ALTER TABLE finance.invoices ALTER COLUMN invoice_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME finance.invoices_invoice_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 357 (class 1259 OID 18336)
-- Name: payment_transactions; Type: TABLE; Schema: finance; Owner: postgres
--

CREATE TABLE finance.payment_transactions (
    payment_id bigint NOT NULL,
    contract_id bigint,
    payer_user_id bigint NOT NULL,
    payee_user_id bigint NOT NULL,
    amount numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    payment_method character varying(30) NOT NULL,
    payment_status character varying(25) DEFAULT 'initiated'::character varying NOT NULL,
    provider_reference character varying(120),
    transaction_date timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT payment_transactions_amount_check CHECK ((amount > (0)::numeric)),
    CONSTRAINT payment_transactions_payment_method_check CHECK (((payment_method)::text = ANY ((ARRAY['upi'::character varying, 'card_tokenized'::character varying, 'bank_transfer'::character varying, 'wallet'::character varying, 'simulated'::character varying])::text[]))),
    CONSTRAINT payment_transactions_payment_status_check CHECK (((payment_status)::text = ANY ((ARRAY['initiated'::character varying, 'pending'::character varying, 'held_simulated_escrow'::character varying, 'succeeded'::character varying, 'failed'::character varying, 'refunded'::character varying])::text[])))
);


ALTER TABLE finance.payment_transactions OWNER TO postgres;

--
-- TOC entry 356 (class 1259 OID 18335)
-- Name: payment_transactions_payment_id_seq; Type: SEQUENCE; Schema: finance; Owner: postgres
--

ALTER TABLE finance.payment_transactions ALTER COLUMN payment_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME finance.payment_transactions_payment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 363 (class 1259 OID 18435)
-- Name: platform_commissions; Type: TABLE; Schema: finance; Owner: postgres
--

CREATE TABLE finance.platform_commissions (
    commission_id bigint NOT NULL,
    payment_id bigint NOT NULL,
    commission_rate numeric(5,2) NOT NULL,
    commission_amount numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT platform_commissions_commission_amount_check CHECK ((commission_amount >= (0)::numeric)),
    CONSTRAINT platform_commissions_commission_rate_check CHECK (((commission_rate >= (0)::numeric) AND (commission_rate <= (100)::numeric)))
);


ALTER TABLE finance.platform_commissions OWNER TO postgres;

--
-- TOC entry 362 (class 1259 OID 18434)
-- Name: platform_commissions_commission_id_seq; Type: SEQUENCE; Schema: finance; Owner: postgres
--

ALTER TABLE finance.platform_commissions ALTER COLUMN commission_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME finance.platform_commissions_commission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 365 (class 1259 OID 18456)
-- Name: refunds; Type: TABLE; Schema: finance; Owner: postgres
--

CREATE TABLE finance.refunds (
    refund_id bigint NOT NULL,
    payment_id bigint NOT NULL,
    refund_amount numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    refund_reason character varying(255) NOT NULL,
    refund_status character varying(25) DEFAULT 'requested'::character varying NOT NULL,
    provider_reference character varying(120),
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    processed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT refunds_refund_amount_check CHECK ((refund_amount > (0)::numeric)),
    CONSTRAINT refunds_refund_status_check CHECK (((refund_status)::text = ANY ((ARRAY['requested'::character varying, 'approved'::character varying, 'processed'::character varying, 'rejected'::character varying, 'failed'::character varying])::text[])))
);


ALTER TABLE finance.refunds OWNER TO postgres;

--
-- TOC entry 364 (class 1259 OID 18455)
-- Name: refunds_refund_id_seq; Type: SEQUENCE; Schema: finance; Owner: postgres
--

ALTER TABLE finance.refunds ALTER COLUMN refund_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME finance.refunds_refund_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 367 (class 1259 OID 18478)
-- Name: subscription_plans; Type: TABLE; Schema: finance; Owner: postgres
--

CREATE TABLE finance.subscription_plans (
    plan_id bigint NOT NULL,
    plan_name character varying(100) NOT NULL,
    description character varying(255),
    price numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    billing_interval character varying(20) NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT subscription_plans_billing_interval_check CHECK (((billing_interval)::text = ANY ((ARRAY['monthly'::character varying, 'quarterly'::character varying, 'annual'::character varying])::text[]))),
    CONSTRAINT subscription_plans_price_check CHECK ((price >= (0)::numeric))
);


ALTER TABLE finance.subscription_plans OWNER TO postgres;

--
-- TOC entry 366 (class 1259 OID 18477)
-- Name: subscription_plans_plan_id_seq; Type: SEQUENCE; Schema: finance; Owner: postgres
--

ALTER TABLE finance.subscription_plans ALTER COLUMN plan_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME finance.subscription_plans_plan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 369 (class 1259 OID 18495)
-- Name: user_subscriptions; Type: TABLE; Schema: finance; Owner: postgres
--

CREATE TABLE finance.user_subscriptions (
    subscription_id bigint NOT NULL,
    user_id bigint NOT NULL,
    plan_id bigint NOT NULL,
    subscription_status character varying(25) DEFAULT 'active'::character varying NOT NULL,
    start_date date DEFAULT CURRENT_DATE NOT NULL,
    end_date date NOT NULL,
    auto_renew boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT chk_user_sub_dates CHECK ((end_date >= start_date)),
    CONSTRAINT user_subscriptions_subscription_status_check CHECK (((subscription_status)::text = ANY ((ARRAY['trial'::character varying, 'active'::character varying, 'past_due'::character varying, 'cancelled'::character varying, 'expired'::character varying])::text[])))
);


ALTER TABLE finance.user_subscriptions OWNER TO postgres;

--
-- TOC entry 368 (class 1259 OID 18494)
-- Name: user_subscriptions_subscription_id_seq; Type: SEQUENCE; Schema: finance; Owner: postgres
--

ALTER TABLE finance.user_subscriptions ALTER COLUMN subscription_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME finance.user_subscriptions_subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 377 (class 1259 OID 18587)
-- Name: v_freelancer_payout_summary; Type: VIEW; Schema: finance; Owner: postgres
--

CREATE VIEW finance.v_freelancer_payout_summary AS
 SELECT freelancer_id,
    payout_status,
    currency_id,
    count(*) AS payout_count,
    sum(amount) AS total_paid
   FROM finance.freelancer_payouts
  GROUP BY freelancer_id, payout_status, currency_id;


ALTER VIEW finance.v_freelancer_payout_summary OWNER TO postgres;

--
-- TOC entry 376 (class 1259 OID 18583)
-- Name: v_payment_summary; Type: VIEW; Schema: finance; Owner: postgres
--

CREATE VIEW finance.v_payment_summary AS
 SELECT payment_status,
    currency_id,
    count(*) AS payment_count,
    sum(amount) AS total_amount
   FROM finance.payment_transactions
  GROUP BY payment_status, currency_id;


ALTER VIEW finance.v_payment_summary OWNER TO postgres;

--
-- TOC entry 378 (class 1259 OID 18591)
-- Name: v_platform_revenue_summary; Type: VIEW; Schema: finance; Owner: postgres
--

CREATE VIEW finance.v_platform_revenue_summary AS
 SELECT currency_id,
    count(*) AS commission_count,
    sum(commission_amount) AS total_commission_revenue
   FROM finance.platform_commissions
  GROUP BY currency_id;


ALTER VIEW finance.v_platform_revenue_summary OWNER TO postgres;

--
-- TOC entry 379 (class 1259 OID 18595)
-- Name: v_subscription_summary; Type: VIEW; Schema: finance; Owner: postgres
--

CREATE VIEW finance.v_subscription_summary AS
 SELECT sp.plan_name,
    us.subscription_status,
    count(us.subscription_id) AS subscriber_count
   FROM (finance.user_subscriptions us
     JOIN finance.subscription_plans sp ON ((sp.plan_id = us.plan_id)))
  GROUP BY sp.plan_name, us.subscription_status;


ALTER VIEW finance.v_subscription_summary OWNER TO postgres;

--
-- TOC entry 341 (class 1259 OID 18127)
-- Name: freelancer_profiles; Type: TABLE; Schema: gig_marketplace; Owner: postgres
--

CREATE TABLE gig_marketplace.freelancer_profiles (
    freelancer_id bigint NOT NULL,
    user_id bigint NOT NULL,
    candidate_id bigint,
    professional_title character varying(150) NOT NULL,
    bio text,
    hourly_rate numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    experience_years numeric(4,1) DEFAULT 0,
    portfolio_url text,
    availability_status character varying(30) DEFAULT 'available'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT freelancer_profiles_availability_status_check CHECK (((availability_status)::text = ANY ((ARRAY['available'::character varying, 'busy'::character varying, 'unavailable'::character varying])::text[]))),
    CONSTRAINT freelancer_profiles_experience_years_check CHECK ((experience_years >= (0)::numeric)),
    CONSTRAINT freelancer_profiles_hourly_rate_check CHECK ((hourly_rate >= (0)::numeric))
);


ALTER TABLE gig_marketplace.freelancer_profiles OWNER TO postgres;

--
-- TOC entry 340 (class 1259 OID 18126)
-- Name: freelancer_profiles_freelancer_id_seq; Type: SEQUENCE; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE gig_marketplace.freelancer_profiles ALTER COLUMN freelancer_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME gig_marketplace.freelancer_profiles_freelancer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 343 (class 1259 OID 18161)
-- Name: gig_categories; Type: TABLE; Schema: gig_marketplace; Owner: postgres
--

CREATE TABLE gig_marketplace.gig_categories (
    category_id bigint NOT NULL,
    category_name character varying(100) NOT NULL,
    description character varying(255),
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE gig_marketplace.gig_categories OWNER TO postgres;

--
-- TOC entry 342 (class 1259 OID 18160)
-- Name: gig_categories_category_id_seq; Type: SEQUENCE; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE gig_marketplace.gig_categories ALTER COLUMN category_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME gig_marketplace.gig_categories_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 349 (class 1259 OID 18230)
-- Name: gig_contracts; Type: TABLE; Schema: gig_marketplace; Owner: postgres
--

CREATE TABLE gig_marketplace.gig_contracts (
    contract_id bigint NOT NULL,
    gig_id bigint NOT NULL,
    proposal_id bigint NOT NULL,
    client_user_id bigint NOT NULL,
    freelancer_id bigint NOT NULL,
    contract_amount numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    contract_status character varying(25) DEFAULT 'active'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT chk_gig_contracts_dates CHECK ((end_date >= start_date)),
    CONSTRAINT gig_contracts_contract_amount_check CHECK ((contract_amount > (0)::numeric)),
    CONSTRAINT gig_contracts_contract_status_check CHECK (((contract_status)::text = ANY ((ARRAY['active'::character varying, 'paused'::character varying, 'completed'::character varying, 'terminated'::character varying, 'disputed'::character varying])::text[])))
);


ALTER TABLE gig_marketplace.gig_contracts OWNER TO postgres;

--
-- TOC entry 348 (class 1259 OID 18229)
-- Name: gig_contracts_contract_id_seq; Type: SEQUENCE; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE gig_marketplace.gig_contracts ALTER COLUMN contract_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME gig_marketplace.gig_contracts_contract_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 345 (class 1259 OID 18171)
-- Name: gig_listings; Type: TABLE; Schema: gig_marketplace; Owner: postgres
--

CREATE TABLE gig_marketplace.gig_listings (
    gig_id bigint NOT NULL,
    organisation_id bigint NOT NULL,
    category_id bigint NOT NULL,
    gig_title character varying(200) NOT NULL,
    description text NOT NULL,
    required_skills text,
    budget_min numeric(12,2) NOT NULL,
    budget_max numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    deadline date NOT NULL,
    gig_status character varying(25) DEFAULT 'open'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT gig_listings_budget_min_check CHECK ((budget_min >= (0)::numeric)),
    CONSTRAINT gig_listings_check CHECK ((budget_max >= budget_min)),
    CONSTRAINT gig_listings_gig_status_check CHECK (((gig_status)::text = ANY ((ARRAY['draft'::character varying, 'open'::character varying, 'in_progress'::character varying, 'completed'::character varying, 'cancelled'::character varying, 'closed'::character varying])::text[])))
);


ALTER TABLE gig_marketplace.gig_listings OWNER TO postgres;

--
-- TOC entry 344 (class 1259 OID 18170)
-- Name: gig_listings_gig_id_seq; Type: SEQUENCE; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE gig_marketplace.gig_listings ALTER COLUMN gig_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME gig_marketplace.gig_listings_gig_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 351 (class 1259 OID 18269)
-- Name: gig_milestones; Type: TABLE; Schema: gig_marketplace; Owner: postgres
--

CREATE TABLE gig_marketplace.gig_milestones (
    milestone_id bigint NOT NULL,
    contract_id bigint NOT NULL,
    milestone_title character varying(150) NOT NULL,
    description text,
    amount numeric(12,2) NOT NULL,
    due_date date NOT NULL,
    milestone_status character varying(25) DEFAULT 'pending'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT gig_milestones_amount_check CHECK ((amount >= (0)::numeric)),
    CONSTRAINT gig_milestones_milestone_status_check CHECK (((milestone_status)::text = ANY ((ARRAY['pending'::character varying, 'in_progress'::character varying, 'submitted'::character varying, 'approved'::character varying, 'rejected'::character varying, 'paid'::character varying])::text[])))
);


ALTER TABLE gig_marketplace.gig_milestones OWNER TO postgres;

--
-- TOC entry 350 (class 1259 OID 18268)
-- Name: gig_milestones_milestone_id_seq; Type: SEQUENCE; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE gig_marketplace.gig_milestones ALTER COLUMN milestone_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME gig_marketplace.gig_milestones_milestone_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 347 (class 1259 OID 18200)
-- Name: gig_proposals; Type: TABLE; Schema: gig_marketplace; Owner: postgres
--

CREATE TABLE gig_marketplace.gig_proposals (
    proposal_id bigint NOT NULL,
    gig_id bigint NOT NULL,
    freelancer_id bigint NOT NULL,
    proposed_amount numeric(12,2) NOT NULL,
    currency_id bigint NOT NULL,
    estimated_days integer NOT NULL,
    cover_letter text,
    proposal_status character varying(25) DEFAULT 'submitted'::character varying NOT NULL,
    submitted_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT gig_proposals_estimated_days_check CHECK ((estimated_days > 0)),
    CONSTRAINT gig_proposals_proposal_status_check CHECK (((proposal_status)::text = ANY ((ARRAY['submitted'::character varying, 'shortlisted'::character varying, 'accepted'::character varying, 'rejected'::character varying, 'withdrawn'::character varying])::text[]))),
    CONSTRAINT gig_proposals_proposed_amount_check CHECK ((proposed_amount > (0)::numeric))
);


ALTER TABLE gig_marketplace.gig_proposals OWNER TO postgres;

--
-- TOC entry 346 (class 1259 OID 18199)
-- Name: gig_proposals_proposal_id_seq; Type: SEQUENCE; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE gig_marketplace.gig_proposals ALTER COLUMN proposal_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME gig_marketplace.gig_proposals_proposal_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 355 (class 1259 OID 18308)
-- Name: gig_reviews; Type: TABLE; Schema: gig_marketplace; Owner: postgres
--

CREATE TABLE gig_marketplace.gig_reviews (
    review_id bigint NOT NULL,
    contract_id bigint NOT NULL,
    reviewer_user_id bigint NOT NULL,
    reviewee_user_id bigint NOT NULL,
    rating smallint NOT NULL,
    comments text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_gig_reviews_not_self CHECK ((reviewer_user_id <> reviewee_user_id)),
    CONSTRAINT gig_reviews_rating_check CHECK (((rating >= 1) AND (rating <= 5)))
);


ALTER TABLE gig_marketplace.gig_reviews OWNER TO postgres;

--
-- TOC entry 354 (class 1259 OID 18307)
-- Name: gig_reviews_review_id_seq; Type: SEQUENCE; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE gig_marketplace.gig_reviews ALTER COLUMN review_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME gig_marketplace.gig_reviews_review_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 353 (class 1259 OID 18287)
-- Name: gig_submissions; Type: TABLE; Schema: gig_marketplace; Owner: postgres
--

CREATE TABLE gig_marketplace.gig_submissions (
    submission_id bigint NOT NULL,
    milestone_id bigint NOT NULL,
    submission_url character varying(500),
    submission_notes text,
    submitted_at timestamp with time zone DEFAULT now() NOT NULL,
    review_status character varying(25) DEFAULT 'pending'::character varying NOT NULL,
    reviewed_at timestamp with time zone,
    reviewer_user_id bigint,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT gig_submissions_review_status_check CHECK (((review_status)::text = ANY ((ARRAY['pending'::character varying, 'approved'::character varying, 'revision_requested'::character varying, 'rejected'::character varying])::text[])))
);


ALTER TABLE gig_marketplace.gig_submissions OWNER TO postgres;

--
-- TOC entry 352 (class 1259 OID 18286)
-- Name: gig_submissions_submission_id_seq; Type: SEQUENCE; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE gig_marketplace.gig_submissions ALTER COLUMN submission_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME gig_marketplace.gig_submissions_submission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 373 (class 1259 OID 18568)
-- Name: v_freelancer_proposal_report; Type: VIEW; Schema: gig_marketplace; Owner: postgres
--

CREATE VIEW gig_marketplace.v_freelancer_proposal_report AS
 SELECT gp.proposal_id,
    gp.gig_id,
    gl.gig_title,
    gp.freelancer_id,
    fp.professional_title,
    gp.proposed_amount,
    gp.currency_id,
    gp.estimated_days,
    gp.proposal_status,
    gp.submitted_at
   FROM ((gig_marketplace.gig_proposals gp
     JOIN gig_marketplace.gig_listings gl ON ((gl.gig_id = gp.gig_id)))
     JOIN gig_marketplace.freelancer_profiles fp ON ((fp.freelancer_id = gp.freelancer_id)));


ALTER VIEW gig_marketplace.v_freelancer_proposal_report OWNER TO postgres;

--
-- TOC entry 374 (class 1259 OID 18573)
-- Name: v_gig_contract_report; Type: VIEW; Schema: gig_marketplace; Owner: postgres
--

CREATE VIEW gig_marketplace.v_gig_contract_report AS
 SELECT c.contract_id,
    gl.gig_title,
    c.client_user_id,
    c.freelancer_id,
    c.contract_amount,
    c.currency_id,
    c.start_date,
    c.end_date,
    c.contract_status
   FROM (gig_marketplace.gig_contracts c
     JOIN gig_marketplace.gig_listings gl ON ((gl.gig_id = c.gig_id)));


ALTER VIEW gig_marketplace.v_gig_contract_report OWNER TO postgres;

--
-- TOC entry 372 (class 1259 OID 18563)
-- Name: v_gig_listing_report; Type: VIEW; Schema: gig_marketplace; Owner: postgres
--

CREATE VIEW gig_marketplace.v_gig_listing_report AS
SELECT
    NULL::bigint AS gig_id,
    NULL::character varying(200) AS gig_title,
    NULL::character varying(100) AS category_name,
    NULL::bigint AS organisation_id,
    NULL::numeric(12,2) AS budget_min,
    NULL::numeric(12,2) AS budget_max,
    NULL::bigint AS currency_id,
    NULL::date AS deadline,
    NULL::character varying(25) AS gig_status,
    NULL::bigint AS total_proposals;


ALTER VIEW gig_marketplace.v_gig_listing_report OWNER TO postgres;

--
-- TOC entry 375 (class 1259 OID 18578)
-- Name: v_gig_milestone_report; Type: VIEW; Schema: gig_marketplace; Owner: postgres
--

CREATE VIEW gig_marketplace.v_gig_milestone_report AS
SELECT
    NULL::bigint AS milestone_id,
    NULL::bigint AS contract_id,
    NULL::character varying(150) AS milestone_title,
    NULL::numeric(12,2) AS amount,
    NULL::date AS due_date,
    NULL::character varying(25) AS milestone_status,
    NULL::bigint AS submission_count;


ALTER VIEW gig_marketplace.v_gig_milestone_report OWNER TO postgres;

--
-- TOC entry 339 (class 1259 OID 18032)
-- Name: organisation_memberships; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.organisation_memberships (
    membership_id bigint NOT NULL,
    user_id bigint NOT NULL,
    organisation_id bigint NOT NULL,
    role_id bigint NOT NULL,
    membership_status character varying(20) DEFAULT 'active'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT organisation_memberships_status_check CHECK (((membership_status)::text = ANY ((ARRAY['active'::character varying, 'inactive'::character varying, 'pending'::character varying])::text[])))
);


ALTER TABLE public.organisation_memberships OWNER TO postgres;

--
-- TOC entry 338 (class 1259 OID 18031)
-- Name: organisation_memberships_membership_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.organisation_memberships ALTER COLUMN membership_id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.organisation_memberships_membership_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 330 (class 1259 OID 17813)
-- Name: organisations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.organisations (
    organisation_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    org_type character varying(50) NOT NULL,
    verification_status character varying(50) NOT NULL,
    status character varying(50) NOT NULL,
    website_url text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    CONSTRAINT chk_organisations_org_type CHECK (((org_type)::text = ANY ((ARRAY['consultant_firm'::character varying, 'employer'::character varying, 'institution'::character varying, 'staffing_agency'::character varying])::text[]))),
    CONSTRAINT chk_organisations_status CHECK (((status)::text = ANY ((ARRAY['active'::character varying, 'inactive'::character varying, 'suspended'::character varying])::text[]))),
    CONSTRAINT chk_organisations_verification_status CHECK (((verification_status)::text = ANY ((ARRAY['pending'::character varying, 'verified'::character varying])::text[])))
);


ALTER TABLE public.organisations OWNER TO postgres;

--
-- TOC entry 331 (class 1259 OID 17820)
-- Name: organisations_organisation_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.organisations ALTER COLUMN organisation_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.organisations_organisation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 332 (class 1259 OID 17821)
-- Name: permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.permissions (
    permission_id bigint NOT NULL,
    code character varying(100) NOT NULL,
    module_name character varying(100) NOT NULL,
    description text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.permissions OWNER TO postgres;

--
-- TOC entry 333 (class 1259 OID 17826)
-- Name: permissions_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.permissions ALTER COLUMN permission_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.permissions_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 380 (class 1259 OID 18729)
-- Name: role_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role_permissions (
    role_id bigint NOT NULL,
    permission_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_by bigint
);


ALTER TABLE public.role_permissions OWNER TO postgres;

--
-- TOC entry 334 (class 1259 OID 17827)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    role_id bigint NOT NULL,
    code character varying(50) NOT NULL,
    display_name character varying(100) NOT NULL,
    is_system_role boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    created_by bigint,
    updated_by bigint,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 335 (class 1259 OID 17831)
-- Name: roles_role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.roles ALTER COLUMN role_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.roles_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 336 (class 1259 OID 17832)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id bigint NOT NULL,
    email character varying(255) NOT NULL,
    phone_e164 character varying(32),
    phone_country_code character varying(8),
    full_name character varying(255),
    account_status character varying(50) DEFAULT 'active'::character varying NOT NULL,
    is_email_verified boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    auth_user_id uuid,
    created_by bigint,
    updated_by bigint
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 5591 (class 0 OID 0)
-- Dependencies: 336
-- Name: COLUMN users.email; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.users.email IS 'Sensitivity: Personal - Confidential';


--
-- TOC entry 5592 (class 0 OID 0)
-- Dependencies: 336
-- Name: COLUMN users.phone_e164; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.users.phone_e164 IS 'Sensitivity: Personal - Confidential';


--
-- TOC entry 5593 (class 0 OID 0)
-- Dependencies: 336
-- Name: COLUMN users.phone_country_code; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.users.phone_country_code IS 'Sensitivity: Personal - Confidential';


--
-- TOC entry 5594 (class 0 OID 0)
-- Dependencies: 336
-- Name: COLUMN users.is_email_verified; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.users.is_email_verified IS 'Sensitivity: Internal - Account verification status';


--
-- TOC entry 337 (class 1259 OID 17841)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.users ALTER COLUMN user_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 278 (class 1259 OID 17351)
-- Name: messages; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT timezone('utc'::text, clock_timestamp()) NOT NULL,
    inserted_at timestamp without time zone DEFAULT timezone('utc'::text, clock_timestamp()) NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    skip_broadcast boolean DEFAULT false NOT NULL,
    expires_at timestamp without time zone
)
PARTITION BY RANGE (inserted_at);


ALTER TABLE realtime.messages OWNER TO supabase_realtime_admin;

--
-- TOC entry 279 (class 1259 OID 17359)
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone DEFAULT now()
);


ALTER TABLE realtime.schema_migrations OWNER TO supabase_admin;

--
-- TOC entry 280 (class 1259 OID 17362)
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    action_filter text DEFAULT '*'::text,
    selected_columns text[],
    CONSTRAINT subscription_action_filter_check CHECK ((action_filter = ANY (ARRAY['*'::text, 'INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE realtime.subscription OWNER TO supabase_realtime_admin;

--
-- TOC entry 281 (class 1259 OID 17372)
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 290 (class 1259 OID 17614)
-- Name: bucket_lifecycle_states; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.bucket_lifecycle_states (
    bucket_id text NOT NULL,
    generation uuid,
    next_run_at timestamp with time zone,
    claim_id uuid,
    claim_until timestamp with time zone,
    continuation jsonb,
    last_started_at timestamp with time zone,
    last_completed_at timestamp with time zone,
    last_success_at timestamp with time zone,
    last_result jsonb,
    failure_count integer DEFAULT 0 NOT NULL,
    last_error jsonb,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT bucket_lifecycle_continuation_object_check CHECK (((continuation IS NULL) OR (jsonb_typeof(continuation) = 'object'::text))),
    CONSTRAINT bucket_lifecycle_failure_count_check CHECK ((failure_count >= 0)),
    CONSTRAINT bucket_lifecycle_last_result_object_check CHECK (((last_result IS NULL) OR (jsonb_typeof(last_result) = 'object'::text))),
    CONSTRAINT bucket_lifecycle_recovery_due_check CHECK (((next_run_at IS NOT NULL) OR (NOT jsonb_path_exists(COALESCE(continuation, '{}'::jsonb), '$."batch"."inFlight"'::jsonpath))))
);


ALTER TABLE storage.bucket_lifecycle_states OWNER TO supabase_storage_admin;

--
-- TOC entry 283 (class 1259 OID 17397)
-- Name: buckets; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL,
    versioning_status text DEFAULT 'DISABLED'::text NOT NULL,
    lifecycle_configuration jsonb,
    lifecycle_configuration_generation uuid,
    CONSTRAINT buckets_lifecycle_configuration_pair_check CHECK (((lifecycle_configuration IS NULL) = (lifecycle_configuration_generation IS NULL))),
    CONSTRAINT buckets_lifecycle_configuration_shape_check CHECK (((lifecycle_configuration IS NULL) OR ((jsonb_typeof(lifecycle_configuration) = 'object'::text) AND (lifecycle_configuration ? 'rules'::text) AND
CASE
    WHEN (jsonb_typeof((lifecycle_configuration -> 'rules'::text)) = 'array'::text) THEN ((jsonb_array_length((lifecycle_configuration -> 'rules'::text)) >= 1) AND (jsonb_array_length((lifecycle_configuration -> 'rules'::text)) <= 1000))
    ELSE false
END))),
    CONSTRAINT buckets_lifecycle_configuration_standard_only_check CHECK (((type = 'STANDARD'::storage.buckettype) OR ((lifecycle_configuration IS NULL) AND (lifecycle_configuration_generation IS NULL)))),
    CONSTRAINT buckets_versioning_standard_only_check CHECK (((type = 'STANDARD'::storage.buckettype) OR (versioning_status = 'DISABLED'::text))),
    CONSTRAINT buckets_versioning_status_check CHECK ((versioning_status = ANY (ARRAY['DISABLED'::text, 'ENABLED'::text, 'SUSPENDED'::text])))
);


ALTER TABLE storage.buckets OWNER TO supabase_storage_admin;

--
-- TOC entry 5601 (class 0 OID 0)
-- Dependencies: 283
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- TOC entry 287 (class 1259 OID 17524)
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_analytics (
    name text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE storage.buckets_analytics OWNER TO supabase_storage_admin;

--
-- TOC entry 288 (class 1259 OID 17537)
-- Name: buckets_vectors; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_vectors (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'VECTOR'::storage.buckettype NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.buckets_vectors OWNER TO supabase_storage_admin;

--
-- TOC entry 291 (class 1259 OID 17642)
-- Name: lifecycle_abandoned_artifacts; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.lifecycle_abandoned_artifacts (
    bucket_id text NOT NULL,
    key text NOT NULL,
    name text NOT NULL,
    version text,
    attempted_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.lifecycle_abandoned_artifacts OWNER TO supabase_storage_admin;

--
-- TOC entry 282 (class 1259 OID 17384)
-- Name: migrations; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE storage.migrations OWNER TO supabase_storage_admin;

--
-- TOC entry 284 (class 1259 OID 17414)
-- Name: objects; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb,
    archived_at timestamp with time zone,
    is_delete_marker boolean DEFAULT false NOT NULL,
    is_versioned boolean DEFAULT false NOT NULL
);


ALTER TABLE storage.objects OWNER TO supabase_storage_admin;

--
-- TOC entry 5606 (class 0 OID 0)
-- Dependencies: 284
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- TOC entry 285 (class 1259 OID 17464)
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb,
    metadata jsonb
);


ALTER TABLE storage.s3_multipart_uploads OWNER TO supabase_storage_admin;

--
-- TOC entry 286 (class 1259 OID 17478)
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.s3_multipart_uploads_parts OWNER TO supabase_storage_admin;

--
-- TOC entry 289 (class 1259 OID 17547)
-- Name: vector_indexes; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.vector_indexes (
    id text DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    bucket_id text NOT NULL,
    data_type text NOT NULL,
    dimension integer NOT NULL,
    distance_metric text NOT NULL,
    metadata_configuration jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.vector_indexes OWNER TO supabase_storage_admin;

--
-- TOC entry 4088 (class 2604 OID 16510)
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- TOC entry 4825 (class 2606 OID 18808)
-- Name: dim_candidate dim_candidate_candidate_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_candidate
    ADD CONSTRAINT dim_candidate_candidate_id_key UNIQUE (candidate_id);


--
-- TOC entry 4827 (class 2606 OID 18806)
-- Name: dim_candidate dim_candidate_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_candidate
    ADD CONSTRAINT dim_candidate_pkey PRIMARY KEY (candidate_key);


--
-- TOC entry 4813 (class 2606 OID 18784)
-- Name: dim_currency dim_currency_currency_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_currency
    ADD CONSTRAINT dim_currency_currency_id_key UNIQUE (currency_id);


--
-- TOC entry 4815 (class 2606 OID 18782)
-- Name: dim_currency dim_currency_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_currency
    ADD CONSTRAINT dim_currency_pkey PRIMARY KEY (currency_key);


--
-- TOC entry 4805 (class 2606 OID 18768)
-- Name: dim_date dim_date_full_date_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_date
    ADD CONSTRAINT dim_date_full_date_key UNIQUE (full_date);


--
-- TOC entry 4807 (class 2606 OID 18766)
-- Name: dim_date dim_date_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_date
    ADD CONSTRAINT dim_date_pkey PRIMARY KEY (date_key);


--
-- TOC entry 4829 (class 2606 OID 18821)
-- Name: dim_freelancer dim_freelancer_freelancer_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_freelancer
    ADD CONSTRAINT dim_freelancer_freelancer_id_key UNIQUE (freelancer_id);


--
-- TOC entry 4831 (class 2606 OID 18819)
-- Name: dim_freelancer dim_freelancer_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_freelancer
    ADD CONSTRAINT dim_freelancer_pkey PRIMARY KEY (freelancer_key);


--
-- TOC entry 4837 (class 2606 OID 18864)
-- Name: dim_gig dim_gig_gig_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_gig
    ADD CONSTRAINT dim_gig_gig_id_key UNIQUE (gig_id);


--
-- TOC entry 4839 (class 2606 OID 18862)
-- Name: dim_gig dim_gig_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_gig
    ADD CONSTRAINT dim_gig_pkey PRIMARY KEY (gig_key);


--
-- TOC entry 4833 (class 2606 OID 18841)
-- Name: dim_job dim_job_job_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_job
    ADD CONSTRAINT dim_job_job_id_key UNIQUE (job_id);


--
-- TOC entry 4835 (class 2606 OID 18839)
-- Name: dim_job dim_job_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_job
    ADD CONSTRAINT dim_job_pkey PRIMARY KEY (job_key);


--
-- TOC entry 4817 (class 2606 OID 18792)
-- Name: dim_location dim_location_city_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_location
    ADD CONSTRAINT dim_location_city_id_key UNIQUE (city_id);


--
-- TOC entry 4819 (class 2606 OID 18790)
-- Name: dim_location dim_location_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_location
    ADD CONSTRAINT dim_location_pkey PRIMARY KEY (location_key);


--
-- TOC entry 4809 (class 2606 OID 18776)
-- Name: dim_organisation dim_organisation_organisation_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_organisation
    ADD CONSTRAINT dim_organisation_organisation_id_key UNIQUE (organisation_id);


--
-- TOC entry 4811 (class 2606 OID 18774)
-- Name: dim_organisation dim_organisation_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_organisation
    ADD CONSTRAINT dim_organisation_pkey PRIMARY KEY (organisation_key);


--
-- TOC entry 4841 (class 2606 OID 18880)
-- Name: dim_subscription_plan dim_subscription_plan_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_subscription_plan
    ADD CONSTRAINT dim_subscription_plan_pkey PRIMARY KEY (plan_key);


--
-- TOC entry 4843 (class 2606 OID 18882)
-- Name: dim_subscription_plan dim_subscription_plan_plan_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_subscription_plan
    ADD CONSTRAINT dim_subscription_plan_plan_id_key UNIQUE (plan_id);


--
-- TOC entry 4821 (class 2606 OID 18798)
-- Name: dim_user dim_user_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_user
    ADD CONSTRAINT dim_user_pkey PRIMARY KEY (user_key);


--
-- TOC entry 4823 (class 2606 OID 18800)
-- Name: dim_user dim_user_user_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_user
    ADD CONSTRAINT dim_user_user_id_key UNIQUE (user_id);


--
-- TOC entry 4851 (class 2606 OID 18920)
-- Name: fact_application_status_history fact_application_status_history_history_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_application_status_history
    ADD CONSTRAINT fact_application_status_history_history_id_key UNIQUE (history_id);


--
-- TOC entry 4853 (class 2606 OID 18918)
-- Name: fact_application_status_history fact_application_status_history_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_application_status_history
    ADD CONSTRAINT fact_application_status_history_pkey PRIMARY KEY (history_fact_key);


--
-- TOC entry 4845 (class 2606 OID 18896)
-- Name: fact_applications fact_applications_application_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_applications
    ADD CONSTRAINT fact_applications_application_id_key UNIQUE (application_id);


--
-- TOC entry 4847 (class 2606 OID 18894)
-- Name: fact_applications fact_applications_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_applications
    ADD CONSTRAINT fact_applications_pkey PRIMARY KEY (application_fact_key);


--
-- TOC entry 4883 (class 2606 OID 19059)
-- Name: fact_financial_transactions fact_financial_transactions_financial_transaction_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_financial_transactions
    ADD CONSTRAINT fact_financial_transactions_financial_transaction_id_key UNIQUE (financial_transaction_id);


--
-- TOC entry 4885 (class 2606 OID 19057)
-- Name: fact_financial_transactions fact_financial_transactions_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_financial_transactions
    ADD CONSTRAINT fact_financial_transactions_pkey PRIMARY KEY (transaction_fact_key);


--
-- TOC entry 4890 (class 2606 OID 19083)
-- Name: fact_freelancer_payouts fact_freelancer_payouts_payout_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_freelancer_payouts
    ADD CONSTRAINT fact_freelancer_payouts_payout_id_key UNIQUE (payout_id);


--
-- TOC entry 4892 (class 2606 OID 19081)
-- Name: fact_freelancer_payouts fact_freelancer_payouts_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_freelancer_payouts
    ADD CONSTRAINT fact_freelancer_payouts_pkey PRIMARY KEY (payout_fact_key);


--
-- TOC entry 4867 (class 2606 OID 18977)
-- Name: fact_gig_contracts fact_gig_contracts_contract_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_contracts
    ADD CONSTRAINT fact_gig_contracts_contract_id_key UNIQUE (contract_id);


--
-- TOC entry 4869 (class 2606 OID 18975)
-- Name: fact_gig_contracts fact_gig_contracts_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_contracts
    ADD CONSTRAINT fact_gig_contracts_pkey PRIMARY KEY (contract_fact_key);


--
-- TOC entry 4873 (class 2606 OID 19016)
-- Name: fact_gig_milestones fact_gig_milestones_milestone_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_milestones
    ADD CONSTRAINT fact_gig_milestones_milestone_id_key UNIQUE (milestone_id);


--
-- TOC entry 4875 (class 2606 OID 19014)
-- Name: fact_gig_milestones fact_gig_milestones_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_milestones
    ADD CONSTRAINT fact_gig_milestones_pkey PRIMARY KEY (milestone_fact_key);


--
-- TOC entry 4861 (class 2606 OID 18946)
-- Name: fact_gig_proposals fact_gig_proposals_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_proposals
    ADD CONSTRAINT fact_gig_proposals_pkey PRIMARY KEY (proposal_fact_key);


--
-- TOC entry 4863 (class 2606 OID 18948)
-- Name: fact_gig_proposals fact_gig_proposals_proposal_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_proposals
    ADD CONSTRAINT fact_gig_proposals_proposal_id_key UNIQUE (proposal_id);


--
-- TOC entry 4856 (class 2606 OID 18934)
-- Name: fact_interviews fact_interviews_interview_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_interviews
    ADD CONSTRAINT fact_interviews_interview_id_key UNIQUE (interview_id);


--
-- TOC entry 4858 (class 2606 OID 18932)
-- Name: fact_interviews fact_interviews_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_interviews
    ADD CONSTRAINT fact_interviews_pkey PRIMARY KEY (interview_fact_key);


--
-- TOC entry 4878 (class 2606 OID 19030)
-- Name: fact_payments fact_payments_payment_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_payments
    ADD CONSTRAINT fact_payments_payment_id_key UNIQUE (payment_id);


--
-- TOC entry 4880 (class 2606 OID 19028)
-- Name: fact_payments fact_payments_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_payments
    ADD CONSTRAINT fact_payments_pkey PRIMARY KEY (payment_fact_key);


--
-- TOC entry 4896 (class 2606 OID 19105)
-- Name: fact_subscriptions fact_subscriptions_pkey; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_subscriptions
    ADD CONSTRAINT fact_subscriptions_pkey PRIMARY KEY (subscription_fact_key);


--
-- TOC entry 4898 (class 2606 OID 19107)
-- Name: fact_subscriptions fact_subscriptions_subscription_id_key; Type: CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_subscriptions
    ADD CONSTRAINT fact_subscriptions_subscription_id_key UNIQUE (subscription_id);


--
-- TOC entry 4489 (class 2606 OID 16791)
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- TOC entry 4458 (class 2606 OID 16531)
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- TOC entry 4545 (class 2606 OID 17123)
-- Name: custom_oauth_providers custom_oauth_providers_identifier_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_identifier_key UNIQUE (identifier);


--
-- TOC entry 4547 (class 2606 OID 17121)
-- Name: custom_oauth_providers custom_oauth_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_pkey PRIMARY KEY (id);


--
-- TOC entry 4512 (class 2606 OID 16897)
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- TOC entry 4467 (class 2606 OID 16915)
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- TOC entry 4469 (class 2606 OID 16925)
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- TOC entry 4456 (class 2606 OID 16524)
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- TOC entry 4491 (class 2606 OID 16784)
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- TOC entry 4487 (class 2606 OID 16772)
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- TOC entry 4479 (class 2606 OID 16965)
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- TOC entry 4481 (class 2606 OID 16759)
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- TOC entry 4575 (class 2606 OID 17233)
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_mfa_factor_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_mfa_factor_id_key UNIQUE (mfa_factor_id);


--
-- TOC entry 4577 (class 2606 OID 17229)
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_pkey PRIMARY KEY (id);


--
-- TOC entry 4579 (class 2606 OID 17231)
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_user_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_user_id_key UNIQUE (user_id);


--
-- TOC entry 4581 (class 2606 OID 17251)
-- Name: mfa_recovery_codes mfa_recovery_codes_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_codes
    ADD CONSTRAINT mfa_recovery_codes_pkey PRIMARY KEY (id);


--
-- TOC entry 4526 (class 2606 OID 17024)
-- Name: oauth_authorizations oauth_authorizations_authorization_code_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_code_key UNIQUE (authorization_code);


--
-- TOC entry 4528 (class 2606 OID 17022)
-- Name: oauth_authorizations oauth_authorizations_authorization_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_id_key UNIQUE (authorization_id);


--
-- TOC entry 4530 (class 2606 OID 17020)
-- Name: oauth_authorizations oauth_authorizations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_pkey PRIMARY KEY (id);


--
-- TOC entry 4540 (class 2606 OID 17082)
-- Name: oauth_client_states oauth_client_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_client_states
    ADD CONSTRAINT oauth_client_states_pkey PRIMARY KEY (id);


--
-- TOC entry 4523 (class 2606 OID 16984)
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- TOC entry 4534 (class 2606 OID 17046)
-- Name: oauth_consents oauth_consents_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_pkey PRIMARY KEY (id);


--
-- TOC entry 4536 (class 2606 OID 17048)
-- Name: oauth_consents oauth_consents_user_client_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_client_unique UNIQUE (user_id, client_id);


--
-- TOC entry 4517 (class 2606 OID 16950)
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 4450 (class 2606 OID 16514)
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 4453 (class 2606 OID 16701)
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- TOC entry 4501 (class 2606 OID 16831)
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- TOC entry 4503 (class 2606 OID 16829)
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- TOC entry 4508 (class 2606 OID 16845)
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- TOC entry 4461 (class 2606 OID 16537)
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- TOC entry 4570 (class 2606 OID 17210)
-- Name: scim_tokens scim_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_tokens
    ADD CONSTRAINT scim_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 4562 (class 2606 OID 17180)
-- Name: scim_users scim_users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_pkey PRIMARY KEY (id);


--
-- TOC entry 4474 (class 2606 OID 16722)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 4498 (class 2606 OID 16812)
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- TOC entry 4493 (class 2606 OID 16803)
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- TOC entry 4443 (class 2606 OID 16885)
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- TOC entry 4445 (class 2606 OID 16501)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4555 (class 2606 OID 17160)
-- Name: webauthn_challenges webauthn_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_pkey PRIMARY KEY (id);


--
-- TOC entry 4551 (class 2606 OID 17143)
-- Name: webauthn_credentials webauthn_credentials_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_pkey PRIMARY KEY (id);


--
-- TOC entry 4631 (class 2606 OID 17843)
-- Name: application_status_history application_status_history_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.application_status_history
    ADD CONSTRAINT application_status_history_pkey PRIMARY KEY (history_id);


--
-- TOC entry 4634 (class 2606 OID 17845)
-- Name: candidate_education candidate_education_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_education
    ADD CONSTRAINT candidate_education_pkey PRIMARY KEY (education_id);


--
-- TOC entry 4637 (class 2606 OID 17847)
-- Name: candidate_experience candidate_experience_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_experience
    ADD CONSTRAINT candidate_experience_pkey PRIMARY KEY (experience_id);


--
-- TOC entry 4640 (class 2606 OID 17849)
-- Name: candidate_profiles candidate_profiles_email_key; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_profiles
    ADD CONSTRAINT candidate_profiles_email_key UNIQUE (email);


--
-- TOC entry 4642 (class 2606 OID 17851)
-- Name: candidate_profiles candidate_profiles_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_profiles
    ADD CONSTRAINT candidate_profiles_pkey PRIMARY KEY (candidate_id);


--
-- TOC entry 4646 (class 2606 OID 17853)
-- Name: candidate_projects candidate_projects_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_projects
    ADD CONSTRAINT candidate_projects_pkey PRIMARY KEY (project_id);


--
-- TOC entry 4649 (class 2606 OID 17855)
-- Name: candidate_resumes candidate_resumes_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_resumes
    ADD CONSTRAINT candidate_resumes_pkey PRIMARY KEY (resume_id);


--
-- TOC entry 4653 (class 2606 OID 17857)
-- Name: candidate_skills candidate_skills_candidate_id_skill_id_key; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_skills
    ADD CONSTRAINT candidate_skills_candidate_id_skill_id_key UNIQUE (candidate_id, skill_id);


--
-- TOC entry 4655 (class 2606 OID 17859)
-- Name: candidate_skills candidate_skills_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_skills
    ADD CONSTRAINT candidate_skills_pkey PRIMARY KEY (candidate_skill_id);


--
-- TOC entry 4660 (class 2606 OID 17861)
-- Name: interviews interviews_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.interviews
    ADD CONSTRAINT interviews_pkey PRIMARY KEY (interview_id);


--
-- TOC entry 4665 (class 2606 OID 17863)
-- Name: job_applications job_applications_candidate_id_job_id_key; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.job_applications
    ADD CONSTRAINT job_applications_candidate_id_job_id_key UNIQUE (candidate_id, job_id);


--
-- TOC entry 4667 (class 2606 OID 17865)
-- Name: job_applications job_applications_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.job_applications
    ADD CONSTRAINT job_applications_pkey PRIMARY KEY (application_id);


--
-- TOC entry 4670 (class 2606 OID 17867)
-- Name: job_postings job_postings_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.job_postings
    ADD CONSTRAINT job_postings_pkey PRIMARY KEY (job_id);


--
-- TOC entry 4673 (class 2606 OID 17869)
-- Name: recruitment_stages recruitment_stages_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.recruitment_stages
    ADD CONSTRAINT recruitment_stages_pkey PRIMARY KEY (stage_id);


--
-- TOC entry 4675 (class 2606 OID 17871)
-- Name: recruitment_stages recruitment_stages_stage_name_key; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.recruitment_stages
    ADD CONSTRAINT recruitment_stages_stage_name_key UNIQUE (stage_name);


--
-- TOC entry 4677 (class 2606 OID 17873)
-- Name: recruitment_stages recruitment_stages_stage_order_key; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.recruitment_stages
    ADD CONSTRAINT recruitment_stages_stage_order_key UNIQUE (stage_order);


--
-- TOC entry 4679 (class 2606 OID 17875)
-- Name: skills skills_pkey; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.skills
    ADD CONSTRAINT skills_pkey PRIMARY KEY (skill_id);


--
-- TOC entry 4681 (class 2606 OID 17877)
-- Name: skills skills_skill_name_key; Type: CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.skills
    ADD CONSTRAINT skills_skill_name_key UNIQUE (skill_name);


--
-- TOC entry 4683 (class 2606 OID 17879)
-- Name: cities cities_pkey; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.cities
    ADD CONSTRAINT cities_pkey PRIMARY KEY (city_id);


--
-- TOC entry 4685 (class 2606 OID 17881)
-- Name: cities cities_state_id_city_name_key; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.cities
    ADD CONSTRAINT cities_state_id_city_name_key UNIQUE (state_id, city_name);


--
-- TOC entry 4688 (class 2606 OID 17883)
-- Name: countries countries_country_code_key; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.countries
    ADD CONSTRAINT countries_country_code_key UNIQUE (country_code);


--
-- TOC entry 4690 (class 2606 OID 17885)
-- Name: countries countries_country_name_key; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.countries
    ADD CONSTRAINT countries_country_name_key UNIQUE (country_name);


--
-- TOC entry 4692 (class 2606 OID 17887)
-- Name: countries countries_pkey; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.countries
    ADD CONSTRAINT countries_pkey PRIMARY KEY (country_id);


--
-- TOC entry 4694 (class 2606 OID 17889)
-- Name: currencies currencies_currency_code_key; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.currencies
    ADD CONSTRAINT currencies_currency_code_key UNIQUE (currency_code);


--
-- TOC entry 4696 (class 2606 OID 17891)
-- Name: currencies currencies_pkey; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.currencies
    ADD CONSTRAINT currencies_pkey PRIMARY KEY (currency_id);


--
-- TOC entry 4698 (class 2606 OID 17893)
-- Name: languages languages_language_code_key; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.languages
    ADD CONSTRAINT languages_language_code_key UNIQUE (language_code);


--
-- TOC entry 4700 (class 2606 OID 17895)
-- Name: languages languages_language_name_key; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.languages
    ADD CONSTRAINT languages_language_name_key UNIQUE (language_name);


--
-- TOC entry 4702 (class 2606 OID 17897)
-- Name: languages languages_pkey; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.languages
    ADD CONSTRAINT languages_pkey PRIMARY KEY (language_id);


--
-- TOC entry 4705 (class 2606 OID 17899)
-- Name: states states_country_id_state_name_key; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.states
    ADD CONSTRAINT states_country_id_state_name_key UNIQUE (country_id, state_name);


--
-- TOC entry 4707 (class 2606 OID 17901)
-- Name: states states_pkey; Type: CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.states
    ADD CONSTRAINT states_pkey PRIMARY KEY (state_id);


--
-- TOC entry 4798 (class 2606 OID 18526)
-- Name: financial_transactions financial_transactions_pkey; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.financial_transactions
    ADD CONSTRAINT financial_transactions_pkey PRIMARY KEY (financial_transaction_id);


--
-- TOC entry 4800 (class 2606 OID 18528)
-- Name: financial_transactions financial_transactions_reference_number_key; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.financial_transactions
    ADD CONSTRAINT financial_transactions_reference_number_key UNIQUE (reference_number);


--
-- TOC entry 4777 (class 2606 OID 18418)
-- Name: freelancer_payouts freelancer_payouts_payout_reference_key; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.freelancer_payouts
    ADD CONSTRAINT freelancer_payouts_payout_reference_key UNIQUE (payout_reference);


--
-- TOC entry 4779 (class 2606 OID 18416)
-- Name: freelancer_payouts freelancer_payouts_pkey; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.freelancer_payouts
    ADD CONSTRAINT freelancer_payouts_pkey PRIMARY KEY (payout_id);


--
-- TOC entry 4773 (class 2606 OID 18386)
-- Name: invoices invoices_invoice_number_key; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.invoices
    ADD CONSTRAINT invoices_invoice_number_key UNIQUE (invoice_number);


--
-- TOC entry 4775 (class 2606 OID 18384)
-- Name: invoices invoices_pkey; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.invoices
    ADD CONSTRAINT invoices_pkey PRIMARY KEY (invoice_id);


--
-- TOC entry 4768 (class 2606 OID 18347)
-- Name: payment_transactions payment_transactions_pkey; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.payment_transactions
    ADD CONSTRAINT payment_transactions_pkey PRIMARY KEY (payment_id);


--
-- TOC entry 4770 (class 2606 OID 18349)
-- Name: payment_transactions payment_transactions_provider_reference_key; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.payment_transactions
    ADD CONSTRAINT payment_transactions_provider_reference_key UNIQUE (provider_reference);


--
-- TOC entry 4782 (class 2606 OID 18442)
-- Name: platform_commissions platform_commissions_pkey; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.platform_commissions
    ADD CONSTRAINT platform_commissions_pkey PRIMARY KEY (commission_id);


--
-- TOC entry 4787 (class 2606 OID 18464)
-- Name: refunds refunds_pkey; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.refunds
    ADD CONSTRAINT refunds_pkey PRIMARY KEY (refund_id);


--
-- TOC entry 4789 (class 2606 OID 18466)
-- Name: refunds refunds_provider_reference_key; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.refunds
    ADD CONSTRAINT refunds_provider_reference_key UNIQUE (provider_reference);


--
-- TOC entry 4791 (class 2606 OID 18486)
-- Name: subscription_plans subscription_plans_pkey; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.subscription_plans
    ADD CONSTRAINT subscription_plans_pkey PRIMARY KEY (plan_id);


--
-- TOC entry 4793 (class 2606 OID 18488)
-- Name: subscription_plans subscription_plans_plan_name_key; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.subscription_plans
    ADD CONSTRAINT subscription_plans_plan_name_key UNIQUE (plan_name);


--
-- TOC entry 4784 (class 2606 OID 18444)
-- Name: platform_commissions uq_platform_commission_payment; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.platform_commissions
    ADD CONSTRAINT uq_platform_commission_payment UNIQUE (payment_id);


--
-- TOC entry 4796 (class 2606 OID 18506)
-- Name: user_subscriptions user_subscriptions_pkey; Type: CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.user_subscriptions
    ADD CONSTRAINT user_subscriptions_pkey PRIMARY KEY (subscription_id);


--
-- TOC entry 4729 (class 2606 OID 18144)
-- Name: freelancer_profiles freelancer_profiles_candidate_id_key; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.freelancer_profiles
    ADD CONSTRAINT freelancer_profiles_candidate_id_key UNIQUE (candidate_id);


--
-- TOC entry 4731 (class 2606 OID 18140)
-- Name: freelancer_profiles freelancer_profiles_pkey; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.freelancer_profiles
    ADD CONSTRAINT freelancer_profiles_pkey PRIMARY KEY (freelancer_id);


--
-- TOC entry 4733 (class 2606 OID 18142)
-- Name: freelancer_profiles freelancer_profiles_user_id_key; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.freelancer_profiles
    ADD CONSTRAINT freelancer_profiles_user_id_key UNIQUE (user_id);


--
-- TOC entry 4736 (class 2606 OID 18169)
-- Name: gig_categories gig_categories_category_name_key; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_categories
    ADD CONSTRAINT gig_categories_category_name_key UNIQUE (category_name);


--
-- TOC entry 4738 (class 2606 OID 18167)
-- Name: gig_categories gig_categories_pkey; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_categories
    ADD CONSTRAINT gig_categories_pkey PRIMARY KEY (category_id);


--
-- TOC entry 4749 (class 2606 OID 18240)
-- Name: gig_contracts gig_contracts_pkey; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_contracts
    ADD CONSTRAINT gig_contracts_pkey PRIMARY KEY (contract_id);


--
-- TOC entry 4740 (class 2606 OID 18183)
-- Name: gig_listings gig_listings_pkey; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_listings
    ADD CONSTRAINT gig_listings_pkey PRIMARY KEY (gig_id);


--
-- TOC entry 4755 (class 2606 OID 18280)
-- Name: gig_milestones gig_milestones_pkey; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_milestones
    ADD CONSTRAINT gig_milestones_pkey PRIMARY KEY (milestone_id);


--
-- TOC entry 4744 (class 2606 OID 18212)
-- Name: gig_proposals gig_proposals_pkey; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_proposals
    ADD CONSTRAINT gig_proposals_pkey PRIMARY KEY (proposal_id);


--
-- TOC entry 4761 (class 2606 OID 18317)
-- Name: gig_reviews gig_reviews_pkey; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_reviews
    ADD CONSTRAINT gig_reviews_pkey PRIMARY KEY (review_id);


--
-- TOC entry 4758 (class 2606 OID 18296)
-- Name: gig_submissions gig_submissions_pkey; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_submissions
    ADD CONSTRAINT gig_submissions_pkey PRIMARY KEY (submission_id);


--
-- TOC entry 4753 (class 2606 OID 18242)
-- Name: gig_contracts uq_gig_contracts_proposal; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_contracts
    ADD CONSTRAINT uq_gig_contracts_proposal UNIQUE (proposal_id);


--
-- TOC entry 4764 (class 2606 OID 18319)
-- Name: gig_reviews uq_gig_reviews_pair; Type: CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_reviews
    ADD CONSTRAINT uq_gig_reviews_pair UNIQUE (contract_id, reviewer_user_id);


--
-- TOC entry 4725 (class 2606 OID 18040)
-- Name: organisation_memberships organisation_memberships_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organisation_memberships
    ADD CONSTRAINT organisation_memberships_pkey PRIMARY KEY (membership_id);


--
-- TOC entry 4727 (class 2606 OID 18042)
-- Name: organisation_memberships organisation_memberships_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organisation_memberships
    ADD CONSTRAINT organisation_memberships_unique UNIQUE (user_id, organisation_id);


--
-- TOC entry 4709 (class 2606 OID 17903)
-- Name: organisations organisations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organisations
    ADD CONSTRAINT organisations_pkey PRIMARY KEY (organisation_id);


--
-- TOC entry 4711 (class 2606 OID 17905)
-- Name: permissions permissions_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_code_key UNIQUE (code);


--
-- TOC entry 4713 (class 2606 OID 17907)
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (permission_id);


--
-- TOC entry 4803 (class 2606 OID 18735)
-- Name: role_permissions role_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_pkey PRIMARY KEY (role_id, permission_id);


--
-- TOC entry 4715 (class 2606 OID 17909)
-- Name: roles roles_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_code_key UNIQUE (code);


--
-- TOC entry 4717 (class 2606 OID 17911)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (role_id);


--
-- TOC entry 4719 (class 2606 OID 18019)
-- Name: users users_auth_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_auth_user_id_key UNIQUE (auth_user_id);


--
-- TOC entry 4721 (class 2606 OID 17913)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4723 (class 2606 OID 17915)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4357 (class 2606 OID 17373)
-- Name: messages messages_payload_exclusive; Type: CHECK CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages
    ADD CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL))) NOT VALID;


--
-- TOC entry 4584 (class 2606 OID 17375)
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- TOC entry 4590 (class 2606 OID 17377)
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- TOC entry 4587 (class 2606 OID 17379)
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- TOC entry 4626 (class 2606 OID 17626)
-- Name: bucket_lifecycle_states bucket_lifecycle_states_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.bucket_lifecycle_states
    ADD CONSTRAINT bucket_lifecycle_states_pkey PRIMARY KEY (bucket_id);


--
-- TOC entry 4617 (class 2606 OID 17570)
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 4598 (class 2606 OID 17405)
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- TOC entry 4620 (class 2606 OID 17546)
-- Name: buckets_vectors buckets_vectors_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_vectors
    ADD CONSTRAINT buckets_vectors_pkey PRIMARY KEY (id);


--
-- TOC entry 4629 (class 2606 OID 17649)
-- Name: lifecycle_abandoned_artifacts lifecycle_abandoned_artifacts_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.lifecycle_abandoned_artifacts
    ADD CONSTRAINT lifecycle_abandoned_artifacts_pkey PRIMARY KEY (bucket_id, key);


--
-- TOC entry 4593 (class 2606 OID 17391)
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- TOC entry 4595 (class 2606 OID 17389)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 4609 (class 2606 OID 17424)
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- TOC entry 4615 (class 2606 OID 17487)
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- TOC entry 4612 (class 2606 OID 17472)
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- TOC entry 4623 (class 2606 OID 17556)
-- Name: vector_indexes vector_indexes_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_pkey PRIMARY KEY (id);


--
-- TOC entry 4848 (class 1259 OID 19231)
-- Name: idx_fact_applications_candidate_key; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_applications_candidate_key ON analytics.fact_applications USING btree (candidate_key);


--
-- TOC entry 4849 (class 1259 OID 19229)
-- Name: idx_fact_applications_job_key; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_applications_job_key ON analytics.fact_applications USING btree (job_key);


--
-- TOC entry 4870 (class 1259 OID 19237)
-- Name: idx_fact_contracts_freelancer; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_contracts_freelancer ON analytics.fact_gig_contracts USING btree (freelancer_key);


--
-- TOC entry 4871 (class 1259 OID 19236)
-- Name: idx_fact_contracts_gig; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_contracts_gig ON analytics.fact_gig_contracts USING btree (gig_key);


--
-- TOC entry 4854 (class 1259 OID 19232)
-- Name: idx_fact_history_application_id; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_history_application_id ON analytics.fact_application_status_history USING btree (application_id);


--
-- TOC entry 4859 (class 1259 OID 19233)
-- Name: idx_fact_interviews_application_id; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_interviews_application_id ON analytics.fact_interviews USING btree (application_id);


--
-- TOC entry 4876 (class 1259 OID 19238)
-- Name: idx_fact_milestones_contract_id; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_milestones_contract_id ON analytics.fact_gig_milestones USING btree (contract_id);


--
-- TOC entry 4881 (class 1259 OID 19239)
-- Name: idx_fact_payments_currency; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_payments_currency ON analytics.fact_payments USING btree (currency_key);


--
-- TOC entry 4893 (class 1259 OID 19241)
-- Name: idx_fact_payouts_currency; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_payouts_currency ON analytics.fact_freelancer_payouts USING btree (currency_key);


--
-- TOC entry 4894 (class 1259 OID 19240)
-- Name: idx_fact_payouts_freelancer; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_payouts_freelancer ON analytics.fact_freelancer_payouts USING btree (freelancer_key);


--
-- TOC entry 4864 (class 1259 OID 19235)
-- Name: idx_fact_proposals_freelancer; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_proposals_freelancer ON analytics.fact_gig_proposals USING btree (freelancer_key);


--
-- TOC entry 4865 (class 1259 OID 19234)
-- Name: idx_fact_proposals_gig; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_proposals_gig ON analytics.fact_gig_proposals USING btree (gig_key);


--
-- TOC entry 4899 (class 1259 OID 19242)
-- Name: idx_fact_subscriptions_plan; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_subscriptions_plan ON analytics.fact_subscriptions USING btree (plan_key);


--
-- TOC entry 4900 (class 1259 OID 19243)
-- Name: idx_fact_subscriptions_user; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_subscriptions_user ON analytics.fact_subscriptions USING btree (user_key);


--
-- TOC entry 4886 (class 1259 OID 19247)
-- Name: idx_fact_transactions_currency; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_transactions_currency ON analytics.fact_financial_transactions USING btree (currency_key);


--
-- TOC entry 4887 (class 1259 OID 19249)
-- Name: idx_fact_transactions_payment; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_transactions_payment ON analytics.fact_financial_transactions USING btree (payment_id);


--
-- TOC entry 4888 (class 1259 OID 19248)
-- Name: idx_fact_transactions_user; Type: INDEX; Schema: analytics; Owner: postgres
--

CREATE INDEX idx_fact_transactions_user ON analytics.fact_financial_transactions USING btree (user_key);


--
-- TOC entry 4459 (class 1259 OID 16532)
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- TOC entry 4429 (class 1259 OID 16711)
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- TOC entry 4541 (class 1259 OID 17127)
-- Name: custom_oauth_providers_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_created_at_idx ON auth.custom_oauth_providers USING btree (created_at);


--
-- TOC entry 4542 (class 1259 OID 17126)
-- Name: custom_oauth_providers_enabled_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_enabled_idx ON auth.custom_oauth_providers USING btree (enabled);


--
-- TOC entry 4543 (class 1259 OID 17124)
-- Name: custom_oauth_providers_identifier_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_identifier_idx ON auth.custom_oauth_providers USING btree (identifier);


--
-- TOC entry 4548 (class 1259 OID 17125)
-- Name: custom_oauth_providers_provider_type_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_provider_type_idx ON auth.custom_oauth_providers USING btree (provider_type);


--
-- TOC entry 4430 (class 1259 OID 16713)
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- TOC entry 4431 (class 1259 OID 16714)
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- TOC entry 4477 (class 1259 OID 16793)
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- TOC entry 4510 (class 1259 OID 16901)
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- TOC entry 4465 (class 1259 OID 16881)
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- TOC entry 5613 (class 0 OID 0)
-- Dependencies: 4465
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- TOC entry 4470 (class 1259 OID 16708)
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- TOC entry 4513 (class 1259 OID 16898)
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- TOC entry 4538 (class 1259 OID 17083)
-- Name: idx_oauth_client_states_created_at; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_oauth_client_states_created_at ON auth.oauth_client_states USING btree (created_at);


--
-- TOC entry 4514 (class 1259 OID 16899)
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- TOC entry 4432 (class 1259 OID 17261)
-- Name: idx_users_created_at_desc; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_created_at_desc ON auth.users USING btree (created_at DESC);


--
-- TOC entry 4433 (class 1259 OID 17260)
-- Name: idx_users_email; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_email ON auth.users USING btree (email);


--
-- TOC entry 4434 (class 1259 OID 17262)
-- Name: idx_users_last_sign_in_at_desc; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_last_sign_in_at_desc ON auth.users USING btree (last_sign_in_at DESC);


--
-- TOC entry 4435 (class 1259 OID 17263)
-- Name: idx_users_name; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_name ON auth.users USING btree (((raw_user_meta_data ->> 'name'::text))) WHERE ((raw_user_meta_data ->> 'name'::text) IS NOT NULL);


--
-- TOC entry 4485 (class 1259 OID 16904)
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- TOC entry 4482 (class 1259 OID 16765)
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- TOC entry 4483 (class 1259 OID 16910)
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- TOC entry 4582 (class 1259 OID 17257)
-- Name: mfa_recovery_codes_set_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_recovery_codes_set_id_idx ON auth.mfa_recovery_codes USING btree (mfa_recovery_code_set_id);


--
-- TOC entry 4524 (class 1259 OID 17035)
-- Name: oauth_auth_pending_exp_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_auth_pending_exp_idx ON auth.oauth_authorizations USING btree (expires_at) WHERE (status = 'pending'::auth.oauth_authorization_status);


--
-- TOC entry 4521 (class 1259 OID 16988)
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- TOC entry 4531 (class 1259 OID 17061)
-- Name: oauth_consents_active_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_client_idx ON auth.oauth_consents USING btree (client_id) WHERE (revoked_at IS NULL);


--
-- TOC entry 4532 (class 1259 OID 17059)
-- Name: oauth_consents_active_user_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_user_client_idx ON auth.oauth_consents USING btree (user_id, client_id) WHERE (revoked_at IS NULL);


--
-- TOC entry 4537 (class 1259 OID 17060)
-- Name: oauth_consents_user_order_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_user_order_idx ON auth.oauth_consents USING btree (user_id, granted_at DESC);


--
-- TOC entry 4515 (class 1259 OID 17258)
-- Name: one_time_tokens_link_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_link_token_hash_hash_idx ON auth.one_time_tokens USING hash (link_token_hash);


--
-- TOC entry 4518 (class 1259 OID 16957)
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- TOC entry 4519 (class 1259 OID 16956)
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- TOC entry 4520 (class 1259 OID 16958)
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- TOC entry 4436 (class 1259 OID 16715)
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- TOC entry 4437 (class 1259 OID 16712)
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- TOC entry 4446 (class 1259 OID 16515)
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- TOC entry 4447 (class 1259 OID 16516)
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- TOC entry 4448 (class 1259 OID 16707)
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- TOC entry 4451 (class 1259 OID 16795)
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- TOC entry 4454 (class 1259 OID 16900)
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- TOC entry 4504 (class 1259 OID 16837)
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- TOC entry 4505 (class 1259 OID 16902)
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- TOC entry 4506 (class 1259 OID 16852)
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- TOC entry 4509 (class 1259 OID 16851)
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- TOC entry 4568 (class 1259 OID 17218)
-- Name: scim_tokens_expires_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_tokens_expires_at_idx ON auth.scim_tokens USING btree (expires_at);


--
-- TOC entry 4571 (class 1259 OID 17219)
-- Name: scim_tokens_revoked_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_tokens_revoked_at_idx ON auth.scim_tokens USING btree (revoked_at);


--
-- TOC entry 4572 (class 1259 OID 17217)
-- Name: scim_tokens_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_tokens_sso_provider_id_idx ON auth.scim_tokens USING btree (sso_provider_id);


--
-- TOC entry 4573 (class 1259 OID 17216)
-- Name: scim_tokens_token_hash_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX scim_tokens_token_hash_key ON auth.scim_tokens USING btree (token_hash);


--
-- TOC entry 4557 (class 1259 OID 17196)
-- Name: scim_users_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_created_at_idx ON auth.scim_users USING btree (sso_provider_id, created_at, id) WHERE (deleted_at IS NULL);


--
-- TOC entry 4558 (class 1259 OID 17199)
-- Name: scim_users_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_deleted_at_idx ON auth.scim_users USING btree (deleted_at);


--
-- TOC entry 4559 (class 1259 OID 17192)
-- Name: scim_users_external_id_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX scim_users_external_id_key ON auth.scim_users USING btree (sso_provider_id, external_id) WHERE ((external_id IS NOT NULL) AND (deleted_at IS NULL));


--
-- TOC entry 4560 (class 1259 OID 17194)
-- Name: scim_users_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_id_idx ON auth.scim_users USING btree (sso_provider_id, id) WHERE (deleted_at IS NULL);


--
-- TOC entry 4563 (class 1259 OID 17198)
-- Name: scim_users_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_sso_provider_id_idx ON auth.scim_users USING btree (sso_provider_id);


--
-- TOC entry 4564 (class 1259 OID 17197)
-- Name: scim_users_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_updated_at_idx ON auth.scim_users USING btree (sso_provider_id, updated_at, id) WHERE (deleted_at IS NULL);


--
-- TOC entry 4565 (class 1259 OID 17193)
-- Name: scim_users_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_user_id_idx ON auth.scim_users USING btree (user_id);


--
-- TOC entry 4566 (class 1259 OID 17195)
-- Name: scim_users_user_name_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX scim_users_user_name_idx ON auth.scim_users USING btree (sso_provider_id, user_name COLLATE "C", id) WHERE (deleted_at IS NULL);


--
-- TOC entry 4567 (class 1259 OID 17191)
-- Name: scim_users_user_name_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX scim_users_user_name_key ON auth.scim_users USING btree (sso_provider_id, user_name) WHERE (deleted_at IS NULL);


--
-- TOC entry 4471 (class 1259 OID 16903)
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- TOC entry 4472 (class 1259 OID 17073)
-- Name: sessions_oauth_client_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_oauth_client_id_idx ON auth.sessions USING btree (oauth_client_id);


--
-- TOC entry 4475 (class 1259 OID 16794)
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- TOC entry 4496 (class 1259 OID 16819)
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- TOC entry 4499 (class 1259 OID 16818)
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- TOC entry 4494 (class 1259 OID 16804)
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- TOC entry 4495 (class 1259 OID 16966)
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- TOC entry 4484 (class 1259 OID 16963)
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- TOC entry 4476 (class 1259 OID 16792)
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- TOC entry 4438 (class 1259 OID 16872)
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- TOC entry 5614 (class 0 OID 0)
-- Dependencies: 4438
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- TOC entry 4439 (class 1259 OID 16709)
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- TOC entry 4440 (class 1259 OID 16505)
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- TOC entry 4441 (class 1259 OID 16927)
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- TOC entry 4553 (class 1259 OID 17167)
-- Name: webauthn_challenges_expires_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_expires_at_idx ON auth.webauthn_challenges USING btree (expires_at);


--
-- TOC entry 4556 (class 1259 OID 17166)
-- Name: webauthn_challenges_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_user_id_idx ON auth.webauthn_challenges USING btree (user_id);


--
-- TOC entry 4549 (class 1259 OID 17149)
-- Name: webauthn_credentials_credential_id_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX webauthn_credentials_credential_id_key ON auth.webauthn_credentials USING btree (credential_id);


--
-- TOC entry 4552 (class 1259 OID 17150)
-- Name: webauthn_credentials_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_credentials_user_id_idx ON auth.webauthn_credentials USING btree (user_id);


--
-- TOC entry 4632 (class 1259 OID 17916)
-- Name: idx_application_history_application; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_application_history_application ON candidate_recruitment.application_status_history USING btree (application_id);


--
-- TOC entry 4635 (class 1259 OID 17917)
-- Name: idx_candidate_education_candidate; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_candidate_education_candidate ON candidate_recruitment.candidate_education USING btree (candidate_id);


--
-- TOC entry 4638 (class 1259 OID 17918)
-- Name: idx_candidate_experience_candidate; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_candidate_experience_candidate ON candidate_recruitment.candidate_experience USING btree (candidate_id);


--
-- TOC entry 4643 (class 1259 OID 17919)
-- Name: idx_candidate_profiles_city; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_candidate_profiles_city ON candidate_recruitment.candidate_profiles USING btree (city_id);


--
-- TOC entry 4644 (class 1259 OID 18030)
-- Name: idx_candidate_profiles_user_id; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE UNIQUE INDEX idx_candidate_profiles_user_id ON candidate_recruitment.candidate_profiles USING btree (user_id) WHERE (user_id IS NOT NULL);


--
-- TOC entry 4647 (class 1259 OID 17920)
-- Name: idx_candidate_projects_candidate; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_candidate_projects_candidate ON candidate_recruitment.candidate_projects USING btree (candidate_id);


--
-- TOC entry 4650 (class 1259 OID 17921)
-- Name: idx_candidate_resumes_candidate; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_candidate_resumes_candidate ON candidate_recruitment.candidate_resumes USING btree (candidate_id);


--
-- TOC entry 4656 (class 1259 OID 17922)
-- Name: idx_candidate_skills_candidate; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_candidate_skills_candidate ON candidate_recruitment.candidate_skills USING btree (candidate_id);


--
-- TOC entry 4657 (class 1259 OID 17923)
-- Name: idx_candidate_skills_skill; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_candidate_skills_skill ON candidate_recruitment.candidate_skills USING btree (skill_id);


--
-- TOC entry 4658 (class 1259 OID 17924)
-- Name: idx_interviews_scheduled; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_interviews_scheduled ON candidate_recruitment.interviews USING btree (scheduled_at);


--
-- TOC entry 4661 (class 1259 OID 17925)
-- Name: idx_job_applications_candidate; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_job_applications_candidate ON candidate_recruitment.job_applications USING btree (candidate_id);


--
-- TOC entry 4662 (class 1259 OID 17926)
-- Name: idx_job_applications_job; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_job_applications_job ON candidate_recruitment.job_applications USING btree (job_id);


--
-- TOC entry 4663 (class 1259 OID 17927)
-- Name: idx_job_applications_status; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_job_applications_status ON candidate_recruitment.job_applications USING btree (application_status);


--
-- TOC entry 4668 (class 1259 OID 17928)
-- Name: idx_job_postings_organisation; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_job_postings_organisation ON candidate_recruitment.job_postings USING btree (organisation_id);


--
-- TOC entry 4671 (class 1259 OID 17929)
-- Name: idx_recruitment_stages_active; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE INDEX idx_recruitment_stages_active ON candidate_recruitment.recruitment_stages USING btree (is_active);


--
-- TOC entry 4651 (class 1259 OID 17930)
-- Name: uq_candidate_primary_resume; Type: INDEX; Schema: candidate_recruitment; Owner: postgres
--

CREATE UNIQUE INDEX uq_candidate_primary_resume ON candidate_recruitment.candidate_resumes USING btree (candidate_id) WHERE (is_primary = true);


--
-- TOC entry 4686 (class 1259 OID 17931)
-- Name: idx_cities_state; Type: INDEX; Schema: common; Owner: postgres
--

CREATE INDEX idx_cities_state ON common.cities USING btree (state_id);


--
-- TOC entry 4703 (class 1259 OID 17932)
-- Name: idx_states_country; Type: INDEX; Schema: common; Owner: postgres
--

CREATE INDEX idx_states_country ON common.states USING btree (country_id);


--
-- TOC entry 4801 (class 1259 OID 18560)
-- Name: idx_fin_tx_user; Type: INDEX; Schema: finance; Owner: postgres
--

CREATE INDEX idx_fin_tx_user ON finance.financial_transactions USING btree (user_id, created_at DESC);


--
-- TOC entry 4771 (class 1259 OID 18556)
-- Name: idx_invoices_contract; Type: INDEX; Schema: finance; Owner: postgres
--

CREATE INDEX idx_invoices_contract ON finance.invoices USING btree (contract_id, invoice_status);


--
-- TOC entry 4765 (class 1259 OID 18554)
-- Name: idx_payments_contract; Type: INDEX; Schema: finance; Owner: postgres
--

CREATE INDEX idx_payments_contract ON finance.payment_transactions USING btree (contract_id);


--
-- TOC entry 4766 (class 1259 OID 18555)
-- Name: idx_payments_payer; Type: INDEX; Schema: finance; Owner: postgres
--

CREATE INDEX idx_payments_payer ON finance.payment_transactions USING btree (payer_user_id, payment_status);


--
-- TOC entry 4780 (class 1259 OID 18557)
-- Name: idx_payouts_freelancer; Type: INDEX; Schema: finance; Owner: postgres
--

CREATE INDEX idx_payouts_freelancer ON finance.freelancer_payouts USING btree (freelancer_id, payout_status);


--
-- TOC entry 4785 (class 1259 OID 18558)
-- Name: idx_refunds_payment; Type: INDEX; Schema: finance; Owner: postgres
--

CREATE INDEX idx_refunds_payment ON finance.refunds USING btree (payment_id, refund_status);


--
-- TOC entry 4794 (class 1259 OID 18559)
-- Name: idx_user_subs_user; Type: INDEX; Schema: finance; Owner: postgres
--

CREATE INDEX idx_user_subs_user ON finance.user_subscriptions USING btree (user_id, subscription_status);


--
-- TOC entry 4734 (class 1259 OID 18544)
-- Name: idx_freelancer_currency; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_freelancer_currency ON gig_marketplace.freelancer_profiles USING btree (currency_id);


--
-- TOC entry 4750 (class 1259 OID 18549)
-- Name: idx_gig_contracts_client; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_gig_contracts_client ON gig_marketplace.gig_contracts USING btree (client_user_id, contract_status);


--
-- TOC entry 4751 (class 1259 OID 18550)
-- Name: idx_gig_contracts_freelancer; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_gig_contracts_freelancer ON gig_marketplace.gig_contracts USING btree (freelancer_id);


--
-- TOC entry 4741 (class 1259 OID 18546)
-- Name: idx_gig_listings_cat; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_gig_listings_cat ON gig_marketplace.gig_listings USING btree (category_id);


--
-- TOC entry 4742 (class 1259 OID 18545)
-- Name: idx_gig_listings_org; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_gig_listings_org ON gig_marketplace.gig_listings USING btree (organisation_id, gig_status);


--
-- TOC entry 4756 (class 1259 OID 18551)
-- Name: idx_gig_milestones_contract; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_gig_milestones_contract ON gig_marketplace.gig_milestones USING btree (contract_id, milestone_status);


--
-- TOC entry 4745 (class 1259 OID 18548)
-- Name: idx_gig_proposals_freelancer; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_gig_proposals_freelancer ON gig_marketplace.gig_proposals USING btree (freelancer_id);


--
-- TOC entry 4746 (class 1259 OID 18547)
-- Name: idx_gig_proposals_gig; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_gig_proposals_gig ON gig_marketplace.gig_proposals USING btree (gig_id, proposal_status);


--
-- TOC entry 4762 (class 1259 OID 18553)
-- Name: idx_gig_reviews_reviewee; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_gig_reviews_reviewee ON gig_marketplace.gig_reviews USING btree (reviewee_user_id);


--
-- TOC entry 4759 (class 1259 OID 18552)
-- Name: idx_gig_submissions_milestone; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE INDEX idx_gig_submissions_milestone ON gig_marketplace.gig_submissions USING btree (milestone_id);


--
-- TOC entry 4747 (class 1259 OID 18228)
-- Name: uq_gig_proposals_active; Type: INDEX; Schema: gig_marketplace; Owner: postgres
--

CREATE UNIQUE INDEX uq_gig_proposals_active ON gig_marketplace.gig_proposals USING btree (gig_id, freelancer_id) WHERE ((proposal_status)::text = ANY ((ARRAY['submitted'::character varying, 'shortlisted'::character varying, 'accepted'::character varying])::text[]));


--
-- TOC entry 4588 (class 1259 OID 17380)
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- TOC entry 4585 (class 1259 OID 17381)
-- Name: messages_replay_index; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_replay_index ON ONLY realtime.messages USING btree (topic, inserted_at DESC, COALESCE(expires_at, 'infinity'::timestamp without time zone)) WHERE ((extension = 'broadcast'::text) AND (private = true));


--
-- TOC entry 4591 (class 1259 OID 17382)
-- Name: subscription_subscription_id_entity_filters_hash_key; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_hash_key ON realtime.subscription USING btree (subscription_id, entity, realtime.filters_hash(filters), action_filter, COALESCE(selected_columns, '{}'::text[]));


--
-- TOC entry 4596 (class 1259 OID 17411)
-- Name: bname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- TOC entry 4624 (class 1259 OID 17632)
-- Name: bucket_lifecycle_states_due_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX bucket_lifecycle_states_due_idx ON storage.bucket_lifecycle_states USING btree (next_run_at, bucket_id) WHERE (next_run_at IS NOT NULL);


--
-- TOC entry 4618 (class 1259 OID 17571)
-- Name: buckets_analytics_unique_name_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX buckets_analytics_unique_name_idx ON storage.buckets_analytics USING btree (name) WHERE (deleted_at IS NULL);


--
-- TOC entry 4610 (class 1259 OID 17498)
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- TOC entry 4613 (class 1259 OID 17651)
-- Name: idx_multipart_uploads_parts_upload_part; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_multipart_uploads_parts_upload_part ON storage.s3_multipart_uploads_parts USING btree (upload_id, part_number);


--
-- TOC entry 4599 (class 1259 OID 17463)
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- TOC entry 4600 (class 1259 OID 17578)
-- Name: idx_objects_bucket_id_name_lower; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name_lower ON storage.objects USING btree (bucket_id, lower(name) COLLATE "C");


--
-- TOC entry 4601 (class 1259 OID 17592)
-- Name: idx_objects_current_version; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX idx_objects_current_version ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE (archived_at IS NULL);


--
-- TOC entry 4602 (class 1259 OID 17611)
-- Name: idx_objects_delete_markers; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_delete_markers ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE is_delete_marker;


--
-- TOC entry 4603 (class 1259 OID 17593)
-- Name: idx_objects_null_version; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX idx_objects_null_version ON storage.objects USING btree (bucket_id, name COLLATE "C") WHERE (NOT is_versioned);


--
-- TOC entry 4627 (class 1259 OID 17650)
-- Name: lifecycle_abandoned_artifacts_attempted_at_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX lifecycle_abandoned_artifacts_attempted_at_idx ON storage.lifecycle_abandoned_artifacts USING btree (attempted_at);


--
-- TOC entry 4604 (class 1259 OID 17432)
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- TOC entry 4605 (class 1259 OID 17634)
-- Name: objects_archived_due_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX objects_archived_due_idx ON storage.objects USING btree (bucket_id, archived_at, name COLLATE "C") INCLUDE (id, version, is_delete_marker) WHERE (archived_at IS NOT NULL);


--
-- TOC entry 4606 (class 1259 OID 17633)
-- Name: objects_archived_order_uq; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX objects_archived_order_uq ON storage.objects USING btree (bucket_id, name COLLATE "C", archived_at) WHERE (archived_at IS NOT NULL);


--
-- TOC entry 4607 (class 1259 OID 17591)
-- Name: objects_bucket_id_name_version_key; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX objects_bucket_id_name_version_key ON storage.objects USING btree (bucket_id, name COLLATE "C", version) NULLS NOT DISTINCT;


--
-- TOC entry 4621 (class 1259 OID 17562)
-- Name: vector_indexes_name_bucket_id_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX vector_indexes_name_bucket_id_idx ON storage.vector_indexes USING btree (name, bucket_id);


--
-- TOC entry 5242 (class 2618 OID 18566)
-- Name: v_gig_listing_report _RETURN; Type: RULE; Schema: gig_marketplace; Owner: postgres
--

CREATE OR REPLACE VIEW gig_marketplace.v_gig_listing_report AS
 SELECT gl.gig_id,
    gl.gig_title,
    gc.category_name,
    gl.organisation_id,
    gl.budget_min,
    gl.budget_max,
    gl.currency_id,
    gl.deadline,
    gl.gig_status,
    count(gp.proposal_id) AS total_proposals
   FROM ((gig_marketplace.gig_listings gl
     JOIN gig_marketplace.gig_categories gc ON ((gc.category_id = gl.category_id)))
     LEFT JOIN gig_marketplace.gig_proposals gp ON ((gp.gig_id = gl.gig_id)))
  GROUP BY gl.gig_id, gc.category_name;


--
-- TOC entry 5245 (class 2618 OID 18581)
-- Name: v_gig_milestone_report _RETURN; Type: RULE; Schema: gig_marketplace; Owner: postgres
--

CREATE OR REPLACE VIEW gig_marketplace.v_gig_milestone_report AS
 SELECT m.milestone_id,
    m.contract_id,
    m.milestone_title,
    m.amount,
    m.due_date,
    m.milestone_status,
    count(s.submission_id) AS submission_count
   FROM (gig_marketplace.gig_milestones m
     LEFT JOIN gig_marketplace.gig_submissions s ON ((s.milestone_id = m.milestone_id)))
  GROUP BY m.milestone_id;


--
-- TOC entry 5051 (class 2620 OID 18689)
-- Name: candidate_education trg_candidate_education_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_candidate_education_updated_at BEFORE UPDATE ON candidate_recruitment.candidate_education FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5052 (class 2620 OID 18690)
-- Name: candidate_experience trg_candidate_experience_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_candidate_experience_updated_at BEFORE UPDATE ON candidate_recruitment.candidate_experience FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5053 (class 2620 OID 17933)
-- Name: candidate_profiles trg_candidate_profiles_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_candidate_profiles_updated_at BEFORE UPDATE ON candidate_recruitment.candidate_profiles FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5054 (class 2620 OID 18691)
-- Name: candidate_projects trg_candidate_projects_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_candidate_projects_updated_at BEFORE UPDATE ON candidate_recruitment.candidate_projects FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5055 (class 2620 OID 18692)
-- Name: candidate_resumes trg_candidate_resumes_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_candidate_resumes_updated_at BEFORE UPDATE ON candidate_recruitment.candidate_resumes FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5056 (class 2620 OID 18693)
-- Name: candidate_skills trg_candidate_skills_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_candidate_skills_updated_at BEFORE UPDATE ON candidate_recruitment.candidate_skills FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5057 (class 2620 OID 18694)
-- Name: interviews trg_interviews_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_interviews_updated_at BEFORE UPDATE ON candidate_recruitment.interviews FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5058 (class 2620 OID 17934)
-- Name: job_applications trg_job_applications_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_job_applications_updated_at BEFORE UPDATE ON candidate_recruitment.job_applications FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5060 (class 2620 OID 18695)
-- Name: job_postings trg_job_postings_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_job_postings_updated_at BEFORE UPDATE ON candidate_recruitment.job_postings FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5061 (class 2620 OID 18696)
-- Name: recruitment_stages trg_recruitment_stages_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_recruitment_stages_updated_at BEFORE UPDATE ON candidate_recruitment.recruitment_stages FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5062 (class 2620 OID 18697)
-- Name: skills trg_skills_updated_at; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_skills_updated_at BEFORE UPDATE ON candidate_recruitment.skills FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5059 (class 2620 OID 19335)
-- Name: job_applications trg_validate_application_change; Type: TRIGGER; Schema: candidate_recruitment; Owner: postgres
--

CREATE TRIGGER trg_validate_application_change BEFORE INSERT OR UPDATE ON candidate_recruitment.job_applications FOR EACH ROW EXECUTE FUNCTION app_private.validate_application_change();


--
-- TOC entry 5063 (class 2620 OID 18698)
-- Name: cities trg_cities_updated_at; Type: TRIGGER; Schema: common; Owner: postgres
--

CREATE TRIGGER trg_cities_updated_at BEFORE UPDATE ON common.cities FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5064 (class 2620 OID 18699)
-- Name: countries trg_countries_updated_at; Type: TRIGGER; Schema: common; Owner: postgres
--

CREATE TRIGGER trg_countries_updated_at BEFORE UPDATE ON common.countries FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5065 (class 2620 OID 18700)
-- Name: currencies trg_currencies_updated_at; Type: TRIGGER; Schema: common; Owner: postgres
--

CREATE TRIGGER trg_currencies_updated_at BEFORE UPDATE ON common.currencies FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5066 (class 2620 OID 18701)
-- Name: languages trg_languages_updated_at; Type: TRIGGER; Schema: common; Owner: postgres
--

CREATE TRIGGER trg_languages_updated_at BEFORE UPDATE ON common.languages FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5067 (class 2620 OID 18702)
-- Name: states trg_states_updated_at; Type: TRIGGER; Schema: common; Owner: postgres
--

CREATE TRIGGER trg_states_updated_at BEFORE UPDATE ON common.states FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5088 (class 2620 OID 18630)
-- Name: financial_transactions trg_fin_tx_immutable; Type: TRIGGER; Schema: finance; Owner: postgres
--

CREATE TRIGGER trg_fin_tx_immutable BEFORE DELETE OR UPDATE ON finance.financial_transactions FOR EACH ROW EXECUTE FUNCTION finance.prevent_ledger_modification();


--
-- TOC entry 5083 (class 2620 OID 18703)
-- Name: freelancer_payouts trg_freelancer_payouts_updated_at; Type: TRIGGER; Schema: finance; Owner: postgres
--

CREATE TRIGGER trg_freelancer_payouts_updated_at BEFORE UPDATE ON finance.freelancer_payouts FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5082 (class 2620 OID 18704)
-- Name: invoices trg_invoices_updated_at; Type: TRIGGER; Schema: finance; Owner: postgres
--

CREATE TRIGGER trg_invoices_updated_at BEFORE UPDATE ON finance.invoices FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5081 (class 2620 OID 18705)
-- Name: payment_transactions trg_payment_transactions_updated_at; Type: TRIGGER; Schema: finance; Owner: postgres
--

CREATE TRIGGER trg_payment_transactions_updated_at BEFORE UPDATE ON finance.payment_transactions FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5084 (class 2620 OID 18706)
-- Name: platform_commissions trg_platform_commissions_updated_at; Type: TRIGGER; Schema: finance; Owner: postgres
--

CREATE TRIGGER trg_platform_commissions_updated_at BEFORE UPDATE ON finance.platform_commissions FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5085 (class 2620 OID 18707)
-- Name: refunds trg_refunds_updated_at; Type: TRIGGER; Schema: finance; Owner: postgres
--

CREATE TRIGGER trg_refunds_updated_at BEFORE UPDATE ON finance.refunds FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5086 (class 2620 OID 18708)
-- Name: subscription_plans trg_subscription_plans_updated_at; Type: TRIGGER; Schema: finance; Owner: postgres
--

CREATE TRIGGER trg_subscription_plans_updated_at BEFORE UPDATE ON finance.subscription_plans FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5087 (class 2620 OID 18709)
-- Name: user_subscriptions trg_user_subscriptions_updated_at; Type: TRIGGER; Schema: finance; Owner: postgres
--

CREATE TRIGGER trg_user_subscriptions_updated_at BEFORE UPDATE ON finance.user_subscriptions FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5073 (class 2620 OID 18710)
-- Name: freelancer_profiles trg_freelancer_profiles_updated_at; Type: TRIGGER; Schema: gig_marketplace; Owner: postgres
--

CREATE TRIGGER trg_freelancer_profiles_updated_at BEFORE UPDATE ON gig_marketplace.freelancer_profiles FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5074 (class 2620 OID 18711)
-- Name: gig_categories trg_gig_categories_updated_at; Type: TRIGGER; Schema: gig_marketplace; Owner: postgres
--

CREATE TRIGGER trg_gig_categories_updated_at BEFORE UPDATE ON gig_marketplace.gig_categories FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5077 (class 2620 OID 18712)
-- Name: gig_contracts trg_gig_contracts_updated_at; Type: TRIGGER; Schema: gig_marketplace; Owner: postgres
--

CREATE TRIGGER trg_gig_contracts_updated_at BEFORE UPDATE ON gig_marketplace.gig_contracts FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5075 (class 2620 OID 18713)
-- Name: gig_listings trg_gig_listings_updated_at; Type: TRIGGER; Schema: gig_marketplace; Owner: postgres
--

CREATE TRIGGER trg_gig_listings_updated_at BEFORE UPDATE ON gig_marketplace.gig_listings FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5078 (class 2620 OID 18714)
-- Name: gig_milestones trg_gig_milestones_updated_at; Type: TRIGGER; Schema: gig_marketplace; Owner: postgres
--

CREATE TRIGGER trg_gig_milestones_updated_at BEFORE UPDATE ON gig_marketplace.gig_milestones FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5076 (class 2620 OID 18715)
-- Name: gig_proposals trg_gig_proposals_updated_at; Type: TRIGGER; Schema: gig_marketplace; Owner: postgres
--

CREATE TRIGGER trg_gig_proposals_updated_at BEFORE UPDATE ON gig_marketplace.gig_proposals FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5080 (class 2620 OID 18716)
-- Name: gig_reviews trg_gig_reviews_updated_at; Type: TRIGGER; Schema: gig_marketplace; Owner: postgres
--

CREATE TRIGGER trg_gig_reviews_updated_at BEFORE UPDATE ON gig_marketplace.gig_reviews FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5079 (class 2620 OID 18717)
-- Name: gig_submissions trg_gig_submissions_updated_at; Type: TRIGGER; Schema: gig_marketplace; Owner: postgres
--

CREATE TRIGGER trg_gig_submissions_updated_at BEFORE UPDATE ON gig_marketplace.gig_submissions FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5072 (class 2620 OID 18636)
-- Name: organisation_memberships trg_organisation_memberships_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_organisation_memberships_updated_at BEFORE UPDATE ON public.organisation_memberships FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5068 (class 2620 OID 17935)
-- Name: organisations trg_organisations_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_organisations_updated_at BEFORE UPDATE ON public.organisations FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5069 (class 2620 OID 18718)
-- Name: permissions trg_permissions_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_permissions_updated_at BEFORE UPDATE ON public.permissions FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5089 (class 2620 OID 18746)
-- Name: role_permissions trg_role_permissions_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_role_permissions_updated_at BEFORE UPDATE ON public.role_permissions FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5070 (class 2620 OID 18719)
-- Name: roles trg_roles_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_roles_updated_at BEFORE UPDATE ON public.roles FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5071 (class 2620 OID 17936)
-- Name: users trg_users_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trg_users_updated_at BEFORE UPDATE ON public.users FOR EACH ROW EXECUTE FUNCTION candidate_recruitment.set_updated_at();


--
-- TOC entry 5039 (class 2620 OID 17383)
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- TOC entry 5040 (class 2620 OID 17517)
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- TOC entry 5041 (class 2620 OID 17613)
-- Name: buckets enforce_versioning_status_transition; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER enforce_versioning_status_transition BEFORE UPDATE OF versioning_status ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_versioning_status_transition();


--
-- TOC entry 5042 (class 2620 OID 17636)
-- Name: buckets protect_active_lifecycle_states; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_active_lifecycle_states BEFORE DELETE ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.protect_active_lifecycle_states();


--
-- TOC entry 5043 (class 2620 OID 17599)
-- Name: buckets protect_bucket_control_insert; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_bucket_control_insert BEFORE INSERT ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.protect_bucket_control_columns('service_role');


--
-- TOC entry 5044 (class 2620 OID 17600)
-- Name: buckets protect_bucket_control_update; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_bucket_control_update BEFORE UPDATE OF lifecycle_configuration, lifecycle_configuration_generation ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.protect_bucket_control_columns();


--
-- TOC entry 5045 (class 2620 OID 17601)
-- Name: buckets protect_bucket_control_update_role; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_bucket_control_update_role AFTER UPDATE OF lifecycle_configuration, lifecycle_configuration_generation ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_lifecycle_service_role('service_role');


--
-- TOC entry 5046 (class 2620 OID 17580)
-- Name: buckets protect_buckets_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_buckets_delete BEFORE DELETE ON storage.buckets FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- TOC entry 5049 (class 2620 OID 17581)
-- Name: objects protect_objects_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_objects_delete BEFORE DELETE ON storage.objects FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- TOC entry 5050 (class 2620 OID 17451)
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- TOC entry 5047 (class 2620 OID 17640)
-- Name: buckets wake_lifecycle_on_policy_write; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER wake_lifecycle_on_policy_write AFTER INSERT OR UPDATE OF lifecycle_configuration_generation ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.wake_lifecycle_state();


--
-- TOC entry 5048 (class 2620 OID 17639)
-- Name: buckets wake_lifecycle_on_versioning_enable; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER wake_lifecycle_on_versioning_enable AFTER UPDATE OF versioning_status ON storage.buckets FOR EACH ROW WHEN ((new.lifecycle_configuration IS NOT NULL)) EXECUTE FUNCTION storage.wake_lifecycle_state();


--
-- TOC entry 4995 (class 2606 OID 18809)
-- Name: dim_candidate dim_candidate_location_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_candidate
    ADD CONSTRAINT dim_candidate_location_key_fkey FOREIGN KEY (location_key) REFERENCES analytics.dim_location(location_key);


--
-- TOC entry 4996 (class 2606 OID 18827)
-- Name: dim_freelancer dim_freelancer_candidate_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_freelancer
    ADD CONSTRAINT dim_freelancer_candidate_key_fkey FOREIGN KEY (candidate_key) REFERENCES analytics.dim_candidate(candidate_key);


--
-- TOC entry 4997 (class 2606 OID 18822)
-- Name: dim_freelancer dim_freelancer_user_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_freelancer
    ADD CONSTRAINT dim_freelancer_user_key_fkey FOREIGN KEY (user_key) REFERENCES analytics.dim_user(user_key);


--
-- TOC entry 5001 (class 2606 OID 18870)
-- Name: dim_gig dim_gig_currency_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_gig
    ADD CONSTRAINT dim_gig_currency_key_fkey FOREIGN KEY (currency_key) REFERENCES analytics.dim_currency(currency_key);


--
-- TOC entry 5002 (class 2606 OID 18865)
-- Name: dim_gig dim_gig_organisation_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_gig
    ADD CONSTRAINT dim_gig_organisation_key_fkey FOREIGN KEY (organisation_key) REFERENCES analytics.dim_organisation(organisation_key);


--
-- TOC entry 4998 (class 2606 OID 18847)
-- Name: dim_job dim_job_currency_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_job
    ADD CONSTRAINT dim_job_currency_key_fkey FOREIGN KEY (currency_key) REFERENCES analytics.dim_currency(currency_key);


--
-- TOC entry 4999 (class 2606 OID 18852)
-- Name: dim_job dim_job_location_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_job
    ADD CONSTRAINT dim_job_location_key_fkey FOREIGN KEY (location_key) REFERENCES analytics.dim_location(location_key);


--
-- TOC entry 5000 (class 2606 OID 18842)
-- Name: dim_job dim_job_organisation_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_job
    ADD CONSTRAINT dim_job_organisation_key_fkey FOREIGN KEY (organisation_key) REFERENCES analytics.dim_organisation(organisation_key);


--
-- TOC entry 5003 (class 2606 OID 18883)
-- Name: dim_subscription_plan dim_subscription_plan_currency_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.dim_subscription_plan
    ADD CONSTRAINT dim_subscription_plan_currency_key_fkey FOREIGN KEY (currency_key) REFERENCES analytics.dim_currency(currency_key);


--
-- TOC entry 5007 (class 2606 OID 18921)
-- Name: fact_application_status_history fact_application_status_history_changed_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_application_status_history
    ADD CONSTRAINT fact_application_status_history_changed_date_key_fkey FOREIGN KEY (changed_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5004 (class 2606 OID 18907)
-- Name: fact_applications fact_applications_applied_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_applications
    ADD CONSTRAINT fact_applications_applied_date_key_fkey FOREIGN KEY (applied_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5005 (class 2606 OID 18897)
-- Name: fact_applications fact_applications_candidate_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_applications
    ADD CONSTRAINT fact_applications_candidate_key_fkey FOREIGN KEY (candidate_key) REFERENCES analytics.dim_candidate(candidate_key);


--
-- TOC entry 5006 (class 2606 OID 18902)
-- Name: fact_applications fact_applications_job_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_applications
    ADD CONSTRAINT fact_applications_job_key_fkey FOREIGN KEY (job_key) REFERENCES analytics.dim_job(job_key);


--
-- TOC entry 5028 (class 2606 OID 19065)
-- Name: fact_financial_transactions fact_financial_transactions_currency_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_financial_transactions
    ADD CONSTRAINT fact_financial_transactions_currency_key_fkey FOREIGN KEY (currency_key) REFERENCES analytics.dim_currency(currency_key);


--
-- TOC entry 5029 (class 2606 OID 19070)
-- Name: fact_financial_transactions fact_financial_transactions_transaction_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_financial_transactions
    ADD CONSTRAINT fact_financial_transactions_transaction_date_key_fkey FOREIGN KEY (transaction_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5030 (class 2606 OID 19060)
-- Name: fact_financial_transactions fact_financial_transactions_user_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_financial_transactions
    ADD CONSTRAINT fact_financial_transactions_user_key_fkey FOREIGN KEY (user_key) REFERENCES analytics.dim_user(user_key);


--
-- TOC entry 5032 (class 2606 OID 19089)
-- Name: fact_freelancer_payouts fact_freelancer_payouts_currency_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_freelancer_payouts
    ADD CONSTRAINT fact_freelancer_payouts_currency_key_fkey FOREIGN KEY (currency_key) REFERENCES analytics.dim_currency(currency_key);


--
-- TOC entry 5033 (class 2606 OID 19084)
-- Name: fact_freelancer_payouts fact_freelancer_payouts_freelancer_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_freelancer_payouts
    ADD CONSTRAINT fact_freelancer_payouts_freelancer_key_fkey FOREIGN KEY (freelancer_key) REFERENCES analytics.dim_freelancer(freelancer_key);


--
-- TOC entry 5034 (class 2606 OID 19094)
-- Name: fact_freelancer_payouts fact_freelancer_payouts_payout_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_freelancer_payouts
    ADD CONSTRAINT fact_freelancer_payouts_payout_date_key_fkey FOREIGN KEY (payout_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5015 (class 2606 OID 18988)
-- Name: fact_gig_contracts fact_gig_contracts_client_user_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_contracts
    ADD CONSTRAINT fact_gig_contracts_client_user_key_fkey FOREIGN KEY (client_user_key) REFERENCES analytics.dim_user(user_key);


--
-- TOC entry 5016 (class 2606 OID 18993)
-- Name: fact_gig_contracts fact_gig_contracts_currency_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_contracts
    ADD CONSTRAINT fact_gig_contracts_currency_key_fkey FOREIGN KEY (currency_key) REFERENCES analytics.dim_currency(currency_key);


--
-- TOC entry 5017 (class 2606 OID 19003)
-- Name: fact_gig_contracts fact_gig_contracts_end_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_contracts
    ADD CONSTRAINT fact_gig_contracts_end_date_key_fkey FOREIGN KEY (end_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5018 (class 2606 OID 18983)
-- Name: fact_gig_contracts fact_gig_contracts_freelancer_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_contracts
    ADD CONSTRAINT fact_gig_contracts_freelancer_key_fkey FOREIGN KEY (freelancer_key) REFERENCES analytics.dim_freelancer(freelancer_key);


--
-- TOC entry 5019 (class 2606 OID 18978)
-- Name: fact_gig_contracts fact_gig_contracts_gig_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_contracts
    ADD CONSTRAINT fact_gig_contracts_gig_key_fkey FOREIGN KEY (gig_key) REFERENCES analytics.dim_gig(gig_key);


--
-- TOC entry 5020 (class 2606 OID 18998)
-- Name: fact_gig_contracts fact_gig_contracts_start_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_contracts
    ADD CONSTRAINT fact_gig_contracts_start_date_key_fkey FOREIGN KEY (start_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5021 (class 2606 OID 19017)
-- Name: fact_gig_milestones fact_gig_milestones_due_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_milestones
    ADD CONSTRAINT fact_gig_milestones_due_date_key_fkey FOREIGN KEY (due_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5011 (class 2606 OID 18959)
-- Name: fact_gig_proposals fact_gig_proposals_currency_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_proposals
    ADD CONSTRAINT fact_gig_proposals_currency_key_fkey FOREIGN KEY (currency_key) REFERENCES analytics.dim_currency(currency_key);


--
-- TOC entry 5012 (class 2606 OID 18954)
-- Name: fact_gig_proposals fact_gig_proposals_freelancer_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_proposals
    ADD CONSTRAINT fact_gig_proposals_freelancer_key_fkey FOREIGN KEY (freelancer_key) REFERENCES analytics.dim_freelancer(freelancer_key);


--
-- TOC entry 5013 (class 2606 OID 18949)
-- Name: fact_gig_proposals fact_gig_proposals_gig_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_proposals
    ADD CONSTRAINT fact_gig_proposals_gig_key_fkey FOREIGN KEY (gig_key) REFERENCES analytics.dim_gig(gig_key);


--
-- TOC entry 5014 (class 2606 OID 18964)
-- Name: fact_gig_proposals fact_gig_proposals_submitted_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_proposals
    ADD CONSTRAINT fact_gig_proposals_submitted_date_key_fkey FOREIGN KEY (submitted_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5009 (class 2606 OID 18935)
-- Name: fact_interviews fact_interviews_scheduled_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_interviews
    ADD CONSTRAINT fact_interviews_scheduled_date_key_fkey FOREIGN KEY (scheduled_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5023 (class 2606 OID 19041)
-- Name: fact_payments fact_payments_currency_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_payments
    ADD CONSTRAINT fact_payments_currency_key_fkey FOREIGN KEY (currency_key) REFERENCES analytics.dim_currency(currency_key);


--
-- TOC entry 5024 (class 2606 OID 19036)
-- Name: fact_payments fact_payments_payee_user_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_payments
    ADD CONSTRAINT fact_payments_payee_user_key_fkey FOREIGN KEY (payee_user_key) REFERENCES analytics.dim_user(user_key);


--
-- TOC entry 5025 (class 2606 OID 19031)
-- Name: fact_payments fact_payments_payer_user_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_payments
    ADD CONSTRAINT fact_payments_payer_user_key_fkey FOREIGN KEY (payer_user_key) REFERENCES analytics.dim_user(user_key);


--
-- TOC entry 5026 (class 2606 OID 19046)
-- Name: fact_payments fact_payments_transaction_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_payments
    ADD CONSTRAINT fact_payments_transaction_date_key_fkey FOREIGN KEY (transaction_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5035 (class 2606 OID 19123)
-- Name: fact_subscriptions fact_subscriptions_end_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_subscriptions
    ADD CONSTRAINT fact_subscriptions_end_date_key_fkey FOREIGN KEY (end_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5036 (class 2606 OID 19113)
-- Name: fact_subscriptions fact_subscriptions_plan_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_subscriptions
    ADD CONSTRAINT fact_subscriptions_plan_key_fkey FOREIGN KEY (plan_key) REFERENCES analytics.dim_subscription_plan(plan_key);


--
-- TOC entry 5037 (class 2606 OID 19118)
-- Name: fact_subscriptions fact_subscriptions_start_date_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_subscriptions
    ADD CONSTRAINT fact_subscriptions_start_date_key_fkey FOREIGN KEY (start_date_key) REFERENCES analytics.dim_date(date_key);


--
-- TOC entry 5038 (class 2606 OID 19108)
-- Name: fact_subscriptions fact_subscriptions_user_key_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_subscriptions
    ADD CONSTRAINT fact_subscriptions_user_key_fkey FOREIGN KEY (user_key) REFERENCES analytics.dim_user(user_key);


--
-- TOC entry 5008 (class 2606 OID 19255)
-- Name: fact_application_status_history fk_fact_history_application; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_application_status_history
    ADD CONSTRAINT fk_fact_history_application FOREIGN KEY (application_id) REFERENCES candidate_recruitment.job_applications(application_id);


--
-- TOC entry 5010 (class 2606 OID 19250)
-- Name: fact_interviews fk_fact_interviews_application; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_interviews
    ADD CONSTRAINT fk_fact_interviews_application FOREIGN KEY (application_id) REFERENCES candidate_recruitment.job_applications(application_id);


--
-- TOC entry 5022 (class 2606 OID 19260)
-- Name: fact_gig_milestones fk_fact_milestones_contract; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_gig_milestones
    ADD CONSTRAINT fk_fact_milestones_contract FOREIGN KEY (contract_id) REFERENCES analytics.fact_gig_contracts(contract_id);


--
-- TOC entry 5027 (class 2606 OID 19265)
-- Name: fact_payments fk_fact_payments_contract; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_payments
    ADD CONSTRAINT fk_fact_payments_contract FOREIGN KEY (contract_id) REFERENCES analytics.fact_gig_contracts(contract_id);


--
-- TOC entry 5031 (class 2606 OID 19270)
-- Name: fact_financial_transactions fk_fact_transactions_payment; Type: FK CONSTRAINT; Schema: analytics; Owner: postgres
--

ALTER TABLE ONLY analytics.fact_financial_transactions
    ADD CONSTRAINT fk_fact_transactions_payment FOREIGN KEY (payment_id) REFERENCES analytics.fact_payments(payment_id);


--
-- TOC entry 4902 (class 2606 OID 16695)
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- TOC entry 4907 (class 2606 OID 16785)
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- TOC entry 4906 (class 2606 OID 16773)
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- TOC entry 4905 (class 2606 OID 16760)
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- TOC entry 4922 (class 2606 OID 17239)
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_mfa_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_mfa_factor_id_fkey FOREIGN KEY (mfa_factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- TOC entry 4923 (class 2606 OID 17234)
-- Name: mfa_recovery_code_sets mfa_recovery_code_sets_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_code_sets
    ADD CONSTRAINT mfa_recovery_code_sets_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- TOC entry 4924 (class 2606 OID 17252)
-- Name: mfa_recovery_codes mfa_recovery_codes_mfa_recovery_code_set_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_recovery_codes
    ADD CONSTRAINT mfa_recovery_codes_mfa_recovery_code_set_id_fkey FOREIGN KEY (mfa_recovery_code_set_id) REFERENCES auth.mfa_recovery_code_sets(id) ON DELETE CASCADE;


--
-- TOC entry 4913 (class 2606 OID 17025)
-- Name: oauth_authorizations oauth_authorizations_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- TOC entry 4914 (class 2606 OID 17030)
-- Name: oauth_authorizations oauth_authorizations_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- TOC entry 4915 (class 2606 OID 17054)
-- Name: oauth_consents oauth_consents_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- TOC entry 4916 (class 2606 OID 17049)
-- Name: oauth_consents oauth_consents_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- TOC entry 4912 (class 2606 OID 16951)
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- TOC entry 4901 (class 2606 OID 16728)
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- TOC entry 4909 (class 2606 OID 16832)
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- TOC entry 4910 (class 2606 OID 16905)
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- TOC entry 4911 (class 2606 OID 16846)
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- TOC entry 4921 (class 2606 OID 17211)
-- Name: scim_tokens scim_tokens_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_tokens
    ADD CONSTRAINT scim_tokens_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- TOC entry 4919 (class 2606 OID 17181)
-- Name: scim_users scim_users_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- TOC entry 4920 (class 2606 OID 17186)
-- Name: scim_users scim_users_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.scim_users
    ADD CONSTRAINT scim_users_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- TOC entry 4903 (class 2606 OID 17068)
-- Name: sessions sessions_oauth_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_oauth_client_id_fkey FOREIGN KEY (oauth_client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- TOC entry 4904 (class 2606 OID 16723)
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- TOC entry 4908 (class 2606 OID 16813)
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- TOC entry 4918 (class 2606 OID 17161)
-- Name: webauthn_challenges webauthn_challenges_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- TOC entry 4917 (class 2606 OID 17144)
-- Name: webauthn_credentials webauthn_credentials_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- TOC entry 4931 (class 2606 OID 17937)
-- Name: application_status_history application_status_history_application_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.application_status_history
    ADD CONSTRAINT application_status_history_application_id_fkey FOREIGN KEY (application_id) REFERENCES candidate_recruitment.job_applications(application_id) ON DELETE CASCADE;


--
-- TOC entry 4932 (class 2606 OID 17942)
-- Name: candidate_education candidate_education_candidate_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_education
    ADD CONSTRAINT candidate_education_candidate_id_fkey FOREIGN KEY (candidate_id) REFERENCES candidate_recruitment.candidate_profiles(candidate_id) ON DELETE CASCADE;


--
-- TOC entry 4933 (class 2606 OID 17947)
-- Name: candidate_experience candidate_experience_candidate_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_experience
    ADD CONSTRAINT candidate_experience_candidate_id_fkey FOREIGN KEY (candidate_id) REFERENCES candidate_recruitment.candidate_profiles(candidate_id) ON DELETE CASCADE;


--
-- TOC entry 4934 (class 2606 OID 17952)
-- Name: candidate_profiles candidate_profiles_city_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_profiles
    ADD CONSTRAINT candidate_profiles_city_id_fkey FOREIGN KEY (city_id) REFERENCES common.cities(city_id);


--
-- TOC entry 4935 (class 2606 OID 18025)
-- Name: candidate_profiles candidate_profiles_user_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_profiles
    ADD CONSTRAINT candidate_profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE SET NULL;


--
-- TOC entry 4936 (class 2606 OID 17957)
-- Name: candidate_projects candidate_projects_candidate_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_projects
    ADD CONSTRAINT candidate_projects_candidate_id_fkey FOREIGN KEY (candidate_id) REFERENCES candidate_recruitment.candidate_profiles(candidate_id) ON DELETE CASCADE;


--
-- TOC entry 4937 (class 2606 OID 17962)
-- Name: candidate_resumes candidate_resumes_candidate_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_resumes
    ADD CONSTRAINT candidate_resumes_candidate_id_fkey FOREIGN KEY (candidate_id) REFERENCES candidate_recruitment.candidate_profiles(candidate_id) ON DELETE CASCADE;


--
-- TOC entry 4938 (class 2606 OID 17967)
-- Name: candidate_skills candidate_skills_candidate_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_skills
    ADD CONSTRAINT candidate_skills_candidate_id_fkey FOREIGN KEY (candidate_id) REFERENCES candidate_recruitment.candidate_profiles(candidate_id) ON DELETE CASCADE;


--
-- TOC entry 4939 (class 2606 OID 17972)
-- Name: candidate_skills candidate_skills_skill_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.candidate_skills
    ADD CONSTRAINT candidate_skills_skill_id_fkey FOREIGN KEY (skill_id) REFERENCES candidate_recruitment.skills(skill_id);


--
-- TOC entry 4940 (class 2606 OID 17977)
-- Name: interviews interviews_application_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.interviews
    ADD CONSTRAINT interviews_application_id_fkey FOREIGN KEY (application_id) REFERENCES candidate_recruitment.job_applications(application_id) ON DELETE CASCADE;


--
-- TOC entry 4941 (class 2606 OID 17982)
-- Name: job_applications job_applications_candidate_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.job_applications
    ADD CONSTRAINT job_applications_candidate_id_fkey FOREIGN KEY (candidate_id) REFERENCES candidate_recruitment.candidate_profiles(candidate_id);


--
-- TOC entry 4942 (class 2606 OID 17987)
-- Name: job_applications job_applications_job_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.job_applications
    ADD CONSTRAINT job_applications_job_id_fkey FOREIGN KEY (job_id) REFERENCES candidate_recruitment.job_postings(job_id);


--
-- TOC entry 4943 (class 2606 OID 17992)
-- Name: job_applications job_applications_stage_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.job_applications
    ADD CONSTRAINT job_applications_stage_id_fkey FOREIGN KEY (stage_id) REFERENCES candidate_recruitment.recruitment_stages(stage_id);


--
-- TOC entry 4944 (class 2606 OID 18720)
-- Name: job_postings job_postings_currency_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.job_postings
    ADD CONSTRAINT job_postings_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id);


--
-- TOC entry 4945 (class 2606 OID 17997)
-- Name: job_postings job_postings_organisation_id_fkey; Type: FK CONSTRAINT; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE ONLY candidate_recruitment.job_postings
    ADD CONSTRAINT job_postings_organisation_id_fkey FOREIGN KEY (organisation_id) REFERENCES public.organisations(organisation_id);


--
-- TOC entry 4946 (class 2606 OID 18002)
-- Name: cities cities_state_id_fkey; Type: FK CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.cities
    ADD CONSTRAINT cities_state_id_fkey FOREIGN KEY (state_id) REFERENCES common.states(state_id);


--
-- TOC entry 4947 (class 2606 OID 18007)
-- Name: states states_country_id_fkey; Type: FK CONSTRAINT; Schema: common; Owner: postgres
--

ALTER TABLE ONLY common.states
    ADD CONSTRAINT states_country_id_fkey FOREIGN KEY (country_id) REFERENCES common.countries(country_id);


--
-- TOC entry 4990 (class 2606 OID 18539)
-- Name: financial_transactions financial_transactions_currency_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.financial_transactions
    ADD CONSTRAINT financial_transactions_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4991 (class 2606 OID 18534)
-- Name: financial_transactions financial_transactions_payment_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.financial_transactions
    ADD CONSTRAINT financial_transactions_payment_id_fkey FOREIGN KEY (payment_id) REFERENCES finance.payment_transactions(payment_id) ON DELETE RESTRICT;


--
-- TOC entry 4992 (class 2606 OID 18529)
-- Name: financial_transactions financial_transactions_user_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.financial_transactions
    ADD CONSTRAINT financial_transactions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 4980 (class 2606 OID 18429)
-- Name: freelancer_payouts freelancer_payouts_currency_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.freelancer_payouts
    ADD CONSTRAINT freelancer_payouts_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4981 (class 2606 OID 18419)
-- Name: freelancer_payouts freelancer_payouts_freelancer_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.freelancer_payouts
    ADD CONSTRAINT freelancer_payouts_freelancer_id_fkey FOREIGN KEY (freelancer_id) REFERENCES gig_marketplace.freelancer_profiles(freelancer_id) ON DELETE RESTRICT;


--
-- TOC entry 4982 (class 2606 OID 18424)
-- Name: freelancer_payouts freelancer_payouts_payment_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.freelancer_payouts
    ADD CONSTRAINT freelancer_payouts_payment_id_fkey FOREIGN KEY (payment_id) REFERENCES finance.payment_transactions(payment_id) ON DELETE RESTRICT;


--
-- TOC entry 4976 (class 2606 OID 18387)
-- Name: invoices invoices_contract_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.invoices
    ADD CONSTRAINT invoices_contract_id_fkey FOREIGN KEY (contract_id) REFERENCES gig_marketplace.gig_contracts(contract_id) ON DELETE RESTRICT;


--
-- TOC entry 4977 (class 2606 OID 18402)
-- Name: invoices invoices_currency_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.invoices
    ADD CONSTRAINT invoices_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4978 (class 2606 OID 18397)
-- Name: invoices invoices_payee_user_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.invoices
    ADD CONSTRAINT invoices_payee_user_id_fkey FOREIGN KEY (payee_user_id) REFERENCES public.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 4979 (class 2606 OID 18392)
-- Name: invoices invoices_payer_user_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.invoices
    ADD CONSTRAINT invoices_payer_user_id_fkey FOREIGN KEY (payer_user_id) REFERENCES public.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 4972 (class 2606 OID 18350)
-- Name: payment_transactions payment_transactions_contract_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.payment_transactions
    ADD CONSTRAINT payment_transactions_contract_id_fkey FOREIGN KEY (contract_id) REFERENCES gig_marketplace.gig_contracts(contract_id) ON DELETE RESTRICT;


--
-- TOC entry 4973 (class 2606 OID 18365)
-- Name: payment_transactions payment_transactions_currency_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.payment_transactions
    ADD CONSTRAINT payment_transactions_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4974 (class 2606 OID 18360)
-- Name: payment_transactions payment_transactions_payee_user_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.payment_transactions
    ADD CONSTRAINT payment_transactions_payee_user_id_fkey FOREIGN KEY (payee_user_id) REFERENCES public.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 4975 (class 2606 OID 18355)
-- Name: payment_transactions payment_transactions_payer_user_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.payment_transactions
    ADD CONSTRAINT payment_transactions_payer_user_id_fkey FOREIGN KEY (payer_user_id) REFERENCES public.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 4983 (class 2606 OID 18450)
-- Name: platform_commissions platform_commissions_currency_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.platform_commissions
    ADD CONSTRAINT platform_commissions_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4984 (class 2606 OID 18445)
-- Name: platform_commissions platform_commissions_payment_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.platform_commissions
    ADD CONSTRAINT platform_commissions_payment_id_fkey FOREIGN KEY (payment_id) REFERENCES finance.payment_transactions(payment_id) ON DELETE RESTRICT;


--
-- TOC entry 4985 (class 2606 OID 18472)
-- Name: refunds refunds_currency_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.refunds
    ADD CONSTRAINT refunds_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4986 (class 2606 OID 18467)
-- Name: refunds refunds_payment_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.refunds
    ADD CONSTRAINT refunds_payment_id_fkey FOREIGN KEY (payment_id) REFERENCES finance.payment_transactions(payment_id) ON DELETE RESTRICT;


--
-- TOC entry 4987 (class 2606 OID 18489)
-- Name: subscription_plans subscription_plans_currency_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.subscription_plans
    ADD CONSTRAINT subscription_plans_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4988 (class 2606 OID 18512)
-- Name: user_subscriptions user_subscriptions_plan_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.user_subscriptions
    ADD CONSTRAINT user_subscriptions_plan_id_fkey FOREIGN KEY (plan_id) REFERENCES finance.subscription_plans(plan_id) ON DELETE RESTRICT;


--
-- TOC entry 4989 (class 2606 OID 18507)
-- Name: user_subscriptions user_subscriptions_user_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: postgres
--

ALTER TABLE ONLY finance.user_subscriptions
    ADD CONSTRAINT user_subscriptions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 4952 (class 2606 OID 18150)
-- Name: freelancer_profiles fk_freelancer_candidate; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.freelancer_profiles
    ADD CONSTRAINT fk_freelancer_candidate FOREIGN KEY (candidate_id) REFERENCES candidate_recruitment.candidate_profiles(candidate_id);


--
-- TOC entry 4953 (class 2606 OID 18155)
-- Name: freelancer_profiles fk_freelancer_currency; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.freelancer_profiles
    ADD CONSTRAINT fk_freelancer_currency FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id);


--
-- TOC entry 4954 (class 2606 OID 18145)
-- Name: freelancer_profiles fk_freelancer_user; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.freelancer_profiles
    ADD CONSTRAINT fk_freelancer_user FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- TOC entry 4961 (class 2606 OID 18253)
-- Name: gig_contracts gig_contracts_client_user_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_contracts
    ADD CONSTRAINT gig_contracts_client_user_id_fkey FOREIGN KEY (client_user_id) REFERENCES public.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 4962 (class 2606 OID 18263)
-- Name: gig_contracts gig_contracts_currency_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_contracts
    ADD CONSTRAINT gig_contracts_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4963 (class 2606 OID 18258)
-- Name: gig_contracts gig_contracts_freelancer_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_contracts
    ADD CONSTRAINT gig_contracts_freelancer_id_fkey FOREIGN KEY (freelancer_id) REFERENCES gig_marketplace.freelancer_profiles(freelancer_id) ON DELETE RESTRICT;


--
-- TOC entry 4964 (class 2606 OID 18243)
-- Name: gig_contracts gig_contracts_gig_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_contracts
    ADD CONSTRAINT gig_contracts_gig_id_fkey FOREIGN KEY (gig_id) REFERENCES gig_marketplace.gig_listings(gig_id) ON DELETE RESTRICT;


--
-- TOC entry 4965 (class 2606 OID 18248)
-- Name: gig_contracts gig_contracts_proposal_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_contracts
    ADD CONSTRAINT gig_contracts_proposal_id_fkey FOREIGN KEY (proposal_id) REFERENCES gig_marketplace.gig_proposals(proposal_id) ON DELETE RESTRICT;


--
-- TOC entry 4955 (class 2606 OID 18189)
-- Name: gig_listings gig_listings_category_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_listings
    ADD CONSTRAINT gig_listings_category_id_fkey FOREIGN KEY (category_id) REFERENCES gig_marketplace.gig_categories(category_id) ON DELETE RESTRICT;


--
-- TOC entry 4956 (class 2606 OID 18194)
-- Name: gig_listings gig_listings_currency_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_listings
    ADD CONSTRAINT gig_listings_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4957 (class 2606 OID 18184)
-- Name: gig_listings gig_listings_organisation_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_listings
    ADD CONSTRAINT gig_listings_organisation_id_fkey FOREIGN KEY (organisation_id) REFERENCES public.organisations(organisation_id) ON DELETE RESTRICT;


--
-- TOC entry 4966 (class 2606 OID 18281)
-- Name: gig_milestones gig_milestones_contract_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_milestones
    ADD CONSTRAINT gig_milestones_contract_id_fkey FOREIGN KEY (contract_id) REFERENCES gig_marketplace.gig_contracts(contract_id) ON DELETE CASCADE;


--
-- TOC entry 4958 (class 2606 OID 18223)
-- Name: gig_proposals gig_proposals_currency_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_proposals
    ADD CONSTRAINT gig_proposals_currency_id_fkey FOREIGN KEY (currency_id) REFERENCES common.currencies(currency_id) ON DELETE RESTRICT;


--
-- TOC entry 4959 (class 2606 OID 18218)
-- Name: gig_proposals gig_proposals_freelancer_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_proposals
    ADD CONSTRAINT gig_proposals_freelancer_id_fkey FOREIGN KEY (freelancer_id) REFERENCES gig_marketplace.freelancer_profiles(freelancer_id) ON DELETE RESTRICT;


--
-- TOC entry 4960 (class 2606 OID 18213)
-- Name: gig_proposals gig_proposals_gig_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_proposals
    ADD CONSTRAINT gig_proposals_gig_id_fkey FOREIGN KEY (gig_id) REFERENCES gig_marketplace.gig_listings(gig_id) ON DELETE CASCADE;


--
-- TOC entry 4969 (class 2606 OID 18320)
-- Name: gig_reviews gig_reviews_contract_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_reviews
    ADD CONSTRAINT gig_reviews_contract_id_fkey FOREIGN KEY (contract_id) REFERENCES gig_marketplace.gig_contracts(contract_id) ON DELETE CASCADE;


--
-- TOC entry 4970 (class 2606 OID 18330)
-- Name: gig_reviews gig_reviews_reviewee_user_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_reviews
    ADD CONSTRAINT gig_reviews_reviewee_user_id_fkey FOREIGN KEY (reviewee_user_id) REFERENCES public.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 4971 (class 2606 OID 18325)
-- Name: gig_reviews gig_reviews_reviewer_user_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_reviews
    ADD CONSTRAINT gig_reviews_reviewer_user_id_fkey FOREIGN KEY (reviewer_user_id) REFERENCES public.users(user_id) ON DELETE RESTRICT;


--
-- TOC entry 4967 (class 2606 OID 18297)
-- Name: gig_submissions gig_submissions_milestone_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_submissions
    ADD CONSTRAINT gig_submissions_milestone_id_fkey FOREIGN KEY (milestone_id) REFERENCES gig_marketplace.gig_milestones(milestone_id) ON DELETE CASCADE;


--
-- TOC entry 4968 (class 2606 OID 18302)
-- Name: gig_submissions gig_submissions_reviewer_user_id_fkey; Type: FK CONSTRAINT; Schema: gig_marketplace; Owner: postgres
--

ALTER TABLE ONLY gig_marketplace.gig_submissions
    ADD CONSTRAINT gig_submissions_reviewer_user_id_fkey FOREIGN KEY (reviewer_user_id) REFERENCES public.users(user_id) ON DELETE SET NULL;


--
-- TOC entry 4949 (class 2606 OID 18048)
-- Name: organisation_memberships organisation_memberships_organisation_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organisation_memberships
    ADD CONSTRAINT organisation_memberships_organisation_fkey FOREIGN KEY (organisation_id) REFERENCES public.organisations(organisation_id) ON DELETE CASCADE;


--
-- TOC entry 4950 (class 2606 OID 18053)
-- Name: organisation_memberships organisation_memberships_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organisation_memberships
    ADD CONSTRAINT organisation_memberships_role_fkey FOREIGN KEY (role_id) REFERENCES public.roles(role_id);


--
-- TOC entry 4951 (class 2606 OID 18043)
-- Name: organisation_memberships organisation_memberships_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organisation_memberships
    ADD CONSTRAINT organisation_memberships_user_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4993 (class 2606 OID 18741)
-- Name: role_permissions role_permissions_permission_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_permission_fkey FOREIGN KEY (permission_id) REFERENCES public.permissions(permission_id) ON DELETE CASCADE;


--
-- TOC entry 4994 (class 2606 OID 18736)
-- Name: role_permissions role_permissions_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_role_fkey FOREIGN KEY (role_id) REFERENCES public.roles(role_id) ON DELETE CASCADE;


--
-- TOC entry 4948 (class 2606 OID 18020)
-- Name: users users_auth_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_auth_user_id_fkey FOREIGN KEY (auth_user_id) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- TOC entry 4930 (class 2606 OID 17627)
-- Name: bucket_lifecycle_states bucket_lifecycle_states_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.bucket_lifecycle_states
    ADD CONSTRAINT bucket_lifecycle_states_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id) ON DELETE CASCADE;


--
-- TOC entry 4925 (class 2606 OID 17425)
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- TOC entry 4926 (class 2606 OID 17473)
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- TOC entry 4927 (class 2606 OID 17493)
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- TOC entry 4928 (class 2606 OID 17488)
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- TOC entry 4929 (class 2606 OID 17557)
-- Name: vector_indexes vector_indexes_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets_vectors(id);


--
-- TOC entry 5274 (class 0 OID 16525)
-- Dependencies: 249
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5285 (class 0 OID 16891)
-- Dependencies: 262
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5276 (class 0 OID 16688)
-- Dependencies: 253
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5273 (class 0 OID 16518)
-- Dependencies: 248
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5280 (class 0 OID 16778)
-- Dependencies: 257
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5279 (class 0 OID 16766)
-- Dependencies: 256
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5278 (class 0 OID 16753)
-- Dependencies: 255
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5286 (class 0 OID 16941)
-- Dependencies: 263
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5272 (class 0 OID 16507)
-- Dependencies: 247
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5283 (class 0 OID 16820)
-- Dependencies: 260
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5284 (class 0 OID 16838)
-- Dependencies: 261
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5275 (class 0 OID 16533)
-- Dependencies: 250
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5277 (class 0 OID 16718)
-- Dependencies: 254
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5282 (class 0 OID 16805)
-- Dependencies: 259
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5281 (class 0 OID 16796)
-- Dependencies: 258
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5271 (class 0 OID 16495)
-- Dependencies: 245
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5322 (class 3256 OID 19327)
-- Name: application_status_history application_history_insert_org; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY application_history_insert_org ON candidate_recruitment.application_status_history FOR INSERT TO talentra_app WITH CHECK (app_private.can_manage_application(application_id));


--
-- TOC entry 5330 (class 3256 OID 19308)
-- Name: application_status_history application_history_select_scoped; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY application_history_select_scoped ON candidate_recruitment.application_status_history FOR SELECT TO talentra_app USING (app_private.can_access_application(application_id));


--
-- TOC entry 5298 (class 0 OID 17670)
-- Dependencies: 292
-- Name: application_status_history; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.application_status_history ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5299 (class 0 OID 17678)
-- Dependencies: 294
-- Name: candidate_education; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_education ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5332 (class 3256 OID 19319)
-- Name: candidate_education candidate_education_insert_own; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_education_insert_own ON candidate_recruitment.candidate_education FOR INSERT TO talentra_app WITH CHECK (app_private.is_own_candidate(candidate_id));


--
-- TOC entry 5318 (class 3256 OID 19291)
-- Name: candidate_education candidate_education_select_scoped; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_education_select_scoped ON candidate_recruitment.candidate_education FOR SELECT TO talentra_app USING (app_private.can_access_candidate(candidate_id));


--
-- TOC entry 5300 (class 0 OID 17686)
-- Dependencies: 296
-- Name: candidate_experience; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_experience ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5333 (class 3256 OID 19320)
-- Name: candidate_experience candidate_experience_insert_own; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_experience_insert_own ON candidate_recruitment.candidate_experience FOR INSERT TO talentra_app WITH CHECK (app_private.is_own_candidate(candidate_id));


--
-- TOC entry 5320 (class 3256 OID 19293)
-- Name: candidate_experience candidate_experience_select_scoped; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_experience_select_scoped ON candidate_recruitment.candidate_experience FOR SELECT TO talentra_app USING (app_private.can_access_candidate(candidate_id));


--
-- TOC entry 5301 (class 0 OID 17696)
-- Dependencies: 298
-- Name: candidate_profiles; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_profiles ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5316 (class 3256 OID 19289)
-- Name: candidate_profiles candidate_profiles_select_scoped; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_profiles_select_scoped ON candidate_recruitment.candidate_profiles FOR SELECT TO talentra_app USING (app_private.can_access_candidate(candidate_id));


--
-- TOC entry 5317 (class 3256 OID 19290)
-- Name: candidate_profiles candidate_profiles_update_own; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_profiles_update_own ON candidate_recruitment.candidate_profiles FOR UPDATE TO talentra_app USING ((user_id = app_private.current_user_id())) WITH CHECK ((user_id = app_private.current_user_id()));


--
-- TOC entry 5302 (class 0 OID 17704)
-- Dependencies: 300
-- Name: candidate_projects; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_projects ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5334 (class 3256 OID 19321)
-- Name: candidate_projects candidate_projects_insert_own; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_projects_insert_own ON candidate_recruitment.candidate_projects FOR INSERT TO talentra_app WITH CHECK (app_private.is_own_candidate(candidate_id));


--
-- TOC entry 5321 (class 3256 OID 19295)
-- Name: candidate_projects candidate_projects_select_scoped; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_projects_select_scoped ON candidate_recruitment.candidate_projects FOR SELECT TO talentra_app USING (app_private.can_access_candidate(candidate_id));


--
-- TOC entry 5303 (class 0 OID 17712)
-- Dependencies: 302
-- Name: candidate_resumes; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_resumes ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5335 (class 3256 OID 19322)
-- Name: candidate_resumes candidate_resumes_insert_own; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_resumes_insert_own ON candidate_recruitment.candidate_resumes FOR INSERT TO talentra_app WITH CHECK (app_private.is_own_candidate(candidate_id));


--
-- TOC entry 5336 (class 3256 OID 19323)
-- Name: candidate_resumes candidate_resumes_select_own; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_resumes_select_own ON candidate_recruitment.candidate_resumes FOR SELECT TO talentra_app USING (app_private.is_own_candidate(candidate_id));


--
-- TOC entry 5304 (class 0 OID 17721)
-- Dependencies: 304
-- Name: candidate_skills; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.candidate_skills ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5337 (class 3256 OID 19324)
-- Name: candidate_skills candidate_skills_insert_own; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_skills_insert_own ON candidate_recruitment.candidate_skills FOR INSERT TO talentra_app WITH CHECK (app_private.is_own_candidate(candidate_id));


--
-- TOC entry 5324 (class 3256 OID 19299)
-- Name: candidate_skills candidate_skills_select_scoped; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY candidate_skills_select_scoped ON candidate_recruitment.candidate_skills FOR SELECT TO talentra_app USING (app_private.can_access_candidate(candidate_id));


--
-- TOC entry 5305 (class 0 OID 17726)
-- Dependencies: 306
-- Name: interviews; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.interviews ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5323 (class 3256 OID 19328)
-- Name: interviews interviews_insert_org; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY interviews_insert_org ON candidate_recruitment.interviews FOR INSERT TO talentra_app WITH CHECK (app_private.can_manage_application(application_id));


--
-- TOC entry 5331 (class 3256 OID 19311)
-- Name: interviews interviews_select_scoped; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY interviews_select_scoped ON candidate_recruitment.interviews FOR SELECT TO talentra_app USING (app_private.can_access_application(application_id));


--
-- TOC entry 5329 (class 3256 OID 19329)
-- Name: interviews interviews_update_org; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY interviews_update_org ON candidate_recruitment.interviews FOR UPDATE TO talentra_app USING (app_private.can_manage_application(application_id)) WITH CHECK (app_private.can_manage_application(application_id));


--
-- TOC entry 5306 (class 0 OID 17739)
-- Dependencies: 308
-- Name: job_applications; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.job_applications ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5339 (class 3256 OID 19333)
-- Name: job_applications job_applications_insert_candidate; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY job_applications_insert_candidate ON candidate_recruitment.job_applications FOR INSERT TO talentra_app WITH CHECK ((app_private.is_own_candidate(candidate_id) AND ((application_status)::text = 'submitted'::text) AND (EXISTS ( SELECT 1
   FROM candidate_recruitment.job_postings jp
  WHERE ((jp.job_id = job_applications.job_id) AND ((jp.job_status)::text = 'published'::text)))) AND (EXISTS ( SELECT 1
   FROM candidate_recruitment.recruitment_stages rs
  WHERE ((rs.stage_id = job_applications.stage_id) AND ((rs.stage_name)::text = 'Applied'::text) AND (rs.is_active = true))))));


--
-- TOC entry 5328 (class 3256 OID 19304)
-- Name: job_applications job_applications_select_scoped; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY job_applications_select_scoped ON candidate_recruitment.job_applications FOR SELECT TO talentra_app USING (app_private.can_access_application(application_id));


--
-- TOC entry 5319 (class 3256 OID 19326)
-- Name: job_applications job_applications_update_org; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY job_applications_update_org ON candidate_recruitment.job_applications FOR UPDATE TO talentra_app USING (app_private.can_manage_application(application_id)) WITH CHECK (app_private.can_manage_application(application_id));


--
-- TOC entry 5340 (class 3256 OID 19336)
-- Name: job_applications job_applications_withdraw_own; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY job_applications_withdraw_own ON candidate_recruitment.job_applications FOR UPDATE TO talentra_app USING ((app_private.is_own_candidate(candidate_id) AND ((application_status)::text = 'submitted'::text))) WITH CHECK ((app_private.is_own_candidate(candidate_id) AND ((application_status)::text = 'withdrawn'::text)));


--
-- TOC entry 5307 (class 0 OID 17747)
-- Dependencies: 310
-- Name: job_postings; Type: ROW SECURITY; Schema: candidate_recruitment; Owner: postgres
--

ALTER TABLE candidate_recruitment.job_postings ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5326 (class 3256 OID 19302)
-- Name: job_postings job_postings_insert_org; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY job_postings_insert_org ON candidate_recruitment.job_postings FOR INSERT TO talentra_app WITH CHECK (((organisation_id = app_private.current_organisation_id()) AND app_private.has_organisation_role(ARRAY['employer'::text, 'recruiter'::text, 'admin'::text, 'account_admin'::text])));


--
-- TOC entry 5325 (class 3256 OID 19301)
-- Name: job_postings job_postings_select_org; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY job_postings_select_org ON candidate_recruitment.job_postings FOR SELECT TO talentra_app USING (((organisation_id = app_private.current_organisation_id()) AND app_private.is_active_organisation_member()));


--
-- TOC entry 5338 (class 3256 OID 19332)
-- Name: job_postings job_postings_select_public_published; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY job_postings_select_public_published ON candidate_recruitment.job_postings FOR SELECT TO talentra_app USING ((((job_status)::text = 'published'::text) AND app_private.is_candidate_user()));


--
-- TOC entry 5327 (class 3256 OID 19303)
-- Name: job_postings job_postings_update_org; Type: POLICY; Schema: candidate_recruitment; Owner: postgres
--

CREATE POLICY job_postings_update_org ON candidate_recruitment.job_postings FOR UPDATE TO talentra_app USING (((organisation_id = app_private.current_organisation_id()) AND app_private.has_organisation_role(ARRAY['employer'::text, 'recruiter'::text, 'admin'::text, 'account_admin'::text]))) WITH CHECK (((organisation_id = app_private.current_organisation_id()) AND app_private.has_organisation_role(ARRAY['employer'::text, 'recruiter'::text, 'admin'::text, 'account_admin'::text])));


--
-- TOC entry 5315 (class 3256 OID 19288)
-- Name: organisation_memberships memberships_select_scoped; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY memberships_select_scoped ON public.organisation_memberships FOR SELECT TO talentra_app USING (((user_id = app_private.current_user_id()) OR ((organisation_id = app_private.current_organisation_id()) AND app_private.has_organisation_role(ARRAY['admin'::text, 'account_admin'::text]))));


--
-- TOC entry 5310 (class 0 OID 18032)
-- Dependencies: 339
-- Name: organisation_memberships; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.organisation_memberships ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5308 (class 0 OID 17813)
-- Dependencies: 330
-- Name: organisations; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.organisations ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5313 (class 3256 OID 19286)
-- Name: organisations organisations_select_member; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY organisations_select_member ON public.organisations FOR SELECT TO talentra_app USING (((organisation_id = app_private.current_organisation_id()) AND app_private.is_active_organisation_member()));


--
-- TOC entry 5314 (class 3256 OID 19287)
-- Name: organisations organisations_update_admin; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY organisations_update_admin ON public.organisations FOR UPDATE TO talentra_app USING (((organisation_id = app_private.current_organisation_id()) AND app_private.has_organisation_role(ARRAY['admin'::text, 'account_admin'::text]))) WITH CHECK (((organisation_id = app_private.current_organisation_id()) AND app_private.has_organisation_role(ARRAY['admin'::text, 'account_admin'::text])));


--
-- TOC entry 5309 (class 0 OID 17832)
-- Dependencies: 336
-- Name: users; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5311 (class 3256 OID 19284)
-- Name: users users_select_own; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY users_select_own ON public.users FOR SELECT TO talentra_app USING ((user_id = app_private.current_user_id()));


--
-- TOC entry 5312 (class 3256 OID 19285)
-- Name: users users_update_own; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY users_update_own ON public.users FOR UPDATE TO talentra_app USING ((user_id = app_private.current_user_id())) WITH CHECK ((user_id = app_private.current_user_id()));


--
-- TOC entry 5287 (class 0 OID 17351)
-- Dependencies: 278
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5296 (class 0 OID 17614)
-- Dependencies: 290
-- Name: bucket_lifecycle_states; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.bucket_lifecycle_states ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5289 (class 0 OID 17397)
-- Dependencies: 283
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5293 (class 0 OID 17524)
-- Dependencies: 287
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5294 (class 0 OID 17537)
-- Dependencies: 288
-- Name: buckets_vectors; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_vectors ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5297 (class 0 OID 17642)
-- Dependencies: 291
-- Name: lifecycle_abandoned_artifacts; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.lifecycle_abandoned_artifacts ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5288 (class 0 OID 17384)
-- Dependencies: 282
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5290 (class 0 OID 17414)
-- Dependencies: 284
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5291 (class 0 OID 17464)
-- Dependencies: 285
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5292 (class 0 OID 17478)
-- Dependencies: 286
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5295 (class 0 OID 17547)
-- Dependencies: 289
-- Name: vector_indexes; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.vector_indexes ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 5341 (class 6104 OID 16426)
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: postgres
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime OWNER TO postgres;

--
-- TOC entry 5347 (class 0 OID 0)
-- Dependencies: 28
-- Name: SCHEMA analytics; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA analytics TO talentra_app;


--
-- TOC entry 5348 (class 0 OID 0)
-- Dependencies: 31
-- Name: SCHEMA app_private; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA app_private TO talentra_app;


--
-- TOC entry 5349 (class 0 OID 0)
-- Dependencies: 29
-- Name: SCHEMA auth; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA auth TO anon;
GRANT USAGE ON SCHEMA auth TO authenticated;
GRANT USAGE ON SCHEMA auth TO service_role;
GRANT ALL ON SCHEMA auth TO supabase_auth_admin;
GRANT ALL ON SCHEMA auth TO dashboard_user;
GRANT USAGE ON SCHEMA auth TO postgres;


--
-- TOC entry 5350 (class 0 OID 0)
-- Dependencies: 25
-- Name: SCHEMA candidate_recruitment; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA candidate_recruitment TO talentra_app;


--
-- TOC entry 5351 (class 0 OID 0)
-- Dependencies: 23
-- Name: SCHEMA common; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA common TO talentra_app;


--
-- TOC entry 5352 (class 0 OID 0)
-- Dependencies: 16
-- Name: SCHEMA extensions; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA extensions TO anon;
GRANT USAGE ON SCHEMA extensions TO authenticated;
GRANT USAGE ON SCHEMA extensions TO service_role;
GRANT ALL ON SCHEMA extensions TO dashboard_user;


--
-- TOC entry 5353 (class 0 OID 0)
-- Dependencies: 22
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO postgres;
GRANT USAGE ON SCHEMA public TO anon;
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT USAGE ON SCHEMA public TO service_role;
GRANT USAGE ON SCHEMA public TO talentra_app;


--
-- TOC entry 5354 (class 0 OID 0)
-- Dependencies: 9
-- Name: SCHEMA realtime; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA realtime TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA realtime TO anon;
GRANT USAGE ON SCHEMA realtime TO service_role;
GRANT ALL ON SCHEMA realtime TO supabase_realtime_admin;
GRANT USAGE ON SCHEMA realtime TO authenticated;


--
-- TOC entry 5355 (class 0 OID 0)
-- Dependencies: 30
-- Name: SCHEMA storage; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA storage TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA storage TO anon;
GRANT USAGE ON SCHEMA storage TO authenticated;
GRANT USAGE ON SCHEMA storage TO service_role;
GRANT ALL ON SCHEMA storage TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON SCHEMA storage TO dashboard_user;


--
-- TOC entry 5356 (class 0 OID 0)
-- Dependencies: 24
-- Name: SCHEMA vault; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA vault TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA vault TO service_role;


--
-- TOC entry 5361 (class 0 OID 0)
-- Dependencies: 570
-- Name: FUNCTION can_access_application(p_application_id bigint); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.can_access_application(p_application_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.can_access_application(p_application_id bigint) TO talentra_app;


--
-- TOC entry 5362 (class 0 OID 0)
-- Dependencies: 569
-- Name: FUNCTION can_access_candidate(p_candidate_id bigint); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.can_access_candidate(p_candidate_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.can_access_candidate(p_candidate_id bigint) TO talentra_app;


--
-- TOC entry 5363 (class 0 OID 0)
-- Dependencies: 572
-- Name: FUNCTION can_manage_application(p_application_id bigint); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.can_manage_application(p_application_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.can_manage_application(p_application_id bigint) TO talentra_app;


--
-- TOC entry 5364 (class 0 OID 0)
-- Dependencies: 566
-- Name: FUNCTION current_organisation_id(); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.current_organisation_id() FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.current_organisation_id() TO talentra_app;


--
-- TOC entry 5365 (class 0 OID 0)
-- Dependencies: 565
-- Name: FUNCTION current_user_id(); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.current_user_id() FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.current_user_id() TO talentra_app;


--
-- TOC entry 5366 (class 0 OID 0)
-- Dependencies: 575
-- Name: FUNCTION has_organisation_permission(p_permission_code text); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.has_organisation_permission(p_permission_code text) FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.has_organisation_permission(p_permission_code text) TO talentra_app;


--
-- TOC entry 5367 (class 0 OID 0)
-- Dependencies: 568
-- Name: FUNCTION has_organisation_role(p_roles text[]); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.has_organisation_role(p_roles text[]) FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.has_organisation_role(p_roles text[]) TO talentra_app;


--
-- TOC entry 5368 (class 0 OID 0)
-- Dependencies: 567
-- Name: FUNCTION is_active_organisation_member(); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.is_active_organisation_member() FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.is_active_organisation_member() TO talentra_app;


--
-- TOC entry 5369 (class 0 OID 0)
-- Dependencies: 573
-- Name: FUNCTION is_candidate_user(); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.is_candidate_user() FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.is_candidate_user() TO talentra_app;


--
-- TOC entry 5370 (class 0 OID 0)
-- Dependencies: 571
-- Name: FUNCTION is_own_candidate(p_candidate_id bigint); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.is_own_candidate(p_candidate_id bigint) FROM PUBLIC;
GRANT ALL ON FUNCTION app_private.is_own_candidate(p_candidate_id bigint) TO talentra_app;


--
-- TOC entry 5371 (class 0 OID 0)
-- Dependencies: 574
-- Name: FUNCTION validate_application_change(); Type: ACL; Schema: app_private; Owner: postgres
--

REVOKE ALL ON FUNCTION app_private.validate_application_change() FROM PUBLIC;


--
-- TOC entry 5373 (class 0 OID 0)
-- Dependencies: 505
-- Name: FUNCTION email(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.email() TO dashboard_user;


--
-- TOC entry 5374 (class 0 OID 0)
-- Dependencies: 519
-- Name: FUNCTION jwt(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.jwt() TO postgres;
GRANT ALL ON FUNCTION auth.jwt() TO dashboard_user;


--
-- TOC entry 5376 (class 0 OID 0)
-- Dependencies: 504
-- Name: FUNCTION role(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.role() TO dashboard_user;


--
-- TOC entry 5378 (class 0 OID 0)
-- Dependencies: 503
-- Name: FUNCTION uid(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.uid() TO dashboard_user;


--
-- TOC entry 5379 (class 0 OID 0)
-- Dependencies: 563
-- Name: FUNCTION set_updated_at(); Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

REVOKE ALL ON FUNCTION candidate_recruitment.set_updated_at() FROM PUBLIC;


--
-- TOC entry 5380 (class 0 OID 0)
-- Dependencies: 518
-- Name: FUNCTION apply_pg_net_grants(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.apply_pg_net_grants() FROM PUBLIC;


--
-- TOC entry 5381 (class 0 OID 0)
-- Dependencies: 499
-- Name: FUNCTION armor(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO dashboard_user;


--
-- TOC entry 5382 (class 0 OID 0)
-- Dependencies: 500
-- Name: FUNCTION armor(bytea, text[], text[]); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea, text[], text[]) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO dashboard_user;


--
-- TOC entry 5383 (class 0 OID 0)
-- Dependencies: 471
-- Name: FUNCTION crypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.crypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO dashboard_user;


--
-- TOC entry 5384 (class 0 OID 0)
-- Dependencies: 501
-- Name: FUNCTION dearmor(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.dearmor(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO dashboard_user;


--
-- TOC entry 5385 (class 0 OID 0)
-- Dependencies: 475
-- Name: FUNCTION decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO dashboard_user;


--
-- TOC entry 5386 (class 0 OID 0)
-- Dependencies: 477
-- Name: FUNCTION decrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- TOC entry 5387 (class 0 OID 0)
-- Dependencies: 468
-- Name: FUNCTION digest(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO dashboard_user;


--
-- TOC entry 5388 (class 0 OID 0)
-- Dependencies: 467
-- Name: FUNCTION digest(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO dashboard_user;


--
-- TOC entry 5389 (class 0 OID 0)
-- Dependencies: 474
-- Name: FUNCTION encrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO dashboard_user;


--
-- TOC entry 5390 (class 0 OID 0)
-- Dependencies: 476
-- Name: FUNCTION encrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- TOC entry 5391 (class 0 OID 0)
-- Dependencies: 478
-- Name: FUNCTION gen_random_bytes(integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_bytes(integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO dashboard_user;


--
-- TOC entry 5392 (class 0 OID 0)
-- Dependencies: 479
-- Name: FUNCTION gen_random_uuid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_uuid() FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO dashboard_user;


--
-- TOC entry 5393 (class 0 OID 0)
-- Dependencies: 472
-- Name: FUNCTION gen_salt(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO dashboard_user;


--
-- TOC entry 5394 (class 0 OID 0)
-- Dependencies: 473
-- Name: FUNCTION gen_salt(text, integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text, integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO dashboard_user;


--
-- TOC entry 5396 (class 0 OID 0)
-- Dependencies: 506
-- Name: FUNCTION grant_pg_cron_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_cron_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO dashboard_user;


--
-- TOC entry 5398 (class 0 OID 0)
-- Dependencies: 510
-- Name: FUNCTION grant_pg_graphql_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.grant_pg_graphql_access() TO postgres WITH GRANT OPTION;


--
-- TOC entry 5400 (class 0 OID 0)
-- Dependencies: 507
-- Name: FUNCTION grant_pg_net_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_net_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO dashboard_user;


--
-- TOC entry 5401 (class 0 OID 0)
-- Dependencies: 470
-- Name: FUNCTION hmac(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO dashboard_user;


--
-- TOC entry 5402 (class 0 OID 0)
-- Dependencies: 469
-- Name: FUNCTION hmac(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO dashboard_user;


--
-- TOC entry 5403 (class 0 OID 0)
-- Dependencies: 455
-- Name: FUNCTION pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO dashboard_user;


--
-- TOC entry 5404 (class 0 OID 0)
-- Dependencies: 454
-- Name: FUNCTION pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO dashboard_user;


--
-- TOC entry 5405 (class 0 OID 0)
-- Dependencies: 456
-- Name: FUNCTION pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO dashboard_user;


--
-- TOC entry 5406 (class 0 OID 0)
-- Dependencies: 502
-- Name: FUNCTION pgp_armor_headers(text, OUT key text, OUT value text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO dashboard_user;


--
-- TOC entry 5407 (class 0 OID 0)
-- Dependencies: 498
-- Name: FUNCTION pgp_key_id(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_key_id(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO dashboard_user;


--
-- TOC entry 5408 (class 0 OID 0)
-- Dependencies: 492
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO dashboard_user;


--
-- TOC entry 5409 (class 0 OID 0)
-- Dependencies: 494
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO dashboard_user;


--
-- TOC entry 5410 (class 0 OID 0)
-- Dependencies: 496
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO dashboard_user;


--
-- TOC entry 5411 (class 0 OID 0)
-- Dependencies: 493
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- TOC entry 5412 (class 0 OID 0)
-- Dependencies: 495
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- TOC entry 5413 (class 0 OID 0)
-- Dependencies: 497
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO dashboard_user;


--
-- TOC entry 5414 (class 0 OID 0)
-- Dependencies: 488
-- Name: FUNCTION pgp_pub_encrypt(text, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO dashboard_user;


--
-- TOC entry 5415 (class 0 OID 0)
-- Dependencies: 490
-- Name: FUNCTION pgp_pub_encrypt(text, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO dashboard_user;


--
-- TOC entry 5416 (class 0 OID 0)
-- Dependencies: 489
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- TOC entry 5417 (class 0 OID 0)
-- Dependencies: 491
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- TOC entry 5418 (class 0 OID 0)
-- Dependencies: 484
-- Name: FUNCTION pgp_sym_decrypt(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO dashboard_user;


--
-- TOC entry 5419 (class 0 OID 0)
-- Dependencies: 486
-- Name: FUNCTION pgp_sym_decrypt(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO dashboard_user;


--
-- TOC entry 5420 (class 0 OID 0)
-- Dependencies: 485
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO dashboard_user;


--
-- TOC entry 5421 (class 0 OID 0)
-- Dependencies: 487
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- TOC entry 5422 (class 0 OID 0)
-- Dependencies: 480
-- Name: FUNCTION pgp_sym_encrypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO dashboard_user;


--
-- TOC entry 5423 (class 0 OID 0)
-- Dependencies: 482
-- Name: FUNCTION pgp_sym_encrypt(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO dashboard_user;


--
-- TOC entry 5424 (class 0 OID 0)
-- Dependencies: 481
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO dashboard_user;


--
-- TOC entry 5425 (class 0 OID 0)
-- Dependencies: 483
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- TOC entry 5426 (class 0 OID 0)
-- Dependencies: 508
-- Name: FUNCTION pgrst_ddl_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_ddl_watch() TO postgres WITH GRANT OPTION;


--
-- TOC entry 5427 (class 0 OID 0)
-- Dependencies: 509
-- Name: FUNCTION pgrst_drop_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_drop_watch() TO postgres WITH GRANT OPTION;


--
-- TOC entry 5429 (class 0 OID 0)
-- Dependencies: 511
-- Name: FUNCTION set_graphql_placeholder(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.set_graphql_placeholder() TO postgres WITH GRANT OPTION;


--
-- TOC entry 5430 (class 0 OID 0)
-- Dependencies: 462
-- Name: FUNCTION uuid_generate_v1(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO dashboard_user;


--
-- TOC entry 5431 (class 0 OID 0)
-- Dependencies: 463
-- Name: FUNCTION uuid_generate_v1mc(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1mc() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO dashboard_user;


--
-- TOC entry 5432 (class 0 OID 0)
-- Dependencies: 464
-- Name: FUNCTION uuid_generate_v3(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO dashboard_user;


--
-- TOC entry 5433 (class 0 OID 0)
-- Dependencies: 465
-- Name: FUNCTION uuid_generate_v4(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v4() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO dashboard_user;


--
-- TOC entry 5434 (class 0 OID 0)
-- Dependencies: 466
-- Name: FUNCTION uuid_generate_v5(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO dashboard_user;


--
-- TOC entry 5435 (class 0 OID 0)
-- Dependencies: 457
-- Name: FUNCTION uuid_nil(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_nil() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO dashboard_user;


--
-- TOC entry 5436 (class 0 OID 0)
-- Dependencies: 458
-- Name: FUNCTION uuid_ns_dns(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_dns() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO dashboard_user;


--
-- TOC entry 5437 (class 0 OID 0)
-- Dependencies: 460
-- Name: FUNCTION uuid_ns_oid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_oid() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO dashboard_user;


--
-- TOC entry 5438 (class 0 OID 0)
-- Dependencies: 459
-- Name: FUNCTION uuid_ns_url(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_url() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO dashboard_user;


--
-- TOC entry 5439 (class 0 OID 0)
-- Dependencies: 461
-- Name: FUNCTION uuid_ns_x500(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_x500() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO dashboard_user;


--
-- TOC entry 5440 (class 0 OID 0)
-- Dependencies: 564
-- Name: FUNCTION prevent_ledger_modification(); Type: ACL; Schema: finance; Owner: postgres
--

REVOKE ALL ON FUNCTION finance.prevent_ledger_modification() FROM PUBLIC;


--
-- TOC entry 5441 (class 0 OID 0)
-- Dependencies: 517
-- Name: FUNCTION graphql("operationName" text, query text, variables jsonb, extensions jsonb); Type: ACL; Schema: graphql_public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO postgres;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO anon;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO authenticated;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO service_role;


--
-- TOC entry 5442 (class 0 OID 0)
-- Dependencies: 441
-- Name: FUNCTION pg_reload_conf(); Type: ACL; Schema: pg_catalog; Owner: supabase_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_reload_conf() TO postgres WITH GRANT OPTION;


--
-- TOC entry 5443 (class 0 OID 0)
-- Dependencies: 453
-- Name: FUNCTION get_auth(p_usename text); Type: ACL; Schema: pgbouncer; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION pgbouncer.get_auth(p_usename text) FROM PUBLIC;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO pgbouncer;


--
-- TOC entry 5444 (class 0 OID 0)
-- Dependencies: 520
-- Name: FUNCTION apply_rls(wal jsonb, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO service_role;


--
-- TOC entry 5445 (class 0 OID 0)
-- Dependencies: 521
-- Name: FUNCTION authorize(role_name text, topic_name text, claims text, sub text, headers text, read_extensions text[], write_extensions text[], OUT read_allowed boolean[], OUT write_allowed boolean[]); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.authorize(role_name text, topic_name text, claims text, sub text, headers text, read_extensions text[], write_extensions text[], OUT read_allowed boolean[], OUT write_allowed boolean[]) TO postgres;
GRANT ALL ON FUNCTION realtime.authorize(role_name text, topic_name text, claims text, sub text, headers text, read_extensions text[], write_extensions text[], OUT read_allowed boolean[], OUT write_allowed boolean[]) TO dashboard_user;


--
-- TOC entry 5446 (class 0 OID 0)
-- Dependencies: 522
-- Name: FUNCTION broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO postgres;
GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO dashboard_user;


--
-- TOC entry 5447 (class 0 OID 0)
-- Dependencies: 523
-- Name: FUNCTION build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO postgres;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO anon;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO service_role;


--
-- TOC entry 5448 (class 0 OID 0)
-- Dependencies: 524
-- Name: FUNCTION "cast"(val text, type_ regtype); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO postgres;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO dashboard_user;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO anon;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO authenticated;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO service_role;


--
-- TOC entry 5449 (class 0 OID 0)
-- Dependencies: 525
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO service_role;


--
-- TOC entry 5450 (class 0 OID 0)
-- Dependencies: 526
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text, negate boolean) TO service_role;


--
-- TOC entry 5451 (class 0 OID 0)
-- Dependencies: 527
-- Name: FUNCTION filters_hash(filters realtime.user_defined_filter[]); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.filters_hash(filters realtime.user_defined_filter[]) TO postgres;
GRANT ALL ON FUNCTION realtime.filters_hash(filters realtime.user_defined_filter[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.filters_hash(filters realtime.user_defined_filter[]) TO anon;
GRANT ALL ON FUNCTION realtime.filters_hash(filters realtime.user_defined_filter[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.filters_hash(filters realtime.user_defined_filter[]) TO service_role;


--
-- TOC entry 5452 (class 0 OID 0)
-- Dependencies: 528
-- Name: FUNCTION is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO postgres;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO anon;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO service_role;


--
-- TOC entry 5453 (class 0 OID 0)
-- Dependencies: 529
-- Name: FUNCTION list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO dashboard_user;


--
-- TOC entry 5454 (class 0 OID 0)
-- Dependencies: 530
-- Name: FUNCTION list_changes_sync(publication name, slot_name name, max_changes integer, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.list_changes_sync(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.list_changes_sync(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO dashboard_user;


--
-- TOC entry 5455 (class 0 OID 0)
-- Dependencies: 531
-- Name: FUNCTION quote_wal2json(entity regclass); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO postgres;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO anon;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO authenticated;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO service_role;


--
-- TOC entry 5456 (class 0 OID 0)
-- Dependencies: 532
-- Name: FUNCTION send(payload jsonb, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO dashboard_user;


--
-- TOC entry 5457 (class 0 OID 0)
-- Dependencies: 533
-- Name: FUNCTION send_binary(payload bytea, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO dashboard_user;


--
-- TOC entry 5458 (class 0 OID 0)
-- Dependencies: 534
-- Name: FUNCTION settled_changes(slot_name name, max_changes integer, VARIADIC opts text[]); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.settled_changes(slot_name name, max_changes integer, VARIADIC opts text[]) TO postgres;
GRANT ALL ON FUNCTION realtime.settled_changes(slot_name name, max_changes integer, VARIADIC opts text[]) TO dashboard_user;


--
-- TOC entry 5459 (class 0 OID 0)
-- Dependencies: 535
-- Name: FUNCTION subscription_check_filters(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO postgres;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO dashboard_user;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO anon;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO authenticated;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO service_role;


--
-- TOC entry 5460 (class 0 OID 0)
-- Dependencies: 536
-- Name: FUNCTION to_regrole(role_name text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO postgres;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO anon;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO authenticated;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO service_role;


--
-- TOC entry 5461 (class 0 OID 0)
-- Dependencies: 537
-- Name: FUNCTION topic(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.topic() TO postgres;
GRANT ALL ON FUNCTION realtime.topic() TO dashboard_user;


--
-- TOC entry 5462 (class 0 OID 0)
-- Dependencies: 538
-- Name: FUNCTION wal2json_escape_identifier(name text); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO postgres;
GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO dashboard_user;


--
-- TOC entry 5463 (class 0 OID 0)
-- Dependencies: 562
-- Name: FUNCTION delete_lifecycle_objects(object_ids uuid[]); Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON FUNCTION storage.delete_lifecycle_objects(object_ids uuid[]) FROM PUBLIC;
GRANT ALL ON FUNCTION storage.delete_lifecycle_objects(object_ids uuid[]) TO service_role;


--
-- TOC entry 5464 (class 0 OID 0)
-- Dependencies: 559
-- Name: FUNCTION protect_active_lifecycle_states(); Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON FUNCTION storage.protect_active_lifecycle_states() FROM PUBLIC;


--
-- TOC entry 5465 (class 0 OID 0)
-- Dependencies: 560
-- Name: FUNCTION reconcile_lifecycle_state(target_bucket_id text, policy_changed boolean); Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON FUNCTION storage.reconcile_lifecycle_state(target_bucket_id text, policy_changed boolean) FROM PUBLIC;
GRANT ALL ON FUNCTION storage.reconcile_lifecycle_state(target_bucket_id text, policy_changed boolean) TO service_role;


--
-- TOC entry 5466 (class 0 OID 0)
-- Dependencies: 561
-- Name: FUNCTION wake_lifecycle_state(); Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON FUNCTION storage.wake_lifecycle_state() FROM PUBLIC;


--
-- TOC entry 5467 (class 0 OID 0)
-- Dependencies: 513
-- Name: FUNCTION _crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO service_role;


--
-- TOC entry 5468 (class 0 OID 0)
-- Dependencies: 515
-- Name: FUNCTION create_secret(new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- TOC entry 5469 (class 0 OID 0)
-- Dependencies: 516
-- Name: FUNCTION update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- TOC entry 5470 (class 0 OID 0)
-- Dependencies: 429
-- Name: TABLE v_financial_transaction_analytics; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_financial_transaction_analytics TO talentra_app;


--
-- TOC entry 5471 (class 0 OID 0)
-- Dependencies: 427
-- Name: TABLE v_freelancer_payout_analytics; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_freelancer_payout_analytics TO talentra_app;


--
-- TOC entry 5472 (class 0 OID 0)
-- Dependencies: 440
-- Name: TABLE v_freelancer_payout_currency_analytics; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_freelancer_payout_currency_analytics TO talentra_app;


--
-- TOC entry 5473 (class 0 OID 0)
-- Dependencies: 439
-- Name: TABLE v_gig_contract_currency_analytics; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_gig_contract_currency_analytics TO talentra_app;


--
-- TOC entry 5474 (class 0 OID 0)
-- Dependencies: 424
-- Name: TABLE v_gig_contract_summary; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_gig_contract_summary TO talentra_app;


--
-- TOC entry 5475 (class 0 OID 0)
-- Dependencies: 425
-- Name: TABLE v_gig_milestone_summary; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_gig_milestone_summary TO talentra_app;


--
-- TOC entry 5476 (class 0 OID 0)
-- Dependencies: 423
-- Name: TABLE v_gig_proposal_summary; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_gig_proposal_summary TO talentra_app;


--
-- TOC entry 5477 (class 0 OID 0)
-- Dependencies: 422
-- Name: TABLE v_interview_performance; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_interview_performance TO talentra_app;


--
-- TOC entry 5478 (class 0 OID 0)
-- Dependencies: 420
-- Name: TABLE v_job_application_summary; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_job_application_summary TO talentra_app;


--
-- TOC entry 5479 (class 0 OID 0)
-- Dependencies: 434
-- Name: TABLE v_kpi_finance; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_kpi_finance TO talentra_app;


--
-- TOC entry 5480 (class 0 OID 0)
-- Dependencies: 435
-- Name: TABLE v_kpi_freelancers; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_kpi_freelancers TO talentra_app;


--
-- TOC entry 5481 (class 0 OID 0)
-- Dependencies: 433
-- Name: TABLE v_kpi_gig_marketplace; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_kpi_gig_marketplace TO talentra_app;


--
-- TOC entry 5482 (class 0 OID 0)
-- Dependencies: 436
-- Name: TABLE v_kpi_platform_overview; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_kpi_platform_overview TO talentra_app;


--
-- TOC entry 5483 (class 0 OID 0)
-- Dependencies: 432
-- Name: TABLE v_kpi_recruitment; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_kpi_recruitment TO talentra_app;


--
-- TOC entry 5484 (class 0 OID 0)
-- Dependencies: 437
-- Name: TABLE v_kpi_subscriptions; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_kpi_subscriptions TO talentra_app;


--
-- TOC entry 5485 (class 0 OID 0)
-- Dependencies: 430
-- Name: TABLE v_monthly_application_trend; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_monthly_application_trend TO talentra_app;


--
-- TOC entry 5486 (class 0 OID 0)
-- Dependencies: 431
-- Name: TABLE v_monthly_payment_trend; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_monthly_payment_trend TO talentra_app;


--
-- TOC entry 5487 (class 0 OID 0)
-- Dependencies: 426
-- Name: TABLE v_payment_analytics; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_payment_analytics TO talentra_app;


--
-- TOC entry 5488 (class 0 OID 0)
-- Dependencies: 438
-- Name: TABLE v_payment_currency_analytics; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_payment_currency_analytics TO talentra_app;


--
-- TOC entry 5489 (class 0 OID 0)
-- Dependencies: 312
-- Name: TABLE recruitment_stages; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.recruitment_stages TO talentra_app;


--
-- TOC entry 5490 (class 0 OID 0)
-- Dependencies: 421
-- Name: TABLE v_recruitment_pipeline; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_recruitment_pipeline TO talentra_app;


--
-- TOC entry 5491 (class 0 OID 0)
-- Dependencies: 428
-- Name: TABLE v_subscription_analytics; Type: ACL; Schema: analytics; Owner: postgres
--

GRANT SELECT ON TABLE analytics.v_subscription_analytics TO talentra_app;


--
-- TOC entry 5493 (class 0 OID 0)
-- Dependencies: 249
-- Name: TABLE audit_log_entries; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.audit_log_entries TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.audit_log_entries TO postgres;
GRANT SELECT ON TABLE auth.audit_log_entries TO postgres WITH GRANT OPTION;


--
-- TOC entry 5494 (class 0 OID 0)
-- Dependencies: 268
-- Name: TABLE custom_oauth_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.custom_oauth_providers TO postgres;
GRANT ALL ON TABLE auth.custom_oauth_providers TO dashboard_user;


--
-- TOC entry 5496 (class 0 OID 0)
-- Dependencies: 262
-- Name: TABLE flow_state; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.flow_state TO postgres;
GRANT SELECT ON TABLE auth.flow_state TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.flow_state TO dashboard_user;


--
-- TOC entry 5499 (class 0 OID 0)
-- Dependencies: 253
-- Name: TABLE identities; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.identities TO postgres;
GRANT SELECT ON TABLE auth.identities TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.identities TO dashboard_user;


--
-- TOC entry 5501 (class 0 OID 0)
-- Dependencies: 248
-- Name: TABLE instances; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.instances TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.instances TO postgres;
GRANT SELECT ON TABLE auth.instances TO postgres WITH GRANT OPTION;


--
-- TOC entry 5503 (class 0 OID 0)
-- Dependencies: 257
-- Name: TABLE mfa_amr_claims; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_amr_claims TO postgres;
GRANT SELECT ON TABLE auth.mfa_amr_claims TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_amr_claims TO dashboard_user;


--
-- TOC entry 5505 (class 0 OID 0)
-- Dependencies: 256
-- Name: TABLE mfa_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_challenges TO postgres;
GRANT SELECT ON TABLE auth.mfa_challenges TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_challenges TO dashboard_user;


--
-- TOC entry 5508 (class 0 OID 0)
-- Dependencies: 255
-- Name: TABLE mfa_factors; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_factors TO postgres;
GRANT SELECT ON TABLE auth.mfa_factors TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_factors TO dashboard_user;


--
-- TOC entry 5509 (class 0 OID 0)
-- Dependencies: 273
-- Name: TABLE mfa_recovery_code_sets; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.mfa_recovery_code_sets TO postgres;
GRANT ALL ON TABLE auth.mfa_recovery_code_sets TO dashboard_user;


--
-- TOC entry 5510 (class 0 OID 0)
-- Dependencies: 274
-- Name: TABLE mfa_recovery_codes; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.mfa_recovery_codes TO postgres;
GRANT ALL ON TABLE auth.mfa_recovery_codes TO dashboard_user;


--
-- TOC entry 5511 (class 0 OID 0)
-- Dependencies: 265
-- Name: TABLE oauth_authorizations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_authorizations TO postgres;
GRANT ALL ON TABLE auth.oauth_authorizations TO dashboard_user;


--
-- TOC entry 5513 (class 0 OID 0)
-- Dependencies: 267
-- Name: TABLE oauth_client_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_client_states TO postgres;
GRANT ALL ON TABLE auth.oauth_client_states TO dashboard_user;


--
-- TOC entry 5514 (class 0 OID 0)
-- Dependencies: 264
-- Name: TABLE oauth_clients; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_clients TO postgres;
GRANT ALL ON TABLE auth.oauth_clients TO dashboard_user;


--
-- TOC entry 5515 (class 0 OID 0)
-- Dependencies: 266
-- Name: TABLE oauth_consents; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_consents TO postgres;
GRANT ALL ON TABLE auth.oauth_consents TO dashboard_user;


--
-- TOC entry 5516 (class 0 OID 0)
-- Dependencies: 263
-- Name: TABLE one_time_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.one_time_tokens TO postgres;
GRANT SELECT ON TABLE auth.one_time_tokens TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.one_time_tokens TO dashboard_user;


--
-- TOC entry 5518 (class 0 OID 0)
-- Dependencies: 247
-- Name: TABLE refresh_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.refresh_tokens TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.refresh_tokens TO postgres;
GRANT SELECT ON TABLE auth.refresh_tokens TO postgres WITH GRANT OPTION;


--
-- TOC entry 5520 (class 0 OID 0)
-- Dependencies: 246
-- Name: SEQUENCE refresh_tokens_id_seq; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO dashboard_user;
GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO postgres;


--
-- TOC entry 5522 (class 0 OID 0)
-- Dependencies: 260
-- Name: TABLE saml_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_providers TO postgres;
GRANT SELECT ON TABLE auth.saml_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_providers TO dashboard_user;


--
-- TOC entry 5524 (class 0 OID 0)
-- Dependencies: 261
-- Name: TABLE saml_relay_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_relay_states TO postgres;
GRANT SELECT ON TABLE auth.saml_relay_states TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_relay_states TO dashboard_user;


--
-- TOC entry 5526 (class 0 OID 0)
-- Dependencies: 250
-- Name: TABLE schema_migrations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT SELECT ON TABLE auth.schema_migrations TO postgres WITH GRANT OPTION;


--
-- TOC entry 5527 (class 0 OID 0)
-- Dependencies: 272
-- Name: TABLE scim_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.scim_tokens TO postgres;
GRANT ALL ON TABLE auth.scim_tokens TO dashboard_user;


--
-- TOC entry 5528 (class 0 OID 0)
-- Dependencies: 271
-- Name: TABLE scim_users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.scim_users TO postgres;
GRANT ALL ON TABLE auth.scim_users TO dashboard_user;


--
-- TOC entry 5533 (class 0 OID 0)
-- Dependencies: 254
-- Name: TABLE sessions; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sessions TO postgres;
GRANT SELECT ON TABLE auth.sessions TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sessions TO dashboard_user;


--
-- TOC entry 5535 (class 0 OID 0)
-- Dependencies: 259
-- Name: TABLE sso_domains; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_domains TO postgres;
GRANT SELECT ON TABLE auth.sso_domains TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_domains TO dashboard_user;


--
-- TOC entry 5538 (class 0 OID 0)
-- Dependencies: 258
-- Name: TABLE sso_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_providers TO postgres;
GRANT SELECT ON TABLE auth.sso_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_providers TO dashboard_user;


--
-- TOC entry 5541 (class 0 OID 0)
-- Dependencies: 245
-- Name: TABLE users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.users TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.users TO postgres;
GRANT SELECT ON TABLE auth.users TO postgres WITH GRANT OPTION;


--
-- TOC entry 5542 (class 0 OID 0)
-- Dependencies: 270
-- Name: TABLE webauthn_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_challenges TO postgres;
GRANT ALL ON TABLE auth.webauthn_challenges TO dashboard_user;


--
-- TOC entry 5543 (class 0 OID 0)
-- Dependencies: 269
-- Name: TABLE webauthn_credentials; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_credentials TO postgres;
GRANT ALL ON TABLE auth.webauthn_credentials TO dashboard_user;


--
-- TOC entry 5544 (class 0 OID 0)
-- Dependencies: 292
-- Name: TABLE application_status_history; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.application_status_history TO talentra_app;


--
-- TOC entry 5545 (class 0 OID 0)
-- Dependencies: 293
-- Name: SEQUENCE application_status_history_history_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.application_status_history_history_id_seq TO talentra_app;


--
-- TOC entry 5546 (class 0 OID 0)
-- Dependencies: 294
-- Name: TABLE candidate_education; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.candidate_education TO talentra_app;


--
-- TOC entry 5547 (class 0 OID 0)
-- Dependencies: 295
-- Name: SEQUENCE candidate_education_education_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.candidate_education_education_id_seq TO talentra_app;


--
-- TOC entry 5548 (class 0 OID 0)
-- Dependencies: 296
-- Name: TABLE candidate_experience; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.candidate_experience TO talentra_app;


--
-- TOC entry 5549 (class 0 OID 0)
-- Dependencies: 297
-- Name: SEQUENCE candidate_experience_experience_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.candidate_experience_experience_id_seq TO talentra_app;


--
-- TOC entry 5553 (class 0 OID 0)
-- Dependencies: 298
-- Name: TABLE candidate_profiles; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.candidate_profiles TO talentra_app;


--
-- TOC entry 5554 (class 0 OID 0)
-- Dependencies: 299
-- Name: SEQUENCE candidate_profiles_candidate_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.candidate_profiles_candidate_id_seq TO talentra_app;


--
-- TOC entry 5555 (class 0 OID 0)
-- Dependencies: 300
-- Name: TABLE candidate_projects; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.candidate_projects TO talentra_app;


--
-- TOC entry 5556 (class 0 OID 0)
-- Dependencies: 301
-- Name: SEQUENCE candidate_projects_project_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.candidate_projects_project_id_seq TO talentra_app;


--
-- TOC entry 5558 (class 0 OID 0)
-- Dependencies: 302
-- Name: TABLE candidate_resumes; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.candidate_resumes TO talentra_app;


--
-- TOC entry 5559 (class 0 OID 0)
-- Dependencies: 303
-- Name: SEQUENCE candidate_resumes_resume_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.candidate_resumes_resume_id_seq TO talentra_app;


--
-- TOC entry 5560 (class 0 OID 0)
-- Dependencies: 304
-- Name: TABLE candidate_skills; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.candidate_skills TO talentra_app;


--
-- TOC entry 5561 (class 0 OID 0)
-- Dependencies: 305
-- Name: SEQUENCE candidate_skills_candidate_skill_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.candidate_skills_candidate_skill_id_seq TO talentra_app;


--
-- TOC entry 5562 (class 0 OID 0)
-- Dependencies: 306
-- Name: TABLE interviews; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.interviews TO talentra_app;


--
-- TOC entry 5563 (class 0 OID 0)
-- Dependencies: 307
-- Name: SEQUENCE interviews_interview_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.interviews_interview_id_seq TO talentra_app;


--
-- TOC entry 5564 (class 0 OID 0)
-- Dependencies: 308
-- Name: TABLE job_applications; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.job_applications TO talentra_app;


--
-- TOC entry 5565 (class 0 OID 0)
-- Dependencies: 309
-- Name: SEQUENCE job_applications_application_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.job_applications_application_id_seq TO talentra_app;


--
-- TOC entry 5566 (class 0 OID 0)
-- Dependencies: 310
-- Name: TABLE job_postings; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.job_postings TO talentra_app;


--
-- TOC entry 5567 (class 0 OID 0)
-- Dependencies: 311
-- Name: SEQUENCE job_postings_job_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.job_postings_job_id_seq TO talentra_app;


--
-- TOC entry 5568 (class 0 OID 0)
-- Dependencies: 313
-- Name: SEQUENCE recruitment_stages_stage_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.recruitment_stages_stage_id_seq TO talentra_app;


--
-- TOC entry 5569 (class 0 OID 0)
-- Dependencies: 314
-- Name: TABLE skills; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,INSERT,UPDATE ON TABLE candidate_recruitment.skills TO talentra_app;


--
-- TOC entry 5570 (class 0 OID 0)
-- Dependencies: 315
-- Name: SEQUENCE skills_skill_id_seq; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE candidate_recruitment.skills_skill_id_seq TO talentra_app;


--
-- TOC entry 5571 (class 0 OID 0)
-- Dependencies: 316
-- Name: TABLE v_application_tracking; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT ON TABLE candidate_recruitment.v_application_tracking TO talentra_app;


--
-- TOC entry 5572 (class 0 OID 0)
-- Dependencies: 317
-- Name: TABLE v_candidate_profile_report; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT ON TABLE candidate_recruitment.v_candidate_profile_report TO talentra_app;


--
-- TOC entry 5573 (class 0 OID 0)
-- Dependencies: 318
-- Name: TABLE v_interview_schedule; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT ON TABLE candidate_recruitment.v_interview_schedule TO talentra_app;


--
-- TOC entry 5574 (class 0 OID 0)
-- Dependencies: 319
-- Name: TABLE v_recruitment_pipeline; Type: ACL; Schema: candidate_recruitment; Owner: postgres
--

GRANT SELECT ON TABLE candidate_recruitment.v_recruitment_pipeline TO talentra_app;


--
-- TOC entry 5575 (class 0 OID 0)
-- Dependencies: 320
-- Name: TABLE cities; Type: ACL; Schema: common; Owner: postgres
--

GRANT SELECT ON TABLE common.cities TO talentra_app;


--
-- TOC entry 5576 (class 0 OID 0)
-- Dependencies: 322
-- Name: TABLE countries; Type: ACL; Schema: common; Owner: postgres
--

GRANT SELECT ON TABLE common.countries TO talentra_app;


--
-- TOC entry 5577 (class 0 OID 0)
-- Dependencies: 324
-- Name: TABLE currencies; Type: ACL; Schema: common; Owner: postgres
--

GRANT SELECT ON TABLE common.currencies TO talentra_app;


--
-- TOC entry 5578 (class 0 OID 0)
-- Dependencies: 326
-- Name: TABLE languages; Type: ACL; Schema: common; Owner: postgres
--

GRANT SELECT ON TABLE common.languages TO talentra_app;


--
-- TOC entry 5579 (class 0 OID 0)
-- Dependencies: 328
-- Name: TABLE states; Type: ACL; Schema: common; Owner: postgres
--

GRANT SELECT ON TABLE common.states TO talentra_app;


--
-- TOC entry 5580 (class 0 OID 0)
-- Dependencies: 244
-- Name: TABLE pg_stat_statements; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements TO dashboard_user;


--
-- TOC entry 5581 (class 0 OID 0)
-- Dependencies: 243
-- Name: TABLE pg_stat_statements_info; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements_info FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO dashboard_user;


--
-- TOC entry 5582 (class 0 OID 0)
-- Dependencies: 339
-- Name: TABLE organisation_memberships; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.organisation_memberships TO service_role;
GRANT SELECT,INSERT,UPDATE ON TABLE public.organisation_memberships TO talentra_app;


--
-- TOC entry 5583 (class 0 OID 0)
-- Dependencies: 338
-- Name: SEQUENCE organisation_memberships_membership_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.organisation_memberships_membership_id_seq TO talentra_app;


--
-- TOC entry 5584 (class 0 OID 0)
-- Dependencies: 330
-- Name: TABLE organisations; Type: ACL; Schema: public; Owner: postgres
--

GRANT MAINTAIN ON TABLE public.organisations TO anon;
GRANT MAINTAIN ON TABLE public.organisations TO authenticated;
GRANT MAINTAIN ON TABLE public.organisations TO service_role;
GRANT SELECT,INSERT,UPDATE ON TABLE public.organisations TO talentra_app;


--
-- TOC entry 5585 (class 0 OID 0)
-- Dependencies: 331
-- Name: SEQUENCE organisations_organisation_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.organisations_organisation_id_seq TO talentra_app;


--
-- TOC entry 5586 (class 0 OID 0)
-- Dependencies: 332
-- Name: TABLE permissions; Type: ACL; Schema: public; Owner: postgres
--

GRANT MAINTAIN ON TABLE public.permissions TO anon;
GRANT MAINTAIN ON TABLE public.permissions TO authenticated;
GRANT MAINTAIN ON TABLE public.permissions TO service_role;
GRANT SELECT ON TABLE public.permissions TO talentra_app;


--
-- TOC entry 5587 (class 0 OID 0)
-- Dependencies: 333
-- Name: SEQUENCE permissions_permission_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.permissions_permission_id_seq TO talentra_app;


--
-- TOC entry 5588 (class 0 OID 0)
-- Dependencies: 380
-- Name: TABLE role_permissions; Type: ACL; Schema: public; Owner: postgres
--

GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLE public.role_permissions TO service_role;
GRANT SELECT ON TABLE public.role_permissions TO talentra_app;


--
-- TOC entry 5589 (class 0 OID 0)
-- Dependencies: 334
-- Name: TABLE roles; Type: ACL; Schema: public; Owner: postgres
--

GRANT MAINTAIN ON TABLE public.roles TO anon;
GRANT MAINTAIN ON TABLE public.roles TO authenticated;
GRANT MAINTAIN ON TABLE public.roles TO service_role;
GRANT SELECT ON TABLE public.roles TO talentra_app;


--
-- TOC entry 5590 (class 0 OID 0)
-- Dependencies: 335
-- Name: SEQUENCE roles_role_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.roles_role_id_seq TO talentra_app;


--
-- TOC entry 5595 (class 0 OID 0)
-- Dependencies: 336
-- Name: TABLE users; Type: ACL; Schema: public; Owner: postgres
--

GRANT MAINTAIN ON TABLE public.users TO anon;
GRANT MAINTAIN ON TABLE public.users TO authenticated;
GRANT MAINTAIN ON TABLE public.users TO service_role;
GRANT SELECT,INSERT,UPDATE ON TABLE public.users TO talentra_app;


--
-- TOC entry 5596 (class 0 OID 0)
-- Dependencies: 337
-- Name: SEQUENCE users_user_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,USAGE ON SEQUENCE public.users_user_id_seq TO talentra_app;


--
-- TOC entry 5597 (class 0 OID 0)
-- Dependencies: 278
-- Name: TABLE messages; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE realtime.messages TO postgres;
GRANT SELECT,INSERT ON TABLE realtime.messages TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE realtime.messages TO dashboard_user;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO anon;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO authenticated;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO service_role;


--
-- TOC entry 5598 (class 0 OID 0)
-- Dependencies: 280
-- Name: TABLE subscription; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.subscription TO postgres;
GRANT ALL ON TABLE realtime.subscription TO dashboard_user;
GRANT SELECT ON TABLE realtime.subscription TO anon;
GRANT SELECT ON TABLE realtime.subscription TO authenticated;
GRANT SELECT ON TABLE realtime.subscription TO service_role;


--
-- TOC entry 5599 (class 0 OID 0)
-- Dependencies: 281
-- Name: SEQUENCE subscription_id_seq; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO postgres;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO dashboard_user;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO anon;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO authenticated;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO service_role;


--
-- TOC entry 5600 (class 0 OID 0)
-- Dependencies: 290
-- Name: TABLE bucket_lifecycle_states; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.bucket_lifecycle_states TO service_role;
GRANT SELECT ON TABLE storage.bucket_lifecycle_states TO postgres;


--
-- TOC entry 5602 (class 0 OID 0)
-- Dependencies: 283
-- Name: TABLE buckets; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.buckets FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.buckets TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.buckets TO service_role;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE storage.buckets TO authenticated;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE storage.buckets TO anon;
GRANT ALL ON TABLE storage.buckets TO postgres WITH GRANT OPTION;


--
-- TOC entry 5603 (class 0 OID 0)
-- Dependencies: 287
-- Name: TABLE buckets_analytics; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets_analytics TO service_role;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE storage.buckets_analytics TO authenticated;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE storage.buckets_analytics TO anon;


--
-- TOC entry 5604 (class 0 OID 0)
-- Dependencies: 288
-- Name: TABLE buckets_vectors; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.buckets_vectors TO service_role;
GRANT SELECT ON TABLE storage.buckets_vectors TO anon;
GRANT SELECT ON TABLE storage.buckets_vectors TO authenticated;


--
-- TOC entry 5605 (class 0 OID 0)
-- Dependencies: 291
-- Name: TABLE lifecycle_abandoned_artifacts; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.lifecycle_abandoned_artifacts TO service_role;
GRANT SELECT ON TABLE storage.lifecycle_abandoned_artifacts TO postgres;


--
-- TOC entry 5607 (class 0 OID 0)
-- Dependencies: 284
-- Name: TABLE objects; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.objects FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.objects TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.objects TO service_role;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE storage.objects TO authenticated;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE storage.objects TO anon;
GRANT ALL ON TABLE storage.objects TO postgres WITH GRANT OPTION;


--
-- TOC entry 5608 (class 0 OID 0)
-- Dependencies: 285
-- Name: TABLE s3_multipart_uploads; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO anon;


--
-- TOC entry 5609 (class 0 OID 0)
-- Dependencies: 286
-- Name: TABLE s3_multipart_uploads_parts; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads_parts TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO anon;


--
-- TOC entry 5610 (class 0 OID 0)
-- Dependencies: 289
-- Name: TABLE vector_indexes; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.vector_indexes TO service_role;
GRANT SELECT ON TABLE storage.vector_indexes TO anon;
GRANT SELECT ON TABLE storage.vector_indexes TO authenticated;


--
-- TOC entry 5611 (class 0 OID 0)
-- Dependencies: 251
-- Name: TABLE secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.secrets TO service_role;


--
-- TOC entry 5612 (class 0 OID 0)
-- Dependencies: 252
-- Name: TABLE decrypted_secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.decrypted_secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.decrypted_secrets TO service_role;


--
-- TOC entry 2843 (class 826 OID 16553)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- TOC entry 2844 (class 826 OID 16554)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- TOC entry 2842 (class 826 OID 16552)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO dashboard_user;


--
-- TOC entry 2850 (class 826 OID 16632)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON SEQUENCES TO postgres WITH GRANT OPTION;


--
-- TOC entry 2849 (class 826 OID 16631)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON FUNCTIONS TO postgres WITH GRANT OPTION;


--
-- TOC entry 2848 (class 826 OID 16630)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON TABLES TO postgres WITH GRANT OPTION;


--
-- TOC entry 2853 (class 826 OID 16587)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO service_role;


--
-- TOC entry 2852 (class 826 OID 16586)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO service_role;


--
-- TOC entry 2851 (class 826 OID 16585)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO service_role;


--
-- TOC entry 2845 (class 826 OID 16567)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO service_role;


--
-- TOC entry 2847 (class 826 OID 16566)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO service_role;


--
-- TOC entry 2846 (class 826 OID 16565)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO service_role;


--
-- TOC entry 2858 (class 826 OID 16490)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;


--
-- TOC entry 2836 (class 826 OID 16491)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- TOC entry 2859 (class 826 OID 16489)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;


--
-- TOC entry 2838 (class 826 OID 16493)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- TOC entry 2857 (class 826 OID 16488)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT REFERENCES,TRIGGER,TRUNCATE,MAINTAIN ON TABLES TO service_role;


--
-- TOC entry 2837 (class 826 OID 16492)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- TOC entry 2854 (class 826 OID 16557)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- TOC entry 2855 (class 826 OID 16558)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- TOC entry 2856 (class 826 OID 16556)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT SELECT,INSERT ON TABLES TO postgres WITH GRANT OPTION;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO dashboard_user;


--
-- TOC entry 2841 (class 826 OID 16546)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO service_role;


--
-- TOC entry 2840 (class 826 OID 16545)
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO service_role;


--
-- TOC entry 2839 (class 826 OID 16544)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO service_role;


--
-- TOC entry 4072 (class 3466 OID 16571)
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


ALTER EVENT TRIGGER issue_graphql_placeholder OWNER TO supabase_admin;

--
-- TOC entry 4075 (class 3466 OID 16650)
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


ALTER EVENT TRIGGER issue_pg_cron_access OWNER TO supabase_admin;

--
-- TOC entry 4076 (class 3466 OID 16662)
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


ALTER EVENT TRIGGER issue_pg_graphql_access OWNER TO supabase_admin;

--
-- TOC entry 4077 (class 3466 OID 16666)
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION', 'ALTER EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


ALTER EVENT TRIGGER issue_pg_net_access OWNER TO supabase_admin;

--
-- TOC entry 4073 (class 3466 OID 16572)
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


ALTER EVENT TRIGGER pgrst_ddl_watch OWNER TO supabase_admin;

--
-- TOC entry 4074 (class 3466 OID 16573)
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


ALTER EVENT TRIGGER pgrst_drop_watch OWNER TO supabase_admin;

-- Completed on 2026-12-20 12:08:20

--
-- PostgreSQL database dump complete
--

\unrestrict 7KDH3d37KGEC6VmI3r91uIojF7AGmoscpwYGw2tsPZ2PqNhMwPAl62Og9u5bmMz

