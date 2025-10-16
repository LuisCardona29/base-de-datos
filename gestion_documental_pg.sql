--
-- PostgreSQL database dump
--

\restrict xd2z9diZbgzvlYPVdRssCodQavn2gP6aXNxAPkDT4E4aeeu2DIagwkyQn4LpYm4

-- Dumped from database version 16.10 (Debian 16.10-1.pgdg13+1)
-- Dumped by pg_dump version 17.6

-- Started on 2025-10-15 12:55:34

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
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: pg_database_owner
--

CREATE SCHEMA public;


ALTER SCHEMA public OWNER TO pg_database_owner;

--
-- TOC entry 3691 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: pg_database_owner
--

COMMENT ON SCHEMA public IS 'standard public schema';


--
-- TOC entry 247 (class 1255 OID 49308)
-- Name: fn_ad_approval_flows_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ad_approval_flows_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.approval_flows'', ''1'', true);
  INSERT INTO approval_flows_audit (approval_flows_pk, action_approval_flows, before_data, after_data)
  VALUES (
    OLD.id::text,
    ''DELETE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''name'', OLD.name,
        ''description'', OLD.description,
        ''version'', OLD.version
    ),
    NULL
  );
  PERFORM set_config(''app.from_trigger.approval_flows'', ''0'', true);
  RETURN OLD;
END;
';


ALTER FUNCTION public.fn_ad_approval_flows_audit() OWNER TO postgres;

--
-- TOC entry 249 (class 1255 OID 49309)
-- Name: fn_ad_approval_steps_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ad_approval_steps_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.approval_steps'', ''1'', true);
  INSERT INTO approval_steps_audit (approval_steps_pk, action_approval_steps, before_data, after_data)
  VALUES (
    OLD.id::text,
    ''DELETE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''document_id'', OLD.document_id,
        ''step_order'', OLD.step_order,
        ''approver'', OLD.approver,
        ''status'', OLD.status,
        ''decided_at'', OLD.decided_at,
        ''comment'', OLD.comment
    ),
    NULL
  );
  PERFORM set_config(''app.from_trigger.approval_steps'', ''0'', true);
  RETURN OLD;
END;
';


ALTER FUNCTION public.fn_ad_approval_steps_audit() OWNER TO postgres;

--
-- TOC entry 250 (class 1255 OID 49310)
-- Name: fn_ad_comments_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ad_comments_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.comments'', ''1'', true);
  INSERT INTO comments_audit (comments_pk, action_comments, before_data, after_data)
  VALUES (
    OLD.id::text,
    ''DELETE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''document_id'', OLD.document_id,
        ''author'', OLD.author,
        ''content'', OLD.content,
        ''created_at'', OLD.created_at
    ),
    NULL
  );
  PERFORM set_config(''app.from_trigger.comments'', ''0'', true);
  RETURN OLD;
END;
';


ALTER FUNCTION public.fn_ad_comments_audit() OWNER TO postgres;

--
-- TOC entry 258 (class 1255 OID 49311)
-- Name: fn_ad_documents_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ad_documents_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.documents'', ''1'', true);
  INSERT INTO documents_audit (documents_pk, action_documents, before_data, after_data)
  VALUES (
    OLD.id::text,
    ''DELETE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''title'', OLD.title,
        ''description'', OLD.description,
        ''document_type_id'', OLD.document_type_id,
        ''approval_flow_id'', OLD.approval_flow_id
    ),
    NULL
  );
  PERFORM set_config(''app.from_trigger.documents'', ''0'', true);
  RETURN OLD;
END;
';


ALTER FUNCTION public.fn_ad_documents_audit() OWNER TO postgres;

--
-- TOC entry 259 (class 1255 OID 49312)
-- Name: fn_ad_histories_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ad_histories_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.histories'', ''1'', true);
  INSERT INTO histories_audit (histories_pk, action_histories, before_data, after_data)
  VALUES (
    OLD.id::text,
    ''DELETE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''version_id'', OLD.version_id,
        ''change_log'', OLD.change_log,
        ''created_at'', OLD.created_at
    ),
    NULL
  );
  PERFORM set_config(''app.from_trigger.histories'', ''0'', true);
  RETURN OLD;
END;
';


ALTER FUNCTION public.fn_ad_histories_audit() OWNER TO postgres;

--
-- TOC entry 260 (class 1255 OID 49313)
-- Name: fn_ad_versions_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ad_versions_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.versions'', ''1'', true);
  INSERT INTO versions_audit (versions_pk, action_versions, before_data, after_data)
  VALUES (
    OLD.id::text,
    ''DELETE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''document_id'', OLD.document_id,
        ''version_number'', OLD.version_number,
        ''file_uri'', OLD.file_uri,
        ''notes'', OLD.notes,
        ''created_at'', OLD.created_at
    ),
    NULL
  );
  PERFORM set_config(''app.from_trigger.versions'', ''0'', true);
  RETURN OLD;
END;
';


ALTER FUNCTION public.fn_ad_versions_audit() OWNER TO postgres;

--
-- TOC entry 261 (class 1255 OID 49314)
-- Name: fn_ai_approval_flows_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ai_approval_flows_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.approval_flows'', ''1'', true);
  INSERT INTO approval_flows_audit (approval_flows_pk, action_approval_flows, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''INSERT'',
    NULL,
    jsonb_build_object(
        ''id'', NEW.id,
        ''name'', NEW.name,
        ''description'', NEW.description,
        ''version'', NEW.version
    )
  );
  PERFORM set_config(''app.from_trigger.approval_flows'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_ai_approval_flows_audit() OWNER TO postgres;

--
-- TOC entry 262 (class 1255 OID 49315)
-- Name: fn_ai_approval_steps_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ai_approval_steps_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.approval_steps'', ''1'', true);
  INSERT INTO approval_steps_audit (approval_steps_pk, action_approval_steps, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''INSERT'',
    NULL,
    jsonb_build_object(
        ''id'', NEW.id,
        ''document_id'', NEW.document_id,
        ''step_order'', NEW.step_order,
        ''approver'', NEW.approver,
        ''status'', NEW.status,
        ''decided_at'', NEW.decided_at,
        ''comment'', NEW.comment
    )
  );
  PERFORM set_config(''app.from_trigger.approval_steps'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_ai_approval_steps_audit() OWNER TO postgres;

--
-- TOC entry 263 (class 1255 OID 49316)
-- Name: fn_ai_comments_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ai_comments_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.comments'', ''1'', true);
  INSERT INTO comments_audit (comments_pk, action_comments, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''INSERT'',
    NULL,
    jsonb_build_object(
        ''id'', NEW.id,
        ''document_id'', NEW.document_id,
        ''author'', NEW.author,
        ''content'', NEW.content,
        ''created_at'', NEW.created_at
    )
  );
  PERFORM set_config(''app.from_trigger.comments'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_ai_comments_audit() OWNER TO postgres;

--
-- TOC entry 264 (class 1255 OID 49317)
-- Name: fn_ai_documents_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ai_documents_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.documents'', ''1'', true);
  INSERT INTO documents_audit (documents_pk, action_documents, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''INSERT'',
    NULL,
    jsonb_build_object(
        ''id'', NEW.id,
        ''title'', NEW.title,
        ''description'', NEW.description,
        ''document_type_id'', NEW.document_type_id,
        ''approval_flow_id'', NEW.approval_flow_id
    )
  );
  PERFORM set_config(''app.from_trigger.documents'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_ai_documents_audit() OWNER TO postgres;

--
-- TOC entry 265 (class 1255 OID 49318)
-- Name: fn_ai_histories_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ai_histories_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.histories'', ''1'', true);
  INSERT INTO histories_audit (histories_pk, action_histories, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''INSERT'',
    NULL,
    jsonb_build_object(
        ''id'', NEW.id,
        ''version_id'', NEW.version_id,
        ''change_log'', NEW.change_log,
        ''created_at'', NEW.created_at
    )
  );
  PERFORM set_config(''app.from_trigger.histories'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_ai_histories_audit() OWNER TO postgres;

--
-- TOC entry 267 (class 1255 OID 49319)
-- Name: fn_ai_versions_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_ai_versions_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.versions'', ''1'', true);
  INSERT INTO versions_audit (versions_pk, action_versions, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''INSERT'',
    NULL,
    jsonb_build_object(
        ''id'', NEW.id,
        ''document_id'', NEW.document_id,
        ''version_number'', NEW.version_number,
        ''file_uri'', NEW.file_uri,
        ''notes'', NEW.notes,
        ''created_at'', NEW.created_at
    )
  );
  PERFORM set_config(''app.from_trigger.versions'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_ai_versions_audit() OWNER TO postgres;

--
-- TOC entry 272 (class 1255 OID 49320)
-- Name: fn_au_approval_flows_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_au_approval_flows_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.approval_flows'', ''1'', true);
  INSERT INTO approval_flows_audit (approval_flows_pk, action_approval_flows, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''UPDATE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''name'', OLD.name,
        ''description'', OLD.description,
        ''version'', OLD.version
    ),
    jsonb_build_object(
        ''id'', NEW.id,
        ''name'', NEW.name,
        ''description'', NEW.description,
        ''version'', NEW.version
    )
  );
  PERFORM set_config(''app.from_trigger.approval_flows'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_au_approval_flows_audit() OWNER TO postgres;

--
-- TOC entry 280 (class 1255 OID 49321)
-- Name: fn_au_approval_steps_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_au_approval_steps_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.approval_steps'', ''1'', true);
  INSERT INTO approval_steps_audit (approval_steps_pk, action_approval_steps, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''UPDATE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''document_id'', OLD.document_id,
        ''step_order'', OLD.step_order,
        ''approver'', OLD.approver,
        ''status'', OLD.status,
        ''decided_at'', OLD.decided_at,
        ''comment'', OLD.comment
    ),
    jsonb_build_object(
        ''id'', NEW.id,
        ''document_id'', NEW.document_id,
        ''step_order'', NEW.step_order,
        ''approver'', NEW.approver,
        ''status'', NEW.status,
        ''decided_at'', NEW.decided_at,
        ''comment'', NEW.comment
    )
  );
  PERFORM set_config(''app.from_trigger.approval_steps'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_au_approval_steps_audit() OWNER TO postgres;

--
-- TOC entry 281 (class 1255 OID 49322)
-- Name: fn_au_comments_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_au_comments_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.comments'', ''1'', true);
  INSERT INTO comments_audit (comments_pk, action_comments, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''UPDATE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''document_id'', OLD.document_id,
        ''author'', OLD.author,
        ''content'', OLD.content,
        ''created_at'', OLD.created_at
    ),
    jsonb_build_object(
        ''id'', NEW.id,
        ''document_id'', NEW.document_id,
        ''author'', NEW.author,
        ''content'', NEW.content,
        ''created_at'', NEW.created_at
    )
  );
  PERFORM set_config(''app.from_trigger.comments'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_au_comments_audit() OWNER TO postgres;

--
-- TOC entry 282 (class 1255 OID 49323)
-- Name: fn_au_documents_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_au_documents_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.documents'', ''1'', true);
  INSERT INTO documents_audit (documents_pk, action_documents, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''UPDATE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''title'', OLD.title,
        ''description'', OLD.description,
        ''document_type_id'', OLD.document_type_id,
        ''approval_flow_id'', OLD.approval_flow_id
    ),
    jsonb_build_object(
        ''id'', NEW.id,
        ''title'', NEW.title,
        ''description'', NEW.description,
        ''document_type_id'', NEW.document_type_id,
        ''approval_flow_id'', NEW.approval_flow_id
    )
  );
  PERFORM set_config(''app.from_trigger.documents'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_au_documents_audit() OWNER TO postgres;

--
-- TOC entry 283 (class 1255 OID 49324)
-- Name: fn_au_histories_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_au_histories_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.histories'', ''1'', true);
  INSERT INTO histories_audit (histories_pk, action_histories, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''UPDATE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''version_id'', OLD.version_id,
        ''change_log'', OLD.change_log,
        ''created_at'', OLD.created_at
    ),
    jsonb_build_object(
        ''id'', NEW.id,
        ''version_id'', NEW.version_id,
        ''change_log'', NEW.change_log,
        ''created_at'', NEW.created_at
    )
  );
  PERFORM set_config(''app.from_trigger.histories'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_au_histories_audit() OWNER TO postgres;

--
-- TOC entry 284 (class 1255 OID 49325)
-- Name: fn_au_versions_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_au_versions_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  PERFORM set_config(''app.from_trigger.versions'', ''1'', true);
  INSERT INTO versions_audit (versions_pk, action_versions, before_data, after_data)
  VALUES (
    NEW.id::text,
    ''UPDATE'',
    jsonb_build_object(
        ''id'', OLD.id,
        ''document_id'', OLD.document_id,
        ''version_number'', OLD.version_number,
        ''file_uri'', OLD.file_uri,
        ''notes'', OLD.notes,
        ''created_at'', OLD.created_at
    ),
    jsonb_build_object(
        ''id'', NEW.id,
        ''document_id'', NEW.document_id,
        ''version_number'', NEW.version_number,
        ''file_uri'', NEW.file_uri,
        ''notes'', NEW.notes,
        ''created_at'', NEW.created_at
    )
  );
  PERFORM set_config(''app.from_trigger.versions'', ''0'', true);
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_au_versions_audit() OWNER TO postgres;

--
-- TOC entry 285 (class 1255 OID 49326)
-- Name: fn_block_delete_approval_flows_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_delete_approval_flows_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''approval_flows_audit es inmutable: DELETE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_delete_approval_flows_audit() OWNER TO postgres;

--
-- TOC entry 286 (class 1255 OID 49327)
-- Name: fn_block_delete_approval_steps_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_delete_approval_steps_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''approval_steps_audit es inmutable: DELETE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_delete_approval_steps_audit() OWNER TO postgres;

--
-- TOC entry 287 (class 1255 OID 49328)
-- Name: fn_block_delete_comments_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_delete_comments_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''comments_audit es inmutable: DELETE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_delete_comments_audit() OWNER TO postgres;

--
-- TOC entry 288 (class 1255 OID 49329)
-- Name: fn_block_delete_documents_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_delete_documents_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''documents_audit es inmutable: DELETE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_delete_documents_audit() OWNER TO postgres;

--
-- TOC entry 289 (class 1255 OID 49330)
-- Name: fn_block_delete_histories_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_delete_histories_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''histories_audit es inmutable: DELETE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_delete_histories_audit() OWNER TO postgres;

--
-- TOC entry 248 (class 1255 OID 49331)
-- Name: fn_block_delete_versions_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_delete_versions_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''versions_audit es inmutable: DELETE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_delete_versions_audit() OWNER TO postgres;

--
-- TOC entry 251 (class 1255 OID 49332)
-- Name: fn_block_update_approval_flows_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_update_approval_flows_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''approval_flows_audit es inmutable: UPDATE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_update_approval_flows_audit() OWNER TO postgres;

--
-- TOC entry 252 (class 1255 OID 49333)
-- Name: fn_block_update_approval_steps_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_update_approval_steps_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''approval_steps_audit es inmutable: UPDATE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_update_approval_steps_audit() OWNER TO postgres;

--
-- TOC entry 253 (class 1255 OID 49334)
-- Name: fn_block_update_comments_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_update_comments_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''comments_audit es inmutable: UPDATE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_update_comments_audit() OWNER TO postgres;

--
-- TOC entry 254 (class 1255 OID 49335)
-- Name: fn_block_update_documents_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_update_documents_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''documents_audit es inmutable: UPDATE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_update_documents_audit() OWNER TO postgres;

--
-- TOC entry 255 (class 1255 OID 49336)
-- Name: fn_block_update_histories_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_update_histories_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''histories_audit es inmutable: UPDATE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_update_histories_audit() OWNER TO postgres;

--
-- TOC entry 256 (class 1255 OID 49337)
-- Name: fn_block_update_versions_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_block_update_versions_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  RAISE EXCEPTION ''versions_audit es inmutable: UPDATE prohibido.'';
  RETURN NULL;
END;
';


ALTER FUNCTION public.fn_block_update_versions_audit() OWNER TO postgres;

--
-- TOC entry 257 (class 1255 OID 49338)
-- Name: fn_buscar_documentos_por_texto(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_buscar_documentos_por_texto(p_patron text) RETURNS TABLE(id integer, title text, description text)
    LANGUAGE sql STABLE
    AS '
  SELECT
      d.id,
      d.title,
      d.description
  FROM documents AS d
  WHERE d.title       LIKE ''%'' || p_patron || ''%''   -- LIKE
     OR d.description LIKE ''%'' || p_patron || ''%'';  -- LIKE
  -- Nota: Si quieres case-insensitive usa ILIKE en lugar de LIKE.
';


ALTER FUNCTION public.fn_buscar_documentos_por_texto(p_patron text) OWNER TO postgres;

--
-- TOC entry 266 (class 1255 OID 49339)
-- Name: fn_documentos_por_etiqueta(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_documentos_por_etiqueta(p_tag text) RETURNS TABLE(id integer, title text, tag text)
    LANGUAGE sql STABLE
    AS '
  SELECT
      d.id,
      d.title,
      t.name AS tag
  FROM documents AS d
  JOIN documents_tags AS dtg  ON dtg.document_id = d.id   -- ''=''
  JOIN tags           AS t    ON t.id = dtg.tag_id        -- ''=''
  WHERE t.name LIKE ''%'' || p_tag || ''%'';                  -- LIKE
';


ALTER FUNCTION public.fn_documentos_por_etiqueta(p_tag text) OWNER TO postgres;

--
-- TOC entry 290 (class 1255 OID 49340)
-- Name: fn_documentos_por_tipo(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_documentos_por_tipo(p_tipo text) RETURNS TABLE(id integer, title text, tipo text, flujo_aprobacion text)
    LANGUAGE sql STABLE
    AS '
  SELECT
      d.id,
      d.title,
      dt.name       AS tipo,
      af.name       AS flujo_aprobacion
  FROM documents AS d
  JOIN document_types AS dt
    ON d.document_type_id = dt.id         -- ''=''
  LEFT JOIN approval_flows AS af
    ON d.approval_flow_id = af.id         -- ''=''
  WHERE dt.name = p_tipo;                 -- ''=''
';


ALTER FUNCTION public.fn_documentos_por_tipo(p_tipo text) OWNER TO postgres;

--
-- TOC entry 291 (class 1255 OID 49341)
-- Name: fn_documentos_por_tipo_implicito(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_documentos_por_tipo_implicito(p_tipo text) RETURNS TABLE(id integer, title text, tipo text)
    LANGUAGE sql STABLE
    AS '
  SELECT
      d.id,
      d.title,
      dt.name AS tipo
  FROM documents d, document_types dt
  WHERE d.document_type_id = dt.id        -- ''=''
    AND dt.name = p_tipo;                 -- ''=''
';


ALTER FUNCTION public.fn_documentos_por_tipo_implicito(p_tipo text) OWNER TO postgres;

--
-- TOC entry 292 (class 1255 OID 49342)
-- Name: fn_documentos_por_tipo_y_texto(text, text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_documentos_por_tipo_y_texto(p_tipo text, p_patron text) RETURNS TABLE(id integer, title text, tipo text)
    LANGUAGE sql STABLE
    AS '
  SELECT
      d.id,
      d.title,
      dt.name AS tipo
  FROM documents d
  JOIN document_types dt ON dt.id = d.document_type_id   -- ''=''
  WHERE dt.name = p_tipo                                  -- ''=''
    AND d.title LIKE ''%'' || p_patron || ''%'';              -- LIKE
';


ALTER FUNCTION public.fn_documentos_por_tipo_y_texto(p_tipo text, p_patron text) OWNER TO postgres;

--
-- TOC entry 293 (class 1255 OID 49343)
-- Name: fn_guard_insert_approval_flows_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_guard_insert_approval_flows_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  IF coalesce(current_setting(''app.from_trigger.approval_flows'', true), ''0'') <> ''1'' THEN
    RAISE EXCEPTION ''INSERT en approval_flows_audit solo permitido desde triggers de approval_flows.'';
  END IF;
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_guard_insert_approval_flows_audit() OWNER TO postgres;

--
-- TOC entry 294 (class 1255 OID 49344)
-- Name: fn_guard_insert_approval_steps_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_guard_insert_approval_steps_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  IF coalesce(current_setting(''app.from_trigger.approval_steps'', true), ''0'') <> ''1'' THEN
    RAISE EXCEPTION ''INSERT en approval_steps_audit solo permitido desde triggers de approval_steps.'';
  END IF;
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_guard_insert_approval_steps_audit() OWNER TO postgres;

--
-- TOC entry 295 (class 1255 OID 49345)
-- Name: fn_guard_insert_comments_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_guard_insert_comments_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  IF coalesce(current_setting(''app.from_trigger.comments'', true), ''0'') <> ''1'' THEN
    RAISE EXCEPTION ''INSERT en comments_audit solo permitido desde triggers de comments.'';
  END IF;
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_guard_insert_comments_audit() OWNER TO postgres;

--
-- TOC entry 296 (class 1255 OID 49346)
-- Name: fn_guard_insert_documents_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_guard_insert_documents_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  IF coalesce(current_setting(''app.from_trigger.documents'', true), ''0'') <> ''1'' THEN
    RAISE EXCEPTION ''INSERT en documents_audit solo permitido desde triggers de documents.'';
  END IF;
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_guard_insert_documents_audit() OWNER TO postgres;

--
-- TOC entry 297 (class 1255 OID 49347)
-- Name: fn_guard_insert_histories_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_guard_insert_histories_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  IF coalesce(current_setting(''app.from_trigger.histories'', true), ''0'') <> ''1'' THEN
    RAISE EXCEPTION ''INSERT en histories_audit solo permitido desde triggers de histories.'';
  END IF;
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_guard_insert_histories_audit() OWNER TO postgres;

--
-- TOC entry 298 (class 1255 OID 49348)
-- Name: fn_guard_insert_versions_audit(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_guard_insert_versions_audit() RETURNS trigger
    LANGUAGE plpgsql
    AS '
BEGIN
  IF coalesce(current_setting(''app.from_trigger.versions'', true), ''0'') <> ''1'' THEN
    RAISE EXCEPTION ''INSERT en versions_audit solo permitido desde triggers de versions.'';
  END IF;
  RETURN NEW;
END;
';


ALTER FUNCTION public.fn_guard_insert_versions_audit() OWNER TO postgres;

--
-- TOC entry 299 (class 1255 OID 49349)
-- Name: fn_indices_por_documento(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_indices_por_documento(p_document_id integer) RETURNS TABLE(document_id integer, documento text, indice text)
    LANGUAGE sql STABLE
    AS '
  SELECT
      d.id         AS document_id,
      d.title      AS documento,
      i.name       AS indice
  FROM documents AS d
  JOIN documents_indices AS di ON di.document_id = d.id  -- ''=''
  JOIN indices           AS i  ON i.id = di.index_id     -- ''=''
  WHERE d.id = p_document_id;                            -- ''=''
';


ALTER FUNCTION public.fn_indices_por_documento(p_document_id integer) OWNER TO postgres;

--
-- TOC entry 300 (class 1255 OID 49350)
-- Name: fn_indices_por_documento_implicito(integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_indices_por_documento_implicito(p_document_id integer) RETURNS TABLE(document_id integer, documento text, indice text)
    LANGUAGE sql STABLE
    AS '
  SELECT
      d.id         AS document_id,
      d.title      AS documento,
      i.name       AS indice
  FROM documents d, documents_indices di, indices i
  WHERE d.id = di.document_id      -- ''=''
    AND i.id = di.index_id         -- ''=''
    AND d.id = p_document_id;      -- ''=''
';


ALTER FUNCTION public.fn_indices_por_documento_implicito(p_document_id integer) OWNER TO postgres;

--
-- TOC entry 301 (class 1255 OID 49351)
-- Name: fn_pasos_aprobacion_por_rango(integer, integer); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_pasos_aprobacion_por_rango(p_min integer, p_max integer) RETURNS TABLE(id integer, document_id integer, step_order integer, approver text, status text, decided_at timestamp without time zone, comment text)
    LANGUAGE sql STABLE
    AS '
  SELECT
      s.id,
      s.document_id,
      s.step_order,
      s.approver,
      s.status,
      s.decided_at,
      s.comment
  FROM approval_steps AS s
  WHERE s.step_order BETWEEN p_min AND p_max;          -- BETWEEN
';


ALTER FUNCTION public.fn_pasos_aprobacion_por_rango(p_min integer, p_max integer) OWNER TO postgres;

--
-- TOC entry 302 (class 1255 OID 49352)
-- Name: fn_versiones_por_rango_fechas(timestamp without time zone, timestamp without time zone); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.fn_versiones_por_rango_fechas(p_ini timestamp without time zone, p_fin timestamp without time zone) RETURNS TABLE(document_id integer, documento text, version_number integer, created_at timestamp without time zone)
    LANGUAGE sql STABLE
    AS '
  SELECT
      d.id           AS document_id,
      d.title        AS documento,
      v.version_number,
      v.created_at
  FROM versions AS v
  JOIN documents AS d ON d.id = v.document_id           -- ''=''
  WHERE v.created_at BETWEEN p_ini AND p_fin;           -- BETWEEN (incluye extremos)
';


ALTER FUNCTION public.fn_versiones_por_rango_fechas(p_ini timestamp without time zone, p_fin timestamp without time zone) OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 215 (class 1259 OID 49353)
-- Name: approval_flows; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.approval_flows (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    description character varying(500),
    version integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.approval_flows OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 49359)
-- Name: approval_flows_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.approval_flows_audit (
    id bigint NOT NULL,
    approval_flows_pk text NOT NULL,
    action_approval_flows text NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    changed_by text DEFAULT CURRENT_USER NOT NULL,
    before_data jsonb,
    after_data jsonb,
    CONSTRAINT approval_flows_audit_action_approval_flows_check CHECK ((action_approval_flows = ANY (ARRAY['INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE public.approval_flows_audit OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 49367)
-- Name: approval_flows_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.approval_flows_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.approval_flows_audit_id_seq OWNER TO postgres;

--
-- TOC entry 3692 (class 0 OID 0)
-- Dependencies: 217
-- Name: approval_flows_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.approval_flows_audit_id_seq OWNED BY public.approval_flows_audit.id;


--
-- TOC entry 218 (class 1259 OID 49368)
-- Name: approval_flows_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.approval_flows_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.approval_flows_id_seq OWNER TO postgres;

--
-- TOC entry 3693 (class 0 OID 0)
-- Dependencies: 218
-- Name: approval_flows_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.approval_flows_id_seq OWNED BY public.approval_flows.id;


--
-- TOC entry 219 (class 1259 OID 49369)
-- Name: approval_steps; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.approval_steps (
    id integer NOT NULL,
    document_id integer NOT NULL,
    step_order integer NOT NULL,
    approver character varying(150) NOT NULL,
    status character varying(10) DEFAULT 'pending'::character varying NOT NULL,
    decided_at timestamp without time zone,
    comment character varying(500),
    CONSTRAINT approval_steps_status_check CHECK (((status)::text = ANY (ARRAY[('pending'::character varying)::text, ('approved'::character varying)::text, ('rejected'::character varying)::text])))
);


ALTER TABLE public.approval_steps OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 49376)
-- Name: approval_steps_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.approval_steps_audit (
    id bigint NOT NULL,
    approval_steps_pk text NOT NULL,
    action_approval_steps text NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    changed_by text DEFAULT CURRENT_USER NOT NULL,
    before_data jsonb,
    after_data jsonb,
    CONSTRAINT approval_steps_audit_action_approval_steps_check CHECK ((action_approval_steps = ANY (ARRAY['INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE public.approval_steps_audit OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 49384)
-- Name: approval_steps_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.approval_steps_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.approval_steps_audit_id_seq OWNER TO postgres;

--
-- TOC entry 3694 (class 0 OID 0)
-- Dependencies: 221
-- Name: approval_steps_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.approval_steps_audit_id_seq OWNED BY public.approval_steps_audit.id;


--
-- TOC entry 222 (class 1259 OID 49385)
-- Name: approval_steps_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.approval_steps_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.approval_steps_id_seq OWNER TO postgres;

--
-- TOC entry 3695 (class 0 OID 0)
-- Dependencies: 222
-- Name: approval_steps_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.approval_steps_id_seq OWNED BY public.approval_steps.id;


--
-- TOC entry 223 (class 1259 OID 49386)
-- Name: comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comments (
    id integer NOT NULL,
    document_id integer NOT NULL,
    author character varying(150),
    content text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.comments OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 49392)
-- Name: comments_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comments_audit (
    id bigint NOT NULL,
    comments_pk text NOT NULL,
    action_comments text NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    changed_by text DEFAULT CURRENT_USER NOT NULL,
    before_data jsonb,
    after_data jsonb,
    CONSTRAINT comments_audit_action_comments_check CHECK ((action_comments = ANY (ARRAY['INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE public.comments_audit OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 49400)
-- Name: comments_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comments_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comments_audit_id_seq OWNER TO postgres;

--
-- TOC entry 3696 (class 0 OID 0)
-- Dependencies: 225
-- Name: comments_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comments_audit_id_seq OWNED BY public.comments_audit.id;


--
-- TOC entry 226 (class 1259 OID 49401)
-- Name: comments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comments_id_seq OWNER TO postgres;

--
-- TOC entry 3697 (class 0 OID 0)
-- Dependencies: 226
-- Name: comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comments_id_seq OWNED BY public.comments.id;


--
-- TOC entry 227 (class 1259 OID 49402)
-- Name: document_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.document_types (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(255)
);


ALTER TABLE public.document_types OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 49405)
-- Name: document_types_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.document_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.document_types_id_seq OWNER TO postgres;

--
-- TOC entry 3698 (class 0 OID 0)
-- Dependencies: 228
-- Name: document_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.document_types_id_seq OWNED BY public.document_types.id;


--
-- TOC entry 229 (class 1259 OID 49406)
-- Name: documents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.documents (
    id integer NOT NULL,
    title character varying(200) NOT NULL,
    description character varying(500),
    document_type_id integer NOT NULL,
    approval_flow_id integer
);


ALTER TABLE public.documents OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 49411)
-- Name: documents_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.documents_audit (
    id bigint NOT NULL,
    documents_pk text NOT NULL,
    action_documents text NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    changed_by text DEFAULT CURRENT_USER NOT NULL,
    before_data jsonb,
    after_data jsonb,
    CONSTRAINT documents_audit_action_documents_check CHECK ((action_documents = ANY (ARRAY['INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE public.documents_audit OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 49419)
-- Name: documents_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.documents_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.documents_audit_id_seq OWNER TO postgres;

--
-- TOC entry 3699 (class 0 OID 0)
-- Dependencies: 231
-- Name: documents_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.documents_audit_id_seq OWNED BY public.documents_audit.id;


--
-- TOC entry 232 (class 1259 OID 49420)
-- Name: documents_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.documents_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.documents_id_seq OWNER TO postgres;

--
-- TOC entry 3700 (class 0 OID 0)
-- Dependencies: 232
-- Name: documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.documents_id_seq OWNED BY public.documents.id;


--
-- TOC entry 233 (class 1259 OID 49421)
-- Name: documents_indices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.documents_indices (
    document_id integer NOT NULL,
    index_id integer NOT NULL
);


ALTER TABLE public.documents_indices OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 49424)
-- Name: documents_tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.documents_tags (
    document_id integer NOT NULL,
    tag_id integer NOT NULL
);


ALTER TABLE public.documents_tags OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 49427)
-- Name: histories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.histories (
    id integer NOT NULL,
    version_id integer NOT NULL,
    change_log text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.histories OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 49433)
-- Name: histories_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.histories_audit (
    id bigint NOT NULL,
    histories_pk text NOT NULL,
    action_histories text NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    changed_by text DEFAULT CURRENT_USER NOT NULL,
    before_data jsonb,
    after_data jsonb,
    CONSTRAINT histories_audit_action_histories_check CHECK ((action_histories = ANY (ARRAY['INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE public.histories_audit OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 49441)
-- Name: histories_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.histories_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.histories_audit_id_seq OWNER TO postgres;

--
-- TOC entry 3701 (class 0 OID 0)
-- Dependencies: 237
-- Name: histories_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.histories_audit_id_seq OWNED BY public.histories_audit.id;


--
-- TOC entry 238 (class 1259 OID 49442)
-- Name: histories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.histories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.histories_id_seq OWNER TO postgres;

--
-- TOC entry 3702 (class 0 OID 0)
-- Dependencies: 238
-- Name: histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.histories_id_seq OWNED BY public.histories.id;


--
-- TOC entry 239 (class 1259 OID 49443)
-- Name: indices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.indices (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    description character varying(500)
);


ALTER TABLE public.indices OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 49448)
-- Name: indices_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.indices_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.indices_id_seq OWNER TO postgres;

--
-- TOC entry 3703 (class 0 OID 0)
-- Dependencies: 240
-- Name: indices_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.indices_id_seq OWNED BY public.indices.id;


--
-- TOC entry 241 (class 1259 OID 49449)
-- Name: tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tags (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(255),
    color character varying(20)
);


ALTER TABLE public.tags OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 49452)
-- Name: tags_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tags_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tags_id_seq OWNER TO postgres;

--
-- TOC entry 3704 (class 0 OID 0)
-- Dependencies: 242
-- Name: tags_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tags_id_seq OWNED BY public.tags.id;


--
-- TOC entry 243 (class 1259 OID 49453)
-- Name: versions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.versions (
    id integer NOT NULL,
    document_id integer NOT NULL,
    version_number integer NOT NULL,
    file_uri character varying(500),
    notes character varying(500),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.versions OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 49459)
-- Name: versions_audit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.versions_audit (
    id bigint NOT NULL,
    versions_pk text NOT NULL,
    action_versions text NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    changed_by text DEFAULT CURRENT_USER NOT NULL,
    before_data jsonb,
    after_data jsonb,
    CONSTRAINT versions_audit_action_versions_check CHECK ((action_versions = ANY (ARRAY['INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE public.versions_audit OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 49467)
-- Name: versions_audit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.versions_audit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.versions_audit_id_seq OWNER TO postgres;

--
-- TOC entry 3705 (class 0 OID 0)
-- Dependencies: 245
-- Name: versions_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.versions_audit_id_seq OWNED BY public.versions_audit.id;


--
-- TOC entry 246 (class 1259 OID 49468)
-- Name: versions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.versions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.versions_id_seq OWNER TO postgres;

--
-- TOC entry 3706 (class 0 OID 0)
-- Dependencies: 246
-- Name: versions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.versions_id_seq OWNED BY public.versions.id;


--
-- TOC entry 3390 (class 2604 OID 49469)
-- Name: approval_flows id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.approval_flows ALTER COLUMN id SET DEFAULT nextval('public.approval_flows_id_seq'::regclass);


--
-- TOC entry 3392 (class 2604 OID 49470)
-- Name: approval_flows_audit id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.approval_flows_audit ALTER COLUMN id SET DEFAULT nextval('public.approval_flows_audit_id_seq'::regclass);


--
-- TOC entry 3395 (class 2604 OID 49471)
-- Name: approval_steps id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.approval_steps ALTER COLUMN id SET DEFAULT nextval('public.approval_steps_id_seq'::regclass);


--
-- TOC entry 3397 (class 2604 OID 49472)
-- Name: approval_steps_audit id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.approval_steps_audit ALTER COLUMN id SET DEFAULT nextval('public.approval_steps_audit_id_seq'::regclass);


--
-- TOC entry 3400 (class 2604 OID 49473)
-- Name: comments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments ALTER COLUMN id SET DEFAULT nextval('public.comments_id_seq'::regclass);


--
-- TOC entry 3402 (class 2604 OID 49474)
-- Name: comments_audit id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments_audit ALTER COLUMN id SET DEFAULT nextval('public.comments_audit_id_seq'::regclass);


--
-- TOC entry 3405 (class 2604 OID 49475)
-- Name: document_types id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.document_types ALTER COLUMN id SET DEFAULT nextval('public.document_types_id_seq'::regclass);


--
-- TOC entry 3406 (class 2604 OID 49476)
-- Name: documents id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents ALTER COLUMN id SET DEFAULT nextval('public.documents_id_seq'::regclass);


--
-- TOC entry 3407 (class 2604 OID 49477)
-- Name: documents_audit id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents_audit ALTER COLUMN id SET DEFAULT nextval('public.documents_audit_id_seq'::regclass);


--
-- TOC entry 3410 (class 2604 OID 49478)
-- Name: histories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.histories ALTER COLUMN id SET DEFAULT nextval('public.histories_id_seq'::regclass);


--
-- TOC entry 3412 (class 2604 OID 49479)
-- Name: histories_audit id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.histories_audit ALTER COLUMN id SET DEFAULT nextval('public.histories_audit_id_seq'::regclass);


--
-- TOC entry 3415 (class 2604 OID 49480)
-- Name: indices id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.indices ALTER COLUMN id SET DEFAULT nextval('public.indices_id_seq'::regclass);


--
-- TOC entry 3416 (class 2604 OID 49481)
-- Name: tags id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags ALTER COLUMN id SET DEFAULT nextval('public.tags_id_seq'::regclass);


--
-- TOC entry 3417 (class 2604 OID 49482)
-- Name: versions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.versions ALTER COLUMN id SET DEFAULT nextval('public.versions_id_seq'::regclass);


--
-- TOC entry 3419 (class 2604 OID 49483)
-- Name: versions_audit id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.versions_audit ALTER COLUMN id SET DEFAULT nextval('public.versions_audit_id_seq'::regclass);


--
-- TOC entry 3654 (class 0 OID 49353)
-- Dependencies: 215
-- Data for Name: approval_flows; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.approval_flows (id, name, description, version) FROM stdin;
1	Aprobación de Compras - Lote 1	Flujo aplicable a Ventas (v1).	1
2	Aprobación de Contratos - Lote 1	Flujo aplicable a Tesorería (v2).	2
3	Ciclo de Facturación - Lote 1	Flujo aplicable a Operaciones (v3).	3
4	Gastos Operativos - Lote 1	Flujo aplicable a Supply Chain (v4).	4
5	Políticas Corporativas - Lote 1	Flujo aplicable a Talento Humano (v5).	5
6	Revisión Jurídica - Lote 1	Flujo aplicable a Operaciones (v1).	1
7	Prioridad Crítica - Lote 1	Flujo aplicable a Supply Chain (v2).	2
8	Contratación de Personal - Lote 1	Flujo aplicable a TI (v3).	3
9	Alta de Proveedores - Lote 1	Flujo aplicable a Jurídica (v4).	4
10	Auditoría Interna - Lote 1	Flujo aplicable a Atención al Cliente (v5).	5
11	Aprobación de Compras - Lote 2	Flujo aplicable a Operaciones (v1).	1
12	Aprobación de Contratos - Lote 2	Flujo aplicable a Supply Chain (v2).	2
13	Ciclo de Facturación - Lote 2	Flujo aplicable a Compras (v3).	3
14	Gastos Operativos - Lote 2	Flujo aplicable a TI (v4).	4
15	Políticas Corporativas - Lote 2	Flujo aplicable a Talento Humano (v5).	5
16	Revisión Jurídica - Lote 2	Flujo aplicable a Tesorería (v1).	1
17	Prioridad Crítica - Lote 2	Flujo aplicable a Jurídica (v2).	2
18	Contratación de Personal - Lote 2	Flujo aplicable a Tesorería (v3).	3
19	Alta de Proveedores - Lote 2	Flujo aplicable a Operaciones (v4).	4
20	Auditoría Interna - Lote 2	Flujo aplicable a Talento Humano (v5).	5
21	Aprobación de Compras - Lote 3	Flujo aplicable a Supply Chain (v1).	1
22	Aprobación de Contratos - Lote 3	Flujo aplicable a TI (v2).	2
23	Ciclo de Facturación - Lote 3	Flujo aplicable a Talento Humano (v3).	3
24	Gastos Operativos - Lote 3	Flujo aplicable a Compras (v4).	4
25	Políticas Corporativas - Lote 3	Flujo aplicable a Tesorería (v5).	5
26	Revisión Jurídica - Lote 3	Flujo aplicable a Jurídica (v1).	1
27	Prioridad Crítica - Lote 3	Flujo aplicable a Calidad (v2).	2
28	Contratación de Personal - Lote 3	Flujo aplicable a Compras (v3).	3
29	Alta de Proveedores - Lote 3	Flujo aplicable a Supply Chain (v4).	4
30	Auditoría Interna - Lote 3	Flujo aplicable a TI (v5).	5
31	Aprobación de Compras - Lote 4	Flujo aplicable a Supply Chain (v1).	1
32	Aprobación de Contratos - Lote 4	Flujo aplicable a Compras (v2).	2
33	Ciclo de Facturación - Lote 4	Flujo aplicable a Talento Humano (v3).	3
34	Gastos Operativos - Lote 4	Flujo aplicable a Jurídica (v4).	4
35	Políticas Corporativas - Lote 4	Flujo aplicable a Ventas (v5).	5
36	Revisión Jurídica - Lote 4	Flujo aplicable a Tesorería (v1).	1
37	Prioridad Crítica - Lote 4	Flujo aplicable a Atención al Cliente (v2).	2
38	Contratación de Personal - Lote 4	Flujo aplicable a Talento Humano (v3).	3
39	Alta de Proveedores - Lote 4	Flujo aplicable a Operaciones (v4).	4
40	Auditoría Interna - Lote 4	Flujo aplicable a Atención al Cliente (v5).	5
41	Aprobación de Compras - Lote 5	Flujo aplicable a Calidad (v1).	1
42	Aprobación de Contratos - Lote 5	Flujo aplicable a Supply Chain (v2).	2
43	Ciclo de Facturación - Lote 5	Flujo aplicable a Tesorería (v3).	3
44	Gastos Operativos - Lote 5	Flujo aplicable a Operaciones (v4).	4
45	Políticas Corporativas - Lote 5	Flujo aplicable a Compras (v5).	5
46	Revisión Jurídica - Lote 5	Flujo aplicable a Jurídica (v1).	1
47	Prioridad Crítica - Lote 5	Flujo aplicable a Jurídica (v2).	2
48	Contratación de Personal - Lote 5	Flujo aplicable a Calidad (v3).	3
49	Alta de Proveedores - Lote 5	Flujo aplicable a Talento Humano (v4).	4
50	Auditoría Interna - Lote 5	Flujo aplicable a Calidad (v5).	5
51	Aprobación de Compras - Lote 6	Flujo aplicable a Calidad (v1).	1
52	Aprobación de Contratos - Lote 6	Flujo aplicable a TI (v2).	2
53	Ciclo de Facturación - Lote 6	Flujo aplicable a Calidad (v3).	3
54	Gastos Operativos - Lote 6	Flujo aplicable a Compras (v4).	4
55	Políticas Corporativas - Lote 6	Flujo aplicable a Calidad (v5).	5
56	Revisión Jurídica - Lote 6	Flujo aplicable a Tesorería (v1).	1
57	Prioridad Crítica - Lote 6	Flujo aplicable a Atención al Cliente (v2).	2
58	Contratación de Personal - Lote 6	Flujo aplicable a Calidad (v3).	3
59	Alta de Proveedores - Lote 6	Flujo aplicable a Supply Chain (v4).	4
60	Auditoría Interna - Lote 6	Flujo aplicable a Atención al Cliente (v5).	5
61	Aprobación de Compras - Lote 7	Flujo aplicable a Tesorería (v1).	1
62	Aprobación de Contratos - Lote 7	Flujo aplicable a Ventas (v2).	2
63	Ciclo de Facturación - Lote 7	Flujo aplicable a TI (v3).	3
64	Gastos Operativos - Lote 7	Flujo aplicable a Ventas (v4).	4
65	Políticas Corporativas - Lote 7	Flujo aplicable a Compras (v5).	5
66	Revisión Jurídica - Lote 7	Flujo aplicable a Supply Chain (v1).	1
67	Prioridad Crítica - Lote 7	Flujo aplicable a Compras (v2).	2
68	Contratación de Personal - Lote 7	Flujo aplicable a TI (v3).	3
69	Alta de Proveedores - Lote 7	Flujo aplicable a Supply Chain (v4).	4
70	Auditoría Interna - Lote 7	Flujo aplicable a Calidad (v5).	5
71	Aprobación de Compras - Lote 8	Flujo aplicable a Atención al Cliente (v1).	1
72	Aprobación de Contratos - Lote 8	Flujo aplicable a Compras (v2).	2
73	Ciclo de Facturación - Lote 8	Flujo aplicable a Supply Chain (v3).	3
74	Gastos Operativos - Lote 8	Flujo aplicable a Ventas (v4).	4
75	Políticas Corporativas - Lote 8	Flujo aplicable a Ventas (v5).	5
76	Revisión Jurídica - Lote 8	Flujo aplicable a Compras (v1).	1
77	Prioridad Crítica - Lote 8	Flujo aplicable a Supply Chain (v2).	2
78	Contratación de Personal - Lote 8	Flujo aplicable a Supply Chain (v3).	3
79	Alta de Proveedores - Lote 8	Flujo aplicable a TI (v4).	4
80	Auditoría Interna - Lote 8	Flujo aplicable a Operaciones (v5).	5
81	Aprobación de Compras - Lote 9	Flujo aplicable a Tesorería (v1).	1
82	Aprobación de Contratos - Lote 9	Flujo aplicable a TI (v2).	2
83	Ciclo de Facturación - Lote 9	Flujo aplicable a Atención al Cliente (v3).	3
84	Gastos Operativos - Lote 9	Flujo aplicable a Atención al Cliente (v4).	4
85	Políticas Corporativas - Lote 9	Flujo aplicable a Compras (v5).	5
86	Revisión Jurídica - Lote 9	Flujo aplicable a Atención al Cliente (v1).	1
87	Prioridad Crítica - Lote 9	Flujo aplicable a Jurídica (v2).	2
88	Contratación de Personal - Lote 9	Flujo aplicable a Ventas (v3).	3
89	Alta de Proveedores - Lote 9	Flujo aplicable a Jurídica (v4).	4
90	Auditoría Interna - Lote 9	Flujo aplicable a Jurídica (v5).	5
91	Aprobación de Compras - Lote 10	Flujo aplicable a Atención al Cliente (v1).	1
92	Aprobación de Contratos - Lote 10	Flujo aplicable a Tesorería (v2).	2
93	Ciclo de Facturación - Lote 10	Flujo aplicable a Compras (v3).	3
94	Gastos Operativos - Lote 10	Flujo aplicable a Compras (v4).	4
95	Políticas Corporativas - Lote 10	Flujo aplicable a Operaciones (v5).	5
96	Revisión Jurídica - Lote 10	Flujo aplicable a Talento Humano (v1).	1
97	Prioridad Crítica - Lote 10	Flujo aplicable a Calidad (v2).	2
98	Contratación de Personal - Lote 10	Flujo aplicable a Jurídica (v3).	3
99	Alta de Proveedores - Lote 10	Flujo aplicable a Ventas (v4).	4
100	Auditoría Interna - Lote 10	Flujo aplicable a Ventas (v5).	5
\.


--
-- TOC entry 3655 (class 0 OID 49359)
-- Dependencies: 216
-- Data for Name: approval_flows_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.approval_flows_audit (id, approval_flows_pk, action_approval_flows, changed_at, changed_by, before_data, after_data) FROM stdin;
\.


--
-- TOC entry 3658 (class 0 OID 49369)
-- Dependencies: 219
-- Data for Name: approval_steps; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.approval_steps (id, document_id, step_order, approver, status, decided_at, comment) FROM stdin;
1	1	1	renata.velez@acmesoft.io	approved	2025-08-07 09:30:00	Aprobado por cumplimiento de criterios.
2	2	1	alicia.velez@acmesoft.io	pending	\N	Pendiente por validación de área líder.
3	3	1	hector.benitez@contoso.co	pending	\N	Pendiente por validación de área líder.
4	4	1	antonia.aristizabal@demo.org	pending	\N	Pendiente por validación de área líder.
5	5	1	hector.tellez@latamcorp.com	rejected	2025-08-13 09:30:00	Rechazado: falta soporte o firmas.
6	6	1	oscar.cardona@acmesoft.io	rejected	2025-08-13 09:30:00	Rechazado: falta soporte o firmas.
7	7	1	alvaro.cardona@latamcorp.com	approved	2025-08-09 09:30:00	Aprobado por cumplimiento de criterios.
8	8	1	claudia.pardo@contoso.co	pending	\N	Pendiente por validación de área líder.
9	9	1	ivan.zambrano@contoso.co	approved	2025-08-08 09:30:00	Aprobado por cumplimiento de criterios.
10	10	1	claudia.maldonado@contoso.co	rejected	2025-08-06 09:30:00	Rechazado: falta soporte o firmas.
11	11	1	nicolas.quiros@andina.co	pending	\N	Pendiente por validación de área líder.
12	12	1	iker.mejia@contoso.co	rejected	2025-08-12 09:30:00	Rechazado: falta soporte o firmas.
13	13	1	valeria.palacios@andina.co	pending	\N	Pendiente por validación de área líder.
14	14	1	romina.forero@acmesoft.io	pending	\N	Pendiente por validación de área líder.
15	15	1	tomas.quiros@contoso.co	pending	\N	Pendiente por validación de área líder.
16	16	1	elena.cifuentes@andina.co	pending	\N	Pendiente por validación de área líder.
17	17	1	hugo.naranjo@latamcorp.com	pending	\N	Pendiente por validación de área líder.
18	18	1	iker.prada@latamcorp.com	rejected	2025-08-13 09:30:00	Rechazado: falta soporte o firmas.
19	19	1	valeria.velez@contoso.co	approved	2025-08-13 09:30:00	Aprobado por cumplimiento de criterios.
20	20	1	elena.prada@fabrikam.com	approved	2025-08-11 09:30:00	Aprobado por cumplimiento de criterios.
21	21	1	alberto.franco@fabrikam.com	rejected	2025-08-09 09:30:00	Rechazado: falta soporte o firmas.
22	22	1	tomas.quintero@contoso.co	rejected	2025-08-09 09:30:00	Rechazado: falta soporte o firmas.
23	23	1	pilar.aristizabal@latamcorp.com	approved	2025-08-10 09:30:00	Aprobado por cumplimiento de criterios.
24	24	1	claudia.benitez@acmesoft.io	approved	2025-08-08 09:30:00	Aprobado por cumplimiento de criterios.
25	25	1	antonia.jaramillo@latamcorp.com	rejected	2025-08-05 09:30:00	Rechazado: falta soporte o firmas.
26	26	1	martina.camacho@fabrikam.com	rejected	2025-08-09 09:30:00	Rechazado: falta soporte o firmas.
27	27	1	monica.cifuentes@andina.co	pending	\N	Pendiente por validación de área líder.
28	28	1	noelia.velez@latamcorp.com	rejected	2025-08-06 09:30:00	Rechazado: falta soporte o firmas.
29	29	1	oscar.aristizabal@contoso.co	rejected	2025-08-13 09:30:00	Rechazado: falta soporte o firmas.
30	30	1	nicolas.quiros@andina.co	pending	\N	Pendiente por validación de área líder.
31	31	1	nicolas.franco@fabrikam.com	pending	\N	Pendiente por validación de área líder.
32	32	1	monica.maldonado@acmesoft.io	rejected	2025-08-07 09:30:00	Rechazado: falta soporte o firmas.
33	33	1	oscar.serrano@andina.co	approved	2025-08-08 09:30:00	Aprobado por cumplimiento de criterios.
34	34	1	nicolas.restrepo@latamcorp.com	approved	2025-08-06 09:30:00	Aprobado por cumplimiento de criterios.
35	35	1	claudia.cifuentes@andina.co	rejected	2025-08-10 09:30:00	Rechazado: falta soporte o firmas.
36	36	1	romina.zambrano@demo.org	approved	2025-08-11 09:30:00	Aprobado por cumplimiento de criterios.
37	37	1	romina.rubio@andina.co	approved	2025-08-09 09:30:00	Aprobado por cumplimiento de criterios.
38	38	1	alberto.quintero@latamcorp.com	pending	\N	Pendiente por validación de área líder.
39	39	1	emilio.velez@andina.co	approved	2025-08-07 09:30:00	Aprobado por cumplimiento de criterios.
40	40	1	pilar.franco@demo.org	rejected	2025-08-13 09:30:00	Rechazado: falta soporte o firmas.
41	41	1	ivan.maldonado@contoso.co	rejected	2025-08-07 09:30:00	Rechazado: falta soporte o firmas.
42	42	1	tomas.bermudez@andina.co	pending	\N	Pendiente por validación de área líder.
43	43	1	alberto.maldonado@acmesoft.io	pending	\N	Pendiente por validación de área líder.
44	44	1	claudia.mejia@fabrikam.com	rejected	2025-08-12 09:30:00	Rechazado: falta soporte o firmas.
45	45	1	claudia.camacho@fabrikam.com	approved	2025-08-09 09:30:00	Aprobado por cumplimiento de criterios.
46	46	1	tomas.rubio@contoso.co	approved	2025-08-05 09:30:00	Aprobado por cumplimiento de criterios.
47	47	1	emilio.rubio@contoso.co	approved	2025-08-06 09:30:00	Aprobado por cumplimiento de criterios.
48	48	1	romina.zambrano@acmesoft.io	pending	\N	Pendiente por validación de área líder.
49	49	1	noelia.zambrano@contoso.co	approved	2025-08-13 09:30:00	Aprobado por cumplimiento de criterios.
50	50	1	rafael.rincon@andina.co	rejected	2025-08-12 09:30:00	Rechazado: falta soporte o firmas.
51	51	1	bruno.mejia@latamcorp.com	rejected	2025-08-10 09:30:00	Rechazado: falta soporte o firmas.
52	52	1	sara.bermudez@fabrikam.com	approved	2025-08-08 09:30:00	Aprobado por cumplimiento de criterios.
53	53	1	claudia.palacios@andina.co	rejected	2025-08-08 09:30:00	Rechazado: falta soporte o firmas.
54	54	1	iker.bedoya@contoso.co	pending	\N	Pendiente por validación de área líder.
55	55	1	nicolas.forero@andina.co	rejected	2025-08-14 09:30:00	Rechazado: falta soporte o firmas.
56	56	1	romina.tovar@latamcorp.com	rejected	2025-08-12 09:30:00	Rechazado: falta soporte o firmas.
57	57	1	valeria.rincon@contoso.co	pending	\N	Pendiente por validación de área líder.
58	58	1	pablo.delgado@latamcorp.com	rejected	2025-08-07 09:30:00	Rechazado: falta soporte o firmas.
59	59	1	alberto.quintero@demo.org	rejected	2025-08-05 09:30:00	Rechazado: falta soporte o firmas.
60	60	1	hugo.delgado@acmesoft.io	pending	\N	Pendiente por validación de área líder.
61	61	1	martina.tellez@acmesoft.io	rejected	2025-08-13 09:30:00	Rechazado: falta soporte o firmas.
62	62	1	pablo.rubio@demo.org	approved	2025-08-06 09:30:00	Aprobado por cumplimiento de criterios.
63	63	1	monica.velez@fabrikam.com	pending	\N	Pendiente por validación de área líder.
64	64	1	hugo.pardo@contoso.co	rejected	2025-08-12 09:30:00	Rechazado: falta soporte o firmas.
65	65	1	renata.zapata@contoso.co	pending	\N	Pendiente por validación de área líder.
66	66	1	antonia.serrano@andina.co	rejected	2025-08-11 09:30:00	Rechazado: falta soporte o firmas.
67	67	1	alicia.pardo@acmesoft.io	pending	\N	Pendiente por validación de área líder.
68	68	1	oscar.velez@contoso.co	rejected	2025-08-09 09:30:00	Rechazado: falta soporte o firmas.
69	69	1	alvaro.bermudez@acmesoft.io	approved	2025-08-10 09:30:00	Aprobado por cumplimiento de criterios.
70	70	1	claudia.benitez@fabrikam.com	rejected	2025-08-06 09:30:00	Rechazado: falta soporte o firmas.
71	71	1	hector.delgado@acmesoft.io	rejected	2025-08-11 09:30:00	Rechazado: falta soporte o firmas.
72	72	1	olivia.delgado@demo.org	approved	2025-08-08 09:30:00	Aprobado por cumplimiento de criterios.
73	73	1	valeria.naranjo@demo.org	approved	2025-08-12 09:30:00	Aprobado por cumplimiento de criterios.
74	74	1	oscar.restrepo@latamcorp.com	pending	\N	Pendiente por validación de área líder.
75	75	1	nicolas.restrepo@andina.co	approved	2025-08-07 09:30:00	Aprobado por cumplimiento de criterios.
76	76	1	hugo.jaramillo@fabrikam.com	approved	2025-08-10 09:30:00	Aprobado por cumplimiento de criterios.
77	77	1	valeria.cifuentes@acmesoft.io	pending	\N	Pendiente por validación de área líder.
78	78	1	emilio.zambrano@latamcorp.com	pending	\N	Pendiente por validación de área líder.
79	79	1	marina.tovar@demo.org	approved	2025-08-14 09:30:00	Aprobado por cumplimiento de criterios.
80	80	1	alberto.aristizabal@demo.org	pending	\N	Pendiente por validación de área líder.
81	81	1	ivan.patino@andina.co	rejected	2025-08-06 09:30:00	Rechazado: falta soporte o firmas.
82	82	1	mateo.pena@fabrikam.com	rejected	2025-08-14 09:30:00	Rechazado: falta soporte o firmas.
83	83	1	tomas.patino@demo.org	approved	2025-08-11 09:30:00	Aprobado por cumplimiento de criterios.
84	84	1	monica.maldonado@contoso.co	rejected	2025-08-13 09:30:00	Rechazado: falta soporte o firmas.
85	85	1	marina.pena@andina.co	rejected	2025-08-13 09:30:00	Rechazado: falta soporte o firmas.
86	86	1	pablo.maldonado@contoso.co	approved	2025-08-14 09:30:00	Aprobado por cumplimiento de criterios.
87	87	1	antonia.rubio@demo.org	rejected	2025-08-08 09:30:00	Rechazado: falta soporte o firmas.
88	88	1	monica.quiros@acmesoft.io	approved	2025-08-14 09:30:00	Aprobado por cumplimiento de criterios.
89	89	1	pilar.prada@demo.org	approved	2025-08-05 09:30:00	Aprobado por cumplimiento de criterios.
90	90	1	claudia.benitez@acmesoft.io	approved	2025-08-07 09:30:00	Aprobado por cumplimiento de criterios.
91	91	1	pablo.serrano@demo.org	rejected	2025-08-05 09:30:00	Rechazado: falta soporte o firmas.
92	92	1	romina.quiros@acmesoft.io	pending	\N	Pendiente por validación de área líder.
93	93	1	valeria.benitez@acmesoft.io	rejected	2025-08-08 09:30:00	Rechazado: falta soporte o firmas.
94	94	1	valeria.camacho@acmesoft.io	pending	\N	Pendiente por validación de área líder.
95	95	1	antonia.rincon@demo.org	pending	\N	Pendiente por validación de área líder.
96	96	1	ivan.patino@andina.co	approved	2025-08-09 09:30:00	Aprobado por cumplimiento de criterios.
97	97	1	tomas.zapata@acmesoft.io	rejected	2025-08-12 09:30:00	Rechazado: falta soporte o firmas.
98	98	1	tomas.franco@latamcorp.com	rejected	2025-08-09 09:30:00	Rechazado: falta soporte o firmas.
99	99	1	bruno.forero@latamcorp.com	rejected	2025-08-09 09:30:00	Rechazado: falta soporte o firmas.
100	100	1	emilio.aristizabal@fabrikam.com	approved	2025-08-10 09:30:00	Aprobado por cumplimiento de criterios.
\.


--
-- TOC entry 3659 (class 0 OID 49376)
-- Dependencies: 220
-- Data for Name: approval_steps_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.approval_steps_audit (id, approval_steps_pk, action_approval_steps, changed_at, changed_by, before_data, after_data) FROM stdin;
\.


--
-- TOC entry 3662 (class 0 OID 49386)
-- Dependencies: 223
-- Data for Name: comments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.comments (id, document_id, author, content, created_at) FROM stdin;
1	1	Renata Bedoya <renata.bedoya@fabrikam.com>	Revisión por Renata Bedoya. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
2	2	Claudia Pardo <claudia.pardo@latamcorp.com>	Revisión por Claudia Pardo. Adjuntar evidencia de entrega.	2025-08-12 09:30:00
3	3	Renata Aristizábal <renata.aristizabal@demo.org>	Revisión por Renata Aristizábal. Adjuntar evidencia de pago.	2025-08-15 09:30:00
4	4	Antonia Pardo <antonia.pardo@latamcorp.com>	Revisión por Antonia Pardo. Adjuntar evidencia de aprobación.	2025-08-10 09:30:00
5	5	Mateo Tovar <mateo.tovar@acmesoft.io>	Revisión por Mateo Tovar. Adjuntar evidencia de aprobación.	2025-08-15 09:30:00
6	6	Gael Patiño <gael.patino@acmesoft.io>	Revisión por Gael Patiño. Adjuntar evidencia de entrega.	2025-08-10 09:30:00
7	7	Álvaro Forero <alvaro.forero@acmesoft.io>	Revisión por Álvaro Forero. Adjuntar evidencia de pago.	2025-08-10 09:30:00
8	8	Álvaro Patiño <alvaro.patino@acmesoft.io>	Revisión por Álvaro Patiño. Adjuntar evidencia de cotización.	2025-08-11 09:30:00
9	9	Gael Zambrano <gael.zambrano@contoso.co>	Revisión por Gael Zambrano. Adjuntar evidencia de pago.	2025-08-13 09:30:00
10	10	Valeria Jaramillo <valeria.jaramillo@fabrikam.com>	Revisión por Valeria Jaramillo. Adjuntar evidencia de aprobación.	2025-08-10 09:30:00
11	11	Elena Franco <elena.franco@latamcorp.com>	Revisión por Elena Franco. Adjuntar evidencia de pago.	2025-08-11 09:30:00
12	12	Iker Tovar <iker.tovar@fabrikam.com>	Revisión por Iker Tovar. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
13	13	Rafael Patiño <rafael.patino@contoso.co>	Revisión por Rafael Patiño. Adjuntar evidencia de entrega.	2025-08-11 09:30:00
14	14	Alicia Peña <alicia.pena@fabrikam.com>	Revisión por Alicia Peña. Adjuntar evidencia de entrega.	2025-08-10 09:30:00
15	15	Elena Franco <elena.franco@fabrikam.com>	Revisión por Elena Franco. Adjuntar evidencia de pago.	2025-08-12 09:30:00
16	16	Oscar Quintero <oscar.quintero@latamcorp.com>	Revisión por Oscar Quintero. Adjuntar evidencia de entrega.	2025-08-14 09:30:00
17	17	Tomás Aristizábal <tomas.aristizabal@latamcorp.com>	Revisión por Tomás Aristizábal. Adjuntar evidencia de aprobación.	2025-08-13 09:30:00
18	18	Romina Jaramillo <romina.jaramillo@demo.org>	Revisión por Romina Jaramillo. Adjuntar evidencia de entrega.	2025-08-09 09:30:00
19	19	Héctor Pardo <hector.pardo@latamcorp.com>	Revisión por Héctor Pardo. Adjuntar evidencia de cotización.	2025-08-13 09:30:00
20	20	Sara Cardona <sara.cardona@latamcorp.com>	Revisión por Sara Cardona. Adjuntar evidencia de pago.	2025-08-10 09:30:00
21	21	Pablo Delgado <pablo.delgado@andina.co>	Revisión por Pablo Delgado. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
22	22	Elena Quirós <elena.quiros@andina.co>	Revisión por Elena Quirós. Adjuntar evidencia de cotización.	2025-08-14 09:30:00
23	23	Bruno Téllez <bruno.tellez@fabrikam.com>	Revisión por Bruno Téllez. Adjuntar evidencia de aprobación.	2025-08-14 09:30:00
24	24	Gael Quintero <gael.quintero@acmesoft.io>	Revisión por Gael Quintero. Adjuntar evidencia de entrega.	2025-08-12 09:30:00
25	25	Valeria Mejía <valeria.mejia@contoso.co>	Revisión por Valeria Mejía. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
26	26	Elisa Bermúdez <elisa.bermudez@latamcorp.com>	Revisión por Elisa Bermúdez. Adjuntar evidencia de aprobación.	2025-08-12 09:30:00
27	27	Antonia Mejía <antonia.mejia@acmesoft.io>	Revisión por Antonia Mejía. Adjuntar evidencia de cotización.	2025-08-09 09:30:00
28	28	Iván Tovar <ivan.tovar@fabrikam.com>	Revisión por Iván Tovar. Adjuntar evidencia de cotización.	2025-08-11 09:30:00
29	29	Elisa Restrepo <elisa.restrepo@latamcorp.com>	Revisión por Elisa Restrepo. Adjuntar evidencia de pago.	2025-08-11 09:30:00
30	30	Valeria Peña <valeria.pena@contoso.co>	Revisión por Valeria Peña. Adjuntar evidencia de pago.	2025-08-09 09:30:00
31	31	Renata Bermúdez <renata.bermudez@contoso.co>	Revisión por Renata Bermúdez. Adjuntar evidencia de aprobación.	2025-08-15 09:30:00
32	32	Hugo Forero <hugo.forero@fabrikam.com>	Revisión por Hugo Forero. Adjuntar evidencia de pago.	2025-08-10 09:30:00
33	33	Antonia Bermúdez <antonia.bermudez@fabrikam.com>	Revisión por Antonia Bermúdez. Adjuntar evidencia de cotización.	2025-08-11 09:30:00
34	34	Rafael Bermúdez <rafael.bermudez@fabrikam.com>	Revisión por Rafael Bermúdez. Adjuntar evidencia de aprobación.	2025-08-13 09:30:00
35	35	Emilio Prada <emilio.prada@contoso.co>	Revisión por Emilio Prada. Adjuntar evidencia de pago.	2025-08-13 09:30:00
36	36	Claudia Rincón <claudia.rincon@fabrikam.com>	Revisión por Claudia Rincón. Adjuntar evidencia de cotización.	2025-08-13 09:30:00
37	37	Hugo Bermúdez <hugo.bermudez@demo.org>	Revisión por Hugo Bermúdez. Adjuntar evidencia de entrega.	2025-08-11 09:30:00
38	38	Valeria Camacho <valeria.camacho@andina.co>	Revisión por Valeria Camacho. Adjuntar evidencia de entrega.	2025-08-12 09:30:00
39	39	Hugo Mejía <hugo.mejia@acmesoft.io>	Revisión por Hugo Mejía. Adjuntar evidencia de entrega.	2025-08-14 09:30:00
40	40	Alicia Forero <alicia.forero@andina.co>	Revisión por Alicia Forero. Adjuntar evidencia de cotización.	2025-08-13 09:30:00
41	41	Tomás Restrepo <tomas.restrepo@demo.org>	Revisión por Tomás Restrepo. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
42	42	Valeria Naranjo <valeria.naranjo@contoso.co>	Revisión por Valeria Naranjo. Adjuntar evidencia de cotización.	2025-08-13 09:30:00
43	43	Alberto Bedoya <alberto.bedoya@contoso.co>	Revisión por Alberto Bedoya. Adjuntar evidencia de entrega.	2025-08-10 09:30:00
44	44	Sara Delgado <sara.delgado@demo.org>	Revisión por Sara Delgado. Adjuntar evidencia de cotización.	2025-08-10 09:30:00
45	45	Sara Serrano <sara.serrano@contoso.co>	Revisión por Sara Serrano. Adjuntar evidencia de aprobación.	2025-08-09 09:30:00
46	46	Iván Aristizábal <ivan.aristizabal@fabrikam.com>	Revisión por Iván Aristizábal. Adjuntar evidencia de aprobación.	2025-08-14 09:30:00
47	47	Bruno Prada <bruno.prada@latamcorp.com>	Revisión por Bruno Prada. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
48	48	Nicolás Delgado <nicolas.delgado@demo.org>	Revisión por Nicolás Delgado. Adjuntar evidencia de cotización.	2025-08-15 09:30:00
49	49	Martina Patiño <martina.patino@contoso.co>	Revisión por Martina Patiño. Adjuntar evidencia de aprobación.	2025-08-15 09:30:00
50	50	Bruno Benítez <bruno.benitez@fabrikam.com>	Revisión por Bruno Benítez. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
51	51	Tomás Serrano <tomas.serrano@andina.co>	Revisión por Tomás Serrano. Adjuntar evidencia de pago.	2025-08-09 09:30:00
52	52	Martina Jaramillo <martina.jaramillo@andina.co>	Revisión por Martina Jaramillo. Adjuntar evidencia de pago.	2025-08-13 09:30:00
53	53	Claudia Vélez <claudia.velez@contoso.co>	Revisión por Claudia Vélez. Adjuntar evidencia de aprobación.	2025-08-13 09:30:00
54	54	Pilar Serrano <pilar.serrano@acmesoft.io>	Revisión por Pilar Serrano. Adjuntar evidencia de cotización.	2025-08-13 09:30:00
55	55	Mateo Pardo <mateo.pardo@latamcorp.com>	Revisión por Mateo Pardo. Adjuntar evidencia de pago.	2025-08-15 09:30:00
56	56	Nicolás Camacho <nicolas.camacho@contoso.co>	Revisión por Nicolás Camacho. Adjuntar evidencia de pago.	2025-08-15 09:30:00
57	57	Bruno Tovar <bruno.tovar@andina.co>	Revisión por Bruno Tovar. Adjuntar evidencia de entrega.	2025-08-12 09:30:00
58	58	Elena Tovar <elena.tovar@andina.co>	Revisión por Elena Tovar. Adjuntar evidencia de entrega.	2025-08-09 09:30:00
59	59	Rafael Benítez <rafael.benitez@demo.org>	Revisión por Rafael Benítez. Adjuntar evidencia de aprobación.	2025-08-15 09:30:00
60	60	Iván Maldonado <ivan.maldonado@latamcorp.com>	Revisión por Iván Maldonado. Adjuntar evidencia de pago.	2025-08-15 09:30:00
61	61	Renata Tovar <renata.tovar@fabrikam.com>	Revisión por Renata Tovar. Adjuntar evidencia de pago.	2025-08-11 09:30:00
62	62	Tomás Restrepo <tomas.restrepo@acmesoft.io>	Revisión por Tomás Restrepo. Adjuntar evidencia de entrega.	2025-08-10 09:30:00
63	63	Elisa Rincón <elisa.rincon@contoso.co>	Revisión por Elisa Rincón. Adjuntar evidencia de aprobación.	2025-08-09 09:30:00
64	64	Bruno Aristizábal <bruno.aristizabal@demo.org>	Revisión por Bruno Aristizábal. Adjuntar evidencia de cotización.	2025-08-12 09:30:00
65	65	Oscar Camacho <oscar.camacho@latamcorp.com>	Revisión por Oscar Camacho. Adjuntar evidencia de pago.	2025-08-12 09:30:00
66	66	Emilio Téllez <emilio.tellez@demo.org>	Revisión por Emilio Téllez. Adjuntar evidencia de aprobación.	2025-08-14 09:30:00
67	67	Iván Téllez <ivan.tellez@fabrikam.com>	Revisión por Iván Téllez. Adjuntar evidencia de aprobación.	2025-08-12 09:30:00
68	68	Bruno Pardo <bruno.pardo@contoso.co>	Revisión por Bruno Pardo. Adjuntar evidencia de cotización.	2025-08-12 09:30:00
69	69	Antonia Delgado <antonia.delgado@latamcorp.com>	Revisión por Antonia Delgado. Adjuntar evidencia de pago.	2025-08-10 09:30:00
70	70	Rafael Peña <rafael.pena@acmesoft.io>	Revisión por Rafael Peña. Adjuntar evidencia de cotización.	2025-08-14 09:30:00
71	71	Valeria Benítez <valeria.benitez@fabrikam.com>	Revisión por Valeria Benítez. Adjuntar evidencia de entrega.	2025-08-09 09:30:00
72	72	Sara Rincón <sara.rincon@contoso.co>	Revisión por Sara Rincón. Adjuntar evidencia de aprobación.	2025-08-12 09:30:00
73	73	Tomás Naranjo <tomas.naranjo@acmesoft.io>	Revisión por Tomás Naranjo. Adjuntar evidencia de pago.	2025-08-12 09:30:00
74	74	Elisa Forero <elisa.forero@andina.co>	Revisión por Elisa Forero. Adjuntar evidencia de aprobación.	2025-08-11 09:30:00
75	75	Noelia Bedoya <noelia.bedoya@andina.co>	Revisión por Noelia Bedoya. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
76	76	Martina Forero <martina.forero@andina.co>	Revisión por Martina Forero. Adjuntar evidencia de entrega.	2025-08-14 09:30:00
77	77	Valeria Patiño <valeria.patino@acmesoft.io>	Revisión por Valeria Patiño. Adjuntar evidencia de aprobación.	2025-08-12 09:30:00
78	78	Rafael Benítez <rafael.benitez@contoso.co>	Revisión por Rafael Benítez. Adjuntar evidencia de aprobación.	2025-08-14 09:30:00
79	79	Iker Zambrano <iker.zambrano@demo.org>	Revisión por Iker Zambrano. Adjuntar evidencia de cotización.	2025-08-14 09:30:00
80	80	Nicolás Zapata <nicolas.zapata@contoso.co>	Revisión por Nicolás Zapata. Adjuntar evidencia de aprobación.	2025-08-09 09:30:00
81	81	Valeria Pardo <valeria.pardo@demo.org>	Revisión por Valeria Pardo. Adjuntar evidencia de cotización.	2025-08-15 09:30:00
82	82	Elisa Cifuentes <elisa.cifuentes@andina.co>	Revisión por Elisa Cifuentes. Adjuntar evidencia de entrega.	2025-08-15 09:30:00
83	83	Nicolás Naranjo <nicolas.naranjo@acmesoft.io>	Revisión por Nicolás Naranjo. Adjuntar evidencia de pago.	2025-08-10 09:30:00
84	84	Iván Bermúdez <ivan.bermudez@demo.org>	Revisión por Iván Bermúdez. Adjuntar evidencia de pago.	2025-08-12 09:30:00
85	85	Valeria Rincón <valeria.rincon@contoso.co>	Revisión por Valeria Rincón. Adjuntar evidencia de entrega.	2025-08-12 09:30:00
86	86	Bruno Franco <bruno.franco@andina.co>	Revisión por Bruno Franco. Adjuntar evidencia de aprobación.	2025-08-15 09:30:00
87	87	Mónica Benítez <monica.benitez@contoso.co>	Revisión por Mónica Benítez. Adjuntar evidencia de aprobación.	2025-08-09 09:30:00
88	88	Héctor Naranjo <hector.naranjo@contoso.co>	Revisión por Héctor Naranjo. Adjuntar evidencia de aprobación.	2025-08-12 09:30:00
89	89	Rafael Zambrano <rafael.zambrano@acmesoft.io>	Revisión por Rafael Zambrano. Adjuntar evidencia de entrega.	2025-08-12 09:30:00
90	90	Pablo Rincón <pablo.rincon@demo.org>	Revisión por Pablo Rincón. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
91	91	Sara Jaramillo <sara.jaramillo@andina.co>	Revisión por Sara Jaramillo. Adjuntar evidencia de entrega.	2025-08-10 09:30:00
92	92	Pablo Vélez <pablo.velez@contoso.co>	Revisión por Pablo Vélez. Adjuntar evidencia de entrega.	2025-08-13 09:30:00
93	93	Claudia Vélez <claudia.velez@andina.co>	Revisión por Claudia Vélez. Adjuntar evidencia de aprobación.	2025-08-13 09:30:00
94	94	Claudia Zambrano <claudia.zambrano@demo.org>	Revisión por Claudia Zambrano. Adjuntar evidencia de cotización.	2025-08-13 09:30:00
95	95	Olivia Quirós <olivia.quiros@latamcorp.com>	Revisión por Olivia Quirós. Adjuntar evidencia de aprobación.	2025-08-11 09:30:00
96	96	Valeria Rincón <valeria.rincon@contoso.co>	Revisión por Valeria Rincón. Adjuntar evidencia de cotización.	2025-08-09 09:30:00
97	97	Pablo Camacho <pablo.camacho@andina.co>	Revisión por Pablo Camacho. Adjuntar evidencia de entrega.	2025-08-14 09:30:00
98	98	Marina Delgado <marina.delgado@andina.co>	Revisión por Marina Delgado. Adjuntar evidencia de cotización.	2025-08-15 09:30:00
99	99	Elisa Zapata <elisa.zapata@latamcorp.com>	Revisión por Elisa Zapata. Adjuntar evidencia de cotización.	2025-08-10 09:30:00
100	100	Pilar Quintero <pilar.quintero@fabrikam.com>	Revisión por Pilar Quintero. Adjuntar evidencia de cotización.	2025-08-14 09:30:00
\.


--
-- TOC entry 3663 (class 0 OID 49392)
-- Dependencies: 224
-- Data for Name: comments_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.comments_audit (id, comments_pk, action_comments, changed_at, changed_by, before_data, after_data) FROM stdin;
\.


--
-- TOC entry 3666 (class 0 OID 49402)
-- Dependencies: 227
-- Data for Name: document_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.document_types (id, name, description) FROM stdin;
1	Factura de Venta	Factura de Venta utilizado por el área de TI.
2	Orden de Compra	Orden de Compra utilizado por el área de Compras.
3	Contrato de Mantenimiento	Contrato de Mantenimiento utilizado por el área de Operaciones.
4	Circular Interna	Circular Interna utilizado por el área de Supply Chain.
5	Política de Privacidad	Política de Privacidad utilizado por el área de Talento Humano.
6	Acta de Comité	Acta de Comité utilizado por el área de Operaciones.
7	Reporte Trimestral	Reporte Trimestral utilizado por el área de Atención al Cliente.
8	Manual Operativo	Manual Operativo utilizado por el área de TI.
9	Solicitud de Insumo	Solicitud de Insumo utilizado por el área de Tesorería.
10	Nota Débito	Nota Débito utilizado por el área de Supply Chain.
11	Plan Estratégico	Plan Estratégico utilizado por el área de Jurídica.
12	Especificación de Producto	Especificación de Producto utilizado por el área de TI.
13	Evaluación de Desempeño de Proveedor	Evaluación de Desempeño de Proveedor utilizado por el área de Operaciones.
14	Solicitud de Mejora	Solicitud de Mejora utilizado por el área de Calidad.
15	Acuerdo de Servicio (SLA)	Acuerdo de Servicio (SLA) utilizado por el área de Tesorería.
16	Cotización Comercial	Cotización Comercial utilizado por el área de Atención al Cliente.
17	Estado de Flujo de Efectivo	Estado de Flujo de Efectivo utilizado por el área de Calidad.
18	Estado de Cambios en el Patrimonio	Estado de Cambios en el Patrimonio utilizado por el área de Tesorería.
19	Factura Proforma	Factura Proforma utilizado por el área de Supply Chain.
20	Convenio Marco	Convenio Marco utilizado por el área de Jurídica.
21	Carta de Compromiso	Carta de Compromiso utilizado por el área de Calidad.
22	Procedimiento Estandarizado	Procedimiento Estandarizado utilizado por el área de TI.
23	Lista de Verificación de Auditoría	Lista de Verificación de Auditoría utilizado por el área de Atención al Cliente.
24	Anexo Técnico	Anexo Técnico utilizado por el área de Calidad.
25	Terminación de Contrato	Terminación de Contrato utilizado por el área de Tesorería.
26	Plan de Recuperación	Plan de Recuperación utilizado por el área de Tesorería.
27	Matriz de Controles	Matriz de Controles utilizado por el área de Talento Humano.
28	Programa de Capacitación	Programa de Capacitación utilizado por el área de Jurídica.
29	Reporte de Accidente	Reporte de Accidente utilizado por el área de Talento Humano.
30	Minuta Ejecutiva	Minuta Ejecutiva utilizado por el área de Supply Chain.
31	Factura de Venta - Variante 1	Factura de Venta utilizado por el área de Supply Chain.
32	Orden de Compra - Variante 2	Orden de Compra utilizado por el área de Compras.
33	Contrato de Mantenimiento - Variante 3	Contrato de Mantenimiento utilizado por el área de Ventas.
34	Circular Interna - Variante 4	Circular Interna utilizado por el área de Supply Chain.
35	Política de Privacidad - Variante 5	Política de Privacidad utilizado por el área de Compras.
36	Acta de Comité - Variante 6	Acta de Comité utilizado por el área de Calidad.
37	Reporte Trimestral - Variante 7	Reporte Trimestral utilizado por el área de TI.
38	Manual Operativo - Variante 8	Manual Operativo utilizado por el área de Compras.
39	Solicitud de Insumo - Variante 9	Solicitud de Insumo utilizado por el área de Compras.
40	Nota Débito - Variante 10	Nota Débito utilizado por el área de Tesorería.
41	Plan Estratégico - Variante 11	Plan Estratégico utilizado por el área de Atención al Cliente.
42	Especificación de Producto - Variante 12	Especificación de Producto utilizado por el área de Tesorería.
43	Evaluación de Desempeño de Proveedor - Variante 13	Evaluación de Desempeño de Proveedor utilizado por el área de Operaciones.
44	Solicitud de Mejora - Variante 14	Solicitud de Mejora utilizado por el área de Jurídica.
45	Acuerdo de Servicio (SLA) - Variante 15	Acuerdo de Servicio (SLA) utilizado por el área de TI.
46	Cotización Comercial - Variante 16	Cotización Comercial utilizado por el área de Jurídica.
47	Estado de Flujo de Efectivo - Variante 17	Estado de Flujo de Efectivo utilizado por el área de Atención al Cliente.
48	Estado de Cambios en el Patrimonio - Variante 18	Estado de Cambios en el Patrimonio utilizado por el área de Tesorería.
49	Factura Proforma - Variante 19	Factura Proforma utilizado por el área de TI.
50	Convenio Marco - Variante 20	Convenio Marco utilizado por el área de Talento Humano.
51	Carta de Compromiso - Variante 21	Carta de Compromiso utilizado por el área de Calidad.
52	Procedimiento Estandarizado - Variante 22	Procedimiento Estandarizado utilizado por el área de Atención al Cliente.
53	Lista de Verificación de Auditoría - Variante 23	Lista de Verificación de Auditoría utilizado por el área de Supply Chain.
54	Anexo Técnico - Variante 24	Anexo Técnico utilizado por el área de Compras.
55	Terminación de Contrato - Variante 25	Terminación de Contrato utilizado por el área de Talento Humano.
56	Plan de Recuperación - Variante 26	Plan de Recuperación utilizado por el área de Jurídica.
57	Matriz de Controles - Variante 27	Matriz de Controles utilizado por el área de Ventas.
58	Programa de Capacitación - Variante 28	Programa de Capacitación utilizado por el área de Talento Humano.
59	Reporte de Accidente - Variante 29	Reporte de Accidente utilizado por el área de Calidad.
60	Minuta Ejecutiva - Variante 30	Minuta Ejecutiva utilizado por el área de Tesorería.
61	Factura de Venta - Variante 31	Factura de Venta utilizado por el área de Operaciones.
62	Orden de Compra - Variante 32	Orden de Compra utilizado por el área de Atención al Cliente.
63	Contrato de Mantenimiento - Variante 33	Contrato de Mantenimiento utilizado por el área de TI.
64	Circular Interna - Variante 34	Circular Interna utilizado por el área de Calidad.
65	Política de Privacidad - Variante 35	Política de Privacidad utilizado por el área de Tesorería.
66	Acta de Comité - Variante 36	Acta de Comité utilizado por el área de Compras.
67	Reporte Trimestral - Variante 37	Reporte Trimestral utilizado por el área de Tesorería.
68	Manual Operativo - Variante 38	Manual Operativo utilizado por el área de Operaciones.
69	Solicitud de Insumo - Variante 39	Solicitud de Insumo utilizado por el área de Compras.
70	Nota Débito - Variante 40	Nota Débito utilizado por el área de Tesorería.
71	Plan Estratégico - Variante 41	Plan Estratégico utilizado por el área de Talento Humano.
72	Especificación de Producto - Variante 42	Especificación de Producto utilizado por el área de Supply Chain.
73	Evaluación de Desempeño de Proveedor - Variante 43	Evaluación de Desempeño de Proveedor utilizado por el área de Calidad.
74	Solicitud de Mejora - Variante 44	Solicitud de Mejora utilizado por el área de Supply Chain.
75	Acuerdo de Servicio (SLA) - Variante 45	Acuerdo de Servicio (SLA) utilizado por el área de Tesorería.
76	Cotización Comercial - Variante 46	Cotización Comercial utilizado por el área de TI.
77	Estado de Flujo de Efectivo - Variante 47	Estado de Flujo de Efectivo utilizado por el área de Supply Chain.
78	Estado de Cambios en el Patrimonio - Variante 48	Estado de Cambios en el Patrimonio utilizado por el área de Compras.
79	Factura Proforma - Variante 49	Factura Proforma utilizado por el área de Compras.
80	Convenio Marco - Variante 50	Convenio Marco utilizado por el área de Compras.
81	Carta de Compromiso - Variante 51	Carta de Compromiso utilizado por el área de Ventas.
82	Procedimiento Estandarizado - Variante 52	Procedimiento Estandarizado utilizado por el área de Jurídica.
83	Lista de Verificación de Auditoría - Variante 53	Lista de Verificación de Auditoría utilizado por el área de TI.
84	Anexo Técnico - Variante 54	Anexo Técnico utilizado por el área de Tesorería.
85	Terminación de Contrato - Variante 55	Terminación de Contrato utilizado por el área de Compras.
86	Plan de Recuperación - Variante 56	Plan de Recuperación utilizado por el área de Supply Chain.
87	Matriz de Controles - Variante 57	Matriz de Controles utilizado por el área de Talento Humano.
88	Programa de Capacitación - Variante 58	Programa de Capacitación utilizado por el área de Calidad.
89	Reporte de Accidente - Variante 59	Reporte de Accidente utilizado por el área de Jurídica.
90	Minuta Ejecutiva - Variante 60	Minuta Ejecutiva utilizado por el área de Ventas.
91	Factura de Venta - Variante 61	Factura de Venta utilizado por el área de Atención al Cliente.
92	Orden de Compra - Variante 62	Orden de Compra utilizado por el área de Compras.
93	Contrato de Mantenimiento - Variante 63	Contrato de Mantenimiento utilizado por el área de Compras.
94	Circular Interna - Variante 64	Circular Interna utilizado por el área de Ventas.
95	Política de Privacidad - Variante 65	Política de Privacidad utilizado por el área de Supply Chain.
96	Acta de Comité - Variante 66	Acta de Comité utilizado por el área de Atención al Cliente.
97	Reporte Trimestral - Variante 67	Reporte Trimestral utilizado por el área de TI.
98	Manual Operativo - Variante 68	Manual Operativo utilizado por el área de Calidad.
99	Solicitud de Insumo - Variante 69	Solicitud de Insumo utilizado por el área de Talento Humano.
100	Nota Débito - Variante 70	Nota Débito utilizado por el área de Supply Chain.
\.


--
-- TOC entry 3668 (class 0 OID 49406)
-- Dependencies: 229
-- Data for Name: documents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.documents (id, title, description, document_type_id, approval_flow_id) FROM stdin;
1	Factura 2000 - Litoral Marítimo S.A. (Pasto)	Documento preparado por Operaciones para Litoral Marítimo S.A. en Pasto.	1	1
2	OC-3001 - Litoral Marítimo S.A. (Medellín)	Documento preparado por Talento Humano para Litoral Marítimo S.A. en Medellín.	2	2
3	Contrato de Mantenimiento - EnerCol S.A. [Pasto]	Documento preparado por Compras para EnerCol S.A. en Pasto.	3	3
4	Circular Interna - Andina Logística S.A.S. (Cali)	Documento preparado por Atención al Cliente para Andina Logística S.A.S. en Cali.	4	4
5	Política de Privacidad - TecnoRieles S.A.S.	Documento preparado por Supply Chain para TecnoRieles S.A.S. en Cali.	5	5
6	Acta de Comité - Programa Pacífico - Cali	Documento preparado por Calidad para Litoral Marítimo S.A. en Cali.	6	6
7	Reporte Trimestral Bogotá - EnerCol S.A.	Documento preparado por Talento Humano para EnerCol S.A. en Bogotá.	7	7
8	Manual Operativo - Textiles del Norte (Villavicencio)	Documento preparado por Atención al Cliente para Textiles del Norte en Villavicencio.	8	8
9	Solicitud de Insumo - Textiles del Norte (Neiva)	Documento preparado por Atención al Cliente para Textiles del Norte en Neiva.	9	9
10	Nota Débito - Hotel Bahía Dorada (Cartagena)	Documento preparado por Calidad para Hotel Bahía Dorada en Cartagena.	10	10
11	Plan Estratégico - EnerCol S.A. (Pasto)	Documento preparado por Jurídica para EnerCol S.A. en Pasto.	11	11
12	Especificación de Producto - TransUrban Ltda. (Neiva)	Documento preparado por Tesorería para TransUrban Ltda. en Neiva.	12	12
13	Evaluación de Desempeño de Proveedor - Textiles del Norte (Bogotá)	Documento preparado por Jurídica para Textiles del Norte en Bogotá.	13	13
14	Solicitud de Mejora - Café Nevado Ltda. (Cartagena)	Documento preparado por Supply Chain para Café Nevado Ltda. en Cartagena.	14	14
15	Acuerdo de Servicio (SLA) - Textiles del Norte (Villavicencio)	Documento preparado por Ventas para Textiles del Norte en Villavicencio.	15	15
16	Cotización Comercial - Café Nevado Ltda. (Villavicencio)	Documento preparado por Jurídica para Café Nevado Ltda. en Villavicencio.	16	16
17	Estado de Flujo de Efectivo - Textiles del Norte (Barranquilla)	Documento preparado por Atención al Cliente para Textiles del Norte en Barranquilla.	17	17
18	Estado de Cambios en el Patrimonio - Andina Logística S.A.S. (Neiva)	Documento preparado por Tesorería para Andina Logística S.A.S. en Neiva.	18	18
19	Factura 2018 - Andina Logística S.A.S. (Santa Marta)	Documento preparado por Tesorería para Andina Logística S.A.S. en Santa Marta.	19	19
20	Convenio Marco - EnerCol S.A. (Cali)	Documento preparado por TI para EnerCol S.A. en Cali.	20	20
21	Carta de Compromiso - BioTech Orinoquía (Cartagena)	Documento preparado por Supply Chain para BioTech Orinoquía en Cartagena.	21	21
22	Procedimiento Estandarizado - TecnoRieles S.A.S.	Documento preparado por TI para TecnoRieles S.A.S. en Santa Marta.	22	22
23	Lista de Verificación de Auditoría - Andina Logística S.A.S. (Santa Marta)	Documento preparado por Talento Humano para Andina Logística S.A.S. en Santa Marta.	23	23
24	Anexo Técnico - TecnoRieles S.A.S. (Neiva)	Documento preparado por Compras para TecnoRieles S.A.S. en Neiva.	24	24
25	Contrato de Mantenimiento - Frutos del Valle S.A.S. [Villavicencio]	Documento preparado por Ventas para Frutos del Valle S.A.S. en Villavicencio.	25	25
26	Plan de Recuperación - BioTech Orinoquía (Montería)	Documento preparado por Supply Chain para BioTech Orinoquía en Montería.	26	26
27	Matriz de Controles - TecnoRieles S.A.S. (Cartagena)	Documento preparado por Calidad para TecnoRieles S.A.S. en Cartagena.	27	27
28	Programa de Capacitación - BioTech Orinoquía (Neiva)	Documento preparado por Ventas para BioTech Orinoquía en Neiva.	28	28
29	Reporte Trimestral Neiva - Andina Logística S.A.S.	Documento preparado por Supply Chain para Andina Logística S.A.S. en Neiva.	29	29
30	Acta de Comité - Programa Arawak - Villavicencio	Documento preparado por Talento Humano para Litoral Marítimo S.A. en Villavicencio.	30	30
31	Factura 2030 - TecnoRieles S.A.S. (Pasto)	Documento preparado por Supply Chain para TecnoRieles S.A.S. en Pasto.	31	31
32	OC-3031 - TransUrban Ltda. (Cartagena)	Documento preparado por Atención al Cliente para TransUrban Ltda. en Cartagena.	32	32
33	Contrato de Mantenimiento - Litoral Marítimo S.A. [Villavicencio]	Documento preparado por Supply Chain para Litoral Marítimo S.A. en Villavicencio.	33	33
34	Circular Interna - Variante 4 - Café Nevado Ltda. (Cali)	Documento preparado por Tesorería para Café Nevado Ltda. en Cali.	34	34
35	Política de Privacidad - Variante 5 - Hotel Bahía Dorada	Documento preparado por Jurídica para Hotel Bahía Dorada en Bogotá.	35	35
36	Acta de Comité - Programa Pacífico - Cali	Documento preparado por Jurídica para Textiles del Norte en Cali.	36	36
37	Reporte Trimestral Barranquilla - Litoral Marítimo S.A.	Documento preparado por Compras para Litoral Marítimo S.A. en Barranquilla.	37	37
38	Manual Operativo - Variante 8 - Café Nevado Ltda. (Santa Marta)	Documento preparado por Operaciones para Café Nevado Ltda. en Santa Marta.	38	38
39	Solicitud de Insumo - Variante 9 - TecnoRieles S.A.S. (Barranquilla)	Documento preparado por Calidad para TecnoRieles S.A.S. en Barranquilla.	39	39
40	Nota Débito - Variante 10 - TecnoRieles S.A.S. (Cartagena)	Documento preparado por Atención al Cliente para TecnoRieles S.A.S. en Cartagena.	40	40
41	Plan Estratégico - Variante 11 - TecnoRieles S.A.S. (Cartagena)	Documento preparado por Supply Chain para TecnoRieles S.A.S. en Cartagena.	41	41
42	Especificación de Producto - Variante 12 - Frutos del Valle S.A.S. (Villavicencio)	Documento preparado por Compras para Frutos del Valle S.A.S. en Villavicencio.	42	42
43	Evaluación de Desempeño de Proveedor - Variante 13 - TecnoRieles S.A.S. (Medellín)	Documento preparado por Atención al Cliente para TecnoRieles S.A.S. en Medellín.	43	43
44	Solicitud de Mejora - Variante 14 - TransUrban Ltda. (Neiva)	Documento preparado por Supply Chain para TransUrban Ltda. en Neiva.	44	44
45	Acuerdo de Servicio (SLA) - Variante 15 - Litoral Marítimo S.A. (Cartagena)	Documento preparado por Jurídica para Litoral Marítimo S.A. en Cartagena.	45	45
46	Cotización Comercial - Variante 16 - BioTech Orinoquía (Cartagena)	Documento preparado por Compras para BioTech Orinoquía en Cartagena.	46	46
47	Estado de Flujo de Efectivo - Variante 17 - Hotel Bahía Dorada (Cali)	Documento preparado por Tesorería para Hotel Bahía Dorada en Cali.	47	47
48	Estado de Cambios en el Patrimonio - Variante 18 - Hotel Bahía Dorada (Barranquilla)	Documento preparado por Operaciones para Hotel Bahía Dorada en Barranquilla.	48	48
49	Factura 2048 - Litoral Marítimo S.A. (Cartagena)	Documento preparado por Supply Chain para Litoral Marítimo S.A. en Cartagena.	49	49
50	Convenio Marco - Variante 20 - Andina Logística S.A.S. (Medellín)	Documento preparado por Tesorería para Andina Logística S.A.S. en Medellín.	50	50
51	Carta de Compromiso - Variante 21 - Litoral Marítimo S.A. (Bogotá)	Documento preparado por Tesorería para Litoral Marítimo S.A. en Bogotá.	51	51
52	Procedimiento Estandarizado - Variante 22 - Andina Logística S.A.S.	Documento preparado por Tesorería para Andina Logística S.A.S. en Bogotá.	52	52
53	Lista de Verificación de Auditoría - Variante 23 - Textiles del Norte (Villavicencio)	Documento preparado por Atención al Cliente para Textiles del Norte en Villavicencio.	53	53
54	Anexo Técnico - Variante 24 - Textiles del Norte (Bogotá)	Documento preparado por Tesorería para Textiles del Norte en Bogotá.	54	54
55	Contrato de Mantenimiento - BioTech Orinoquía [Pasto]	Documento preparado por Calidad para BioTech Orinoquía en Pasto.	55	55
56	Plan de Recuperación - Variante 26 - BioTech Orinoquía (Neiva)	Documento preparado por Jurídica para BioTech Orinoquía en Neiva.	56	56
57	Matriz de Controles - Variante 27 - Frutos del Valle S.A.S. (Medellín)	Documento preparado por Tesorería para Frutos del Valle S.A.S. en Medellín.	57	57
58	Programa de Capacitación - Variante 28 - Andina Logística S.A.S. (Medellín)	Documento preparado por Supply Chain para Andina Logística S.A.S. en Medellín.	58	58
59	Reporte Trimestral Santa Marta - BioTech Orinoquía	Documento preparado por Supply Chain para BioTech Orinoquía en Santa Marta.	59	59
60	Acta de Comité - Programa Cumbres - Cartagena	Documento preparado por Calidad para Litoral Marítimo S.A. en Cartagena.	60	60
61	Factura 2060 - Frutos del Valle S.A.S. (Villavicencio)	Documento preparado por Jurídica para Frutos del Valle S.A.S. en Villavicencio.	61	61
62	OC-3061 - Frutos del Valle S.A.S. (Cali)	Documento preparado por Operaciones para Frutos del Valle S.A.S. en Cali.	62	62
63	Contrato de Mantenimiento - TransUrban Ltda. [Pasto]	Documento preparado por Tesorería para TransUrban Ltda. en Pasto.	63	63
64	Circular Interna - Variante 34 - Hotel Bahía Dorada (Cali)	Documento preparado por TI para Hotel Bahía Dorada en Cali.	64	64
65	Política de Privacidad - Variante 35 - Andina Logística S.A.S.	Documento preparado por Tesorería para Andina Logística S.A.S. en Neiva.	65	65
66	Acta de Comité - Programa Cumbres - Cali	Documento preparado por Calidad para EnerCol S.A. en Cali.	66	66
67	Reporte Trimestral Cartagena - TecnoRieles S.A.S.	Documento preparado por Operaciones para TecnoRieles S.A.S. en Cartagena.	67	67
68	Manual Operativo - Variante 38 - EnerCol S.A. (Bogotá)	Documento preparado por Calidad para EnerCol S.A. en Bogotá.	68	68
69	Solicitud de Insumo - Variante 39 - TecnoRieles S.A.S. (Santa Marta)	Documento preparado por TI para TecnoRieles S.A.S. en Santa Marta.	69	69
70	Nota Débito - Variante 40 - Hotel Bahía Dorada (Barranquilla)	Documento preparado por TI para Hotel Bahía Dorada en Barranquilla.	70	70
71	Plan Estratégico - Variante 41 - Café Nevado Ltda. (Medellín)	Documento preparado por Calidad para Café Nevado Ltda. en Medellín.	71	71
72	Especificación de Producto - Variante 42 - BioTech Orinoquía (Neiva)	Documento preparado por Calidad para BioTech Orinoquía en Neiva.	72	72
73	Evaluación de Desempeño de Proveedor - Variante 43 - BioTech Orinoquía (Medellín)	Documento preparado por Atención al Cliente para BioTech Orinoquía en Medellín.	73	73
74	Solicitud de Mejora - Variante 44 - Café Nevado Ltda. (Medellín)	Documento preparado por TI para Café Nevado Ltda. en Medellín.	74	74
75	Acuerdo de Servicio (SLA) - Variante 45 - BioTech Orinoquía (Bogotá)	Documento preparado por Ventas para BioTech Orinoquía en Bogotá.	75	75
76	Cotización Comercial - Variante 46 - Café Nevado Ltda. (Villavicencio)	Documento preparado por Operaciones para Café Nevado Ltda. en Villavicencio.	76	76
77	Estado de Flujo de Efectivo - Variante 47 - EnerCol S.A. (Cali)	Documento preparado por Calidad para EnerCol S.A. en Cali.	77	77
78	Estado de Cambios en el Patrimonio - Variante 48 - Hotel Bahía Dorada (Barranquilla)	Documento preparado por Tesorería para Hotel Bahía Dorada en Barranquilla.	78	78
79	Factura 2078 - Café Nevado Ltda. (Villavicencio)	Documento preparado por Tesorería para Café Nevado Ltda. en Villavicencio.	79	79
80	Convenio Marco - Variante 50 - EnerCol S.A. (Barranquilla)	Documento preparado por Jurídica para EnerCol S.A. en Barranquilla.	80	80
81	Carta de Compromiso - Variante 51 - Frutos del Valle S.A.S. (Villavicencio)	Documento preparado por Calidad para Frutos del Valle S.A.S. en Villavicencio.	81	81
82	Procedimiento Estandarizado - Variante 52 - TecnoRieles S.A.S.	Documento preparado por Talento Humano para TecnoRieles S.A.S. en Cartagena.	82	82
83	Lista de Verificación de Auditoría - Variante 53 - Frutos del Valle S.A.S. (Villavicencio)	Documento preparado por Operaciones para Frutos del Valle S.A.S. en Villavicencio.	83	83
84	Anexo Técnico - Variante 54 - Andina Logística S.A.S. (Cartagena)	Documento preparado por Atención al Cliente para Andina Logística S.A.S. en Cartagena.	84	84
85	Contrato de Mantenimiento - Textiles del Norte [Neiva]	Documento preparado por TI para Textiles del Norte en Neiva.	85	85
86	Plan de Recuperación - Variante 56 - TransUrban Ltda. (Medellín)	Documento preparado por Ventas para TransUrban Ltda. en Medellín.	86	86
87	Matriz de Controles - Variante 57 - TransUrban Ltda. (Barranquilla)	Documento preparado por Atención al Cliente para TransUrban Ltda. en Barranquilla.	87	87
88	Programa de Capacitación - Variante 58 - Andina Logística S.A.S. (Santa Marta)	Documento preparado por Tesorería para Andina Logística S.A.S. en Santa Marta.	88	88
89	Reporte Trimestral Barranquilla - Hotel Bahía Dorada	Documento preparado por Talento Humano para Hotel Bahía Dorada en Barranquilla.	89	89
90	Acta de Comité - Programa Cumbres - Montería	Documento preparado por Tesorería para Café Nevado Ltda. en Montería.	90	90
91	Factura 2090 - BioTech Orinoquía (Cali)	Documento preparado por Compras para BioTech Orinoquía en Cali.	91	91
92	OC-3091 - Café Nevado Ltda. (Cali)	Documento preparado por Compras para Café Nevado Ltda. en Cali.	92	92
93	Contrato de Mantenimiento - Andina Logística S.A.S. [Cartagena]	Documento preparado por Jurídica para Andina Logística S.A.S. en Cartagena.	93	93
94	Circular Interna - Variante 64 - Hotel Bahía Dorada (Cartagena)	Documento preparado por Compras para Hotel Bahía Dorada en Cartagena.	94	94
95	Política de Privacidad - Variante 65 - TransUrban Ltda.	Documento preparado por Atención al Cliente para TransUrban Ltda. en Montería.	95	95
96	Acta de Comité - Programa Fénix - Santa Marta	Documento preparado por Compras para Litoral Marítimo S.A. en Santa Marta.	96	96
97	Reporte Trimestral Villavicencio - Andina Logística S.A.S.	Documento preparado por Jurídica para Andina Logística S.A.S. en Villavicencio.	97	97
98	Manual Operativo - Variante 68 - EnerCol S.A. (Neiva)	Documento preparado por Jurídica para EnerCol S.A. en Neiva.	98	98
99	Solicitud de Insumo - Variante 69 - Café Nevado Ltda. (Villavicencio)	Documento preparado por Tesorería para Café Nevado Ltda. en Villavicencio.	99	99
100	Nota Débito - Variante 70 - TransUrban Ltda. (Santa Marta)	Documento preparado por Ventas para TransUrban Ltda. en Santa Marta.	100	100
\.


--
-- TOC entry 3669 (class 0 OID 49411)
-- Dependencies: 230
-- Data for Name: documents_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.documents_audit (id, documents_pk, action_documents, changed_at, changed_by, before_data, after_data) FROM stdin;
\.


--
-- TOC entry 3672 (class 0 OID 49421)
-- Dependencies: 233
-- Data for Name: documents_indices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.documents_indices (document_id, index_id) FROM stdin;
1	1
2	18
3	35
4	52
5	69
6	86
7	3
8	20
9	37
10	54
11	71
12	88
13	5
14	22
15	39
16	56
17	73
18	90
19	7
20	24
21	41
22	58
23	75
24	92
25	9
26	26
27	43
28	60
29	77
30	94
31	11
32	28
33	45
34	62
35	79
36	96
37	13
38	30
39	47
40	64
41	81
42	98
43	15
44	32
45	49
46	66
47	83
48	100
49	17
50	34
51	51
52	68
53	85
54	2
55	19
56	36
57	53
58	70
59	87
60	4
61	21
62	38
63	55
64	72
65	89
66	6
67	23
68	40
69	57
70	74
71	91
72	8
73	25
74	42
75	59
76	76
77	93
78	10
79	27
80	44
81	61
82	78
83	95
84	12
85	29
86	46
87	63
88	80
89	97
90	14
91	31
92	48
93	65
94	82
95	99
96	16
97	33
98	50
99	67
100	84
\.


--
-- TOC entry 3673 (class 0 OID 49424)
-- Dependencies: 234
-- Data for Name: documents_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.documents_tags (document_id, tag_id) FROM stdin;
1	14
2	7
3	11
4	11
5	32
6	53
7	24
8	70
9	75
10	83
11	66
12	2
13	78
14	44
15	94
16	36
17	63
18	2
19	26
20	41
21	55
22	33
23	62
24	14
25	9
26	44
27	97
28	28
29	70
30	90
31	5
32	18
33	9
34	18
35	21
36	24
37	85
38	40
39	52
40	66
41	90
42	12
43	58
44	76
45	11
46	46
47	49
48	92
49	5
50	73
51	73
52	97
53	54
54	10
55	6
56	91
57	72
58	22
59	5
60	87
61	15
62	17
63	6
64	26
65	32
66	66
67	89
68	90
69	78
70	94
71	28
72	84
73	81
74	77
75	15
76	84
77	90
78	52
79	15
80	85
81	48
82	90
83	49
84	92
85	9
86	87
87	10
88	4
89	42
90	41
91	13
92	18
93	9
94	1
95	26
96	36
97	48
98	96
99	4
100	35
\.


--
-- TOC entry 3674 (class 0 OID 49427)
-- Dependencies: 235
-- Data for Name: histories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.histories (id, version_id, change_log, created_at) FROM stdin;
1	1	Creación por Oscar Naranjo. Validación automática concluida.	2025-08-15 09:32:45
2	2	Creación por Alberto Quirós. Validación automática concluida.	2025-08-15 09:33:45
3	3	Creación por Mateo Mejía. Validación automática concluida.	2025-08-15 09:34:45
4	4	Creación por Marina Palacios. Validación automática concluida.	2025-08-15 09:35:45
5	5	Creación por Iván Franco. Validación automática concluida.	2025-08-15 09:36:45
6	6	Creación por Romina Jaramillo. Validación automática concluida.	2025-08-15 09:37:45
7	7	Creación por Rafael Rubio. Validación automática concluida.	2025-08-15 09:38:45
8	8	Creación por Pablo Zambrano. Validación automática concluida.	2025-08-15 09:39:45
9	9	Creación por Gael Zambrano. Validación automática concluida.	2025-08-15 09:40:45
10	10	Creación por Alicia Rincón. Validación automática concluida.	2025-08-15 09:41:45
11	11	Creación por Elena Quirós. Validación automática concluida.	2025-08-15 09:42:45
12	12	Creación por Alberto Vélez. Validación automática concluida.	2025-08-15 09:43:45
13	13	Creación por Bruno Serrano. Validación automática concluida.	2025-08-15 09:44:45
14	14	Creación por Gael Naranjo. Validación automática concluida.	2025-08-15 09:45:45
15	15	Creación por Elena Quintero. Validación automática concluida.	2025-08-15 09:46:45
16	16	Creación por Iker Patiño. Validación automática concluida.	2025-08-15 09:47:45
17	17	Creación por Gael Quintero. Validación automática concluida.	2025-08-15 09:48:45
18	18	Creación por Mónica Rubio. Validación automática concluida.	2025-08-15 09:49:45
19	19	Creación por Bruno Peña. Validación automática concluida.	2025-08-15 09:50:45
20	20	Creación por Romina Prada. Validación automática concluida.	2025-08-15 09:51:45
21	21	Creación por Valeria Pardo. Validación automática concluida.	2025-08-15 09:52:45
22	22	Creación por Gael Vélez. Validación automática concluida.	2025-08-15 09:53:45
23	23	Creación por Bruno Zapata. Validación automática concluida.	2025-08-15 09:54:45
24	24	Creación por Emilio Camacho. Validación automática concluida.	2025-08-15 09:55:45
25	25	Creación por Iván Maldonado. Validación automática concluida.	2025-08-15 09:56:45
26	26	Creación por Renata Forero. Validación automática concluida.	2025-08-15 09:57:45
27	27	Creación por Elena Zambrano. Validación automática concluida.	2025-08-15 09:58:45
28	28	Creación por Mateo Téllez. Validación automática concluida.	2025-08-15 09:59:45
29	29	Creación por Romina Zapata. Validación automática concluida.	2025-08-15 10:00:45
30	30	Creación por Elisa Téllez. Validación automática concluida.	2025-08-15 10:01:45
31	31	Creación por Héctor Pardo. Validación automática concluida.	2025-08-15 10:02:45
32	32	Creación por Antonia Zambrano. Validación automática concluida.	2025-08-15 10:03:45
33	33	Creación por Noelia Tovar. Validación automática concluida.	2025-08-15 10:04:45
34	34	Creación por Álvaro Serrano. Validación automática concluida.	2025-08-15 10:05:45
35	35	Creación por Pablo Prada. Validación automática concluida.	2025-08-15 10:06:45
36	36	Creación por Oscar Cifuentes. Validación automática concluida.	2025-08-15 10:07:45
37	37	Creación por Renata Jaramillo. Validación automática concluida.	2025-08-15 10:08:45
38	38	Creación por Hugo Aristizábal. Validación automática concluida.	2025-08-15 10:09:45
39	39	Creación por Alicia Jaramillo. Validación automática concluida.	2025-08-15 10:10:45
40	40	Creación por Bruno Jaramillo. Validación automática concluida.	2025-08-15 10:11:45
41	41	Creación por Antonia Bermúdez. Validación automática concluida.	2025-08-15 10:12:45
42	42	Creación por Oscar Bermúdez. Validación automática concluida.	2025-08-15 10:13:45
43	43	Creación por Claudia Cardona. Validación automática concluida.	2025-08-15 10:14:45
44	44	Creación por Antonia Quirós. Validación automática concluida.	2025-08-15 10:15:45
45	45	Creación por Antonia Franco. Validación automática concluida.	2025-08-15 10:16:45
46	46	Creación por Nicolás Zapata. Validación automática concluida.	2025-08-15 10:17:45
47	47	Creación por Pablo Vélez. Validación automática concluida.	2025-08-15 10:18:45
48	48	Creación por Héctor Quintero. Validación automática concluida.	2025-08-15 10:19:45
49	49	Creación por Iván Rubio. Validación automática concluida.	2025-08-15 10:20:45
50	50	Creación por Álvaro Prada. Validación automática concluida.	2025-08-15 10:21:45
51	51	Creación por Sara Prada. Validación automática concluida.	2025-08-15 10:22:45
52	52	Creación por Mateo Restrepo. Validación automática concluida.	2025-08-15 10:23:45
53	53	Creación por Nicolás Benítez. Validación automática concluida.	2025-08-15 10:24:45
54	54	Creación por Pablo Quirós. Validación automática concluida.	2025-08-15 10:25:45
55	55	Creación por Mateo Serrano. Validación automática concluida.	2025-08-15 10:26:45
56	56	Creación por Pablo Rubio. Validación automática concluida.	2025-08-15 10:27:45
57	57	Creación por Olivia Quirós. Validación automática concluida.	2025-08-15 10:28:45
58	58	Creación por Iván Maldonado. Validación automática concluida.	2025-08-15 10:29:45
59	59	Creación por Claudia Naranjo. Validación automática concluida.	2025-08-15 10:30:45
60	60	Creación por Olivia Cardona. Validación automática concluida.	2025-08-15 10:31:45
61	61	Creación por Noelia Pardo. Validación automática concluida.	2025-08-15 10:32:45
62	62	Creación por Héctor Quintero. Validación automática concluida.	2025-08-15 10:33:45
63	63	Creación por Mateo Aristizábal. Validación automática concluida.	2025-08-15 10:34:45
64	64	Creación por Rafael Forero. Validación automática concluida.	2025-08-15 10:35:45
65	65	Creación por Romina Prada. Validación automática concluida.	2025-08-15 10:36:45
66	66	Creación por Elena Cardona. Validación automática concluida.	2025-08-15 10:37:45
67	67	Creación por Olivia Mejía. Validación automática concluida.	2025-08-15 10:38:45
68	68	Creación por Bruno Camacho. Validación automática concluida.	2025-08-15 10:39:45
69	69	Creación por Valeria Bedoya. Validación automática concluida.	2025-08-15 10:40:45
70	70	Creación por Marina Quirós. Validación automática concluida.	2025-08-15 10:41:45
71	71	Creación por Iker Serrano. Validación automática concluida.	2025-08-15 10:42:45
72	72	Creación por Iván Aristizábal. Validación automática concluida.	2025-08-15 10:43:45
73	73	Creación por Álvaro Patiño. Validación automática concluida.	2025-08-15 10:44:45
74	74	Creación por Tomás Quirós. Validación automática concluida.	2025-08-15 10:45:45
75	75	Creación por Pablo Jaramillo. Validación automática concluida.	2025-08-15 10:46:45
76	76	Creación por Álvaro Tovar. Validación automática concluida.	2025-08-15 10:47:45
77	77	Creación por Mónica Zambrano. Validación automática concluida.	2025-08-15 10:48:45
78	78	Creación por Iván Rincón. Validación automática concluida.	2025-08-15 10:49:45
79	79	Creación por Mateo Patiño. Validación automática concluida.	2025-08-15 10:50:45
80	80	Creación por Antonia Delgado. Validación automática concluida.	2025-08-15 10:51:45
81	81	Creación por Elisa Jaramillo. Validación automática concluida.	2025-08-15 10:52:45
82	82	Creación por Noelia Pardo. Validación automática concluida.	2025-08-15 10:53:45
83	83	Creación por Martina Zapata. Validación automática concluida.	2025-08-15 10:54:45
84	84	Creación por Emilio Tovar. Validación automática concluida.	2025-08-15 10:55:45
85	85	Creación por Álvaro Serrano. Validación automática concluida.	2025-08-15 10:56:45
86	86	Creación por Elisa Pardo. Validación automática concluida.	2025-08-15 10:57:45
87	87	Creación por Alberto Prada. Validación automática concluida.	2025-08-15 10:58:45
88	88	Creación por Iker Rubio. Validación automática concluida.	2025-08-15 10:59:45
89	89	Creación por Bruno Zambrano. Validación automática concluida.	2025-08-15 11:00:45
90	90	Creación por Romina Tovar. Validación automática concluida.	2025-08-15 11:01:45
91	91	Creación por Iker Cardona. Validación automática concluida.	2025-08-15 11:02:45
92	92	Creación por Héctor Zapata. Validación automática concluida.	2025-08-15 11:03:45
93	93	Creación por Renata Vélez. Validación automática concluida.	2025-08-15 11:04:45
94	94	Creación por Elena Camacho. Validación automática concluida.	2025-08-15 11:05:45
95	95	Creación por Pilar Prada. Validación automática concluida.	2025-08-15 11:06:45
96	96	Creación por Rafael Serrano. Validación automática concluida.	2025-08-15 11:07:45
97	97	Creación por Pilar Tovar. Validación automática concluida.	2025-08-15 11:08:45
98	98	Creación por Olivia Serrano. Validación automática concluida.	2025-08-15 11:09:45
99	99	Creación por Sara Peña. Validación automática concluida.	2025-08-15 11:10:45
100	100	Creación por Olivia Rincón. Validación automática concluida.	2025-08-15 11:11:45
\.


--
-- TOC entry 3675 (class 0 OID 49433)
-- Dependencies: 236
-- Data for Name: histories_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.histories_audit (id, histories_pk, action_histories, changed_at, changed_by, before_data, after_data) FROM stdin;
\.


--
-- TOC entry 3678 (class 0 OID 49443)
-- Dependencies: 239
-- Data for Name: indices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.indices (id, name, description) FROM stdin;
1	IDX-2025-0001	Índice categorización Talento Humano.
2	IDX-2025-0002	Índice categorización Compras.
3	IDX-2025-0003	Índice categorización Talento Humano.
4	IDX-2025-0004	Índice categorización Legal.
5	IDX-2025-0005	Índice categorización Legal.
6	IDX-2025-0006	Índice categorización Finanzas.
7	IDX-2025-0007	Índice categorización TI.
8	IDX-2025-0008	Índice categorización Legal.
9	IDX-2025-0009	Índice categorización Talento Humano.
10	IDX-2025-0010	Índice categorización Operaciones.
11	IDX-2025-0011	Índice categorización Operaciones.
12	IDX-2025-0012	Índice categorización Legal.
13	IDX-2025-0013	Índice categorización TI.
14	IDX-2025-0014	Índice categorización Talento Humano.
15	IDX-2025-0015	Índice categorización Legal.
16	IDX-2025-0016	Índice categorización Legal.
17	IDX-2025-0017	Índice categorización Operaciones.
18	IDX-2025-0018	Índice categorización Operaciones.
19	IDX-2025-0019	Índice categorización Operaciones.
20	IDX-2025-0020	Índice categorización TI.
21	IDX-2025-0021	Índice categorización Legal.
22	IDX-2025-0022	Índice categorización Legal.
23	IDX-2025-0023	Índice categorización TI.
24	IDX-2025-0024	Índice categorización TI.
25	IDX-2025-0025	Índice categorización Talento Humano.
26	IDX-2025-0026	Índice categorización Compras.
27	IDX-2025-0027	Índice categorización TI.
28	IDX-2025-0028	Índice categorización Legal.
29	IDX-2025-0029	Índice categorización Compras.
30	IDX-2025-0030	Índice categorización Compras.
31	IDX-2025-0031	Índice categorización Operaciones.
32	IDX-2025-0032	Índice categorización Compras.
33	IDX-2025-0033	Índice categorización Compras.
34	IDX-2025-0034	Índice categorización Finanzas.
35	IDX-2025-0035	Índice categorización Operaciones.
36	IDX-2025-0036	Índice categorización Legal.
37	IDX-2025-0037	Índice categorización Legal.
38	IDX-2025-0038	Índice categorización Finanzas.
39	IDX-2025-0039	Índice categorización Legal.
40	IDX-2025-0040	Índice categorización Talento Humano.
41	IDX-2025-0041	Índice categorización Finanzas.
42	IDX-2025-0042	Índice categorización TI.
43	IDX-2025-0043	Índice categorización TI.
44	IDX-2025-0044	Índice categorización Talento Humano.
45	IDX-2025-0045	Índice categorización TI.
46	IDX-2025-0046	Índice categorización Talento Humano.
47	IDX-2025-0047	Índice categorización Operaciones.
48	IDX-2025-0048	Índice categorización Legal.
49	IDX-2025-0049	Índice categorización TI.
50	IDX-2025-0050	Índice categorización Talento Humano.
51	IDX-2025-0051	Índice categorización Operaciones.
52	IDX-2025-0052	Índice categorización Compras.
53	IDX-2025-0053	Índice categorización Operaciones.
54	IDX-2025-0054	Índice categorización Compras.
55	IDX-2025-0055	Índice categorización Operaciones.
56	IDX-2025-0056	Índice categorización Operaciones.
57	IDX-2025-0057	Índice categorización TI.
58	IDX-2025-0058	Índice categorización Finanzas.
59	IDX-2025-0059	Índice categorización Legal.
60	IDX-2025-0060	Índice categorización Talento Humano.
61	IDX-2025-0061	Índice categorización Talento Humano.
62	IDX-2025-0062	Índice categorización TI.
63	IDX-2025-0063	Índice categorización Compras.
64	IDX-2025-0064	Índice categorización Talento Humano.
65	IDX-2025-0065	Índice categorización Talento Humano.
66	IDX-2025-0066	Índice categorización Compras.
67	IDX-2025-0067	Índice categorización Finanzas.
68	IDX-2025-0068	Índice categorización Legal.
69	IDX-2025-0069	Índice categorización Talento Humano.
70	IDX-2025-0070	Índice categorización Finanzas.
71	IDX-2025-0071	Índice categorización Talento Humano.
72	IDX-2025-0072	Índice categorización Operaciones.
73	IDX-2025-0073	Índice categorización Compras.
74	IDX-2025-0074	Índice categorización Legal.
75	IDX-2025-0075	Índice categorización Legal.
76	IDX-2025-0076	Índice categorización TI.
77	IDX-2025-0077	Índice categorización Operaciones.
78	IDX-2025-0078	Índice categorización Talento Humano.
79	IDX-2025-0079	Índice categorización Finanzas.
80	IDX-2025-0080	Índice categorización Operaciones.
81	IDX-2025-0081	Índice categorización TI.
82	IDX-2025-0082	Índice categorización Legal.
83	IDX-2025-0083	Índice categorización TI.
84	IDX-2025-0084	Índice categorización Compras.
85	IDX-2025-0085	Índice categorización Operaciones.
86	IDX-2025-0086	Índice categorización TI.
87	IDX-2025-0087	Índice categorización TI.
88	IDX-2025-0088	Índice categorización Finanzas.
89	IDX-2025-0089	Índice categorización Compras.
90	IDX-2025-0090	Índice categorización Talento Humano.
91	IDX-2025-0091	Índice categorización Finanzas.
92	IDX-2025-0092	Índice categorización TI.
93	IDX-2025-0093	Índice categorización TI.
94	IDX-2025-0094	Índice categorización Legal.
95	IDX-2025-0095	Índice categorización TI.
96	IDX-2025-0096	Índice categorización Finanzas.
97	IDX-2025-0097	Índice categorización Compras.
98	IDX-2025-0098	Índice categorización TI.
99	IDX-2025-0099	Índice categorización Talento Humano.
100	IDX-2025-0100	Índice categorización Finanzas.
\.


--
-- TOC entry 3680 (class 0 OID 49449)
-- Dependencies: 241
-- Data for Name: tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tags (id, name, description, color) FROM stdin;
1	Urgente	Clasificador para documentos del área de Jurídica.	#00D431
2	Alta	Clasificador para documentos del área de Calidad.	#01A862
3	Media	Clasificador para documentos del área de Tesorería.	#027C93
4	Baja	Clasificador para documentos del área de Jurídica.	#0350C4
5	Finanzas	Clasificador para documentos del área de Ventas.	#0424F5
6	Jurídica	Clasificador para documentos del área de Tesorería.	#04F926
7	Proveedor	Clasificador para documentos del área de Supply Chain.	#05CD57
8	Cliente	Clasificador para documentos del área de Talento Humano.	#06A188
9	Confidencial	Clasificador para documentos del área de Talento Humano.	#0775B9
10	Para Revisión	Clasificador para documentos del área de Tesorería.	#0849EA
11	Aprobado	Clasificador para documentos del área de Tesorería.	#091E1B
12	Pendiente	Clasificador para documentos del área de Operaciones.	#09F24C
13	Pagado	Clasificador para documentos del área de Tesorería.	#0AC67D
14	Por Pagar	Clasificador para documentos del área de Calidad.	#0B9AAE
15	Facturación	Clasificador para documentos del área de Jurídica.	#0C6EDF
16	Contrato	Clasificador para documentos del área de Calidad.	#0D4310
17	Entrega	Clasificador para documentos del área de Compras.	#0E1741
18	Compras	Clasificador para documentos del área de Tesorería.	#0EEB72
19	Ventas	Clasificador para documentos del área de Compras.	#0FBFA3
20	Soporte	Clasificador para documentos del área de Ventas.	#1093D4
21	Operaciones	Clasificador para documentos del área de Tesorería.	#116805
22	Auditoría	Clasificador para documentos del área de Atención al Cliente.	#123C36
23	Talento Humano	Clasificador para documentos del área de Jurídica.	#131067
24	Sistemas	Clasificador para documentos del área de Operaciones.	#13E498
25	Logística	Clasificador para documentos del área de Calidad.	#14B8C9
26	Impuestos	Clasificador para documentos del área de TI.	#158CFA
27	Propuesta	Clasificador para documentos del área de Jurídica.	#16612B
28	Licencia	Clasificador para documentos del área de Ventas.	#17355C
29	Seguridad	Clasificador para documentos del área de TI.	#18098D
30	Calidad	Clasificador para documentos del área de Tesorería.	#18DDBE
31	Garantía	Clasificador para documentos del área de Talento Humano.	#19B1EF
32	SLA	Clasificador para documentos del área de Tesorería.	#1A8620
33	Penalidad	Clasificador para documentos del área de Compras.	#1B5A51
34	Viajes	Clasificador para documentos del área de Supply Chain.	#1C2E82
35	Reembolso	Clasificador para documentos del área de Supply Chain.	#1D02B3
36	Inventario	Clasificador para documentos del área de Tesorería.	#1DD6E4
37	Producción	Clasificador para documentos del área de TI.	#1EAB15
38	Marketing	Clasificador para documentos del área de Tesorería.	#1F7F46
39	Publicidad	Clasificador para documentos del área de Tesorería.	#205377
40	Campaña	Clasificador para documentos del área de Atención al Cliente.	#2127A8
41	Estrategia	Clasificador para documentos del área de Calidad.	#21FBD9
42	Indicadores	Clasificador para documentos del área de Talento Humano.	#22D00A
43	Presupuesto	Clasificador para documentos del área de TI.	#23A43B
44	Tesorería	Clasificador para documentos del área de Calidad.	#24786C
45	Cartera	Clasificador para documentos del área de TI.	#254C9D
46	Cobranza	Clasificador para documentos del área de Supply Chain.	#2620CE
47	Caja	Clasificador para documentos del área de Jurídica.	#26F4FF
48	Conciliación	Clasificador para documentos del área de Jurídica.	#27C930
49	Bancos	Clasificador para documentos del área de Ventas.	#289D61
50	Proyección	Clasificador para documentos del área de Talento Humano.	#297192
51	Planeación	Clasificador para documentos del área de Atención al Cliente.	#2A45C3
52	Etiqueta 52	Clasificador para documentos del área de Atención al Cliente.	#2B19F4
53	Etiqueta 53	Clasificador para documentos del área de Talento Humano.	#2BEE25
54	Etiqueta 54	Clasificador para documentos del área de Tesorería.	#2CC256
55	Etiqueta 55	Clasificador para documentos del área de Calidad.	#2D9687
56	Etiqueta 56	Clasificador para documentos del área de Talento Humano.	#2E6AB8
57	Etiqueta 57	Clasificador para documentos del área de Supply Chain.	#2F3EE9
58	Etiqueta 58	Clasificador para documentos del área de Atención al Cliente.	#30131A
59	Etiqueta 59	Clasificador para documentos del área de Operaciones.	#30E74B
60	Etiqueta 60	Clasificador para documentos del área de Tesorería.	#31BB7C
61	Etiqueta 61	Clasificador para documentos del área de Calidad.	#328FAD
62	Etiqueta 62	Clasificador para documentos del área de Calidad.	#3363DE
63	Etiqueta 63	Clasificador para documentos del área de Compras.	#34380F
64	Etiqueta 64	Clasificador para documentos del área de Operaciones.	#350C40
65	Etiqueta 65	Clasificador para documentos del área de TI.	#35E071
66	Etiqueta 66	Clasificador para documentos del área de Compras.	#36B4A2
67	Etiqueta 67	Clasificador para documentos del área de Supply Chain.	#3788D3
68	Etiqueta 68	Clasificador para documentos del área de Calidad.	#385D04
69	Etiqueta 69	Clasificador para documentos del área de Calidad.	#393135
70	Etiqueta 70	Clasificador para documentos del área de Atención al Cliente.	#3A0566
71	Etiqueta 71	Clasificador para documentos del área de Jurídica.	#3AD997
72	Etiqueta 72	Clasificador para documentos del área de Jurídica.	#3BADC8
73	Etiqueta 73	Clasificador para documentos del área de Tesorería.	#3C81F9
74	Etiqueta 74	Clasificador para documentos del área de Supply Chain.	#3D562A
75	Etiqueta 75	Clasificador para documentos del área de Compras.	#3E2A5B
76	Etiqueta 76	Clasificador para documentos del área de Operaciones.	#3EFE8C
77	Etiqueta 77	Clasificador para documentos del área de Ventas.	#3FD2BD
78	Etiqueta 78	Clasificador para documentos del área de Supply Chain.	#40A6EE
79	Etiqueta 79	Clasificador para documentos del área de TI.	#417B1F
80	Etiqueta 80	Clasificador para documentos del área de Operaciones.	#424F50
81	Etiqueta 81	Clasificador para documentos del área de Ventas.	#432381
82	Etiqueta 82	Clasificador para documentos del área de Atención al Cliente.	#43F7B2
83	Etiqueta 83	Clasificador para documentos del área de Operaciones.	#44CBE3
84	Etiqueta 84	Clasificador para documentos del área de Operaciones.	#45A014
85	Etiqueta 85	Clasificador para documentos del área de Ventas.	#467445
86	Etiqueta 86	Clasificador para documentos del área de Ventas.	#474876
87	Etiqueta 87	Clasificador para documentos del área de Compras.	#481CA7
88	Etiqueta 88	Clasificador para documentos del área de Operaciones.	#48F0D8
89	Etiqueta 89	Clasificador para documentos del área de Ventas.	#49C509
90	Etiqueta 90	Clasificador para documentos del área de Compras.	#4A993A
91	Etiqueta 91	Clasificador para documentos del área de Talento Humano.	#4B6D6B
92	Etiqueta 92	Clasificador para documentos del área de Supply Chain.	#4C419C
93	Etiqueta 93	Clasificador para documentos del área de Tesorería.	#4D15CD
94	Etiqueta 94	Clasificador para documentos del área de Compras.	#4DE9FE
95	Etiqueta 95	Clasificador para documentos del área de Jurídica.	#4EBE2F
96	Etiqueta 96	Clasificador para documentos del área de Compras.	#4F9260
97	Etiqueta 97	Clasificador para documentos del área de Jurídica.	#506691
98	Etiqueta 98	Clasificador para documentos del área de Atención al Cliente.	#513AC2
99	Etiqueta 99	Clasificador para documentos del área de Talento Humano.	#520EF3
100	Etiqueta 100	Clasificador para documentos del área de TI.	#52E324
\.


--
-- TOC entry 3682 (class 0 OID 49453)
-- Dependencies: 243
-- Data for Name: versions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.versions (id, document_id, version_number, file_uri, notes, created_at) FROM stdin;
1	1	1	minio://docs/001/1_v1.pdf	Versión inicial cargada por Olivia Maldonado.	2025-08-15 09:32:00
2	2	1	minio://docs/002/2_v1.pdf	Versión inicial cargada por Emilio Franco.	2025-08-15 09:33:00
3	3	1	minio://docs/003/3_v1.pdf	Versión inicial cargada por Gael Cifuentes.	2025-08-15 09:34:00
4	4	1	minio://docs/004/4_v1.pdf	Versión inicial cargada por Hugo Rubio.	2025-08-15 09:35:00
5	5	1	minio://docs/005/5_v1.pdf	Versión inicial cargada por Elena Tovar.	2025-08-15 09:36:00
6	6	1	minio://docs/006/6_v1.pdf	Versión inicial cargada por Elisa Zapata.	2025-08-15 09:37:00
7	7	1	minio://docs/007/7_v1.pdf	Versión inicial cargada por Alicia Maldonado.	2025-08-15 09:38:00
8	8	1	minio://docs/008/8_v1.pdf	Versión inicial cargada por Gael Cardona.	2025-08-15 09:39:00
9	9	1	minio://docs/009/9_v1.pdf	Versión inicial cargada por Rafael Vélez.	2025-08-15 09:40:00
10	10	1	minio://docs/010/10_v1.pdf	Versión inicial cargada por Elena Palacios.	2025-08-15 09:41:00
11	11	1	minio://docs/011/11_v1.pdf	Versión inicial cargada por Mateo Camacho.	2025-08-15 09:42:00
12	12	1	minio://docs/012/12_v1.pdf	Versión inicial cargada por Renata Téllez.	2025-08-15 09:43:00
13	13	1	minio://docs/013/13_v1.pdf	Versión inicial cargada por Rafael Benítez.	2025-08-15 09:44:00
14	14	1	minio://docs/014/14_v1.pdf	Versión inicial cargada por Iker Rincón.	2025-08-15 09:45:00
15	15	1	minio://docs/015/15_v1.pdf	Versión inicial cargada por Iker Cardona.	2025-08-15 09:46:00
16	16	1	minio://docs/016/16_v1.pdf	Versión inicial cargada por Antonia Forero.	2025-08-15 09:47:00
17	17	1	minio://docs/017/17_v1.pdf	Versión inicial cargada por Nicolás Aristizábal.	2025-08-15 09:48:00
18	18	1	minio://docs/018/18_v1.pdf	Versión inicial cargada por Iván Jaramillo.	2025-08-15 09:49:00
19	19	1	minio://docs/019/19_v1.pdf	Versión inicial cargada por Mateo Téllez.	2025-08-15 09:50:00
20	20	1	minio://docs/020/20_v1.pdf	Versión inicial cargada por Hugo Franco.	2025-08-15 09:51:00
21	21	1	minio://docs/021/21_v1.pdf	Versión inicial cargada por Pablo Delgado.	2025-08-15 09:52:00
22	22	1	minio://docs/022/22_v1.pdf	Versión inicial cargada por Sara Franco.	2025-08-15 09:53:00
23	23	1	minio://docs/023/23_v1.pdf	Versión inicial cargada por Romina Quintero.	2025-08-15 09:54:00
24	24	1	minio://docs/024/24_v1.pdf	Versión inicial cargada por Olivia Restrepo.	2025-08-15 09:55:00
25	25	1	minio://docs/025/25_v1.pdf	Versión inicial cargada por Alicia Naranjo.	2025-08-15 09:56:00
26	26	1	minio://docs/026/26_v1.pdf	Versión inicial cargada por Emilio Téllez.	2025-08-15 09:57:00
27	27	1	minio://docs/027/27_v1.pdf	Versión inicial cargada por Romina Palacios.	2025-08-15 09:58:00
28	28	1	minio://docs/028/28_v1.pdf	Versión inicial cargada por Elena Serrano.	2025-08-15 09:59:00
29	29	1	minio://docs/029/29_v1.pdf	Versión inicial cargada por Antonia Jaramillo.	2025-08-15 10:00:00
30	30	1	minio://docs/030/30_v1.pdf	Versión inicial cargada por Olivia Tovar.	2025-08-15 10:01:00
31	31	1	minio://docs/031/31_v1.pdf	Versión inicial cargada por Marina Naranjo.	2025-08-15 10:02:00
32	32	1	minio://docs/032/32_v1.pdf	Versión inicial cargada por Alberto Patiño.	2025-08-15 10:03:00
33	33	1	minio://docs/033/33_v1.pdf	Versión inicial cargada por Bruno Tovar.	2025-08-15 10:04:00
34	34	1	minio://docs/034/34_v1.pdf	Versión inicial cargada por Iván Zambrano.	2025-08-15 10:05:00
35	35	1	minio://docs/035/35_v1.pdf	Versión inicial cargada por Álvaro Palacios.	2025-08-15 10:06:00
36	36	1	minio://docs/036/36_v1.pdf	Versión inicial cargada por Alicia Restrepo.	2025-08-15 10:07:00
37	37	1	minio://docs/037/37_v1.pdf	Versión inicial cargada por Pilar Tovar.	2025-08-15 10:08:00
38	38	1	minio://docs/038/38_v1.pdf	Versión inicial cargada por Valeria Bermúdez.	2025-08-15 10:09:00
39	39	1	minio://docs/039/39_v1.pdf	Versión inicial cargada por Oscar Pardo.	2025-08-15 10:10:00
40	40	1	minio://docs/040/40_v1.pdf	Versión inicial cargada por Rafael Vélez.	2025-08-15 10:11:00
41	41	1	minio://docs/041/41_v1.pdf	Versión inicial cargada por Pilar Téllez.	2025-08-15 10:12:00
42	42	1	minio://docs/042/42_v1.pdf	Versión inicial cargada por Renata Camacho.	2025-08-15 10:13:00
43	43	1	minio://docs/043/43_v1.pdf	Versión inicial cargada por Mateo Mejía.	2025-08-15 10:14:00
44	44	1	minio://docs/044/44_v1.pdf	Versión inicial cargada por Héctor Bedoya.	2025-08-15 10:15:00
45	45	1	minio://docs/045/45_v1.pdf	Versión inicial cargada por Bruno Maldonado.	2025-08-15 10:16:00
46	46	1	minio://docs/046/46_v1.pdf	Versión inicial cargada por Claudia Rincón.	2025-08-15 10:17:00
47	47	1	minio://docs/047/47_v1.pdf	Versión inicial cargada por Oscar Téllez.	2025-08-15 10:18:00
48	48	1	minio://docs/048/48_v1.pdf	Versión inicial cargada por Mónica Prada.	2025-08-15 10:19:00
49	49	1	minio://docs/049/49_v1.pdf	Versión inicial cargada por Iván Camacho.	2025-08-15 10:20:00
50	50	1	minio://docs/050/50_v1.pdf	Versión inicial cargada por Alicia Quirós.	2025-08-15 10:21:00
51	51	1	minio://docs/051/51_v1.pdf	Versión inicial cargada por Emilio Serrano.	2025-08-15 10:22:00
52	52	1	minio://docs/052/52_v1.pdf	Versión inicial cargada por Valeria Aristizábal.	2025-08-15 10:23:00
53	53	1	minio://docs/053/53_v1.pdf	Versión inicial cargada por Romina Quirós.	2025-08-15 10:24:00
54	54	1	minio://docs/054/54_v1.pdf	Versión inicial cargada por Emilio Camacho.	2025-08-15 10:25:00
55	55	1	minio://docs/055/55_v1.pdf	Versión inicial cargada por Álvaro Camacho.	2025-08-15 10:26:00
56	56	1	minio://docs/056/56_v1.pdf	Versión inicial cargada por Mateo Zambrano.	2025-08-15 10:27:00
57	57	1	minio://docs/057/57_v1.pdf	Versión inicial cargada por Elisa Tovar.	2025-08-15 10:28:00
58	58	1	minio://docs/058/58_v1.pdf	Versión inicial cargada por Pablo Rincón.	2025-08-15 10:29:00
59	59	1	minio://docs/059/59_v1.pdf	Versión inicial cargada por Pablo Tovar.	2025-08-15 10:30:00
60	60	1	minio://docs/060/60_v1.pdf	Versión inicial cargada por Claudia Delgado.	2025-08-15 10:31:00
61	61	1	minio://docs/061/61_v1.pdf	Versión inicial cargada por Sara Restrepo.	2025-08-15 10:32:00
62	62	1	minio://docs/062/62_v1.pdf	Versión inicial cargada por Oscar Zambrano.	2025-08-15 10:33:00
63	63	1	minio://docs/063/63_v1.pdf	Versión inicial cargada por Alicia Aristizábal.	2025-08-15 10:34:00
64	64	1	minio://docs/064/64_v1.pdf	Versión inicial cargada por Romina Quirós.	2025-08-15 10:35:00
65	65	1	minio://docs/065/65_v1.pdf	Versión inicial cargada por Elena Benítez.	2025-08-15 10:36:00
66	66	1	minio://docs/066/66_v1.pdf	Versión inicial cargada por Sara Peña.	2025-08-15 10:37:00
67	67	1	minio://docs/067/67_v1.pdf	Versión inicial cargada por Héctor Patiño.	2025-08-15 10:38:00
68	68	1	minio://docs/068/68_v1.pdf	Versión inicial cargada por Claudia Aristizábal.	2025-08-15 10:39:00
69	69	1	minio://docs/069/69_v1.pdf	Versión inicial cargada por Pablo Restrepo.	2025-08-15 10:40:00
70	70	1	minio://docs/070/70_v1.pdf	Versión inicial cargada por Claudia Zambrano.	2025-08-15 10:41:00
71	71	1	minio://docs/071/71_v1.pdf	Versión inicial cargada por Mónica Quirós.	2025-08-15 10:42:00
72	72	1	minio://docs/072/72_v1.pdf	Versión inicial cargada por Sara Cardona.	2025-08-15 10:43:00
73	73	1	minio://docs/073/73_v1.pdf	Versión inicial cargada por Claudia Quirós.	2025-08-15 10:44:00
74	74	1	minio://docs/074/74_v1.pdf	Versión inicial cargada por Martina Pardo.	2025-08-15 10:45:00
75	75	1	minio://docs/075/75_v1.pdf	Versión inicial cargada por Elisa Delgado.	2025-08-15 10:46:00
76	76	1	minio://docs/076/76_v1.pdf	Versión inicial cargada por Renata Pardo.	2025-08-15 10:47:00
77	77	1	minio://docs/077/77_v1.pdf	Versión inicial cargada por Romina Zambrano.	2025-08-15 10:48:00
78	78	1	minio://docs/078/78_v1.pdf	Versión inicial cargada por Tomás Téllez.	2025-08-15 10:49:00
79	79	1	minio://docs/079/79_v1.pdf	Versión inicial cargada por Bruno Rubio.	2025-08-15 10:50:00
80	80	1	minio://docs/080/80_v1.pdf	Versión inicial cargada por Alicia Camacho.	2025-08-15 10:51:00
81	81	1	minio://docs/081/81_v1.pdf	Versión inicial cargada por Mónica Camacho.	2025-08-15 10:52:00
82	82	1	minio://docs/082/82_v1.pdf	Versión inicial cargada por Olivia Pardo.	2025-08-15 10:53:00
83	83	1	minio://docs/083/83_v1.pdf	Versión inicial cargada por Álvaro Jaramillo.	2025-08-15 10:54:00
84	84	1	minio://docs/084/84_v1.pdf	Versión inicial cargada por Alicia Quintero.	2025-08-15 10:55:00
85	85	1	minio://docs/085/85_v1.pdf	Versión inicial cargada por Marina Prada.	2025-08-15 10:56:00
86	86	1	minio://docs/086/86_v1.pdf	Versión inicial cargada por Elena Rincón.	2025-08-15 10:57:00
87	87	1	minio://docs/087/87_v1.pdf	Versión inicial cargada por Renata Camacho.	2025-08-15 10:58:00
88	88	1	minio://docs/088/88_v1.pdf	Versión inicial cargada por Pablo Tovar.	2025-08-15 10:59:00
89	89	1	minio://docs/089/89_v1.pdf	Versión inicial cargada por Gael Tovar.	2025-08-15 11:00:00
90	90	1	minio://docs/090/90_v1.pdf	Versión inicial cargada por Iván Téllez.	2025-08-15 11:01:00
91	91	1	minio://docs/091/91_v1.pdf	Versión inicial cargada por Mónica Naranjo.	2025-08-15 11:02:00
92	92	1	minio://docs/092/92_v1.pdf	Versión inicial cargada por Rafael Cardona.	2025-08-15 11:03:00
93	93	1	minio://docs/093/93_v1.pdf	Versión inicial cargada por Olivia Maldonado.	2025-08-15 11:04:00
94	94	1	minio://docs/094/94_v1.pdf	Versión inicial cargada por Pilar Camacho.	2025-08-15 11:05:00
95	95	1	minio://docs/095/95_v1.pdf	Versión inicial cargada por Elisa Prada.	2025-08-15 11:06:00
96	96	1	minio://docs/096/96_v1.pdf	Versión inicial cargada por Mateo Quirós.	2025-08-15 11:07:00
97	97	1	minio://docs/097/97_v1.pdf	Versión inicial cargada por Marina Quintero.	2025-08-15 11:08:00
98	98	1	minio://docs/098/98_v1.pdf	Versión inicial cargada por Marina Bedoya.	2025-08-15 11:09:00
99	99	1	minio://docs/099/99_v1.pdf	Versión inicial cargada por Emilio Cardona.	2025-08-15 11:10:00
100	100	1	minio://docs/100/100_v1.pdf	Versión inicial cargada por Álvaro Rubio.	2025-08-15 11:11:00
\.


--
-- TOC entry 3683 (class 0 OID 49459)
-- Dependencies: 244
-- Data for Name: versions_audit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.versions_audit (id, versions_pk, action_versions, changed_at, changed_by, before_data, after_data) FROM stdin;
\.


--
-- TOC entry 3707 (class 0 OID 0)
-- Dependencies: 217
-- Name: approval_flows_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.approval_flows_audit_id_seq', 1, false);


--
-- TOC entry 3708 (class 0 OID 0)
-- Dependencies: 218
-- Name: approval_flows_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.approval_flows_id_seq', 1, false);


--
-- TOC entry 3709 (class 0 OID 0)
-- Dependencies: 221
-- Name: approval_steps_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.approval_steps_audit_id_seq', 1, false);


--
-- TOC entry 3710 (class 0 OID 0)
-- Dependencies: 222
-- Name: approval_steps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.approval_steps_id_seq', 1, false);


--
-- TOC entry 3711 (class 0 OID 0)
-- Dependencies: 225
-- Name: comments_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comments_audit_id_seq', 1, false);


--
-- TOC entry 3712 (class 0 OID 0)
-- Dependencies: 226
-- Name: comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comments_id_seq', 1, false);


--
-- TOC entry 3713 (class 0 OID 0)
-- Dependencies: 228
-- Name: document_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.document_types_id_seq', 1, false);


--
-- TOC entry 3714 (class 0 OID 0)
-- Dependencies: 231
-- Name: documents_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.documents_audit_id_seq', 1, false);


--
-- TOC entry 3715 (class 0 OID 0)
-- Dependencies: 232
-- Name: documents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.documents_id_seq', 1, false);


--
-- TOC entry 3716 (class 0 OID 0)
-- Dependencies: 237
-- Name: histories_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.histories_audit_id_seq', 1, false);


--
-- TOC entry 3717 (class 0 OID 0)
-- Dependencies: 238
-- Name: histories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.histories_id_seq', 1, false);


--
-- TOC entry 3718 (class 0 OID 0)
-- Dependencies: 240
-- Name: indices_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.indices_id_seq', 1, false);


--
-- TOC entry 3719 (class 0 OID 0)
-- Dependencies: 242
-- Name: tags_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tags_id_seq', 1, false);


--
-- TOC entry 3720 (class 0 OID 0)
-- Dependencies: 245
-- Name: versions_audit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.versions_audit_id_seq', 1, false);


--
-- TOC entry 3721 (class 0 OID 0)
-- Dependencies: 246
-- Name: versions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.versions_id_seq', 1, false);


--
-- TOC entry 3432 (class 2606 OID 49485)
-- Name: approval_flows_audit approval_flows_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.approval_flows_audit
    ADD CONSTRAINT approval_flows_audit_pkey PRIMARY KEY (id);


--
-- TOC entry 3430 (class 2606 OID 49487)
-- Name: approval_flows approval_flows_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.approval_flows
    ADD CONSTRAINT approval_flows_pkey PRIMARY KEY (id);


--
-- TOC entry 3436 (class 2606 OID 49489)
-- Name: approval_steps_audit approval_steps_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.approval_steps_audit
    ADD CONSTRAINT approval_steps_audit_pkey PRIMARY KEY (id);


--
-- TOC entry 3434 (class 2606 OID 49491)
-- Name: approval_steps approval_steps_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.approval_steps
    ADD CONSTRAINT approval_steps_pkey PRIMARY KEY (id);


--
-- TOC entry 3440 (class 2606 OID 49493)
-- Name: comments_audit comments_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments_audit
    ADD CONSTRAINT comments_audit_pkey PRIMARY KEY (id);


--
-- TOC entry 3438 (class 2606 OID 49495)
-- Name: comments comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_pkey PRIMARY KEY (id);


--
-- TOC entry 3442 (class 2606 OID 49497)
-- Name: document_types document_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.document_types
    ADD CONSTRAINT document_types_pkey PRIMARY KEY (id);


--
-- TOC entry 3446 (class 2606 OID 49499)
-- Name: documents_audit documents_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents_audit
    ADD CONSTRAINT documents_audit_pkey PRIMARY KEY (id);


--
-- TOC entry 3448 (class 2606 OID 49501)
-- Name: documents_indices documents_indices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents_indices
    ADD CONSTRAINT documents_indices_pkey PRIMARY KEY (document_id, index_id);


--
-- TOC entry 3444 (class 2606 OID 49503)
-- Name: documents documents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT documents_pkey PRIMARY KEY (id);


--
-- TOC entry 3450 (class 2606 OID 49505)
-- Name: documents_tags documents_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents_tags
    ADD CONSTRAINT documents_tags_pkey PRIMARY KEY (document_id, tag_id);


--
-- TOC entry 3456 (class 2606 OID 49507)
-- Name: histories_audit histories_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.histories_audit
    ADD CONSTRAINT histories_audit_pkey PRIMARY KEY (id);


--
-- TOC entry 3452 (class 2606 OID 49509)
-- Name: histories histories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.histories
    ADD CONSTRAINT histories_pkey PRIMARY KEY (id);


--
-- TOC entry 3454 (class 2606 OID 49511)
-- Name: histories histories_version_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.histories
    ADD CONSTRAINT histories_version_id_key UNIQUE (version_id);


--
-- TOC entry 3458 (class 2606 OID 49513)
-- Name: indices indices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.indices
    ADD CONSTRAINT indices_pkey PRIMARY KEY (id);


--
-- TOC entry 3460 (class 2606 OID 49515)
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- TOC entry 3464 (class 2606 OID 49517)
-- Name: versions_audit versions_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.versions_audit
    ADD CONSTRAINT versions_audit_pkey PRIMARY KEY (id);


--
-- TOC entry 3462 (class 2606 OID 49519)
-- Name: versions versions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.versions
    ADD CONSTRAINT versions_pkey PRIMARY KEY (id);


--
-- TOC entry 3475 (class 2620 OID 49520)
-- Name: approval_flows ad_approval_flows_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ad_approval_flows_audit AFTER DELETE ON public.approval_flows FOR EACH ROW EXECUTE FUNCTION public.fn_ad_approval_flows_audit();


--
-- TOC entry 3481 (class 2620 OID 49521)
-- Name: approval_steps ad_approval_steps_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ad_approval_steps_audit AFTER DELETE ON public.approval_steps FOR EACH ROW EXECUTE FUNCTION public.fn_ad_approval_steps_audit();


--
-- TOC entry 3487 (class 2620 OID 49522)
-- Name: comments ad_comments_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ad_comments_audit AFTER DELETE ON public.comments FOR EACH ROW EXECUTE FUNCTION public.fn_ad_comments_audit();


--
-- TOC entry 3493 (class 2620 OID 49523)
-- Name: documents ad_documents_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ad_documents_audit AFTER DELETE ON public.documents FOR EACH ROW EXECUTE FUNCTION public.fn_ad_documents_audit();


--
-- TOC entry 3499 (class 2620 OID 49524)
-- Name: histories ad_histories_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ad_histories_audit AFTER DELETE ON public.histories FOR EACH ROW EXECUTE FUNCTION public.fn_ad_histories_audit();


--
-- TOC entry 3505 (class 2620 OID 49525)
-- Name: versions ad_versions_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ad_versions_audit AFTER DELETE ON public.versions FOR EACH ROW EXECUTE FUNCTION public.fn_ad_versions_audit();


--
-- TOC entry 3476 (class 2620 OID 49526)
-- Name: approval_flows ai_approval_flows_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ai_approval_flows_audit AFTER INSERT ON public.approval_flows FOR EACH ROW EXECUTE FUNCTION public.fn_ai_approval_flows_audit();


--
-- TOC entry 3482 (class 2620 OID 49527)
-- Name: approval_steps ai_approval_steps_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ai_approval_steps_audit AFTER INSERT ON public.approval_steps FOR EACH ROW EXECUTE FUNCTION public.fn_ai_approval_steps_audit();


--
-- TOC entry 3488 (class 2620 OID 49528)
-- Name: comments ai_comments_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ai_comments_audit AFTER INSERT ON public.comments FOR EACH ROW EXECUTE FUNCTION public.fn_ai_comments_audit();


--
-- TOC entry 3494 (class 2620 OID 49529)
-- Name: documents ai_documents_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ai_documents_audit AFTER INSERT ON public.documents FOR EACH ROW EXECUTE FUNCTION public.fn_ai_documents_audit();


--
-- TOC entry 3500 (class 2620 OID 49530)
-- Name: histories ai_histories_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ai_histories_audit AFTER INSERT ON public.histories FOR EACH ROW EXECUTE FUNCTION public.fn_ai_histories_audit();


--
-- TOC entry 3506 (class 2620 OID 49531)
-- Name: versions ai_versions_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER ai_versions_audit AFTER INSERT ON public.versions FOR EACH ROW EXECUTE FUNCTION public.fn_ai_versions_audit();


--
-- TOC entry 3477 (class 2620 OID 49532)
-- Name: approval_flows au_approval_flows_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER au_approval_flows_audit AFTER UPDATE ON public.approval_flows FOR EACH ROW EXECUTE FUNCTION public.fn_au_approval_flows_audit();


--
-- TOC entry 3483 (class 2620 OID 49533)
-- Name: approval_steps au_approval_steps_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER au_approval_steps_audit AFTER UPDATE ON public.approval_steps FOR EACH ROW EXECUTE FUNCTION public.fn_au_approval_steps_audit();


--
-- TOC entry 3489 (class 2620 OID 49534)
-- Name: comments au_comments_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER au_comments_audit AFTER UPDATE ON public.comments FOR EACH ROW EXECUTE FUNCTION public.fn_au_comments_audit();


--
-- TOC entry 3495 (class 2620 OID 49535)
-- Name: documents au_documents_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER au_documents_audit AFTER UPDATE ON public.documents FOR EACH ROW EXECUTE FUNCTION public.fn_au_documents_audit();


--
-- TOC entry 3501 (class 2620 OID 49536)
-- Name: histories au_histories_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER au_histories_audit AFTER UPDATE ON public.histories FOR EACH ROW EXECUTE FUNCTION public.fn_au_histories_audit();


--
-- TOC entry 3507 (class 2620 OID 49537)
-- Name: versions au_versions_audit; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER au_versions_audit AFTER UPDATE ON public.versions FOR EACH ROW EXECUTE FUNCTION public.fn_au_versions_audit();


--
-- TOC entry 3478 (class 2620 OID 49538)
-- Name: approval_flows_audit bid_approval_flows_audit_block_delete; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bid_approval_flows_audit_block_delete BEFORE DELETE ON public.approval_flows_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_delete_approval_flows_audit();


--
-- TOC entry 3484 (class 2620 OID 49539)
-- Name: approval_steps_audit bid_approval_steps_audit_block_delete; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bid_approval_steps_audit_block_delete BEFORE DELETE ON public.approval_steps_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_delete_approval_steps_audit();


--
-- TOC entry 3490 (class 2620 OID 49540)
-- Name: comments_audit bid_comments_audit_block_delete; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bid_comments_audit_block_delete BEFORE DELETE ON public.comments_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_delete_comments_audit();


--
-- TOC entry 3496 (class 2620 OID 49541)
-- Name: documents_audit bid_documents_audit_block_delete; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bid_documents_audit_block_delete BEFORE DELETE ON public.documents_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_delete_documents_audit();


--
-- TOC entry 3502 (class 2620 OID 49542)
-- Name: histories_audit bid_histories_audit_block_delete; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bid_histories_audit_block_delete BEFORE DELETE ON public.histories_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_delete_histories_audit();


--
-- TOC entry 3508 (class 2620 OID 49543)
-- Name: versions_audit bid_versions_audit_block_delete; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bid_versions_audit_block_delete BEFORE DELETE ON public.versions_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_delete_versions_audit();


--
-- TOC entry 3479 (class 2620 OID 49544)
-- Name: approval_flows_audit bii_approval_flows_audit_guard_insert; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bii_approval_flows_audit_guard_insert BEFORE INSERT ON public.approval_flows_audit FOR EACH ROW EXECUTE FUNCTION public.fn_guard_insert_approval_flows_audit();


--
-- TOC entry 3485 (class 2620 OID 49545)
-- Name: approval_steps_audit bii_approval_steps_audit_guard_insert; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bii_approval_steps_audit_guard_insert BEFORE INSERT ON public.approval_steps_audit FOR EACH ROW EXECUTE FUNCTION public.fn_guard_insert_approval_steps_audit();


--
-- TOC entry 3491 (class 2620 OID 49546)
-- Name: comments_audit bii_comments_audit_guard_insert; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bii_comments_audit_guard_insert BEFORE INSERT ON public.comments_audit FOR EACH ROW EXECUTE FUNCTION public.fn_guard_insert_comments_audit();


--
-- TOC entry 3497 (class 2620 OID 49547)
-- Name: documents_audit bii_documents_audit_guard_insert; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bii_documents_audit_guard_insert BEFORE INSERT ON public.documents_audit FOR EACH ROW EXECUTE FUNCTION public.fn_guard_insert_documents_audit();


--
-- TOC entry 3503 (class 2620 OID 49548)
-- Name: histories_audit bii_histories_audit_guard_insert; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bii_histories_audit_guard_insert BEFORE INSERT ON public.histories_audit FOR EACH ROW EXECUTE FUNCTION public.fn_guard_insert_histories_audit();


--
-- TOC entry 3509 (class 2620 OID 49549)
-- Name: versions_audit bii_versions_audit_guard_insert; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER bii_versions_audit_guard_insert BEFORE INSERT ON public.versions_audit FOR EACH ROW EXECUTE FUNCTION public.fn_guard_insert_versions_audit();


--
-- TOC entry 3480 (class 2620 OID 49550)
-- Name: approval_flows_audit biu_approval_flows_audit_block_update; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER biu_approval_flows_audit_block_update BEFORE UPDATE ON public.approval_flows_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_update_approval_flows_audit();


--
-- TOC entry 3486 (class 2620 OID 49551)
-- Name: approval_steps_audit biu_approval_steps_audit_block_update; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER biu_approval_steps_audit_block_update BEFORE UPDATE ON public.approval_steps_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_update_approval_steps_audit();


--
-- TOC entry 3492 (class 2620 OID 49552)
-- Name: comments_audit biu_comments_audit_block_update; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER biu_comments_audit_block_update BEFORE UPDATE ON public.comments_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_update_comments_audit();


--
-- TOC entry 3498 (class 2620 OID 49553)
-- Name: documents_audit biu_documents_audit_block_update; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER biu_documents_audit_block_update BEFORE UPDATE ON public.documents_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_update_documents_audit();


--
-- TOC entry 3504 (class 2620 OID 49554)
-- Name: histories_audit biu_histories_audit_block_update; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER biu_histories_audit_block_update BEFORE UPDATE ON public.histories_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_update_histories_audit();


--
-- TOC entry 3510 (class 2620 OID 49555)
-- Name: versions_audit biu_versions_audit_block_update; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER biu_versions_audit_block_update BEFORE UPDATE ON public.versions_audit FOR EACH ROW EXECUTE FUNCTION public.fn_block_update_versions_audit();


--
-- TOC entry 3465 (class 2606 OID 49556)
-- Name: approval_steps approval_steps_document_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.approval_steps
    ADD CONSTRAINT approval_steps_document_id_fkey FOREIGN KEY (document_id) REFERENCES public.documents(id);


--
-- TOC entry 3466 (class 2606 OID 49561)
-- Name: comments comments_document_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_document_id_fkey FOREIGN KEY (document_id) REFERENCES public.documents(id);


--
-- TOC entry 3467 (class 2606 OID 49566)
-- Name: documents documents_approval_flow_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT documents_approval_flow_id_fkey FOREIGN KEY (approval_flow_id) REFERENCES public.approval_flows(id);


--
-- TOC entry 3468 (class 2606 OID 49571)
-- Name: documents documents_document_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents
    ADD CONSTRAINT documents_document_type_id_fkey FOREIGN KEY (document_type_id) REFERENCES public.document_types(id);


--
-- TOC entry 3469 (class 2606 OID 49576)
-- Name: documents_indices documents_indices_document_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents_indices
    ADD CONSTRAINT documents_indices_document_id_fkey FOREIGN KEY (document_id) REFERENCES public.documents(id);


--
-- TOC entry 3470 (class 2606 OID 49581)
-- Name: documents_indices documents_indices_index_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents_indices
    ADD CONSTRAINT documents_indices_index_id_fkey FOREIGN KEY (index_id) REFERENCES public.indices(id);


--
-- TOC entry 3471 (class 2606 OID 49586)
-- Name: documents_tags documents_tags_document_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents_tags
    ADD CONSTRAINT documents_tags_document_id_fkey FOREIGN KEY (document_id) REFERENCES public.documents(id);


--
-- TOC entry 3472 (class 2606 OID 49591)
-- Name: documents_tags documents_tags_tag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.documents_tags
    ADD CONSTRAINT documents_tags_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES public.tags(id);


--
-- TOC entry 3473 (class 2606 OID 49596)
-- Name: histories histories_version_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.histories
    ADD CONSTRAINT histories_version_id_fkey FOREIGN KEY (version_id) REFERENCES public.versions(id);


--
-- TOC entry 3474 (class 2606 OID 49601)
-- Name: versions versions_document_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.versions
    ADD CONSTRAINT versions_document_id_fkey FOREIGN KEY (document_id) REFERENCES public.documents(id);


-- Completed on 2025-10-15 12:55:34

--
-- PostgreSQL database dump complete
--

\unrestrict xd2z9diZbgzvlYPVdRssCodQavn2gP6aXNxAPkDT4E4aeeu2DIagwkyQn4LpYm4

