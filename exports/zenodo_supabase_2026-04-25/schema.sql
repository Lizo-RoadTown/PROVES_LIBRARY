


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


CREATE SCHEMA IF NOT EXISTS "neon_auth";


ALTER SCHEMA "neon_auth" OWNER TO "postgres";


CREATE SCHEMA IF NOT EXISTS "pgrst";


ALTER SCHEMA "pgrst" OWNER TO "postgres";


COMMENT ON SCHEMA "public" IS 'standard public schema';



CREATE EXTENSION IF NOT EXISTS "pg_graphql" WITH SCHEMA "graphql";






CREATE EXTENSION IF NOT EXISTS "pg_stat_statements" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "pgcrypto" WITH SCHEMA "extensions";






CREATE EXTENSION IF NOT EXISTS "supabase_vault" WITH SCHEMA "vault";






CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA "public";






CREATE TYPE "public"."agent_capability_type" AS ENUM (
    'prompt_update',
    'threshold_change',
    'method_improvement',
    'tool_configuration',
    'ontology_expansion',
    'validation_rule'
);


ALTER TYPE "public"."agent_capability_type" OWNER TO "postgres";


CREATE TYPE "public"."attachment_provider" AS ENUM (
    'github',
    'google_drive',
    'discord',
    'notion',
    'url',
    'local_file'
);


ALTER TYPE "public"."attachment_provider" OWNER TO "postgres";


CREATE TYPE "public"."attachment_resource_type" AS ENUM (
    'repo',
    'folder',
    'file',
    'channel',
    'thread',
    'issue',
    'doc',
    'page',
    'url'
);


ALTER TYPE "public"."attachment_resource_type" OWNER TO "postgres";


CREATE TYPE "public"."author_intent" AS ENUM (
    'explain',
    'instruct',
    'justify',
    'explore',
    'comply',
    'persuade',
    'remember',
    'unknown'
);


ALTER TYPE "public"."author_intent" OWNER TO "postgres";


COMMENT ON TYPE "public"."author_intent" IS 'Why this was written (helps catch pedagogical/authorship issues)';



CREATE TYPE "public"."candidate_status" AS ENUM (
    'pending',
    'accepted',
    'rejected',
    'merged',
    'needs_context',
    'flagged'
);


ALTER TYPE "public"."candidate_status" OWNER TO "postgres";


COMMENT ON TYPE "public"."candidate_status" IS 'Status of extraction: pending (new), accepted (approved), rejected (denied), flagged (needs review), needs_context (awaiting more info), merged (combined with another)';



CREATE TYPE "public"."candidate_type" AS ENUM (
    'component',
    'port',
    'command',
    'telemetry',
    'event',
    'parameter',
    'data_type',
    'dependency',
    'connection',
    'inheritance'
);


ALTER TYPE "public"."candidate_type" OWNER TO "postgres";


CREATE TYPE "public"."confidence_level" AS ENUM (
    'low',
    'medium',
    'high'
);


ALTER TYPE "public"."confidence_level" OWNER TO "postgres";


CREATE TYPE "public"."contact_mode" AS ENUM (
    'direct',
    'mediated',
    'effect_only',
    'derived'
);


ALTER TYPE "public"."contact_mode" OWNER TO "postgres";


COMMENT ON TYPE "public"."contact_mode" IS 'How the observer touched reality (or didn''t)';



CREATE TYPE "public"."crawl_status" AS ENUM (
    'pending',
    'crawling',
    'completed',
    'failed',
    'paused'
);


ALTER TYPE "public"."crawl_status" OWNER TO "postgres";


CREATE TYPE "public"."decider_type" AS ENUM (
    'human',
    'validator_agent',
    'consensus',
    'rule_based'
);


ALTER TYPE "public"."decider_type" OWNER TO "postgres";


CREATE TYPE "public"."domain_type" AS ENUM (
    'software',
    'build',
    'ops',
    'systems',
    'testing'
);


ALTER TYPE "public"."domain_type" OWNER TO "postgres";


CREATE TYPE "public"."ecosystem_type" AS ENUM (
    'fprime',
    'proveskit',
    'pysquared',
    'cubesat_general',
    'external'
);


ALTER TYPE "public"."ecosystem_type" OWNER TO "postgres";


CREATE TYPE "public"."edge_type" AS ENUM (
    'depends_on',
    'provides',
    'conflicts_with',
    'implements',
    'contains',
    'references',
    'equivalent_to',
    'mitigates',
    'causes',
    'measured_by'
);


ALTER TYPE "public"."edge_type" OWNER TO "postgres";


CREATE TYPE "public"."entity_type" AS ENUM (
    'repository',
    'artifact',
    'component',
    'interface',
    'constraint',
    'metric',
    'procedure',
    'failure_mode',
    'dependency',
    'connection',
    'port',
    'event',
    'telemetry',
    'data_type',
    'parameter',
    'command'
);


ALTER TYPE "public"."entity_type" OWNER TO "postgres";


CREATE TYPE "public"."entry_type" AS ENUM (
    'pattern',
    'failure',
    'component',
    'config',
    'test',
    'integration',
    'ops'
);


ALTER TYPE "public"."entry_type" OWNER TO "postgres";


CREATE TYPE "public"."evidence_source_type" AS ENUM (
    'collective',
    'notebook'
);


ALTER TYPE "public"."evidence_source_type" OWNER TO "postgres";


CREATE TYPE "public"."evidence_type" AS ENUM (
    'explicit_requirement',
    'safety_constraint',
    'performance_constraint',
    'feature_description',
    'interface_specification',
    'behavioral_contract',
    'example_usage',
    'design_rationale',
    'dependency_declaration',
    'configuration_parameter',
    'inferred'
);


ALTER TYPE "public"."evidence_type" OWNER TO "postgres";


COMMENT ON TYPE "public"."evidence_type" IS 'Semantic classification of evidence for GNN training and criticality analysis.
Types capture WHAT the evidence says (content) rather than HOW it appears (format).

Categories:
- explicit_requirement: SHALL/MUST statements, formal requirements
- safety_constraint: Safety-critical requirements, failure modes, inhibit schemes
- performance_constraint: Timing (within Xms), resources, throughput limits
- feature_description: Functional capabilities, what the system does
- interface_specification: Port contracts, APIs, protocols, picolock specs
- behavioral_contract: State machines, event sequences, operational modes
- example_usage: Code examples, usage patterns, how-to guides
- design_rationale: Why decisions made, trade-offs, architectural choices
- dependency_declaration: Explicit "depends on", "requires", "uses" statements
- configuration_parameter: Settings, modes, tunable parameters
- inferred: Derived from context, not explicitly stated';



CREATE TYPE "public"."extraction_method" AS ENUM (
    'pattern',
    'llm',
    'hybrid',
    'manual'
);


ALTER TYPE "public"."extraction_method" OWNER TO "postgres";


CREATE TYPE "public"."finding_status" AS ENUM (
    'raw',
    'validated',
    'promoted',
    'rejected',
    'duplicate'
);


ALTER TYPE "public"."finding_status" OWNER TO "postgres";


CREATE TYPE "public"."finding_type" AS ENUM (
    'fact',
    'constraint',
    'config',
    'warning',
    'procedure',
    'equivalence',
    'dependency_candidate'
);


ALTER TYPE "public"."finding_type" OWNER TO "postgres";


CREATE TYPE "public"."loss_mode" AS ENUM (
    'embodiment_loss',
    'practice_decay',
    'context_collapse',
    'relational_fragmentation',
    'drift',
    'authorship_loss',
    'pedagogical_distortion',
    'model_overreach',
    'proxy_replacement'
);


ALTER TYPE "public"."loss_mode" OWNER TO "postgres";


COMMENT ON TYPE "public"."loss_mode" IS 'Specific knowledge loss failure modes';



CREATE TYPE "public"."pattern_storage" AS ENUM (
    'internalized',
    'externalized',
    'mixed',
    'unknown'
);


ALTER TYPE "public"."pattern_storage" OWNER TO "postgres";


COMMENT ON TYPE "public"."pattern_storage" IS 'Where accumulated historical patterns live (internalized in body/nervous system vs externalized in symbols/records)';



CREATE TYPE "public"."proposal_status" AS ENUM (
    'pending',
    'approved',
    'rejected',
    'auto_approved',
    'implemented',
    'reverted'
);


ALTER TYPE "public"."proposal_status" OWNER TO "postgres";


CREATE TYPE "public"."quality_tier" AS ENUM (
    'high',
    'medium',
    'low',
    'draft'
);


ALTER TYPE "public"."quality_tier" OWNER TO "postgres";


CREATE TYPE "public"."rejection_category" AS ENUM (
    'evidence_insufficient',
    'evidence_misquoted',
    'evidence_outdated',
    'evidence_irrelevant',
    'wrong_entity_type',
    'duplicate_entity',
    'partial_extraction',
    'hallucinated',
    'wrong_ecosystem',
    'wrong_frames',
    'confidence_too_high',
    'source_unreliable',
    'source_inaccessible',
    'other'
);


ALTER TYPE "public"."rejection_category" OWNER TO "postgres";


COMMENT ON TYPE "public"."rejection_category" IS 'Structured taxonomy for rejection reasons. Families: evidence_*, extraction_*, classification_*, source_*, other';



CREATE TYPE "public"."relationship_type" AS ENUM (
    'depends_on',
    'conflicts_with',
    'enables',
    'requires',
    'mitigates',
    'causes'
);


ALTER TYPE "public"."relationship_type" OWNER TO "postgres";


CREATE TYPE "public"."sequence_role" AS ENUM (
    'precondition',
    'step',
    'outcome',
    'postcondition',
    'none'
);


ALTER TYPE "public"."sequence_role" OWNER TO "postgres";


COMMENT ON TYPE "public"."sequence_role" IS 'Role in a sequence (for relational integrity tracking)';



CREATE TYPE "public"."sharing_status" AS ENUM (
    'private',
    'pending_review',
    'shared'
);


ALTER TYPE "public"."sharing_status" OWNER TO "postgres";


CREATE TYPE "public"."signal_type" AS ENUM (
    'text',
    'code',
    'spec',
    'comment',
    'example',
    'log',
    'telemetry',
    'diagram',
    'model',
    'table',
    'test',
    'conversation',
    'unknown'
);


ALTER TYPE "public"."signal_type" OWNER TO "postgres";


COMMENT ON TYPE "public"."signal_type" IS 'What kind of signal this is';



CREATE TYPE "public"."snapshot_status" AS ENUM (
    'captured',
    'parsed',
    'chunked',
    'embedded',
    'graphed',
    'scored'
);


ALTER TYPE "public"."snapshot_status" OWNER TO "postgres";


CREATE TYPE "public"."source_ecosystem" AS ENUM (
    'fprime',
    'proveskit',
    'pysquared',
    'cubesat_general',
    'unknown'
);


ALTER TYPE "public"."source_ecosystem" OWNER TO "postgres";


CREATE TYPE "public"."source_type" AS ENUM (
    'github_file',
    'github_directory',
    'docs_webpage',
    'local_file',
    'api_response',
    'manual_entry'
);


ALTER TYPE "public"."source_type" OWNER TO "postgres";


CREATE TYPE "public"."stage_status" AS ENUM (
    'pending',
    'in_progress',
    'completed',
    'failed',
    'skipped'
);


ALTER TYPE "public"."stage_status" OWNER TO "postgres";


CREATE TYPE "public"."suggestion_category" AS ENUM (
    'prompt_update',
    'ontology_change',
    'method_improvement',
    'evidence_type_refinement',
    'confidence_calibration'
);


ALTER TYPE "public"."suggestion_category" OWNER TO "postgres";


CREATE TYPE "public"."suggestion_confidence" AS ENUM (
    'low',
    'medium',
    'high'
);


ALTER TYPE "public"."suggestion_confidence" OWNER TO "postgres";


CREATE TYPE "public"."suggestion_status" AS ENUM (
    'pending',
    'approved',
    'rejected',
    'implemented',
    'needs_review'
);


ALTER TYPE "public"."suggestion_status" OWNER TO "postgres";


CREATE TYPE "public"."team_source_type" AS ENUM (
    'github_org',
    'github_repo',
    'notion_workspace',
    'notion_database',
    'gdrive_folder',
    'gdrive_shared_drive',
    'discord_server',
    'discord_channel',
    'url_list'
);


ALTER TYPE "public"."team_source_type" OWNER TO "postgres";


CREATE TYPE "public"."transferability" AS ENUM (
    'portable',
    'conditional',
    'local',
    'tacit_like',
    'unknown'
);


ALTER TYPE "public"."transferability" OWNER TO "postgres";


COMMENT ON TYPE "public"."transferability" IS 'How transferable knowledge is (risk proxy; NOT recordability)';



CREATE TYPE "public"."validation_decision_type" AS ENUM (
    'accept',
    'reject',
    'merge',
    'needs_more_evidence',
    'defer',
    'edit',
    'flag_for_review',
    'request_more_evidence'
);


ALTER TYPE "public"."validation_decision_type" OWNER TO "postgres";


COMMENT ON TYPE "public"."validation_decision_type" IS 'Type of decision: accept, reject, edit, merge, flag_for_review, request_more_evidence, needs_more_evidence, defer';



CREATE OR REPLACE FUNCTION "pgrst"."pre_config"() RETURNS "void"
    LANGUAGE "sql"
    AS $$
  SELECT
      set_config('pgrst.db_schemas', 'public', true)
    , set_config('pgrst.db_aggregates_enabled', 'true', true)
    , set_config('pgrst.db_anon_role', 'anonymous', true)
    , set_config('pgrst.jwt_role_claim_key', '.role', true)
$$;


ALTER FUNCTION "pgrst"."pre_config"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."activate_organization"("p_org_id" "uuid") RETURNS "jsonb"
    LANGUAGE "plpgsql" SECURITY DEFINER
    AS $$
DECLARE
    v_user_id UUID;
    v_org_name TEXT;
    v_role TEXT;
BEGIN
    v_user_id := auth.uid();

    IF v_user_id IS NULL THEN
        RETURN jsonb_build_object('success', false, 'error', 'Not authenticated');
    END IF;

    -- Check if user is a member of this organization
    SELECT om.role, o.name INTO v_role, v_org_name
    FROM organization_members om
    JOIN organizations o ON o.id = om.organization_id
    WHERE om.user_id = v_user_id
    AND om.organization_id = p_org_id
    AND o.is_active = true;

    IF v_role IS NULL THEN
        RETURN jsonb_build_object('success', false, 'error', 'Not a member of this organization');
    END IF;

    -- Update active_org_id in user_profiles
    UPDATE user_profiles
    SET active_org_id = p_org_id, updated_at = NOW()
    WHERE id = v_user_id;

    -- If no profile exists, create one
    IF NOT FOUND THEN
        INSERT INTO user_profiles (id, active_org_id)
        VALUES (v_user_id, p_org_id)
        ON CONFLICT (id) DO UPDATE SET active_org_id = p_org_id, updated_at = NOW();
    END IF;

    -- Also update is_primary_org in organization_members
    UPDATE organization_members SET is_primary_org = false WHERE user_id = v_user_id;
    UPDATE organization_members SET is_primary_org = true WHERE user_id = v_user_id AND organization_id = p_org_id;

    RETURN jsonb_build_object(
        'success', true,
        'org_id', p_org_id,
        'org_name', v_org_name,
        'role', v_role
    );
END;
$$;


ALTER FUNCTION "public"."activate_organization"("p_org_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."add_message"("p_conversation_id" "uuid", "p_role" "text", "p_content" "text") RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_message_id UUID;
BEGIN
    INSERT INTO messages (conversation_id, role, content)
    VALUES (p_conversation_id, p_role, p_content)
    RETURNING id INTO v_message_id;

    -- Update conversation timestamp
    UPDATE conversations
    SET updated_at = NOW()
    WHERE id = p_conversation_id;

    RETURN v_message_id;
END;
$$;


ALTER FUNCTION "public"."add_message"("p_conversation_id" "uuid", "p_role" "text", "p_content" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."add_standard_mapping"("p_entity_id" "uuid", "p_standard" "text", "p_standard_version" "text", "p_standard_key" "text", "p_standard_name" "text", "p_standard_constraints" "jsonb" DEFAULT NULL::"jsonb", "p_enriched_by" "text" DEFAULT 'auto_mapper'::"text", "p_enrichment_notes" "text" DEFAULT NULL::"text") RETURNS "uuid"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
  v_enrichment_id UUID;
BEGIN
  -- Validate entity exists and is current
  IF NOT EXISTS (
    SELECT 1 FROM core_entities
    WHERE id = p_entity_id AND is_current = TRUE
  ) THEN
    RAISE EXCEPTION 'Entity % not found or not current', p_entity_id;
  END IF;

  -- Check for duplicate mapping
  IF EXISTS (
    SELECT 1 FROM knowledge_enrichment
    WHERE primary_entity_id = p_entity_id
      AND enrichment_type = 'standard_mapping'
      AND standard = p_standard
      AND standard_key = p_standard_key
      AND standard_name = p_standard_name
  ) THEN
    RAISE EXCEPTION 'Standard mapping already exists for entity % to %.% (%)',
      p_entity_id, p_standard, p_standard_key, p_standard_name;
  END IF;

  -- Insert mapping
  INSERT INTO knowledge_enrichment (
    primary_entity_id,
    enrichment_type,
    standard,
    standard_version,
    standard_key,
    standard_name,
    standard_constraints,
    enriched_by,
    enrichment_notes
  ) VALUES (
    p_entity_id,
    'standard_mapping',
    p_standard,
    p_standard_version,
    p_standard_key,
    p_standard_name,
    p_standard_constraints,
    p_enriched_by,
    p_enrichment_notes
  ) RETURNING enrichment_id INTO v_enrichment_id;

  RETURN v_enrichment_id;
END;
$$;


ALTER FUNCTION "public"."add_standard_mapping"("p_entity_id" "uuid", "p_standard" "text", "p_standard_version" "text", "p_standard_key" "text", "p_standard_name" "text", "p_standard_constraints" "jsonb", "p_enriched_by" "text", "p_enrichment_notes" "text") OWNER TO "postgres";


COMMENT ON FUNCTION "public"."add_standard_mapping"("p_entity_id" "uuid", "p_standard" "text", "p_standard_version" "text", "p_standard_key" "text", "p_standard_name" "text", "p_standard_constraints" "jsonb", "p_enriched_by" "text", "p_enrichment_notes" "text") IS 'Add a standard mapping enrichment for a PROVES entity.

  Example usage:

  -- Map to XTCE Parameter
  SELECT add_standard_mapping(
    p_entity_id := ''123e4567-e89b-12d3-a456-426614174000'',
    p_standard := ''xtce'',
    p_standard_version := ''1.2'',
    p_standard_key := ''Parameter'',
    p_standard_name := ''EPS_BattV'',
    p_standard_constraints := ''{"namespace": "/PROVES/EPS", "container": "EPSTelemetryContainer"}'',
    p_enriched_by := ''xtce_exporter'',
    p_enrichment_notes := ''Mapped for YAMCS integration''
  );';



CREATE OR REPLACE FUNCTION "public"."approve_for_sharing"("p_extraction_id" "uuid", "p_notes" "text" DEFAULT NULL::"text") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_org_id UUID;
BEGIN
    -- Get the extraction's org
    SELECT source_organization_id INTO v_org_id
    FROM staging_extractions WHERE extraction_id = p_extraction_id;

    -- Verify user can approve for this org
    IF NOT EXISTS (
        SELECT 1 FROM organization_members
        WHERE organization_id = v_org_id
        AND user_id = auth.uid()
        AND role IN ('admin', 'lead', 'engineer')
    ) THEN
        RAISE EXCEPTION 'Not authorized to approve extractions for this organization';
    END IF;

    -- Update the extraction
    UPDATE staging_extractions
    SET sharing_status = 'shared',
        verified_by_user_id = auth.uid(),
        verified_at = NOW()
    WHERE extraction_id = p_extraction_id
    AND source_organization_id = v_org_id;

    RETURN FOUND;
END;
$$;


ALTER FUNCTION "public"."approve_for_sharing"("p_extraction_id" "uuid", "p_notes" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."attach_resource"("p_user_id" "uuid", "p_team_id" "uuid", "p_conversation_id" "uuid", "p_provider" "public"."attachment_provider", "p_resource_type" "public"."attachment_resource_type", "p_resource_id" "text", "p_resource_path" "text", "p_display_name" "text", "p_ref" "text" DEFAULT NULL::"text", "p_provider_metadata" "jsonb" DEFAULT NULL::"jsonb") RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_attachment_id UUID;
BEGIN
    INSERT INTO user_attachments (
        user_id,
        team_id,
        conversation_id,
        provider,
        resource_type,
        resource_id,
        resource_path,
        display_name,
        ref,
        provider_metadata,
        is_active
    ) VALUES (
        p_user_id,
        p_team_id,
        p_conversation_id,
        p_provider,
        p_resource_type,
        p_resource_id,
        p_resource_path,
        p_display_name,
        p_ref,
        p_provider_metadata,
        true
    )
    ON CONFLICT (user_id, conversation_id, provider, resource_id)
    DO UPDATE SET
        is_active = true,
        last_used_at = NOW(),
        ref = COALESCE(EXCLUDED.ref, user_attachments.ref),
        provider_metadata = COALESCE(EXCLUDED.provider_metadata, user_attachments.provider_metadata)
    RETURNING id INTO v_attachment_id;

    RETURN v_attachment_id;
END;
$$;


ALTER FUNCTION "public"."attach_resource"("p_user_id" "uuid", "p_team_id" "uuid", "p_conversation_id" "uuid", "p_provider" "public"."attachment_provider", "p_resource_type" "public"."attachment_resource_type", "p_resource_id" "text", "p_resource_path" "text", "p_display_name" "text", "p_ref" "text", "p_provider_metadata" "jsonb") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."auto_assign_extraction_org"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
            BEGIN
                -- This trigger was originally for auto-assigning organization 
                -- based on source_id, but that column no longer exists.
                -- Now we just pass through - organization should be set explicitly
                -- or via the agent.
                RETURN NEW;
            END;
            $$;


ALTER FUNCTION "public"."auto_assign_extraction_org"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."auto_resolve_relationships"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
  -- Try to resolve relationships that mention this entity's key
  UPDATE staging_relationships
  SET
    src_extraction_id = NEW.extraction_id,
    resolution_status = CASE
      WHEN dst_extraction_id IS NOT NULL THEN 'resolved'
      ELSE 'partially_resolved'
    END,
    resolution_attempts = resolution_attempts + 1,
    last_resolution_attempt = NOW(),
    updated_at = NOW()
  WHERE
    src_extraction_id IS NULL
    AND (
      src_text_ref ILIKE '%' || NEW.candidate_key || '%'
      OR NEW.candidate_key ILIKE '%' || src_text_ref || '%'
    );

  UPDATE staging_relationships
  SET
    dst_extraction_id = NEW.extraction_id,
    resolution_status = CASE
      WHEN src_extraction_id IS NOT NULL THEN 'resolved'
      ELSE 'partially_resolved'
    END,
    resolution_attempts = resolution_attempts + 1,
    last_resolution_attempt = NOW(),
    updated_at = NOW()
  WHERE
    dst_extraction_id IS NULL
    AND (
      dst_text_ref ILIKE '%' || NEW.candidate_key || '%'
      OR NEW.candidate_key ILIKE '%' || dst_text_ref || '%'
    );

  RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."auto_resolve_relationships"() OWNER TO "postgres";


COMMENT ON FUNCTION "public"."auto_resolve_relationships"() IS 'Automatically attempts to resolve staging_relationships when new extractions are added';



CREATE OR REPLACE FUNCTION "public"."auto_setup_new_user"() RETURNS "trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_first_org_id UUID;
BEGIN
    -- Create user profile
    INSERT INTO public.user_profiles (id, email, display_name, is_engineer, is_developer, is_researcher, is_admin)
    VALUES (
        NEW.id,
        NEW.email,
        COALESCE(NEW.raw_user_meta_data->>'full_name', NEW.raw_user_meta_data->>'name', split_part(NEW.email, '@', 1)),
        public.is_sandbox_mode(),
        public.is_sandbox_mode(),
        public.is_sandbox_mode(),
        public.is_sandbox_mode()
    )
    ON CONFLICT (id) DO UPDATE SET
        email = EXCLUDED.email,
        updated_at = NOW();

    -- In sandbox mode, add user to ALL organizations
    IF public.is_sandbox_mode() THEN
        INSERT INTO public.organization_members (organization_id, user_id, role, display_name)
        SELECT
            o.id,
            NEW.id,
            'admin',
            COALESCE(NEW.raw_user_meta_data->>'full_name', split_part(NEW.email, '@', 1))
        FROM public.organizations o
        WHERE o.is_active = true
        ON CONFLICT (organization_id, user_id) DO NOTHING;
    END IF;

    -- Set first org as active
    SELECT id INTO v_first_org_id
    FROM public.organizations
    WHERE is_active = true
    ORDER BY (slug = 'cal-poly-pomona') DESC, name
    LIMIT 1;

    IF v_first_org_id IS NOT NULL THEN
        UPDATE public.user_profiles SET active_org_id = v_first_org_id WHERE id = NEW.id;
        UPDATE public.organization_members SET is_primary_org = true
        WHERE user_id = NEW.id AND organization_id = v_first_org_id;
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."auto_setup_new_user"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."calculate_epistemic_risk"("p_extraction_id" "uuid") RETURNS numeric
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
  v_risk NUMERIC := 0.0;
  v_record RECORD;
BEGIN
  SELECT * INTO v_record
  FROM knowledge_epistemics
  WHERE extraction_id = p_extraction_id;

  IF NOT FOUND THEN
    RETURN 0.0;
  END IF;

  -- Pattern storage risk
  IF v_record.pattern_storage = 'internalized' THEN
    v_risk := v_risk + 0.3;
  END IF;

  -- Reenactment risk
  IF v_record.reenactment_required AND v_record.practice_interval IS NULL THEN
    v_risk := v_risk + 0.3;
  END IF;

  -- Transferability risk
  IF v_record.skill_transferability IN ('tacit_like', 'local') THEN
    v_risk := v_risk + 0.2;
  END IF;

  -- Staleness risk
  IF v_record.staleness_risk > 0.6 THEN
    v_risk := v_risk + 0.2;
  END IF;

  -- Loss mode count
  IF array_length(v_record.identified_loss_modes, 1) > 2 THEN
    v_risk := v_risk + 0.2;
  END IF;

  RETURN LEAST(v_risk, 1.0);
END;
$$;


ALTER FUNCTION "public"."calculate_epistemic_risk"("p_extraction_id" "uuid") OWNER TO "postgres";


COMMENT ON FUNCTION "public"."calculate_epistemic_risk"("p_extraction_id" "uuid") IS 'Calculates composite epistemic risk score (0.0-1.0) for an extraction';



CREATE OR REPLACE FUNCTION "public"."can_view_all_labs"("p_user_id" "uuid" DEFAULT NULL::"uuid") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN EXISTS (
        SELECT 1 FROM user_profiles
        WHERE id = COALESCE(p_user_id, auth.uid())
        AND (is_researcher = true OR is_admin = true)
    );
END;
$$;


ALTER FUNCTION "public"."can_view_all_labs"("p_user_id" "uuid") OWNER TO "postgres";


COMMENT ON FUNCTION "public"."can_view_all_labs"("p_user_id" "uuid") IS 'Check if user has researcher or admin capability for cross-lab access';



CREATE OR REPLACE FUNCTION "public"."check_auto_approve"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_trust_score NUMERIC(4,3);
    v_threshold NUMERIC(4,3);
    v_requires_review BOOLEAN;
BEGIN
    -- Only check new pending proposals
    IF NEW.status != 'pending' THEN
        RETURN NEW;
    END IF;

    -- Get capability settings
    SELECT trust_score, auto_approve_threshold, requires_review
    INTO v_trust_score, v_threshold, v_requires_review
    FROM agent_capabilities
    WHERE id = NEW.capability_id;

    -- Check if auto-approve conditions are met
    IF NOT v_requires_review AND v_trust_score >= v_threshold THEN
        NEW.status := 'auto_approved';
        NEW.auto_applied := TRUE;
        NEW.reviewed_at := NOW();
        NEW.review_notes := 'Auto-approved due to high trust score';
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."check_auto_approve"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."check_url_queue_empty"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
    pending_count INTEGER;
BEGIN
    -- Count pending URLs
    SELECT COUNT(*) INTO pending_count
    FROM urls_to_process
    WHERE status = 'pending';

    -- If queue is now empty (and wasn't before), notify
    IF pending_count = 0 AND OLD.status = 'pending' AND NEW.status != 'pending' THEN
        PERFORM pg_notify(
            'notion_queue_empty',
            json_build_object(
                'timestamp', NOW(),
                'message', 'URL queue is empty - time to run find_good_urls.py'
            )::text
        );
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."check_url_queue_empty"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."claim_next_crawl_job"() RETURNS TABLE("job_id" "uuid", "source_id" "uuid", "source_type" "public"."team_source_type", "source_config" "jsonb", "include_patterns" "text"[], "exclude_patterns" "text"[])
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_job_id UUID;
BEGIN
    -- Find and claim the highest priority pending job
    UPDATE crawl_jobs cj
    SET status = 'crawling',
        started_at = NOW()
    WHERE cj.id = (
        SELECT id FROM crawl_jobs
        WHERE status = 'pending'
        ORDER BY priority DESC, created_at ASC
        LIMIT 1
        FOR UPDATE SKIP LOCKED
    )
    RETURNING cj.id INTO v_job_id;

    IF v_job_id IS NULL THEN
        RETURN;
    END IF;

    -- Return job with source config
    RETURN QUERY
    SELECT
        cj.id,
        cj.source_id,
        ts.source_type,
        ts.source_config,
        ts.include_patterns,
        ts.exclude_patterns
    FROM crawl_jobs cj
    JOIN team_sources ts ON ts.id = cj.source_id
    WHERE cj.id = v_job_id;
END;
$$;


ALTER FUNCTION "public"."claim_next_crawl_job"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."complete_crawl_job"("p_job_id" "uuid", "p_status" "public"."crawl_status", "p_items_found" integer DEFAULT 0, "p_items_processed" integer DEFAULT 0, "p_items_failed" integer DEFAULT 0, "p_error_message" "text" DEFAULT NULL::"text") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    UPDATE crawl_jobs
    SET status = p_status,
        completed_at = NOW(),
        items_found = p_items_found,
        items_processed = p_items_processed,
        items_failed = p_items_failed,
        error_message = p_error_message
    WHERE id = p_job_id;

    -- Update source stats
    UPDATE team_sources
    SET last_crawl_at = NOW(),
        last_crawl_status = p_status,
        last_crawl_error = p_error_message,
        last_crawl_stats = jsonb_build_object(
            'items_found', p_items_found,
            'items_processed', p_items_processed,
            'items_failed', p_items_failed
        ),
        item_count = (
            SELECT COUNT(*) FROM crawl_items
            WHERE source_id = team_sources.id AND is_deleted = false
        ),
        updated_at = NOW()
    WHERE id = (SELECT source_id FROM crawl_jobs WHERE id = p_job_id);

    RETURN FOUND;
END;
$$;


ALTER FUNCTION "public"."complete_crawl_job"("p_job_id" "uuid", "p_status" "public"."crawl_status", "p_items_found" integer, "p_items_processed" integer, "p_items_failed" integer, "p_error_message" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."create_team_source"("p_name" "text", "p_source_type" "public"."team_source_type", "p_source_config" "jsonb", "p_team_id" "uuid" DEFAULT NULL::"uuid", "p_description" "text" DEFAULT NULL::"text", "p_crawl_schedule" "text" DEFAULT NULL::"text", "p_include_patterns" "text"[] DEFAULT NULL::"text"[], "p_exclude_patterns" "text"[] DEFAULT ARRAY['**/node_modules/**'::"text", '**/.git/**'::"text", '**/build/**'::"text"]) RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_source_id UUID;
BEGIN
    INSERT INTO team_sources (
        team_id,
        created_by,
        source_type,
        name,
        description,
        source_config,
        crawl_schedule,
        include_patterns,
        exclude_patterns
    ) VALUES (
        p_team_id,
        auth.uid(),
        p_source_type,
        p_name,
        p_description,
        p_source_config,
        p_crawl_schedule,
        p_include_patterns,
        p_exclude_patterns
    )
    RETURNING id INTO v_source_id;

    RETURN v_source_id;
END;
$$;


ALTER FUNCTION "public"."create_team_source"("p_name" "text", "p_source_type" "public"."team_source_type", "p_source_config" "jsonb", "p_team_id" "uuid", "p_description" "text", "p_crawl_schedule" "text", "p_include_patterns" "text"[], "p_exclude_patterns" "text"[]) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."create_training_example"("p_interaction_id" "uuid", "p_task_type" "text" DEFAULT 'dependency_extraction'::"text") RETURNS "uuid"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_example_id UUID;
    v_interaction training_interactions%ROWTYPE;
    v_instruction TEXT;
    v_input TEXT;
    v_output TEXT;
    v_is_correction BOOLEAN;
BEGIN
    -- Get the interaction
    SELECT * INTO v_interaction FROM training_interactions WHERE id = p_interaction_id;
    
    IF v_interaction.id IS NULL THEN
        RAISE EXCEPTION 'Interaction not found: %', p_interaction_id;
    END IF;
    
    -- Skip if no human decision
    IF v_interaction.human_decision IS NULL THEN
        RETURN NULL;
    END IF;
    
    -- Skip rejected (no gold answer)
    IF v_interaction.human_decision = 'rejected' THEN
        RETURN NULL;
    END IF;
    
    -- Build instruction
    v_instruction := 'Analyze this technical documentation and extract all dependencies. ' ||
                     'For each dependency, identify: component name, what it depends on, ' ||
                     'relationship type (depends_on, requires, enables, conflicts_with, mitigates, causes), ' ||
                     'and criticality level (HIGH, MEDIUM, LOW).';
    
    -- Input is the doc chunk
    v_input := v_interaction.doc_chunk;
    
    -- Output is either original (if approved) or corrected
    IF v_interaction.human_decision = 'corrected' AND v_interaction.human_correction IS NOT NULL THEN
        v_output := v_interaction.human_correction::TEXT;
        v_is_correction := TRUE;
    ELSE
        v_output := v_interaction.ai_raw_response;
        v_is_correction := FALSE;
    END IF;
    
    -- Insert the example
    INSERT INTO training_examples (
        interaction_id,
        instruction,
        input,
        output,
        task_type,
        is_correction
    ) VALUES (
        p_interaction_id,
        v_instruction,
        v_input,
        v_output,
        p_task_type,
        v_is_correction
    ) RETURNING id INTO v_example_id;
    
    RETURN v_example_id;
END;
$$;


ALTER FUNCTION "public"."create_training_example"("p_interaction_id" "uuid", "p_task_type" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."derive_confidence_level"("score" numeric) RETURNS "public"."confidence_level"
    LANGUAGE "plpgsql" IMMUTABLE
    SET "search_path" TO 'public'
    AS $$
    BEGIN
        IF score >= 0.8 THEN RETURN 'high';
        ELSIF score >= 0.5 THEN RETURN 'medium';
        ELSE RETURN 'low';
        END IF;
    END;
    $$;


ALTER FUNCTION "public"."derive_confidence_level"("score" numeric) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."detach_resource"("p_user_id" "uuid", "p_attachment_id" "uuid") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    UPDATE user_attachments
    SET is_active = false
    WHERE id = p_attachment_id
      AND user_id = p_user_id;

    RETURN FOUND;
END;
$$;


ALTER FUNCTION "public"."detach_resource"("p_user_id" "uuid", "p_attachment_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."detect_loss_modes"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
  detected_modes loss_mode[] := ARRAY[]::loss_mode[];
BEGIN
  -- Detect embodiment_loss: internalized pattern storage + no reenactment mechanism
  IF NEW.pattern_storage = 'internalized'
     AND NEW.reenactment_required = FALSE
     AND NEW.skill_transferability IN ('tacit_like', 'local') THEN
    detected_modes := array_append(detected_modes, 'embodiment_loss'::loss_mode);
  END IF;

  -- Detect practice_decay: reenactment required but no practice interval specified
  IF NEW.reenactment_required = TRUE AND NEW.practice_interval IS NULL THEN
    detected_modes := array_append(detected_modes, 'practice_decay'::loss_mode);
  END IF;

  -- Detect context_collapse: validity conditions missing for conditional knowledge
  IF NEW.skill_transferability = 'conditional'
     AND (NEW.validity_conditions IS NULL OR NEW.validity_conditions = '{}'::jsonb) THEN
    detected_modes := array_append(detected_modes, 'context_collapse'::loss_mode);
  END IF;

  -- Detect relational_fragmentation: dependencies exist but not linked to episode
  IF NEW.dependencies IS NOT NULL
     AND jsonb_array_length(NEW.dependencies) > 0
     AND NEW.episode_id IS NULL
     AND NEW.sequence_role != 'none' THEN
    detected_modes := array_append(detected_modes, 'relational_fragmentation'::loss_mode);
  END IF;

  -- Detect drift: high staleness risk without refresh trigger
  IF NEW.staleness_risk > 0.6 AND NEW.refresh_trigger IS NULL THEN
    detected_modes := array_append(detected_modes, 'drift'::loss_mode);
  END IF;

  -- Detect pedagogical_distortion: instructional intent but low contact strength
  IF NEW.intent IN ('instruct', 'explain') AND NEW.contact_strength < 0.4 THEN
    detected_modes := array_append(detected_modes, 'pedagogical_distortion'::loss_mode);
  END IF;

  -- Detect model_overreach: derived contact mode but missing validity conditions
  IF NEW.contact_mode = 'derived'
     AND (NEW.validity_conditions IS NULL OR NEW.validity_conditions = '{}'::jsonb) THEN
    detected_modes := array_append(detected_modes, 'model_overreach'::loss_mode);
  END IF;

  -- Detect proxy_replacement: effect_only contact but treated as direct observation
  IF NEW.contact_mode = 'effect_only' AND NEW.contact_strength > 0.7 THEN
    detected_modes := array_append(detected_modes, 'proxy_replacement'::loss_mode);
  END IF;

  -- Set detected loss modes
  NEW.identified_loss_modes := detected_modes;

  RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."detect_loss_modes"() OWNER TO "postgres";


COMMENT ON FUNCTION "public"."detect_loss_modes"() IS 'Automatically detects epistemic loss modes based on checklist patterns';



CREATE OR REPLACE FUNCTION "public"."expire_batch_claims"() RETURNS "void"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
  -- Expire active claims past their expiration time
  UPDATE batch_claims
  SET status = 'expired'
  WHERE status = 'active'
    AND expires_at < now();

  -- Create notifications for expired claims
  INSERT INTO team_notifications (team_id, recipient_id, type, title, message, link)
  SELECT
    bc.team_id,
    bc.claimed_by,
    'batch_expired',
    'Batch Claim Expired',
    'Your batch of ' || bc.batch_size || ' extractions has expired and been released.',
    '/pending'
  FROM batch_claims bc
  WHERE bc.status = 'expired'
    AND bc.expires_at >= now() - INTERVAL '1 minute' -- Only notify recently expired
    AND NOT EXISTS (
      SELECT 1 FROM team_notifications tn
      WHERE tn.recipient_id = bc.claimed_by
        AND tn.type = 'batch_expired'
        AND tn.created_at >= bc.expires_at
    );
END;
$$;


ALTER FUNCTION "public"."expire_batch_claims"() OWNER TO "postgres";


COMMENT ON FUNCTION "public"."expire_batch_claims"() IS 'Auto-expire batch claims past their timeout';



CREATE OR REPLACE FUNCTION "public"."export_training_jsonl"("p_task_type" "text" DEFAULT NULL::"text", "p_only_corrections" boolean DEFAULT false) RETURNS TABLE("jsonl_line" "text")
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN QUERY
    SELECT json_build_object(
        'instruction', te.instruction,
        'input', te.input,
        'output', te.output,
        'task_type', te.task_type,
        'is_correction', te.is_correction
    )::TEXT
    FROM training_examples te
    WHERE te.include_in_training = TRUE
      AND (p_task_type IS NULL OR te.task_type = p_task_type)
      AND (NOT p_only_corrections OR te.is_correction = TRUE);
    
    -- Mark as exported
    UPDATE training_examples 
    SET exported_at = NOW()
    WHERE include_in_training = TRUE
      AND (p_task_type IS NULL OR task_type = p_task_type)
      AND (NOT p_only_corrections OR is_correction = TRUE);
END;
$$;


ALTER FUNCTION "public"."export_training_jsonl"("p_task_type" "text", "p_only_corrections" boolean) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."generate_finding_hash"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    NEW.content_hash := md5(
        COALESCE(NEW.subject, '') || '::' || 
        COALESCE(NEW.predicate, '') || '::' || 
        COALESCE(NEW.object, '') || '::' ||
        COALESCE(NEW.source_ecosystem::TEXT, '')
    );
    NEW.updated_at := NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."generate_finding_hash"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_active_org_id"() RETURNS "uuid"
    LANGUAGE "plpgsql" STABLE SECURITY DEFINER
    AS $$
BEGIN
    RETURN (
        SELECT active_org_id
        FROM user_profiles
        WHERE id = auth.uid()
    );
END;
$$;


ALTER FUNCTION "public"."get_active_org_id"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_all_organizations_for_graph"() RETURNS TABLE("org_id" "uuid", "org_name" "text", "org_slug" "text", "org_color" "text", "entity_count" integer)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        o.id,
        o.name,
        o.slug,
        o.primary_color,
        COALESCE((SELECT COUNT(*)::INT FROM core_entities WHERE contributed_by_org_id = o.id), 0)
    FROM organizations o
    WHERE o.is_active = true
    ORDER BY o.name;
END;
$$;


ALTER FUNCTION "public"."get_all_organizations_for_graph"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_all_orgs_activity"() RETURNS TABLE("org_id" "uuid", "org_name" "text", "org_slug" "text", "org_color" "text", "pending_reviews" bigint, "approvals_today" bigint, "rejections_today" bigint, "last_promotion" timestamp with time zone, "total_contributed" bigint)
    LANGUAGE "plpgsql" SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        o.id,
        o.name,
        o.slug,
        o.primary_color,
        -- Pending reviews for this org
        COUNT(*) FILTER (WHERE se.status = 'pending') as pending_reviews,
        -- Approvals today
        COUNT(*) FILTER (
            WHERE se.status = 'accepted'
            AND se.reviewed_at >= CURRENT_DATE
        ) as approvals_today,
        -- Rejections today
        COUNT(*) FILTER (
            WHERE se.status = 'rejected'
            AND se.reviewed_at >= CURRENT_DATE
        ) as rejections_today,
        -- Last promotion time
        MAX(se.reviewed_at) FILTER (WHERE se.status = 'accepted') as last_promotion,
        -- Total entities contributed to shared library
        (SELECT COUNT(*) FROM core_entities ce WHERE ce.contributed_by_org_id = o.id) as total_contributed
    FROM organizations o
    LEFT JOIN staging_extractions se ON se.source_organization_id = o.id
    WHERE o.is_active = true
    GROUP BY o.id, o.name, o.slug, o.primary_color
    ORDER BY pending_reviews DESC, o.name;
END;
$$;


ALTER FUNCTION "public"."get_all_orgs_activity"() OWNER TO "postgres";


COMMENT ON FUNCTION "public"."get_all_orgs_activity"() IS 'Get activity stats for all organizations. Used by Mission Control Heat Map.';



CREATE OR REPLACE FUNCTION "public"."get_answer_evidence"("p_message_id" "uuid") RETURNS TABLE("id" "uuid", "source_type" "public"."evidence_source_type", "source_id" "uuid", "source_title" "text", "source_excerpt" "text", "source_url" "text", "source_metadata" "jsonb", "relevance_score" double precision)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        ae.id,
        ae.source_type,
        ae.source_id,
        ae.source_title,
        ae.source_excerpt,
        ae.source_url,
        ae.source_metadata,
        ae.relevance_score
    FROM answer_evidence ae
    WHERE ae.message_id = p_message_id
    ORDER BY ae.relevance_score DESC NULLS LAST;
END;
$$;


ALTER FUNCTION "public"."get_answer_evidence"("p_message_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_graph_category_counts"("p_organization_id" "uuid" DEFAULT NULL::"uuid", "p_verified_only" boolean DEFAULT true) RETURNS TABLE("category" "text", "count" bigint, "verified_count" bigint, "pending_count" bigint)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN QUERY
    WITH all_nodes AS (
        SELECT
            n.category,
            n.status
        FROM get_graph_nodes(p_organization_id, NULL, NULL, false, 10000) n
    )
    SELECT
        an.category,
        COUNT(*)::BIGINT AS count,
        COUNT(*) FILTER (WHERE an.status = 'verified')::BIGINT AS verified_count,
        COUNT(*) FILTER (WHERE an.status = 'pending')::BIGINT AS pending_count
    FROM all_nodes an
    GROUP BY an.category
    ORDER BY count DESC;
END;
$$;


ALTER FUNCTION "public"."get_graph_category_counts"("p_organization_id" "uuid", "p_verified_only" boolean) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_graph_data"("p_organization_id" "uuid" DEFAULT NULL::"uuid", "p_domain" "text" DEFAULT NULL::"text", "p_category" "text" DEFAULT NULL::"text", "p_verified_only" boolean DEFAULT true, "p_node_limit" integer DEFAULT 500, "p_edge_limit" integer DEFAULT 1000) RETURNS TABLE("data_type" "text", "payload" "jsonb")
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    -- Return nodes
    RETURN QUERY
    SELECT
        'nodes'::TEXT AS data_type,
        jsonb_agg(jsonb_build_object(
            'id', n.id,
            'type', n.type,
            'label', n.label,
            'domain', n.domain,
            'category', n.category,
            'tags', n.tags,
            'organization_id', n.organization_id,
            'organization_name', n.organization_name,
            'organization_color', n.organization_color,
            'status', n.status,
            'confidence', n.confidence,
            'updated_at', n.updated_at
        )) AS payload
    FROM get_graph_nodes(p_organization_id, p_domain, p_category, p_verified_only, p_node_limit) n;

    -- Return edges
    RETURN QUERY
    SELECT
        'edges'::TEXT AS data_type,
        jsonb_agg(jsonb_build_object(
            'id', e.id,
            'source', e.source,
            'target', e.target,
            'relation', e.relation,
            'organization_id', e.organization_id,
            'organization_name', e.organization_name,
            'status', e.status,
            'confidence', e.confidence
        )) AS payload
    FROM get_graph_edges(p_organization_id, p_verified_only, p_edge_limit) e
    WHERE e.source IS NOT NULL AND e.target IS NOT NULL;  -- Only include edges with resolved endpoints
END;
$$;


ALTER FUNCTION "public"."get_graph_data"("p_organization_id" "uuid", "p_domain" "text", "p_category" "text", "p_verified_only" boolean, "p_node_limit" integer, "p_edge_limit" integer) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_graph_edges"("p_organization_id" "uuid" DEFAULT NULL::"uuid", "p_verified_only" boolean DEFAULT true, "p_limit" integer DEFAULT 1000) RETURNS TABLE("id" "uuid", "source" "uuid", "target" "uuid", "relation" "text", "organization_id" "uuid", "organization_name" "text", "status" "text", "confidence" double precision)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    IF p_verified_only THEN
        -- Edges from core_equivalences (verified relationships)
        RETURN QUERY
        SELECT
            eq.id,
            eq.entity_a_id AS source,
            eq.entity_b_id AS target,
            'equivalent'::TEXT AS relation,  -- No type column, default to 'equivalent'
            ce_a.contributed_by_org_id AS organization_id,
            COALESCE(o.name, 'Community') AS organization_name,
            'verified'::TEXT AS status,
            eq.confidence::FLOAT AS confidence
        FROM core_equivalences eq
        JOIN core_entities ce_a ON ce_a.id = eq.entity_a_id
        LEFT JOIN organizations o ON o.id = ce_a.contributed_by_org_id
        WHERE (p_organization_id IS NULL OR ce_a.contributed_by_org_id = p_organization_id)
        ORDER BY eq.created_at DESC
        LIMIT p_limit;
    ELSE
        -- Include edges inferred from extractions (connection/dependency types)
        RETURN QUERY
        (
            -- Verified equivalences
            SELECT
                eq.id,
                eq.entity_a_id AS source,
                eq.entity_b_id AS target,
                'equivalent'::TEXT AS relation,
                ce_a.contributed_by_org_id AS organization_id,
                COALESCE(o.name, 'Community') AS organization_name,
                'verified'::TEXT AS status,
                eq.confidence::FLOAT AS confidence
            FROM core_equivalences eq
            JOIN core_entities ce_a ON ce_a.id = eq.entity_a_id
            LEFT JOIN organizations o ON o.id = ce_a.contributed_by_org_id
            WHERE (p_organization_id IS NULL OR ce_a.contributed_by_org_id = p_organization_id)
        )
        UNION ALL
        (
            -- Pending coupling extractions from staging
            SELECT
                se.extraction_id AS id,
                -- Try to resolve source/target from candidate_payload
                COALESCE(
                    (se.candidate_payload->>'source_entity_id')::UUID,
                    (SELECT ce.id FROM core_entities ce
                     WHERE ce.canonical_key = (se.candidate_payload->>'source_key')
                     LIMIT 1)
                ) AS source,
                COALESCE(
                    (se.candidate_payload->>'target_entity_id')::UUID,
                    (SELECT ce.id FROM core_entities ce
                     WHERE ce.canonical_key = (se.candidate_payload->>'target_key')
                     LIMIT 1)
                ) AS target,
                COALESCE((se.candidate_payload->>'relationship')::TEXT, se.candidate_type::TEXT) AS relation,
                se.source_organization_id AS organization_id,
                COALESCE(o.name, 'Unknown') AS organization_name,
                'pending'::TEXT AS status,
                se.confidence_score AS confidence
            FROM staging_extractions se
            LEFT JOIN organizations o ON o.id = se.source_organization_id
            WHERE se.status = 'pending'
            AND se.candidate_type::TEXT IN ('connection', 'dependency', 'inheritance', 'coupling')
            AND (p_organization_id IS NULL OR se.source_organization_id = p_organization_id)
        )
        ORDER BY confidence DESC
        LIMIT p_limit;
    END IF;
END;
$$;


ALTER FUNCTION "public"."get_graph_edges"("p_organization_id" "uuid", "p_verified_only" boolean, "p_limit" integer) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_graph_nodes"("p_organization_id" "uuid" DEFAULT NULL::"uuid", "p_domain" "text" DEFAULT NULL::"text", "p_category" "text" DEFAULT NULL::"text", "p_verified_only" boolean DEFAULT true, "p_limit" integer DEFAULT 500) RETURNS TABLE("id" "uuid", "type" "text", "label" "text", "domain" "text", "category" "text", "tags" "text"[], "organization_id" "uuid", "organization_name" "text", "organization_color" "text", "status" "text", "confidence" double precision, "updated_at" timestamp with time zone)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    IF p_verified_only THEN
        -- Return from core_entities (verified)
        RETURN QUERY
        SELECT
            ce.id,
            ce.entity_type::TEXT,
            COALESCE(ce.display_name, ce.name) AS label,
            COALESCE((ce.attributes->>'domain')::TEXT, 'external') AS domain,
            map_to_knowledge_category(ce.entity_type::TEXT) AS category,
            ARRAY(SELECT jsonb_array_elements_text(ce.attributes->'tags')) AS tags,
            ce.contributed_by_org_id AS organization_id,
            COALESCE(o.name, 'Community') AS organization_name,
            COALESCE(o.primary_color, '#6b7280') AS organization_color,
            'verified'::TEXT AS status,
            1.0::FLOAT AS confidence,
            ce.updated_at::TIMESTAMPTZ  -- Explicit cast
        FROM core_entities ce
        LEFT JOIN organizations o ON o.id = ce.contributed_by_org_id
        WHERE (p_organization_id IS NULL OR ce.contributed_by_org_id = p_organization_id)
        AND (p_domain IS NULL OR (ce.attributes->>'domain')::TEXT = p_domain)
        AND (p_category IS NULL OR map_to_knowledge_category(ce.entity_type::TEXT) = p_category)
        ORDER BY ce.updated_at DESC
        LIMIT p_limit;
    ELSE
        -- Include pending extractions too
        RETURN QUERY
        (
            -- Verified entities
            SELECT
                ce.id,
                ce.entity_type::TEXT,
                COALESCE(ce.display_name, ce.name) AS label,
                COALESCE((ce.attributes->>'domain')::TEXT, 'external') AS domain,
                map_to_knowledge_category(ce.entity_type::TEXT) AS category,
                ARRAY(SELECT jsonb_array_elements_text(ce.attributes->'tags')) AS tags,
                ce.contributed_by_org_id AS organization_id,
                COALESCE(o.name, 'Community') AS organization_name,
                COALESCE(o.primary_color, '#6b7280') AS organization_color,
                'verified'::TEXT AS status,
                1.0::FLOAT AS confidence,
                ce.updated_at::TIMESTAMPTZ  -- Explicit cast
            FROM core_entities ce
            LEFT JOIN organizations o ON o.id = ce.contributed_by_org_id
            WHERE (p_organization_id IS NULL OR ce.contributed_by_org_id = p_organization_id)
            AND (p_domain IS NULL OR (ce.attributes->>'domain')::TEXT = p_domain)
            AND (p_category IS NULL OR map_to_knowledge_category(ce.entity_type::TEXT) = p_category)
        )
        UNION ALL
        (
            -- Pending extractions
            SELECT
                se.extraction_id AS id,
                se.candidate_type::TEXT AS type,
                se.candidate_key AS label,
                COALESCE(se.ecosystem::TEXT, 'external') AS domain,
                map_to_knowledge_category(se.candidate_type::TEXT) AS category,
                ARRAY[]::TEXT[] AS tags,
                se.source_organization_id AS organization_id,
                COALESCE(o.name, 'Unknown') AS organization_name,
                COALESCE(o.primary_color, '#9ca3af') AS organization_color,
                'pending'::TEXT AS status,
                se.confidence_score AS confidence,
                se.created_at::TIMESTAMPTZ AS updated_at  -- Explicit cast
            FROM staging_extractions se
            LEFT JOIN organizations o ON o.id = se.source_organization_id
            WHERE se.status = 'pending'
            AND (p_organization_id IS NULL OR se.source_organization_id = p_organization_id)
            AND (p_domain IS NULL OR se.ecosystem::TEXT = p_domain)
            AND (p_category IS NULL OR map_to_knowledge_category(se.candidate_type::TEXT) = p_category)
        )
        ORDER BY updated_at DESC
        LIMIT p_limit;
    END IF;
END;
$$;


ALTER FUNCTION "public"."get_graph_nodes"("p_organization_id" "uuid", "p_domain" "text", "p_category" "text", "p_verified_only" boolean, "p_limit" integer) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_ingestion_stats"() RETURNS TABLE("pending_jobs" integer, "running_jobs" integer, "completed_today" integer, "failed_today" integer, "total_sources" integer, "active_sources" integer, "total_items" integer)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        (SELECT COUNT(*)::INT FROM crawl_jobs WHERE status = 'pending'),
        (SELECT COUNT(*)::INT FROM crawl_jobs WHERE status = 'crawling'),
        (SELECT COUNT(*)::INT FROM crawl_jobs WHERE status = 'completed' AND completed_at > CURRENT_DATE),
        (SELECT COUNT(*)::INT FROM crawl_jobs WHERE status = 'failed' AND completed_at > CURRENT_DATE),
        (SELECT COUNT(*)::INT FROM team_sources),
        (SELECT COUNT(*)::INT FROM team_sources WHERE is_active = true),
        (SELECT COUNT(*)::INT FROM crawl_items WHERE is_deleted = false);
END;
$$;


ALTER FUNCTION "public"."get_ingestion_stats"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_or_create_conversation"("p_user_id" "uuid", "p_conversation_id" "uuid" DEFAULT NULL::"uuid", "p_title" "text" DEFAULT NULL::"text") RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_conversation_id UUID;
BEGIN
    -- If ID provided and exists, return it
    IF p_conversation_id IS NOT NULL THEN
        SELECT id INTO v_conversation_id
        FROM conversations
        WHERE id = p_conversation_id AND user_id = p_user_id;

        IF v_conversation_id IS NOT NULL THEN
            RETURN v_conversation_id;
        END IF;
    END IF;

    -- Create new conversation
    INSERT INTO conversations (user_id, title)
    VALUES (p_user_id, COALESCE(p_title, 'New Conversation'))
    RETURNING id INTO v_conversation_id;

    RETURN v_conversation_id;
END;
$$;


ALTER FUNCTION "public"."get_or_create_conversation"("p_user_id" "uuid", "p_conversation_id" "uuid", "p_title" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_org_review_queue"("p_organization_id" "uuid", "p_status" "text" DEFAULT 'pending_review'::"text", "p_limit" integer DEFAULT 50) RETURNS TABLE("extraction_id" "uuid", "candidate_type" "text", "candidate_key" "text", "confidence_score" double precision, "source_name" "text", "created_at" timestamp with time zone)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    -- Verify user has access to this org
    IF NOT EXISTS (
        SELECT 1 FROM organization_members
        WHERE organization_id = p_organization_id
        AND user_id = auth.uid()
        AND role IN ('admin', 'lead', 'engineer')
    ) THEN
        RAISE EXCEPTION 'Access denied to organization review queue';
    END IF;

    RETURN QUERY
    SELECT
        se.extraction_id,
        se.candidate_type::TEXT,
        se.candidate_key,
        se.confidence_score,
        ts.name,
        se.created_at
    FROM staging_extractions se
    LEFT JOIN team_sources ts ON ts.id = se.source_id
    WHERE se.source_organization_id = p_organization_id
    AND se.sharing_status = p_status::sharing_status
    ORDER BY se.created_at DESC
    LIMIT p_limit;
END;
$$;


ALTER FUNCTION "public"."get_org_review_queue"("p_organization_id" "uuid", "p_status" "text", "p_limit" integer) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_org_stats"("p_organization_id" "uuid") RETURNS TABLE("our_sources" integer, "our_pending_reviews" integer, "our_verified_entities" integer, "our_contributors" integer, "shared_total" integer, "shared_from_us" integer, "shared_from_others" integer)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        -- Our sources
        (SELECT COUNT(*)::INT FROM team_sources WHERE organization_id = p_organization_id AND is_active = true),

        -- Our pending reviews
        (SELECT COUNT(*)::INT FROM staging_extractions WHERE source_organization_id = p_organization_id AND sharing_status = 'pending_review'),

        -- Our verified entities (in core_entities)
        (SELECT COUNT(*)::INT FROM core_entities WHERE contributed_by_org_id = p_organization_id),

        -- Our contributors
        (SELECT COUNT(*)::INT FROM organization_members WHERE organization_id = p_organization_id),

        -- Total shared entities
        (SELECT COUNT(*)::INT FROM core_entities),

        -- Shared from us
        (SELECT COUNT(*)::INT FROM core_entities WHERE contributed_by_org_id = p_organization_id),

        -- Shared from others
        (SELECT COUNT(*)::INT FROM core_entities WHERE contributed_by_org_id IS NULL OR contributed_by_org_id != p_organization_id);
END;
$$;


ALTER FUNCTION "public"."get_org_stats"("p_organization_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_pipeline_stats"() RETURNS TABLE("stage" "text", "count" bigint, "items_today" bigint, "items_this_hour" bigint)
    LANGUAGE "plpgsql" SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY

    -- Sources (active team_sources)
    SELECT
        'sources'::TEXT,
        COUNT(*)::BIGINT,
        0::BIGINT,
        0::BIGINT
    FROM team_sources WHERE is_active = true

    UNION ALL

    -- Extraction (pending extractions)
    SELECT
        'extraction'::TEXT,
        COUNT(*) FILTER (WHERE status = 'pending')::BIGINT,
        COUNT(*) FILTER (WHERE status = 'pending' AND created_at >= CURRENT_DATE)::BIGINT,
        COUNT(*) FILTER (WHERE status = 'pending' AND created_at >= NOW() - INTERVAL '1 hour')::BIGINT
    FROM staging_extractions

    UNION ALL

    -- Validation (needs_context status)
    SELECT
        'validation'::TEXT,
        COUNT(*) FILTER (WHERE status = 'needs_context')::BIGINT,
        COUNT(*) FILTER (WHERE status = 'needs_context' AND created_at >= CURRENT_DATE)::BIGINT,
        COUNT(*) FILTER (WHERE status = 'needs_context' AND created_at >= NOW() - INTERVAL '1 hour')::BIGINT
    FROM staging_extractions

    UNION ALL

    -- Promotion (accepted, ready to promote)
    SELECT
        'promotion'::TEXT,
        COUNT(*) FILTER (WHERE status = 'accepted' AND sharing_status = 'pending_review')::BIGINT,
        COUNT(*) FILTER (WHERE status = 'accepted' AND reviewed_at >= CURRENT_DATE)::BIGINT,
        COUNT(*) FILTER (WHERE status = 'accepted' AND reviewed_at >= NOW() - INTERVAL '1 hour')::BIGINT
    FROM staging_extractions

    UNION ALL

    -- Library (core_entities - verified knowledge)
    SELECT
        'library'::TEXT,
        COUNT(*)::BIGINT,
        COUNT(*) FILTER (WHERE created_at >= CURRENT_DATE)::BIGINT,
        COUNT(*) FILTER (WHERE created_at >= NOW() - INTERVAL '1 hour')::BIGINT
    FROM core_entities;
END;
$$;


ALTER FUNCTION "public"."get_pipeline_stats"() OWNER TO "postgres";


COMMENT ON FUNCTION "public"."get_pipeline_stats"() IS 'Get pipeline flow statistics for Mission Control visualization.';



CREATE OR REPLACE FUNCTION "public"."get_recent_attachments"("p_user_id" "uuid", "p_limit" integer DEFAULT 10) RETURNS TABLE("id" "uuid", "provider" "public"."attachment_provider", "resource_type" "public"."attachment_resource_type", "resource_id" "text", "resource_path" "text", "display_name" "text", "ref" "text", "last_used_at" timestamp with time zone)
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN QUERY
    SELECT DISTINCT ON (ua.provider, ua.resource_id)
        ua.id,
        ua.provider,
        ua.resource_type,
        ua.resource_id,
        ua.resource_path,
        ua.display_name,
        ua.ref,
        ua.last_used_at
    FROM user_attachments ua
    WHERE ua.user_id = p_user_id
    ORDER BY ua.provider, ua.resource_id, ua.last_used_at DESC
    LIMIT p_limit;
END;
$$;


ALTER FUNCTION "public"."get_recent_attachments"("p_user_id" "uuid", "p_limit" integer) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_user_organizations"("p_user_id" "uuid" DEFAULT NULL::"uuid") RETURNS TABLE("org_id" "uuid", "org_name" "text", "org_slug" "text", "org_color" "text", "user_role" "text", "is_primary" boolean, "is_active_org" boolean)
    LANGUAGE "plpgsql" SECURITY DEFINER
    AS $$
DECLARE
    v_active_org UUID;
BEGIN
    -- Get active org for current user
    SELECT active_org_id INTO v_active_org
    FROM user_profiles
    WHERE id = COALESCE(p_user_id, auth.uid());

    RETURN QUERY
    SELECT
        o.id,
        o.name,
        o.slug,
        o.primary_color,
        om.role,
        om.is_primary_org,
        (o.id = v_active_org) AS is_active_org
    FROM organizations o
    JOIN organization_members om ON om.organization_id = o.id
    WHERE om.user_id = COALESCE(p_user_id, auth.uid())
    AND o.is_active = true
    ORDER BY (o.id = v_active_org) DESC, om.is_primary_org DESC, o.name;
END;
$$;


ALTER FUNCTION "public"."get_user_organizations"("p_user_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."get_user_profile_with_orgs"("p_user_id" "uuid" DEFAULT NULL::"uuid") RETURNS TABLE("user_id" "uuid", "email" "text", "display_name" "text", "avatar_url" "text", "is_engineer" boolean, "is_developer" boolean, "is_researcher" boolean, "is_admin" boolean, "organizations" "jsonb")
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN QUERY
    SELECT
        up.id,
        up.email,
        up.display_name,
        up.avatar_url,
        up.is_engineer,
        up.is_developer,
        up.is_researcher,
        up.is_admin,
        COALESCE(
            (
                SELECT jsonb_agg(jsonb_build_object(
                    'org_id', o.id,
                    'org_name', o.name,
                    'org_slug', o.slug,
                    'org_color', o.primary_color,
                    'role', om.role,
                    'is_primary', om.is_primary_org
                ) ORDER BY om.is_primary_org DESC, o.name)
                FROM organization_members om
                JOIN organizations o ON o.id = om.organization_id
                WHERE om.user_id = up.id AND o.is_active = true
            ),
            '[]'::jsonb
        )
    FROM user_profiles up
    WHERE up.id = COALESCE(p_user_id, auth.uid());
END;
$$;


ALTER FUNCTION "public"."get_user_profile_with_orgs"("p_user_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."grant_capabilities"("p_user_email" "text", "p_is_engineer" boolean DEFAULT false, "p_is_developer" boolean DEFAULT false, "p_is_researcher" boolean DEFAULT false, "p_is_admin" boolean DEFAULT false) RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_user_id UUID;
    v_admin_count INT;
BEGIN
    -- Check if this is the first admin (bootstrap case)
    SELECT COUNT(*) INTO v_admin_count FROM user_profiles WHERE is_admin = true;

    -- Only admins can grant capabilities (unless bootstrapping)
    IF v_admin_count > 0 AND NOT is_system_admin() THEN
        RAISE EXCEPTION 'Only admins can grant capabilities';
    END IF;

    -- Find user by email
    SELECT id INTO v_user_id FROM auth.users WHERE email = p_user_email;

    IF v_user_id IS NULL THEN
        RAISE EXCEPTION 'User not found with email: %', p_user_email;
    END IF;

    -- Update or insert profile
    INSERT INTO user_profiles (id, email, is_engineer, is_developer, is_researcher, is_admin)
    VALUES (v_user_id, p_user_email, p_is_engineer, p_is_developer, p_is_researcher, p_is_admin)
    ON CONFLICT (id) DO UPDATE SET
        is_engineer = p_is_engineer,
        is_developer = p_is_developer,
        is_researcher = p_is_researcher,
        is_admin = p_is_admin,
        updated_at = NOW();

    RETURN TRUE;
END;
$$;


ALTER FUNCTION "public"."grant_capabilities"("p_user_email" "text", "p_is_engineer" boolean, "p_is_developer" boolean, "p_is_researcher" boolean, "p_is_admin" boolean) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."handle_new_user"() RETURNS "trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    INSERT INTO public.user_profiles (id, email, display_name)
    VALUES (
        NEW.id,
        NEW.email,
        COALESCE(NEW.raw_user_meta_data->>'full_name', NEW.raw_user_meta_data->>'name', split_part(NEW.email, '@', 1))
    )
    ON CONFLICT (id) DO UPDATE SET
        email = EXCLUDED.email,
        updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."handle_new_user"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."has_provider_connection"("p_user_id" "uuid", "p_provider" "public"."attachment_provider") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN EXISTS (
        SELECT 1 FROM user_oauth_tokens
        WHERE user_id = p_user_id
          AND provider = p_provider
          AND (token_expires_at IS NULL OR token_expires_at > NOW())
    );
END;
$$;


ALTER FUNCTION "public"."has_provider_connection"("p_user_id" "uuid", "p_provider" "public"."attachment_provider") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."is_developer"("p_user_id" "uuid" DEFAULT NULL::"uuid") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN EXISTS (
        SELECT 1 FROM user_profiles
        WHERE id = COALESCE(p_user_id, auth.uid())
        AND (is_developer = true OR is_admin = true)
    );
END;
$$;


ALTER FUNCTION "public"."is_developer"("p_user_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."is_engineer"("p_user_id" "uuid" DEFAULT NULL::"uuid") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN EXISTS (
        SELECT 1 FROM user_profiles
        WHERE id = COALESCE(p_user_id, auth.uid())
        AND (is_engineer = true OR is_admin = true)
    );
END;
$$;


ALTER FUNCTION "public"."is_engineer"("p_user_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."is_executive_or_admin"("p_user_id" "uuid" DEFAULT NULL::"uuid") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN can_view_all_labs(p_user_id);
END;
$$;


ALTER FUNCTION "public"."is_executive_or_admin"("p_user_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."is_researcher"("p_user_id" "uuid" DEFAULT NULL::"uuid") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN EXISTS (
        SELECT 1 FROM user_profiles
        WHERE id = COALESCE(p_user_id, auth.uid())
        AND (is_researcher = true OR is_admin = true)
    );
END;
$$;


ALTER FUNCTION "public"."is_researcher"("p_user_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."is_sandbox_mode"() RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN COALESCE(
        (SELECT (value)::BOOLEAN FROM public.app_settings WHERE key = 'sandbox_mode'),
        false
    );
END;
$$;


ALTER FUNCTION "public"."is_sandbox_mode"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."is_system_admin"("p_user_id" "uuid" DEFAULT NULL::"uuid") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN EXISTS (
        SELECT 1 FROM user_profiles
        WHERE id = COALESCE(p_user_id, auth.uid())
        AND is_admin = true
    );
END;
$$;


ALTER FUNCTION "public"."is_system_admin"("p_user_id" "uuid") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."log_error"("error_data" "jsonb") RETURNS "jsonb"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
    new_error JSONB;
BEGIN
    -- Add timestamp if not present
    new_error := error_data || jsonb_build_object(
        'logged_at', COALESCE(
            (error_data->>'logged_at')::timestamp with time zone,
            NOW()
        )
    );

    RETURN new_error;
END;
$$;


ALTER FUNCTION "public"."log_error"("error_data" "jsonb") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."make_admin"("p_user_email" "text") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN grant_capabilities(p_user_email, true, true, true, true);
END;
$$;


ALTER FUNCTION "public"."make_admin"("p_user_email" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."make_developer"("p_user_email" "text") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN grant_capabilities(p_user_email, false, true, false, false);
END;
$$;


ALTER FUNCTION "public"."make_developer"("p_user_email" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."make_engineer"("p_user_email" "text") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN grant_capabilities(p_user_email, true, false, false, false);
END;
$$;


ALTER FUNCTION "public"."make_engineer"("p_user_email" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."make_researcher"("p_user_email" "text") RETURNS boolean
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN grant_capabilities(p_user_email, false, false, true, false);
END;
$$;


ALTER FUNCTION "public"."make_researcher"("p_user_email" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."map_to_knowledge_category"("p_entity_type" "text") RETURNS "text"
    LANGUAGE "plpgsql" IMMUTABLE
    SET "search_path" TO 'public'
    AS $$
BEGIN
    RETURN CASE p_entity_type
        -- Procedures
        WHEN 'procedure' THEN 'procedures'
        WHEN 'checklist' THEN 'procedures'
        WHEN 'runbook' THEN 'procedures'
        WHEN 'workflow' THEN 'procedures'

        -- Architecture
        WHEN 'component' THEN 'architecture'
        WHEN 'system' THEN 'architecture'
        WHEN 'subsystem' THEN 'architecture'
        WHEN 'module' THEN 'architecture'

        -- Interfaces
        WHEN 'interface' THEN 'interfaces'
        WHEN 'port' THEN 'interfaces'
        WHEN 'connection' THEN 'interfaces'
        WHEN 'command' THEN 'interfaces'
        WHEN 'telemetry' THEN 'interfaces'
        WHEN 'event' THEN 'interfaces'

        -- Decisions
        WHEN 'decision' THEN 'decisions'
        WHEN 'adr' THEN 'decisions'
        WHEN 'trade_study' THEN 'decisions'
        WHEN 'rationale' THEN 'decisions'

        -- Lessons Learned
        WHEN 'lesson' THEN 'lessons'
        WHEN 'postmortem' THEN 'lessons'
        WHEN 'gotcha' THEN 'lessons'
        WHEN 'risk' THEN 'lessons'

        ELSE 'architecture'  -- Default
    END;
END;
$$;


ALTER FUNCTION "public"."map_to_knowledge_category"("p_entity_type" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."mark_error_synced"("p_error_id" integer, "p_notion_page_id" "text") RETURNS boolean
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    UPDATE curator_errors
    SET
        notion_page_id = p_notion_page_id,
        notion_synced_at = NOW(),
        notion_last_sync_attempt = NOW(),
        notion_sync_error = NULL
    WHERE id = p_error_id;

    RETURN FOUND;
END;
$$;


ALTER FUNCTION "public"."mark_error_synced"("p_error_id" integer, "p_notion_page_id" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."mark_extraction_synced"("p_extraction_id" "uuid", "p_notion_page_id" "text") RETURNS boolean
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    UPDATE staging_extractions
    SET
        notion_page_id = p_notion_page_id,
        notion_synced_at = NOW(),
        notion_last_sync_attempt = NOW(),
        notion_sync_error = NULL
    WHERE extraction_id = p_extraction_id;

    RETURN FOUND;
END;
$$;


ALTER FUNCTION "public"."mark_extraction_synced"("p_extraction_id" "uuid", "p_notion_page_id" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."mark_report_synced"("p_report_id" integer, "p_notion_page_id" "text") RETURNS boolean
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    UPDATE curator_reports
    SET
        notion_page_id = p_notion_page_id,
        notion_synced_at = NOW(),
        notion_last_sync_attempt = NOW(),
        notion_sync_error = NULL
    WHERE id = p_report_id;

    RETURN FOUND;
END;
$$;


ALTER FUNCTION "public"."mark_report_synced"("p_report_id" integer, "p_notion_page_id" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."mark_sync_failed"("p_table_name" "text", "p_item_id" "text", "p_error_message" "text") RETURNS boolean
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    CASE p_table_name
        WHEN 'staging_extractions' THEN
            UPDATE staging_extractions
            SET
                notion_last_sync_attempt = NOW(),
                notion_sync_error = p_error_message
            WHERE extraction_id = p_item_id::UUID;

        WHEN 'curator_errors' THEN
            UPDATE curator_errors
            SET
                notion_last_sync_attempt = NOW(),
                notion_sync_error = p_error_message
            WHERE id = p_item_id::INTEGER;

        WHEN 'curator_reports' THEN
            UPDATE curator_reports
            SET
                notion_last_sync_attempt = NOW(),
                notion_sync_error = p_error_message
            WHERE id = p_item_id::INTEGER;
    END CASE;

    RETURN FOUND;
END;
$$;


ALTER FUNCTION "public"."mark_sync_failed"("p_table_name" "text", "p_item_id" "text", "p_error_message" "text") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."notify_batch_expiring"() RETURNS "void"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
BEGIN
  INSERT INTO team_notifications (team_id, recipient_id, type, title, message, link)
  SELECT
    bc.team_id,
    bc.claimed_by,
    'batch_expiring',
    'Batch Expiring Soon',
    'Your batch of ' || bc.batch_size || ' extractions expires in 15 minutes.',
    '/pending'
  FROM batch_claims bc
  WHERE bc.status = 'active'
    AND bc.expires_at BETWEEN now() AND now() + INTERVAL '15 minutes'
    AND NOT EXISTS (
      SELECT 1 FROM team_notifications tn
      WHERE tn.recipient_id = bc.claimed_by
        AND tn.type = 'batch_expiring'
        AND tn.created_at >= bc.claimed_at
    );
END;
$$;


ALTER FUNCTION "public"."notify_batch_expiring"() OWNER TO "postgres";


COMMENT ON FUNCTION "public"."notify_batch_expiring"() IS 'Notify teams when batch claims are about to expire';



CREATE OR REPLACE FUNCTION "public"."notify_new_error"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    -- Only notify if not yet synced to Notion
    IF NEW.notion_synced_at IS NULL THEN
        PERFORM pg_notify(
            'notion_sync_error',
            json_build_object(
                'error_id', NEW.id,
                'action', 'insert'
            )::text
        );
    END IF;
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."notify_new_error"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."notify_new_extraction"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    -- Only notify if not yet synced to Notion
    IF NEW.notion_synced_at IS NULL THEN
        PERFORM pg_notify(
            'notion_sync_extraction',
            json_build_object(
                'extraction_id', NEW.extraction_id,
                'action', 'insert'
            )::text
        );
    END IF;
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."notify_new_extraction"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."notify_new_report"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    -- Only notify if not yet synced to Notion
    IF NEW.notion_synced_at IS NULL THEN
        PERFORM pg_notify(
            'notion_sync_report',
            json_build_object(
                'report_id', NEW.id,
                'action', 'insert'
            )::text
        );
    END IF;
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."notify_new_report"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."promote_to_verified_knowledge"("p_extraction_id" "uuid", "p_verified_by" "text", "p_approval_source" "text" DEFAULT 'manual_review'::"text", "p_notion_page_id" "text" DEFAULT NULL::"text", "p_epistemic_notes" "text" DEFAULT NULL::"text", "p_dimensional_adjustments" "jsonb" DEFAULT NULL::"jsonb") RETURNS "uuid"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
  v_entity_id UUID;
  v_extraction_record RECORD;
  v_dimension TEXT;
  v_adjustment JSONB;
BEGIN
  -- Get staging extraction
  SELECT * INTO v_extraction_record
  FROM staging_extractions
  WHERE extraction_id = p_extraction_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Extraction % not found', p_extraction_id;
  END IF;

  -- Create core entity with verified dimensional metadata
  INSERT INTO core_entities (
    entity_type, canonical_key, name, display_name,
    ecosystem, attributes, source_snapshot_id,
    -- Dimensional metadata (use adjustments if provided, otherwise copy from staging)
    knowledge_form, knowledge_form_confidence, knowledge_form_reasoning,
    contact_level, contact_confidence, contact_reasoning,
    directionality, directionality_confidence, directionality_reasoning,
    temporality, temporality_confidence, temporality_reasoning,
    formalizability, formalizability_confidence, formalizability_reasoning,
    carrier, carrier_confidence, carrier_reasoning,
    -- Verification metadata
    verification_status, verified_by, verified_at,
    approval_source, notion_page_id, epistemic_notes
  ) VALUES (
    v_extraction_record.candidate_type::entity_type,
    v_extraction_record.candidate_key,
    v_extraction_record.candidate_key,
    v_extraction_record.candidate_key,
    v_extraction_record.ecosystem,
    v_extraction_record.candidate_payload,
    v_extraction_record.snapshot_id,
    -- Apply adjustments or copy from staging
    COALESCE((p_dimensional_adjustments->>'knowledge_form')::TEXT, v_extraction_record.knowledge_form),
    COALESCE((p_dimensional_adjustments->'knowledge_form'->>'confidence')::NUMERIC, v_extraction_record.knowledge_form_confidence),
    COALESCE((p_dimensional_adjustments->'knowledge_form'->>'reasoning')::TEXT, v_extraction_record.knowledge_form_reasoning),
    COALESCE((p_dimensional_adjustments->>'contact')::TEXT, v_extraction_record.contact_level),
    COALESCE((p_dimensional_adjustments->'contact'->>'confidence')::NUMERIC, v_extraction_record.contact_confidence),
    COALESCE((p_dimensional_adjustments->'contact'->>'reasoning')::TEXT, v_extraction_record.contact_reasoning),
    COALESCE((p_dimensional_adjustments->>'directionality')::TEXT, v_extraction_record.directionality),
    COALESCE((p_dimensional_adjustments->'directionality'->>'confidence')::NUMERIC, v_extraction_record.directionality_confidence),
    COALESCE((p_dimensional_adjustments->'directionality'->>'reasoning')::TEXT, v_extraction_record.directionality_reasoning),
    COALESCE((p_dimensional_adjustments->>'temporality')::TEXT, v_extraction_record.temporality),
    COALESCE((p_dimensional_adjustments->'temporality'->>'confidence')::NUMERIC, v_extraction_record.temporality_confidence),
    COALESCE((p_dimensional_adjustments->'temporality'->>'reasoning')::TEXT, v_extraction_record.temporality_reasoning),
    COALESCE((p_dimensional_adjustments->>'formalizability')::TEXT, v_extraction_record.formalizability),
    COALESCE((p_dimensional_adjustments->'formalizability'->>'confidence')::NUMERIC, v_extraction_record.formalizability_confidence),
    COALESCE((p_dimensional_adjustments->'formalizability'->>'reasoning')::TEXT, v_extraction_record.formalizability_reasoning),
    COALESCE((p_dimensional_adjustments->>'carrier')::TEXT, v_extraction_record.carrier),
    COALESCE((p_dimensional_adjustments->'carrier'->>'confidence')::NUMERIC, v_extraction_record.carrier_confidence),
    COALESCE((p_dimensional_adjustments->'carrier'->>'reasoning')::TEXT, v_extraction_record.carrier_reasoning),
    'human_verified',
    p_verified_by,
    NOW(),
    p_approval_source,
    p_notion_page_id,
    p_epistemic_notes
  ) RETURNING id INTO v_entity_id;

  -- Record dimensional adjustments if any
  IF p_dimensional_adjustments IS NOT NULL THEN
    FOR v_dimension IN SELECT jsonb_object_keys(p_dimensional_adjustments)
    LOOP
      v_adjustment := p_dimensional_adjustments->v_dimension;

      -- Only record if value actually changed
      IF (v_adjustment->>'value') IS DISTINCT FROM
         (CASE v_dimension
           WHEN 'knowledge_form' THEN v_extraction_record.knowledge_form
           WHEN 'contact' THEN v_extraction_record.contact_level
           WHEN 'directionality' THEN v_extraction_record.directionality
           WHEN 'temporality' THEN v_extraction_record.temporality
           WHEN 'formalizability' THEN v_extraction_record.formalizability
           WHEN 'carrier' THEN v_extraction_record.carrier
         END) THEN

        INSERT INTO dimensional_adjustment_history (
          entity_id, dimension_name,
          old_value, old_confidence, old_reasoning,
          new_value, new_confidence, new_reasoning,
          adjusted_by, adjustment_reason, adjustment_notes,
          source_extraction_id
        ) VALUES (
          v_entity_id,
          v_dimension,
          CASE v_dimension
            WHEN 'knowledge_form' THEN v_extraction_record.knowledge_form
            WHEN 'contact' THEN v_extraction_record.contact_level
            WHEN 'directionality' THEN v_extraction_record.directionality
            WHEN 'temporality' THEN v_extraction_record.temporality
            WHEN 'formalizability' THEN v_extraction_record.formalizability
            WHEN 'carrier' THEN v_extraction_record.carrier
          END,
          CASE v_dimension
            WHEN 'knowledge_form' THEN v_extraction_record.knowledge_form_confidence
            WHEN 'contact' THEN v_extraction_record.contact_confidence
            WHEN 'directionality' THEN v_extraction_record.directionality_confidence
            WHEN 'temporality' THEN v_extraction_record.temporality_confidence
            WHEN 'formalizability' THEN v_extraction_record.formalizability_confidence
            WHEN 'carrier' THEN v_extraction_record.carrier_confidence
          END,
          CASE v_dimension
            WHEN 'knowledge_form' THEN v_extraction_record.knowledge_form_reasoning
            WHEN 'contact' THEN v_extraction_record.contact_reasoning
            WHEN 'directionality' THEN v_extraction_record.directionality_reasoning
            WHEN 'temporality' THEN v_extraction_record.temporality_reasoning
            WHEN 'formalizability' THEN v_extraction_record.formalizability_reasoning
            WHEN 'carrier' THEN v_extraction_record.carrier_reasoning
          END,
          (v_adjustment->>'value')::TEXT,
          (v_adjustment->>'confidence')::NUMERIC,
          (v_adjustment->>'reasoning')::TEXT,
          p_verified_by,
          COALESCE((v_adjustment->>'adjustment_reason')::TEXT, 'human_correction'),
          (v_adjustment->>'notes')::TEXT,
          p_extraction_id
        );
      END IF;
    END LOOP;
  END IF;

  -- Mark staging extraction as accepted
  UPDATE staging_extractions
  SET status = 'accepted'::candidate_status,
      reviewed_at = NOW(),
      reviewed_by = p_verified_by
  WHERE extraction_id = p_extraction_id;

  RETURN v_entity_id;
END;
$$;


ALTER FUNCTION "public"."promote_to_verified_knowledge"("p_extraction_id" "uuid", "p_verified_by" "text", "p_approval_source" "text", "p_notion_page_id" "text", "p_epistemic_notes" "text", "p_dimensional_adjustments" "jsonb") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."record_answer_evidence"("p_conversation_id" "uuid", "p_message_id" "uuid", "p_sources" "jsonb") RETURNS integer
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_source JSONB;
    v_count INT := 0;
BEGIN
    FOR v_source IN SELECT * FROM jsonb_array_elements(p_sources)
    LOOP
        INSERT INTO answer_evidence (
            conversation_id,
            message_id,
            source_type,
            source_id,
            source_title,
            source_excerpt,
            source_url,
            source_metadata,
            relevance_score
        ) VALUES (
            p_conversation_id,
            p_message_id,
            (v_source->>'type')::evidence_source_type,
            (v_source->>'source_id')::UUID,
            v_source->>'title',
            v_source->>'excerpt',
            v_source->>'url',
            v_source->'metadata',
            (v_source->>'relevance_score')::FLOAT
        );
        v_count := v_count + 1;
    END LOOP;

    RETURN v_count;
END;
$$;


ALTER FUNCTION "public"."record_answer_evidence"("p_conversation_id" "uuid", "p_message_id" "uuid", "p_sources" "jsonb") OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."record_human_decision"("p_extraction_id" "uuid", "p_action_type" "text", "p_actor_id" "text" DEFAULT 'unknown'::"text", "p_reason" "text" DEFAULT NULL::"text", "p_before_payload" "jsonb" DEFAULT NULL::"jsonb", "p_after_payload" "jsonb" DEFAULT NULL::"jsonb", "p_webhook_source" "text" DEFAULT NULL::"text") RETURNS "uuid"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_decision_id UUID;
BEGIN
    INSERT INTO validation_decisions (
        extraction_id,
        decided_by,
        decider_type,
        decision,
        decision_reason,
        before_payload,
        after_payload,
        source,
        decided_at
    ) VALUES (
        p_extraction_id,
        p_actor_id,
        'human'::decider_type,
        p_action_type::validation_decision_type,
        COALESCE(p_reason, 'No reason provided'),
        p_before_payload,
        p_after_payload,
        p_webhook_source,
        NOW()
    )
    RETURNING decision_id INTO v_decision_id;

    UPDATE staging_extractions
    SET latest_decision_id = v_decision_id
    WHERE extraction_id = p_extraction_id;

    RETURN v_decision_id;
END;
$$;


ALTER FUNCTION "public"."record_human_decision"("p_extraction_id" "uuid", "p_action_type" "text", "p_actor_id" "text", "p_reason" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_webhook_source" "text") OWNER TO "postgres";


COMMENT ON FUNCTION "public"."record_human_decision"("p_extraction_id" "uuid", "p_action_type" "text", "p_actor_id" "text", "p_reason" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_webhook_source" "text") IS 'Records a human decision in validation_decisions and updates staging_extractions.latest_decision_id';



CREATE OR REPLACE FUNCTION "public"."record_review_decision"("p_extraction_id" "uuid", "p_decision" "text", "p_reviewer_id" "text", "p_rejection_category" "public"."rejection_category" DEFAULT NULL::"public"."rejection_category", "p_decision_reason" "text" DEFAULT NULL::"text", "p_human_confidence_override" numeric DEFAULT NULL::numeric, "p_confidence_override_reason" "text" DEFAULT NULL::"text", "p_source_flagged" boolean DEFAULT false, "p_source_flag_reason" "text" DEFAULT NULL::"text") RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_decision_id UUID;
BEGIN
    -- Validate: reject requires category
    IF p_decision = 'reject' AND p_rejection_category IS NULL THEN
        RAISE EXCEPTION 'Rejection requires a category';
    END IF;

    -- Validate: confidence override requires reason
    IF p_human_confidence_override IS NOT NULL AND p_confidence_override_reason IS NULL THEN
        RAISE EXCEPTION 'Confidence override requires a reason';
    END IF;

    -- Validate: source flag requires reason
    IF p_source_flagged = TRUE AND p_source_flag_reason IS NULL THEN
        RAISE EXCEPTION 'Source flag requires a reason';
    END IF;

    -- Insert the decision
    INSERT INTO validation_decisions (
        extraction_id,
        decision,
        decided_by,
        decider_type,
        decision_reason,
        rejection_category,
        human_confidence_override,
        confidence_override_reason,
        source_flagged,
        source_flag_reason,
        decided_at
    ) VALUES (
        p_extraction_id,
        p_decision::validation_decision_type,
        p_reviewer_id,
        'human',
        p_decision_reason,
        p_rejection_category,
        p_human_confidence_override,
        p_confidence_override_reason,
        p_source_flagged,
        p_source_flag_reason,
        NOW()
    )
    RETURNING decision_id INTO v_decision_id;

    -- Update staging_extractions with latest decision
    UPDATE staging_extractions
    SET
        latest_decision_id = v_decision_id,
        status = CASE
            WHEN p_decision = 'accept' THEN 'accepted'
            WHEN p_decision = 'reject' THEN 'rejected'
            WHEN p_decision = 'merge' THEN 'merged'
            WHEN p_decision = 'needs_more_evidence' THEN 'needs_context'
            ELSE status
        END::candidate_status,
        review_decision = p_decision,
        reviewed_by = p_reviewer_id,
        reviewed_at = NOW(),
        updated_at = NOW()
    WHERE extraction_id = p_extraction_id;

    RETURN v_decision_id;
END;
$$;


ALTER FUNCTION "public"."record_review_decision"("p_extraction_id" "uuid", "p_decision" "text", "p_reviewer_id" "text", "p_rejection_category" "public"."rejection_category", "p_decision_reason" "text", "p_human_confidence_override" numeric, "p_confidence_override_reason" "text", "p_source_flagged" boolean, "p_source_flag_reason" "text") OWNER TO "postgres";


COMMENT ON FUNCTION "public"."record_review_decision"("p_extraction_id" "uuid", "p_decision" "text", "p_reviewer_id" "text", "p_rejection_category" "public"."rejection_category", "p_decision_reason" "text", "p_human_confidence_override" numeric, "p_confidence_override_reason" "text", "p_source_flagged" boolean, "p_source_flag_reason" "text") IS 'Record a human review decision with structured rejection category and optional overrides.';



CREATE OR REPLACE FUNCTION "public"."record_review_edit"("p_extraction_id" "uuid", "p_reviewer_id" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_edit_reason" "text" DEFAULT NULL::"text", "p_apply_to_extraction" boolean DEFAULT true) RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_edit_id UUID;
    v_fields_changed TEXT[];
    v_key TEXT;
BEGIN
    -- Compute which fields changed
    v_fields_changed := ARRAY[]::TEXT[];

    FOR v_key IN SELECT jsonb_object_keys(p_after_payload)
    LOOP
        IF p_before_payload->v_key IS DISTINCT FROM p_after_payload->v_key THEN
            v_fields_changed := array_append(v_fields_changed, v_key);
        END IF;
    END LOOP;

    -- Also check for removed keys
    FOR v_key IN SELECT jsonb_object_keys(p_before_payload)
    LOOP
        IF NOT p_after_payload ? v_key THEN
            v_fields_changed := array_append(v_fields_changed, v_key);
        END IF;
    END LOOP;

    -- Insert the edit record
    INSERT INTO validation_edits (
        extraction_id,
        reviewer_id,
        before_payload,
        after_payload,
        edit_reason,
        fields_changed,
        created_at
    ) VALUES (
        p_extraction_id,
        p_reviewer_id,
        p_before_payload,
        p_after_payload,
        p_edit_reason,
        v_fields_changed,
        NOW()
    )
    RETURNING id INTO v_edit_id;

    -- Optionally apply the edit to the extraction
    IF p_apply_to_extraction THEN
        UPDATE staging_extractions
        SET
            candidate_payload = p_after_payload,
            updated_at = NOW()
        WHERE extraction_id = p_extraction_id;
    END IF;

    RETURN v_edit_id;
END;
$$;


ALTER FUNCTION "public"."record_review_edit"("p_extraction_id" "uuid", "p_reviewer_id" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_edit_reason" "text", "p_apply_to_extraction" boolean) OWNER TO "postgres";


COMMENT ON FUNCTION "public"."record_review_edit"("p_extraction_id" "uuid", "p_reviewer_id" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_edit_reason" "text", "p_apply_to_extraction" boolean) IS 'Record a payload edit during review. Separate from decision. Can optionally apply to extraction.';



CREATE OR REPLACE FUNCTION "public"."rls_auto_enable"() RETURNS "event_trigger"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'pg_catalog'
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN
    SELECT *
    FROM pg_event_trigger_ddl_commands()
    WHERE command_tag IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
      AND object_type IN ('table','partitioned table')
  LOOP
     IF cmd.schema_name IS NOT NULL AND cmd.schema_name IN ('public') AND cmd.schema_name NOT IN ('pg_catalog','information_schema') AND cmd.schema_name NOT LIKE 'pg_toast%' AND cmd.schema_name NOT LIKE 'pg_temp%' THEN
      BEGIN
        EXECUTE format('alter table if exists %s enable row level security', cmd.object_identity);
        RAISE LOG 'rls_auto_enable: enabled RLS on %', cmd.object_identity;
      EXCEPTION
        WHEN OTHERS THEN
          RAISE LOG 'rls_auto_enable: failed to enable RLS on %', cmd.object_identity;
      END;
     ELSE
        RAISE LOG 'rls_auto_enable: skip % (either system schema or not in enforced list: %.)', cmd.object_identity, cmd.schema_name;
     END IF;
  END LOOP;
END;
$$;


ALTER FUNCTION "public"."rls_auto_enable"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."trigger_crawl"("p_source_id" "uuid", "p_triggered_by" "text" DEFAULT 'manual'::"text", "p_priority" integer DEFAULT 0) RETURNS "uuid"
    LANGUAGE "plpgsql" SECURITY DEFINER
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_job_id UUID;
BEGIN
    -- Check if source exists and is active
    IF NOT EXISTS (SELECT 1 FROM team_sources WHERE id = p_source_id AND is_active = true) THEN
        RAISE EXCEPTION 'Source not found or inactive';
    END IF;

    -- Create the job
    INSERT INTO crawl_jobs (
        source_id,
        status,
        priority,
        triggered_by
    ) VALUES (
        p_source_id,
        'pending',
        p_priority,
        p_triggered_by
    )
    RETURNING id INTO v_job_id;

    RETURN v_job_id;
END;
$$;


ALTER FUNCTION "public"."trigger_crawl"("p_source_id" "uuid", "p_triggered_by" "text", "p_priority" integer) OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_agent_oversight_timestamp"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_agent_oversight_timestamp"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_agent_trust_on_measurement"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_capability_id UUID;
    v_old_score NUMERIC(4,3);
    v_new_score NUMERIC(4,3);
    v_change_reason TEXT;
BEGIN
    -- Only process when success is measured
    IF OLD.success_measured = NEW.success_measured THEN
        RETURN NEW;
    END IF;

    IF NOT NEW.success_measured THEN
        RETURN NEW;
    END IF;

    v_capability_id := NEW.capability_id;

    -- Get current trust score
    SELECT trust_score INTO v_old_score
    FROM agent_capabilities
    WHERE id = v_capability_id;

    -- Adjust trust based on actual success
    IF NEW.success_score >= 0.7 THEN
        -- Implementation was successful
        v_new_score := LEAST(1.0, v_old_score + 0.08);
        v_change_reason := 'implementation_success';

        UPDATE agent_capabilities
        SET successful_implementations = successful_implementations + 1,
            trust_score = v_new_score,
            updated_at = NOW()
        WHERE id = v_capability_id;

    ELSIF NEW.success_score < 0.3 THEN
        -- Implementation failed or made things worse
        v_new_score := GREATEST(0.0, v_old_score - 0.15);
        v_change_reason := 'implementation_failure';

        UPDATE agent_capabilities
        SET failed_implementations = failed_implementations + 1,
            trust_score = v_new_score,
            updated_at = NOW()
        WHERE id = v_capability_id;
    END IF;

    -- Record trust history
    IF v_new_score IS NOT NULL AND v_new_score != v_old_score THEN
        INSERT INTO agent_trust_history (
            capability_id, previous_score, new_score,
            change_reason, proposal_id, changed_by
        ) VALUES (
            v_capability_id, v_old_score, v_new_score,
            v_change_reason, NEW.id, 'system'
        );
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_agent_trust_on_measurement"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_agent_trust_on_review"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_capability_id UUID;
    v_old_score NUMERIC(4,3);
    v_new_score NUMERIC(4,3);
    v_change_reason TEXT;
BEGIN
    -- Only process status changes
    IF OLD.status = NEW.status THEN
        RETURN NEW;
    END IF;

    v_capability_id := NEW.capability_id;

    -- Get current trust score
    SELECT trust_score INTO v_old_score
    FROM agent_capabilities
    WHERE id = v_capability_id;

    -- Calculate new trust score based on decision
    IF NEW.status = 'approved' OR NEW.status = 'auto_approved' THEN
        -- Approval increases trust
        v_new_score := LEAST(1.0, v_old_score + 0.05);
        v_change_reason := 'proposal_approved';

        UPDATE agent_capabilities
        SET approved_count = approved_count + 1,
            total_proposals = total_proposals + 1,
            trust_score = v_new_score,
            updated_at = NOW()
        WHERE id = v_capability_id;

        IF NEW.status = 'auto_approved' THEN
            UPDATE agent_capabilities
            SET auto_approved_count = auto_approved_count + 1
            WHERE id = v_capability_id;
        END IF;

    ELSIF NEW.status = 'rejected' THEN
        -- Rejection decreases trust
        v_new_score := GREATEST(0.0, v_old_score - 0.10);
        v_change_reason := 'proposal_rejected';

        UPDATE agent_capabilities
        SET rejected_count = rejected_count + 1,
            total_proposals = total_proposals + 1,
            trust_score = v_new_score,
            updated_at = NOW()
        WHERE id = v_capability_id;
    END IF;

    -- Record trust history
    IF v_new_score IS NOT NULL AND v_new_score != v_old_score THEN
        INSERT INTO agent_trust_history (
            capability_id, previous_score, new_score,
            change_reason, proposal_id, changed_by
        ) VALUES (
            v_capability_id, v_old_score, v_new_score,
            v_change_reason, NEW.id, NEW.reviewed_by
        );
    END IF;

    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_agent_trust_on_review"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_organizations_timestamp"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_organizations_timestamp"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_suggestion_updated_at"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_suggestion_updated_at"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_team_sources_timestamp"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_team_sources_timestamp"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_updated_at"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_updated_at"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_updated_at_column"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_updated_at_column"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."update_user_profiles_timestamp"() RETURNS "trigger"
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION "public"."update_user_profiles_timestamp"() OWNER TO "postgres";


CREATE OR REPLACE FUNCTION "public"."webhook_already_processed"("p_webhook_source" "text") RETURNS boolean
    LANGUAGE "plpgsql"
    SET "search_path" TO 'public'
    AS $$
DECLARE
    v_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM validation_decisions
    WHERE source = p_webhook_source;

    RETURN v_count > 0;
END;
$$;


ALTER FUNCTION "public"."webhook_already_processed"("p_webhook_source" "text") OWNER TO "postgres";


COMMENT ON FUNCTION "public"."webhook_already_processed"("p_webhook_source" "text") IS 'Checks if a webhook has already been processed (idempotency check)';


SET default_tablespace = '';

SET default_table_access_method = "heap";


CREATE TABLE IF NOT EXISTS "neon_auth"."account" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "accountId" "text" NOT NULL,
    "providerId" "text" NOT NULL,
    "userId" "uuid" NOT NULL,
    "accessToken" "text",
    "refreshToken" "text",
    "idToken" "text",
    "accessTokenExpiresAt" timestamp with time zone,
    "refreshTokenExpiresAt" timestamp with time zone,
    "scope" "text",
    "password" "text",
    "createdAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE "neon_auth"."account" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "neon_auth"."invitation" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "organizationId" "uuid" NOT NULL,
    "email" "text" NOT NULL,
    "role" "text",
    "status" "text" NOT NULL,
    "expiresAt" timestamp with time zone NOT NULL,
    "createdAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "inviterId" "uuid" NOT NULL
);


ALTER TABLE "neon_auth"."invitation" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "neon_auth"."jwks" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "publicKey" "text" NOT NULL,
    "privateKey" "text" NOT NULL,
    "createdAt" timestamp with time zone NOT NULL,
    "expiresAt" timestamp with time zone
);


ALTER TABLE "neon_auth"."jwks" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "neon_auth"."member" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "organizationId" "uuid" NOT NULL,
    "userId" "uuid" NOT NULL,
    "role" "text" NOT NULL,
    "createdAt" timestamp with time zone NOT NULL
);


ALTER TABLE "neon_auth"."member" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "neon_auth"."organization" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "name" "text" NOT NULL,
    "slug" "text" NOT NULL,
    "logo" "text",
    "createdAt" timestamp with time zone NOT NULL,
    "metadata" "text"
);


ALTER TABLE "neon_auth"."organization" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "neon_auth"."project_config" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "name" "text" NOT NULL,
    "endpoint_id" "text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updated_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "trusted_origins" "jsonb" NOT NULL,
    "social_providers" "jsonb" NOT NULL,
    "email_provider" "jsonb",
    "email_and_password" "jsonb",
    "allow_localhost" boolean NOT NULL
);


ALTER TABLE "neon_auth"."project_config" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "neon_auth"."session" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "expiresAt" timestamp with time zone NOT NULL,
    "token" "text" NOT NULL,
    "createdAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp with time zone NOT NULL,
    "ipAddress" "text",
    "userAgent" "text",
    "userId" "uuid" NOT NULL,
    "impersonatedBy" "text",
    "activeOrganizationId" "text"
);


ALTER TABLE "neon_auth"."session" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "neon_auth"."user" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "name" "text" NOT NULL,
    "email" "text" NOT NULL,
    "emailVerified" boolean NOT NULL,
    "image" "text",
    "createdAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "role" "text",
    "banned" boolean,
    "banReason" "text",
    "banExpires" timestamp with time zone
);


ALTER TABLE "neon_auth"."user" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "neon_auth"."verification" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "identifier" "text" NOT NULL,
    "value" "text" NOT NULL,
    "expiresAt" timestamp with time zone NOT NULL,
    "createdAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE "neon_auth"."verification" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."agent_capabilities" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "agent_name" "text" NOT NULL,
    "capability_type" "public"."agent_capability_type" NOT NULL,
    "trust_score" numeric(4,3) DEFAULT 0.000,
    "total_proposals" integer DEFAULT 0,
    "approved_count" integer DEFAULT 0,
    "rejected_count" integer DEFAULT 0,
    "auto_approved_count" integer DEFAULT 0,
    "successful_implementations" integer DEFAULT 0,
    "failed_implementations" integer DEFAULT 0,
    "auto_approve_threshold" numeric(4,3) DEFAULT 0.900,
    "requires_review" boolean DEFAULT true,
    "description" "text",
    "created_at" timestamp with time zone DEFAULT "now"(),
    "updated_at" timestamp with time zone DEFAULT "now"(),
    CONSTRAINT "agent_capabilities_trust_score_check" CHECK ((("trust_score" >= (0)::numeric) AND ("trust_score" <= (1)::numeric)))
);


ALTER TABLE "public"."agent_capabilities" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."agent_proposals" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "capability_id" "uuid",
    "title" "text" NOT NULL,
    "proposed_change" "jsonb" NOT NULL,
    "rationale" "text" NOT NULL,
    "predicted_impact" "text",
    "supporting_evidence" "jsonb",
    "affected_extraction_ids" "uuid"[],
    "status" "public"."proposal_status" DEFAULT 'pending'::"public"."proposal_status",
    "auto_applied" boolean DEFAULT false,
    "reviewed_by" "text",
    "reviewed_at" timestamp with time zone,
    "review_notes" "text",
    "implemented_at" timestamp with time zone,
    "implementation_details" "jsonb",
    "actual_impact" "text",
    "success_measured" boolean DEFAULT false,
    "success_score" numeric(4,3),
    "measurement_details" "jsonb",
    "measured_at" timestamp with time zone,
    "reverted_at" timestamp with time zone,
    "revert_reason" "text",
    "created_at" timestamp with time zone DEFAULT "now"(),
    "updated_at" timestamp with time zone DEFAULT "now"()
);


ALTER TABLE "public"."agent_proposals" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."agent_trust_history" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "capability_id" "uuid",
    "previous_score" numeric(4,3),
    "new_score" numeric(4,3),
    "change_reason" "text" NOT NULL,
    "proposal_id" "uuid",
    "changed_by" "text",
    "created_at" timestamp with time zone DEFAULT "now"()
);


ALTER TABLE "public"."agent_trust_history" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."improvement_suggestions" (
    "suggestion_id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "category" "public"."suggestion_category" NOT NULL,
    "title" "text" NOT NULL,
    "evidence" "text" NOT NULL,
    "current_state" "text" NOT NULL,
    "proposed_change" "text" NOT NULL,
    "impact_count" integer DEFAULT 0,
    "confidence" "public"."suggestion_confidence" NOT NULL,
    "extraction_ids" "uuid"[] DEFAULT '{}'::"uuid"[],
    "status" "public"."suggestion_status" DEFAULT 'pending'::"public"."suggestion_status",
    "review_decision" "text",
    "reviewed_at" timestamp with time zone,
    "review_notes" "text",
    "notion_page_id" "text",
    "created_at" timestamp with time zone DEFAULT "now"(),
    "updated_at" timestamp with time zone DEFAULT "now"(),
    "error_log" "jsonb" DEFAULT '[]'::"jsonb",
    "error_count" integer DEFAULT 0,
    "last_error_at" timestamp with time zone,
    CONSTRAINT "improvement_suggestions_review_decision_check" CHECK (("review_decision" = ANY (ARRAY['approve'::"text", 'reject'::"text", 'modified'::"text"])))
);


ALTER TABLE "public"."improvement_suggestions" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."staging_extractions" (
    "extraction_id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "pipeline_run_id" "uuid" NOT NULL,
    "snapshot_id" "uuid" NOT NULL,
    "agent_id" "text" NOT NULL,
    "agent_version" "text",
    "candidate_type" "public"."candidate_type" NOT NULL,
    "candidate_key" "text" NOT NULL,
    "candidate_payload" "jsonb" NOT NULL,
    "ecosystem" "public"."ecosystem_type" NOT NULL,
    "confidence_score" numeric(3,2) NOT NULL,
    "confidence_reason" "text" NOT NULL,
    "evidence" "jsonb" NOT NULL,
    "status" "public"."candidate_status" DEFAULT 'pending'::"public"."candidate_status" NOT NULL,
    "promoted_to_id" "uuid",
    "promoted_at" timestamp without time zone,
    "merged_into_id" "uuid",
    "created_at" timestamp without time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp without time zone DEFAULT "now"(),
    "evidence_checksum" "text",
    "evidence_byte_offset" integer,
    "evidence_byte_length" integer,
    "lineage_verified" boolean DEFAULT false,
    "lineage_verified_at" timestamp with time zone,
    "lineage_confidence" numeric(3,2),
    "lineage_verification_details" "jsonb",
    "extraction_attempt" integer DEFAULT 1,
    "is_reextraction" boolean DEFAULT false,
    "reextraction_reason" "text",
    "original_extraction_id" "uuid",
    "requires_mandatory_review" boolean DEFAULT false,
    "mandatory_review_reason" "text",
    "extracted_by_thread_id" "text",
    "notion_page_id" "text",
    "notion_synced_at" timestamp with time zone,
    "notion_last_sync_attempt" timestamp with time zone,
    "notion_sync_error" "text",
    "evidence_type" "public"."evidence_type",
    "reviewed_at" timestamp with time zone,
    "review_decision" "text",
    "review_notes" "text",
    "error_log" "jsonb" DEFAULT '[]'::"jsonb",
    "error_count" integer DEFAULT 0,
    "last_error_at" timestamp with time zone,
    "current_revision" integer DEFAULT 1,
    "latest_decision_id" "uuid",
    "assigned_to" "text",
    "promoted_to_entity_id" "uuid",
    "promotion_action" "text",
    "promotion_error" "text",
    "source_organization_id" "uuid",
    "submitted_by_user_id" "uuid",
    "verified_by_user_id" "uuid",
    "verified_at" timestamp with time zone,
    "sharing_status" "public"."sharing_status" DEFAULT 'pending_review'::"public"."sharing_status",
    CONSTRAINT "lineage_verified_requires_confidence" CHECK (((NOT "lineage_verified") OR ("lineage_confidence" IS NOT NULL))),
    CONSTRAINT "reextraction_must_reference_original" CHECK (((NOT "is_reextraction") OR ("original_extraction_id" IS NOT NULL))),
    CONSTRAINT "staging_extractions_confidence_score_check" CHECK ((("confidence_score" >= 0.0) AND ("confidence_score" <= 1.0))),
    CONSTRAINT "staging_extractions_promotion_action_check" CHECK (("promotion_action" = ANY (ARRAY['created'::"text", 'merged'::"text", 'skipped'::"text", 'error'::"text"]))),
    CONSTRAINT "staging_extractions_review_decision_check" CHECK (("review_decision" = ANY (ARRAY['approve'::"text", 'reject'::"text", 'modified'::"text"]))),
    CONSTRAINT "valid_lineage_confidence" CHECK ((("lineage_confidence" IS NULL) OR (("lineage_confidence" >= (0)::numeric) AND ("lineage_confidence" <= (1)::numeric))))
);


ALTER TABLE "public"."staging_extractions" OWNER TO "postgres";


COMMENT ON COLUMN "public"."staging_extractions"."promoted_at" IS 'Timestamp when this extraction was promoted to core_entities. NULL = not yet promoted.';



COMMENT ON COLUMN "public"."staging_extractions"."evidence_checksum" IS 'SHA256 checksum of evidence raw_text for integrity verification';



COMMENT ON COLUMN "public"."staging_extractions"."evidence_byte_offset" IS 'Byte offset where evidence quote appears in source snapshot payload';



COMMENT ON COLUMN "public"."staging_extractions"."lineage_confidence" IS '0.0 to 1.0 confidence that extraction can be traced to source (1.0 = perfect lineage)';



COMMENT ON COLUMN "public"."staging_extractions"."extraction_attempt" IS '1 = first attempt, 2 = re-extraction after low confidence';



COMMENT ON COLUMN "public"."staging_extractions"."notion_page_id" IS 'Notion page ID for this extraction (enables bidirectional sync)';



COMMENT ON COLUMN "public"."staging_extractions"."notion_synced_at" IS 'Timestamp when this extraction was successfully pushed to Notion';



COMMENT ON COLUMN "public"."staging_extractions"."current_revision" IS 'Revision number - increments when human edits the extraction';



COMMENT ON COLUMN "public"."staging_extractions"."latest_decision_id" IS 'Foreign key to the most recent validation_decision for this extraction';



COMMENT ON COLUMN "public"."staging_extractions"."assigned_to" IS 'Optional: Notion user ID assigned to review this extraction';



COMMENT ON COLUMN "public"."staging_extractions"."promoted_to_entity_id" IS 'Foreign key to the core_entities entry created or merged during promotion. NULL if not promoted.';



COMMENT ON COLUMN "public"."staging_extractions"."promotion_action" IS 'Action taken during promotion: created (new entity), merged (with existing), skipped (already promoted), error (promotion failed)';



COMMENT ON COLUMN "public"."staging_extractions"."promotion_error" IS 'Error message if promotion failed. NULL if successful or not attempted.';



COMMENT ON COLUMN "public"."staging_extractions"."source_organization_id" IS 'Which organization owns the source this extraction came from';



COMMENT ON COLUMN "public"."staging_extractions"."sharing_status" IS 'Workflow state: private (org only) → pending_review → shared (in collective)';



CREATE OR REPLACE VIEW "public"."all_errors" WITH ("security_invoker"='true') AS
 SELECT 'staging_extraction'::"text" AS "source_table",
    ("staging_extractions"."extraction_id")::"text" AS "record_id",
    "staging_extractions"."candidate_key" AS "record_name",
    "staging_extractions"."error_log",
    "staging_extractions"."error_count",
    "staging_extractions"."last_error_at",
    "staging_extractions"."created_at",
    "staging_extractions"."updated_at"
   FROM "public"."staging_extractions"
  WHERE ("staging_extractions"."error_count" > 0)
UNION ALL
 SELECT 'improvement_suggestion'::"text" AS "source_table",
    ("improvement_suggestions"."suggestion_id")::"text" AS "record_id",
    "improvement_suggestions"."title" AS "record_name",
    "improvement_suggestions"."error_log",
    "improvement_suggestions"."error_count",
    "improvement_suggestions"."last_error_at",
    "improvement_suggestions"."created_at",
    "improvement_suggestions"."updated_at"
   FROM "public"."improvement_suggestions"
  WHERE ("improvement_suggestions"."error_count" > 0);


ALTER VIEW "public"."all_errors" OWNER TO "postgres";


COMMENT ON VIEW "public"."all_errors" IS 'Aggregated view of all errors across agent tables';



CREATE TABLE IF NOT EXISTS "public"."answer_evidence" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "conversation_id" "uuid" NOT NULL,
    "message_id" "uuid" NOT NULL,
    "source_type" "public"."evidence_source_type" NOT NULL,
    "source_id" "uuid",
    "source_title" "text" NOT NULL,
    "source_excerpt" "text",
    "source_url" "text",
    "source_metadata" "jsonb",
    "relevance_score" double precision,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."answer_evidence" OWNER TO "postgres";


COMMENT ON TABLE "public"."answer_evidence" IS 'Sources used to generate each answer. Enables the evidence strip UI.';



COMMENT ON COLUMN "public"."answer_evidence"."source_excerpt" IS 'Snapshot of the relevant text at answer time. Ensures citation stability.';



CREATE TABLE IF NOT EXISTS "public"."answer_metadata" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "message_id" "uuid" NOT NULL,
    "collective_source_count" integer DEFAULT 0 NOT NULL,
    "notebook_source_count" integer DEFAULT 0 NOT NULL,
    "confidence" "public"."confidence_level" DEFAULT 'medium'::"public"."confidence_level" NOT NULL,
    "freshness_days" integer,
    "model_provider" "text",
    "model_name" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."answer_metadata" OWNER TO "postgres";


COMMENT ON TABLE "public"."answer_metadata" IS 'Aggregated metadata for each answer (confidence, source counts, model info).';



CREATE TABLE IF NOT EXISTS "public"."app_settings" (
    "key" "text" NOT NULL,
    "value" "jsonb" NOT NULL,
    "description" "text",
    "updated_at" timestamp with time zone DEFAULT "now"()
);


ALTER TABLE "public"."app_settings" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."knowledge_epistemics" (
    "extraction_id" "uuid" NOT NULL,
    "domain" "text" NOT NULL,
    "claim_summary" "text",
    "observer_id" "text",
    "observer_type" "text",
    "contact_mode" "public"."contact_mode" DEFAULT 'derived'::"public"."contact_mode" NOT NULL,
    "contact_strength" numeric(3,2) DEFAULT 0.30 NOT NULL,
    "signal_type" "public"."signal_type" DEFAULT 'text'::"public"."signal_type" NOT NULL,
    "evidence_ref" "jsonb",
    "pattern_storage" "public"."pattern_storage" DEFAULT 'externalized'::"public"."pattern_storage" NOT NULL,
    "representation_media" "text"[] DEFAULT ARRAY['text'::"text"] NOT NULL,
    "episode_id" "uuid",
    "sequence_role" "public"."sequence_role" DEFAULT 'none'::"public"."sequence_role" NOT NULL,
    "dependencies" "jsonb",
    "relational_notes" "text",
    "validity_conditions" "jsonb",
    "assumptions" "text"[],
    "scope" "text",
    "observed_at" timestamp with time zone,
    "valid_from" timestamp with time zone,
    "valid_to" timestamp with time zone,
    "refresh_trigger" "text",
    "staleness_risk" numeric(3,2) DEFAULT 0.20 NOT NULL,
    "author_id" "text",
    "intent" "public"."author_intent" DEFAULT 'unknown'::"public"."author_intent" NOT NULL,
    "confidence" numeric(3,2),
    "uncertainty_notes" "text",
    "reenactment_required" boolean DEFAULT false NOT NULL,
    "practice_interval" "text",
    "skill_transferability" "public"."transferability" DEFAULT 'portable'::"public"."transferability" NOT NULL,
    "identified_loss_modes" "public"."loss_mode"[],
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "knowledge_epistemics_confidence_check" CHECK ((("confidence" IS NULL) OR (("confidence" >= (0)::numeric) AND ("confidence" <= (1)::numeric)))),
    CONSTRAINT "knowledge_epistemics_contact_strength_check" CHECK ((("contact_strength" >= 0.00) AND ("contact_strength" <= 1.00))),
    CONSTRAINT "knowledge_epistemics_staleness_risk_check" CHECK ((("staleness_risk" >= 0.00) AND ("staleness_risk" <= 1.00)))
);


ALTER TABLE "public"."knowledge_epistemics" OWNER TO "postgres";


COMMENT ON TABLE "public"."knowledge_epistemics" IS 'Epistemic metadata sidecar for staging_extractions, mapping to the 7-question Knowledge Capture Checklist';



COMMENT ON COLUMN "public"."knowledge_epistemics"."observer_id" IS 'Who observed this knowledge (agent ID, human ID, instrument ID)';



COMMENT ON COLUMN "public"."knowledge_epistemics"."contact_strength" IS 'Continuous measure (0.0-1.0) of observer coupling to phenomenon';



COMMENT ON COLUMN "public"."knowledge_epistemics"."pattern_storage" IS 'Where accumulated historical patterns live: internalized (body/nervous system) vs externalized (symbols/records)';



COMMENT ON COLUMN "public"."knowledge_epistemics"."dependencies" IS 'JSONB array of entity keys or extraction_ids that must remain connected for this knowledge to work';



COMMENT ON COLUMN "public"."knowledge_epistemics"."validity_conditions" IS 'JSONB object describing conditions under which this knowledge holds (versions, configs, environmental constraints)';



COMMENT ON COLUMN "public"."knowledge_epistemics"."staleness_risk" IS 'Risk (0.0-1.0) that this knowledge has become stale or invalid due to system changes';



COMMENT ON COLUMN "public"."knowledge_epistemics"."intent" IS 'Why this was written - helps detect pedagogical distortion, false authority, compliance theater';



COMMENT ON COLUMN "public"."knowledge_epistemics"."reenactment_required" IS 'TRUE if this knowledge requires ongoing practice/reenactment to maintain (embodied skills that degrade without use)';



COMMENT ON COLUMN "public"."knowledge_epistemics"."identified_loss_modes" IS 'Array of specific loss modes detected for this knowledge (e.g., embodiment_loss, practice_decay, context_collapse)';



CREATE OR REPLACE VIEW "public"."authorship_intent_analysis" WITH ("security_invoker"='true') AS
 SELECT "intent",
    "count"(*) AS "count",
    "avg"("contact_strength") AS "avg_contact_strength",
    "count"(*) FILTER (WHERE ('pedagogical_distortion'::"public"."loss_mode" = ANY ("identified_loss_modes"))) AS "pedagogical_distortion_count",
    "count"(*) FILTER (WHERE ("uncertainty_notes" IS NOT NULL)) AS "has_uncertainty_notes"
   FROM "public"."knowledge_epistemics"
  GROUP BY "intent"
  ORDER BY ("count"(*)) DESC;


ALTER VIEW "public"."authorship_intent_analysis" OWNER TO "postgres";


COMMENT ON VIEW "public"."authorship_intent_analysis" IS 'Distribution of knowledge by authorship intent, flagging pedagogical distortion risks';



CREATE TABLE IF NOT EXISTS "public"."builder_jobs" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "user_prompt" "text" NOT NULL,
    "component_type" "text" NOT NULL,
    "matched_patterns" "uuid"[] DEFAULT '{}'::"uuid"[],
    "status" "text" DEFAULT 'pending'::"text" NOT NULL,
    "stage" "text",
    "generated_code" "text",
    "generated_tests" "text",
    "generated_integration" "text",
    "syntax_valid" boolean,
    "tests_pass" boolean,
    "validation_errors" "jsonb" DEFAULT '{}'::"jsonb",
    "needs_human_review" boolean DEFAULT true,
    "review_notes" "text",
    "approved" boolean,
    "reviewed_at" timestamp without time zone,
    "reviewed_by" "text",
    "created_at" timestamp without time zone DEFAULT "now"(),
    "updated_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."builder_jobs" OWNER TO "postgres";


COMMENT ON TABLE "public"."builder_jobs" IS 'Builder agent workflow state and generated artifacts';



CREATE TABLE IF NOT EXISTS "public"."checkpoint_blobs" (
    "thread_id" "text" NOT NULL,
    "checkpoint_ns" "text" DEFAULT ''::"text" NOT NULL,
    "channel" "text" NOT NULL,
    "version" "text" NOT NULL,
    "type" "text" NOT NULL,
    "blob" "bytea"
);


ALTER TABLE "public"."checkpoint_blobs" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."checkpoint_migrations" (
    "v" integer NOT NULL
);


ALTER TABLE "public"."checkpoint_migrations" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."checkpoint_writes" (
    "thread_id" "text" NOT NULL,
    "checkpoint_ns" "text" DEFAULT ''::"text" NOT NULL,
    "checkpoint_id" "text" NOT NULL,
    "task_id" "text" NOT NULL,
    "idx" integer NOT NULL,
    "channel" "text" NOT NULL,
    "type" "text",
    "blob" "bytea" NOT NULL,
    "task_path" "text" DEFAULT ''::"text" NOT NULL
);


ALTER TABLE "public"."checkpoint_writes" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."checkpoints" (
    "thread_id" "text" NOT NULL,
    "checkpoint_ns" "text" DEFAULT ''::"text" NOT NULL,
    "checkpoint_id" "text" NOT NULL,
    "parent_checkpoint_id" "text",
    "type" "text",
    "checkpoint" "jsonb" NOT NULL,
    "metadata" "jsonb" DEFAULT '{}'::"jsonb" NOT NULL
);


ALTER TABLE "public"."checkpoints" OWNER TO "postgres";


CREATE OR REPLACE VIEW "public"."complete_epistemic_profile" WITH ("security_invoker"='true') AS
 SELECT "se"."extraction_id",
    "se"."candidate_key",
    "se"."candidate_type",
    "se"."ecosystem",
    "se"."status",
    "se"."confidence_score" AS "extraction_confidence",
    "ke"."domain",
    "ke"."claim_summary",
    "ke"."observer_id",
    "ke"."observer_type",
    "ke"."contact_mode",
    "ke"."contact_strength",
    "ke"."signal_type",
    "ke"."pattern_storage",
    "ke"."representation_media",
    "ke"."episode_id",
    "ke"."sequence_role",
    "ke"."dependencies",
    "ke"."validity_conditions",
    "ke"."assumptions",
    "ke"."scope",
    "ke"."observed_at",
    "ke"."valid_from",
    "ke"."valid_to",
    "ke"."refresh_trigger",
    "ke"."staleness_risk",
    "ke"."author_id",
    "ke"."intent" AS "author_intent",
    "ke"."confidence" AS "epistemic_confidence",
    "ke"."uncertainty_notes",
    "ke"."reenactment_required",
    "ke"."practice_interval",
    "ke"."skill_transferability",
    "ke"."identified_loss_modes",
    "se"."snapshot_id",
    "se"."created_at",
    "se"."updated_at"
   FROM ("public"."staging_extractions" "se"
     LEFT JOIN "public"."knowledge_epistemics" "ke" ON (("se"."extraction_id" = "ke"."extraction_id")));


ALTER VIEW "public"."complete_epistemic_profile" OWNER TO "postgres";


COMMENT ON VIEW "public"."complete_epistemic_profile" IS 'Complete epistemic metadata from migration 010 checklist-oriented framework';



CREATE TABLE IF NOT EXISTS "public"."conversations" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "user_id" "uuid" NOT NULL,
    "team_id" "uuid",
    "title" "text",
    "scope_collective" boolean DEFAULT true NOT NULL,
    "scope_notebook" boolean DEFAULT true NOT NULL,
    "mission_filter" "text",
    "domain_filter" "text",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "is_active" boolean DEFAULT true NOT NULL
);


ALTER TABLE "public"."conversations" OWNER TO "postgres";


COMMENT ON TABLE "public"."conversations" IS 'Chat sessions for the Ask surface. Scoped to user.';



CREATE TABLE IF NOT EXISTS "public"."core_entities" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "entity_type" "public"."entity_type" NOT NULL,
    "canonical_key" "text" NOT NULL,
    "name" "text" NOT NULL,
    "display_name" "text",
    "description" "text",
    "ecosystem" "public"."ecosystem_type",
    "namespace" "text",
    "attributes" "jsonb" DEFAULT '{}'::"jsonb",
    "source_snapshot_id" "uuid",
    "created_by_run_id" "uuid" NOT NULL,
    "version" integer DEFAULT 1 NOT NULL,
    "superseded_by_id" "uuid",
    "is_current" boolean DEFAULT true NOT NULL,
    "created_at" timestamp without time zone DEFAULT "now"(),
    "updated_at" timestamp without time zone DEFAULT "now"(),
    "verification_status" "text" DEFAULT 'pending'::"text",
    "verified_by" "text",
    "verified_at" timestamp with time zone,
    "epistemic_notes" "text",
    "notion_page_id" "text",
    "approval_source" "text",
    "contributed_by_org_id" "uuid",
    "verified_by_user_id" "uuid",
    CONSTRAINT "core_entities_approval_source_check" CHECK (("approval_source" = ANY (ARRAY['notion_webhook'::"text", 'manual_review'::"text", 'auto_promotion'::"text"]))),
    CONSTRAINT "core_entities_verification_status_check" CHECK (("verification_status" = ANY (ARRAY['pending'::"text", 'human_verified'::"text", 'auto_approved'::"text", 'needs_review'::"text"])))
);


ALTER TABLE "public"."core_entities" OWNER TO "postgres";


COMMENT ON COLUMN "public"."core_entities"."contributed_by_org_id" IS 'Attribution: which organization contributed this verified entity';



CREATE TABLE IF NOT EXISTS "public"."core_equivalences" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "entity_a_id" "uuid" NOT NULL,
    "entity_b_id" "uuid" NOT NULL,
    "confidence" numeric(3,2) NOT NULL,
    "evidence_text" "text",
    "source_snapshot_id" "uuid",
    "created_by_run_id" "uuid" NOT NULL,
    "is_validated" boolean DEFAULT false,
    "validated_by" "text",
    "validated_at" timestamp without time zone,
    "created_at" timestamp without time zone DEFAULT "now"(),
    CONSTRAINT "core_equivalences_confidence_check" CHECK ((("confidence" >= (0)::numeric) AND ("confidence" <= (1)::numeric)))
);


ALTER TABLE "public"."core_equivalences" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."training_interactions" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "thread_id" "text" NOT NULL,
    "timestamp" timestamp with time zone DEFAULT "now"(),
    "session_type" "text",
    "doc_chunk" "text",
    "doc_source" "text",
    "doc_chunk_start_line" integer,
    "doc_chunk_end_line" integer,
    "ai_extraction" "jsonb",
    "ai_raw_response" "text",
    "model_used" "text",
    "human_decision" "text",
    "human_correction" "jsonb",
    "correction_reason" "text",
    "correction_categories" "text"[],
    "latency_ms" integer,
    "token_count_input" integer,
    "token_count_output" integer,
    "created_at" timestamp with time zone DEFAULT "now"(),
    "curator_version" "text" DEFAULT '1.0'::"text"
);


ALTER TABLE "public"."training_interactions" OWNER TO "postgres";


CREATE OR REPLACE VIEW "public"."correction_patterns" WITH ("security_invoker"='true') AS
 SELECT "unnest"("correction_categories") AS "category",
    "count"(*) AS "occurrence_count",
    "array_agg"(DISTINCT "model_used") AS "models_affected"
   FROM "public"."training_interactions"
  WHERE ("human_decision" = 'corrected'::"text")
  GROUP BY ("unnest"("correction_categories"))
  ORDER BY ("count"(*)) DESC;


ALTER VIEW "public"."correction_patterns" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."crawl_items" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "source_id" "uuid" NOT NULL,
    "job_id" "uuid",
    "external_id" "text" NOT NULL,
    "external_url" "text",
    "item_path" "text",
    "item_type" "text",
    "title" "text",
    "content_hash" "text",
    "content_size_bytes" integer,
    "processed_at" timestamp with time zone,
    "extraction_id" "uuid",
    "first_seen_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "last_seen_at" timestamp with time zone DEFAULT "now"(),
    "last_modified_at" timestamp with time zone,
    "is_deleted" boolean DEFAULT false,
    "provider_metadata" "jsonb"
);


ALTER TABLE "public"."crawl_items" OWNER TO "postgres";


COMMENT ON TABLE "public"."crawl_items" IS 'Items discovered during crawls. Links to extractions when processed.';



CREATE TABLE IF NOT EXISTS "public"."crawl_jobs" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "source_id" "uuid" NOT NULL,
    "status" "public"."crawl_status" DEFAULT 'pending'::"public"."crawl_status" NOT NULL,
    "priority" integer DEFAULT 0,
    "started_at" timestamp with time zone,
    "completed_at" timestamp with time zone,
    "items_found" integer DEFAULT 0,
    "items_processed" integer DEFAULT 0,
    "items_failed" integer DEFAULT 0,
    "current_item" "text",
    "error_message" "text",
    "retry_count" integer DEFAULT 0,
    "max_retries" integer DEFAULT 3,
    "triggered_by" "text",
    "job_metadata" "jsonb",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."crawl_jobs" OWNER TO "postgres";


COMMENT ON TABLE "public"."crawl_jobs" IS 'Queue of crawl jobs to be processed. Workers claim jobs via claim_next_crawl_job().';



CREATE TABLE IF NOT EXISTS "public"."crawled_sources" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "source_url" "text" NOT NULL,
    "source_type" "text" NOT NULL,
    "source_ecosystem" "public"."source_ecosystem",
    "content_hash" "text",
    "content_size" integer,
    "first_crawled_at" timestamp without time zone DEFAULT "now"() NOT NULL,
    "last_crawled_at" timestamp without time zone DEFAULT "now"() NOT NULL,
    "crawl_count" integer DEFAULT 1,
    "findings_extracted" integer DEFAULT 0,
    "last_extraction_status" "text",
    "last_extraction_error" "text",
    "next_crawl_after" timestamp without time zone,
    "crawl_priority" integer DEFAULT 0
);


ALTER TABLE "public"."crawled_sources" OWNER TO "postgres";


COMMENT ON TABLE "public"."crawled_sources" IS 'Registry of all URLs and files we have processed. Prevents re-crawling and tracks changes.';



CREATE TABLE IF NOT EXISTS "public"."curator_errors" (
    "id" integer NOT NULL,
    "url" "text" NOT NULL,
    "error_message" "text" NOT NULL,
    "stack_trace" "text",
    "error_context" "jsonb",
    "created_at" timestamp with time zone DEFAULT "now"(),
    "notion_page_id" "text",
    "notion_synced_at" timestamp with time zone,
    "notion_last_sync_attempt" timestamp with time zone,
    "notion_sync_error" "text"
);


ALTER TABLE "public"."curator_errors" OWNER TO "postgres";


COMMENT ON TABLE "public"."curator_errors" IS 'Curator agent errors logged for Notion integration';



COMMENT ON COLUMN "public"."curator_errors"."notion_page_id" IS 'Notion page ID where this error was logged (for linking)';



CREATE SEQUENCE IF NOT EXISTS "public"."curator_errors_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."curator_errors_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."curator_errors_id_seq" OWNED BY "public"."curator_errors"."id";



CREATE TABLE IF NOT EXISTS "public"."curator_jobs" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "raw_capture_text" "text" NOT NULL,
    "source_url" "text",
    "status" "text" DEFAULT 'pending'::"text" NOT NULL,
    "stage" "text",
    "generated_entry_id" "uuid",
    "quality_issues" "jsonb" DEFAULT '{}'::"jsonb",
    "duplicate_of" "uuid",
    "needs_human_review" boolean DEFAULT false,
    "review_notes" "text",
    "approved" boolean,
    "reviewed_at" timestamp without time zone,
    "reviewed_by" "text",
    "created_at" timestamp without time zone DEFAULT "now"(),
    "updated_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."curator_jobs" OWNER TO "postgres";


COMMENT ON TABLE "public"."curator_jobs" IS 'Curator agent workflow state and outputs';



CREATE TABLE IF NOT EXISTS "public"."curator_reports" (
    "id" integer NOT NULL,
    "run_date" timestamp with time zone DEFAULT "now"(),
    "urls_processed" integer DEFAULT 0,
    "urls_successful" integer DEFAULT 0,
    "urls_failed" integer DEFAULT 0,
    "total_extractions" integer DEFAULT 0,
    "summary" "text",
    "langsmith_trace_url" "text",
    "run_details" "jsonb",
    "pipeline_run_id" "uuid",
    "notion_page_id" "text",
    "notion_synced_at" timestamp with time zone,
    "notion_last_sync_attempt" timestamp with time zone,
    "notion_sync_error" "text"
);


ALTER TABLE "public"."curator_reports" OWNER TO "postgres";


COMMENT ON TABLE "public"."curator_reports" IS 'Curator batch completion reports for Notion integration';



CREATE SEQUENCE IF NOT EXISTS "public"."curator_reports_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE "public"."curator_reports_id_seq" OWNER TO "postgres";


ALTER SEQUENCE "public"."curator_reports_id_seq" OWNED BY "public"."curator_reports"."id";



CREATE TABLE IF NOT EXISTS "public"."derived_doc_chunks" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "source_snapshot_id" "uuid" NOT NULL,
    "pipeline_run_id" "uuid" NOT NULL,
    "entity_id" "uuid",
    "chunk_index" integer NOT NULL,
    "chunk_text" "text" NOT NULL,
    "chunk_hash" "text" NOT NULL,
    "chunk_strategy" "text" NOT NULL,
    "chunk_size_tokens" integer,
    "overlap_tokens" integer,
    "chunk_version" integer DEFAULT 1 NOT NULL,
    "embedding_status" "public"."stage_status" DEFAULT 'pending'::"public"."stage_status",
    "created_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."derived_doc_chunks" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."derived_graph_edges" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "source_snapshot_id" "uuid",
    "pipeline_run_id" "uuid" NOT NULL,
    "source_node_id" "uuid" NOT NULL,
    "target_node_id" "uuid" NOT NULL,
    "edge_type" "public"."edge_type" NOT NULL,
    "weight" numeric(5,4) DEFAULT 1.0,
    "properties" "jsonb" DEFAULT '{}'::"jsonb",
    "cascade_domain" "text",
    "is_critical" boolean DEFAULT false,
    "evidence_text" "text",
    "confidence" numeric(3,2),
    "created_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."derived_graph_edges" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."derived_graph_nodes" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "entity_id" "uuid" NOT NULL,
    "source_snapshot_id" "uuid",
    "pipeline_run_id" "uuid" NOT NULL,
    "node_type" "text" NOT NULL,
    "label" "text" NOT NULL,
    "properties" "jsonb" DEFAULT '{}'::"jsonb",
    "in_degree" integer,
    "out_degree" integer,
    "pagerank" numeric(10,8),
    "created_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."derived_graph_nodes" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."derived_model_scores" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "entity_id" "uuid" NOT NULL,
    "source_snapshot_id" "uuid",
    "pipeline_run_id" "uuid" NOT NULL,
    "score_type" "text" NOT NULL,
    "score_value" numeric(5,4) NOT NULL,
    "score_model" "text" NOT NULL,
    "score_version" "text",
    "reasoning" "text",
    "contributing_factors" "jsonb",
    "created_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."derived_model_scores" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."detected_risks" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "scan_id" "uuid" NOT NULL,
    "pattern_id" "uuid" NOT NULL,
    "file_path" "text" NOT NULL,
    "line_number" integer,
    "code_snippet" "text",
    "severity" "text" NOT NULL,
    "description" "text" NOT NULL,
    "suggested_fix" "text",
    "cascade_risk" boolean DEFAULT false,
    "affected_nodes" "uuid"[] DEFAULT '{}'::"uuid"[],
    "resolved" boolean DEFAULT false,
    "resolution_notes" "text",
    "resolved_at" timestamp without time zone,
    "created_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."detected_risks" OWNER TO "postgres";


COMMENT ON TABLE "public"."detected_risks" IS 'Individual risk findings from scans';



CREATE TABLE IF NOT EXISTS "public"."entity_alias" (
    "alias_id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "alias_text" "text" NOT NULL,
    "canonical_key" "text",
    "canonical_entity_id" "uuid",
    "source_snapshot_id" "uuid" NOT NULL,
    "evidence" "jsonb",
    "confidence" numeric(3,2),
    "alias_type" "text",
    "ecosystem" "public"."ecosystem_type",
    "resolution_status" "text" DEFAULT 'unresolved'::"text",
    "created_at" timestamp with time zone DEFAULT "now"(),
    "resolved_at" timestamp with time zone,
    "resolved_by" "text",
    CONSTRAINT "entity_alias_confidence_check" CHECK ((("confidence" >= (0)::numeric) AND ("confidence" <= (1)::numeric)))
);


ALTER TABLE "public"."entity_alias" OWNER TO "postgres";


COMMENT ON TABLE "public"."entity_alias" IS 'Tracks synonyms and alternative names for entities (e.g., "MSP430" = "MSP430FR Microcontroller")';



COMMENT ON COLUMN "public"."entity_alias"."alias_text" IS 'The alternative name/synonym found in documentation';



COMMENT ON COLUMN "public"."entity_alias"."canonical_key" IS 'The canonical/official name once resolved';



COMMENT ON COLUMN "public"."entity_alias"."resolution_status" IS 'unresolved = not matched to entity yet, resolved = matched, rejected = invalid alias';



CREATE TABLE IF NOT EXISTS "public"."knowledge_enrichment" (
    "enrichment_id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "primary_entity_id" "uuid" NOT NULL,
    "enrichment_type" "text" NOT NULL,
    "source_entity_id" "uuid",
    "source_extraction_id" "uuid",
    "alias_name" "text",
    "merged_attributes" "jsonb",
    "conflict_resolution" "jsonb",
    "confidence_boost" numeric(3,2),
    "enriched_by" "text" NOT NULL,
    "enriched_at" timestamp with time zone DEFAULT "now"(),
    "enrichment_notes" "text",
    "created_at" timestamp with time zone DEFAULT "now"(),
    "standard" "text",
    "standard_version" "text",
    "standard_key" "text",
    "standard_name" "text",
    "standard_constraints" "jsonb",
    CONSTRAINT "check_standard_mapping_fields" CHECK ((("enrichment_type" <> 'standard_mapping'::"text") OR (("standard" IS NOT NULL) AND ("standard_key" IS NOT NULL) AND ("standard_name" IS NOT NULL)))),
    CONSTRAINT "knowledge_enrichment_enrichment_type_check" CHECK (("enrichment_type" = ANY (ARRAY['alias'::"text", 'duplicate_merge'::"text", 'cross_source'::"text", 'temporal_update'::"text", 'epistemic_refinement'::"text", 'standard_mapping'::"text"])))
);


ALTER TABLE "public"."knowledge_enrichment" OWNER TO "postgres";


COMMENT ON TABLE "public"."knowledge_enrichment" IS 'Enrichment data for core entities including aliases, duplicates, and standard mappings.

  Example standard_mapping records:

  1. XTCE/YAMCS Parameter mapping:
     enrichment_type = ''standard_mapping''
     standard = ''xtce''
     standard_version = ''1.2''
     standard_key = ''Parameter''
     standard_name = ''EPS_BattV''
     standard_constraints = {
       "namespace": "/PROVES/EPS",
       "container": "EPSTelemetryContainer",
       "subsystem": "PowerSubsystem"
     }

  2. SysML v2 Block mapping:
     enrichment_type = ''standard_mapping''
     standard = ''sysml_v2''
     standard_version = ''2.0''
     standard_key = ''Block''
     standard_name = ''RadioDriver''
     standard_constraints = {
       "subsystem": "CommunicationsSubsystem",
       "stereotype": "<<Software>>"
     }

  3. OWL Class mapping:
     enrichment_type = ''standard_mapping''
     standard = ''owl''
     standard_version = ''2.0''
     standard_key = ''Class''
     standard_name = ''RadioDriver''
     standard_constraints = {
       "ontology_uri": "http://proves.space/ontology",
       "namespace": "proves"
     }

  4. PyTorch Geometric node mapping:
     enrichment_type = ''standard_mapping''
     standard = ''pytorch_geometric''
     standard_version = ''2.5.0''
     standard_key = ''Node''
     standard_name = ''fprime_component_radiodriver''
     standard_constraints = {
       "node_type": "software_component",
       "graph_id": "fprime_v3.4.3"
     }';



COMMENT ON COLUMN "public"."knowledge_enrichment"."standard" IS 'Standard name for standard_mapping enrichments (e.g., "xtce", "sysml_v2", "owl", "graphml")';



COMMENT ON COLUMN "public"."knowledge_enrichment"."standard_version" IS 'Version of the standard (e.g., "1.2", "v2.0")';



COMMENT ON COLUMN "public"."knowledge_enrichment"."standard_key" IS 'Entity type or class in the standard (e.g., XTCE: "Parameter", "MetaCommand"; SysML: "Block", "Port")';



COMMENT ON COLUMN "public"."knowledge_enrichment"."standard_name" IS 'Name of entity in standard namespace (e.g., "EPS_BattV", "RadioDriver")';



COMMENT ON COLUMN "public"."knowledge_enrichment"."standard_constraints" IS 'JSONB containing standard-specific constraints like:
   - namespace: XTCE namespace path
   - container: XTCE container name
   - subsystem: SysML subsystem
   - stereotype: SysML stereotype
   - ontology_uri: OWL ontology URI
   Examples:
   {"namespace": "/PROVES/EPS", "container": "TelemetryContainer"}
   {"subsystem": "PowerSubsystem", "stereotype": "<<Hardware>>"}';



COMMENT ON CONSTRAINT "check_standard_mapping_fields" ON "public"."knowledge_enrichment" IS 'Ensures standard, standard_key, and standard_name are populated for standard_mapping enrichments';



CREATE OR REPLACE VIEW "public"."entity_aliases" WITH ("security_invoker"='true') AS
 SELECT "ke"."primary_entity_id",
    "ce"."canonical_key" AS "primary_key",
    "ce"."name" AS "primary_name",
    "ke"."alias_name",
    "ke"."enriched_at",
    "ke"."enriched_by"
   FROM ("public"."knowledge_enrichment" "ke"
     JOIN "public"."core_entities" "ce" ON (("ke"."primary_entity_id" = "ce"."id")))
  WHERE (("ke"."enrichment_type" = 'alias'::"text") AND ("ce"."is_current" = true));


ALTER VIEW "public"."entity_aliases" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."episodic_entities" (
    "episode_id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "episode_type" "text" NOT NULL,
    "episode_name" "text",
    "episode_key" "text",
    "start_time" timestamp with time zone,
    "end_time" timestamp with time zone,
    "duration_estimate" "text",
    "affected_components" "jsonb",
    "snapshot_id" "uuid",
    "evidence" "jsonb",
    "confidence" numeric(3,2),
    "created_at" timestamp with time zone DEFAULT "now"(),
    "created_by_agent" "text",
    "ecosystem" "public"."ecosystem_type",
    CONSTRAINT "episodic_entities_confidence_check" CHECK ((("confidence" >= (0)::numeric) AND ("confidence" <= (1)::numeric))),
    CONSTRAINT "valid_time_range" CHECK ((("start_time" IS NULL) OR ("end_time" IS NULL) OR ("start_time" <= "end_time")))
);


ALTER TABLE "public"."episodic_entities" OWNER TO "postgres";


COMMENT ON TABLE "public"."episodic_entities" IS 'Temporal events as first-class entities (e.g., thermal cycling episodes, integration phases) that enable causal reasoning about history-dependent degradation';



COMMENT ON COLUMN "public"."episodic_entities"."episode_type" IS 'Type of temporal event: thermal_cycle, vibration_test, student_rotation, design_review, etc.';



COMMENT ON COLUMN "public"."episodic_entities"."affected_components" IS 'JSONB array of component extraction IDs affected by this episode, enabling GNN to reason about cumulative effects';



CREATE TABLE IF NOT EXISTS "public"."equivalences" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "ecosystem_a" "public"."source_ecosystem" NOT NULL,
    "name_a" "text" NOT NULL,
    "ecosystem_b" "public"."source_ecosystem" NOT NULL,
    "name_b" "text" NOT NULL,
    "confidence" numeric(3,2) NOT NULL,
    "evidence_finding_id" "uuid",
    "status" "public"."finding_status" DEFAULT 'raw'::"public"."finding_status" NOT NULL,
    "validated_by" "text",
    "validated_at" timestamp without time zone,
    "canonical_name" "text",
    "canonical_node_id" "uuid",
    "created_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."equivalences" OWNER TO "postgres";


COMMENT ON TABLE "public"."equivalences" IS 'Cross-ecosystem concept mappings. When F Prime calls something one name and ProvesKit calls it another, we track that here.';



CREATE TABLE IF NOT EXISTS "public"."validation_decisions" (
    "decision_id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "extraction_id" "uuid" NOT NULL,
    "decided_by" "text" NOT NULL,
    "decider_type" "public"."decider_type" NOT NULL,
    "decision" "public"."validation_decision_type" NOT NULL,
    "decision_reason" "text" NOT NULL,
    "canonical_id" "uuid",
    "merged_into_extraction_id" "uuid",
    "confidence_at_decision" numeric(3,2),
    "evidence_at_decision" "jsonb",
    "feedback" "jsonb",
    "decided_at" timestamp without time zone DEFAULT "now"() NOT NULL,
    "created_at" timestamp without time zone DEFAULT "now"() NOT NULL,
    "lineage_check_passed" boolean DEFAULT true,
    "lineage_check_details" "jsonb",
    "before_payload" "jsonb",
    "after_payload" "jsonb",
    "patch" "jsonb",
    "source" "text",
    "rejection_category" "public"."rejection_category",
    "human_confidence_override" numeric(3,2),
    "confidence_override_reason" "text",
    "source_flagged" boolean DEFAULT false,
    "source_flag_reason" "text",
    CONSTRAINT "override_requires_reason" CHECK ((("human_confidence_override" IS NULL) OR ("confidence_override_reason" IS NOT NULL))),
    CONSTRAINT "reject_requires_category" CHECK ((("decision" <> 'reject'::"public"."validation_decision_type") OR ("rejection_category" IS NOT NULL))),
    CONSTRAINT "source_flag_requires_reason" CHECK ((("source_flagged" = false) OR ("source_flag_reason" IS NOT NULL))),
    CONSTRAINT "validation_decisions_human_confidence_override_check" CHECK ((("human_confidence_override" IS NULL) OR (("human_confidence_override" >= (0)::numeric) AND ("human_confidence_override" <= (1)::numeric))))
);


ALTER TABLE "public"."validation_decisions" OWNER TO "postgres";


COMMENT ON COLUMN "public"."validation_decisions"."decided_by" IS 'Notion user ID who made the decision, or "system" for automated actions (maps to actor_id)';



COMMENT ON COLUMN "public"."validation_decisions"."decision" IS 'What action was taken: accept, reject, edit, merge, request_more_evidence, flag_for_review (maps to action_type)';



COMMENT ON COLUMN "public"."validation_decisions"."decision_reason" IS 'Human-provided reason for the decision (from review notes or comment) (maps to reason)';



COMMENT ON COLUMN "public"."validation_decisions"."lineage_check_passed" IS 'Whether lineage verification passed during validation';



COMMENT ON COLUMN "public"."validation_decisions"."before_payload" IS 'Original candidate_payload before edit (for edit actions only)';



COMMENT ON COLUMN "public"."validation_decisions"."after_payload" IS 'Modified candidate_payload after edit (for edit actions only)';



COMMENT ON COLUMN "public"."validation_decisions"."patch" IS 'JSON Patch format of changes (alternative to before/after)';



COMMENT ON COLUMN "public"."validation_decisions"."source" IS 'Notion webhook ID for idempotency - prevents duplicate processing';



COMMENT ON COLUMN "public"."validation_decisions"."rejection_category" IS 'Structured rejection reason from taxonomy. Required when decision = reject.';



COMMENT ON COLUMN "public"."validation_decisions"."human_confidence_override" IS 'Reviewer''s confidence assessment (0.0-1.0) when they disagree with AI. NULL means agreement.';



COMMENT ON COLUMN "public"."validation_decisions"."confidence_override_reason" IS 'Why the reviewer disagreed with AI confidence. Required when override is set.';



COMMENT ON COLUMN "public"."validation_decisions"."source_flagged" IS 'TRUE if reviewer flagged the source as questionable/unreliable.';



COMMENT ON COLUMN "public"."validation_decisions"."source_flag_reason" IS 'Why the source was flagged. Required when source_flagged = TRUE.';



CREATE OR REPLACE VIEW "public"."extraction_edit_history" WITH ("security_invoker"='true') AS
 SELECT "e"."extraction_id",
    "e"."candidate_key",
    "e"."current_revision",
    "d"."decision_id",
    "d"."decision" AS "action_type",
    "d"."decided_by" AS "actor_id",
    "d"."decided_at" AS "timestamp",
    "d"."decision_reason" AS "reason",
        CASE
            WHEN ("d"."before_payload" IS NOT NULL) THEN 'has_diff'::"text"
            ELSE 'no_diff'::"text"
        END AS "has_payload_changes"
   FROM ("public"."staging_extractions" "e"
     LEFT JOIN "public"."validation_decisions" "d" ON (("d"."extraction_id" = "e"."extraction_id")))
  WHERE ("d"."decision" = ANY (ARRAY['edit'::"public"."validation_decision_type", 'accept'::"public"."validation_decision_type", 'reject'::"public"."validation_decision_type"]))
  ORDER BY "e"."extraction_id", "d"."decided_at";


ALTER VIEW "public"."extraction_edit_history" OWNER TO "postgres";


COMMENT ON VIEW "public"."extraction_edit_history" IS 'History of all decisions made on each extraction, showing evolution over time';



CREATE OR REPLACE VIEW "public"."extractions_awaiting_promotion" WITH ("security_invoker"='true') AS
 SELECT "e"."extraction_id",
    "e"."candidate_key",
    "e"."candidate_type",
    "e"."ecosystem",
    "e"."confidence_score",
    "e"."status",
    "e"."created_at",
    (EXTRACT(epoch FROM ("now"() - ("e"."created_at")::timestamp with time zone)) / (3600)::numeric) AS "hours_since_extraction",
    "d"."decided_at" AS "approved_at",
    (EXTRACT(epoch FROM ("now"() - ("d"."decided_at")::timestamp with time zone)) / (3600)::numeric) AS "hours_since_approval",
    "d"."decided_by" AS "approved_by"
   FROM ("public"."staging_extractions" "e"
     LEFT JOIN "public"."validation_decisions" "d" ON (("e"."latest_decision_id" = "d"."decision_id")))
  WHERE (("e"."promoted_at" IS NULL) AND ("e"."promotion_action" IS NULL))
  ORDER BY "e"."created_at";


ALTER VIEW "public"."extractions_awaiting_promotion" OWNER TO "postgres";


COMMENT ON VIEW "public"."extractions_awaiting_promotion" IS 'Accepted extractions that have not yet been promoted to core_entities';



CREATE OR REPLACE VIEW "public"."extractions_awaiting_review" WITH ("security_invoker"='true') AS
 SELECT "e"."extraction_id",
    "e"."candidate_key",
    "e"."candidate_type",
    "e"."confidence_score",
    "e"."created_at",
    "e"."assigned_to",
    "e"."requires_mandatory_review",
    "e"."current_revision",
    (EXTRACT(epoch FROM ("now"() - ("e"."created_at")::timestamp with time zone)) / (3600)::numeric) AS "hours_waiting",
    "d"."decision" AS "last_action",
    "d"."decided_by" AS "last_actor",
    "d"."decided_at" AS "last_action_time"
   FROM ("public"."staging_extractions" "e"
     LEFT JOIN "public"."validation_decisions" "d" ON (("e"."latest_decision_id" = "d"."decision_id")))
  WHERE ("e"."status" = ANY (ARRAY['pending'::"public"."candidate_status", 'needs_context'::"public"."candidate_status", 'flagged'::"public"."candidate_status"]))
  ORDER BY "e"."requires_mandatory_review" DESC, "e"."created_at";


ALTER VIEW "public"."extractions_awaiting_review" OWNER TO "postgres";


COMMENT ON VIEW "public"."extractions_awaiting_review" IS 'All extractions awaiting human review, sorted by priority and age';



CREATE TABLE IF NOT EXISTS "public"."findings" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "finding_type" "public"."finding_type" NOT NULL,
    "subject" "text" NOT NULL,
    "predicate" "text",
    "object" "text",
    "raw_text" "text" NOT NULL,
    "interpreted_meaning" "text",
    "source_url" "text" NOT NULL,
    "source_type" "text" NOT NULL,
    "source_ecosystem" "public"."source_ecosystem" DEFAULT 'unknown'::"public"."source_ecosystem" NOT NULL,
    "source_file_path" "text",
    "source_line_start" integer,
    "source_line_end" integer,
    "extracted_by" "text" NOT NULL,
    "extraction_model" "text",
    "extraction_confidence" numeric(3,2),
    "extraction_reasoning" "text",
    "extracted_at" timestamp without time zone DEFAULT "now"() NOT NULL,
    "status" "public"."finding_status" DEFAULT 'raw'::"public"."finding_status" NOT NULL,
    "validated_by" "text",
    "validated_at" timestamp without time zone,
    "validation_notes" "text",
    "promoted_to_node_id" "uuid",
    "promoted_to_relationship_id" "uuid",
    "promoted_at" timestamp without time zone,
    "promoted_by" "text",
    "content_hash" "text",
    "duplicate_of_id" "uuid",
    "is_gold_standard" boolean DEFAULT false,
    "human_correction" "text",
    "created_at" timestamp without time zone DEFAULT "now"(),
    "updated_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."findings" OWNER TO "postgres";


COMMENT ON TABLE "public"."findings" IS 'Raw observations extracted from documentation. Everything found is stored here first, then promoted to kg_nodes/kg_relationships after validation.';



COMMENT ON COLUMN "public"."findings"."raw_text" IS 'Exact quote from source document. This is the evidence.';



COMMENT ON COLUMN "public"."findings"."source_url" IS 'Full URL including line numbers if possible. No URL = cannot store.';



COMMENT ON COLUMN "public"."findings"."status" IS 'Workflow: raw â†’ validated â†’ promoted. Rejected findings kept for training.';



CREATE OR REPLACE VIEW "public"."human_review_stats" WITH ("security_invoker"='true') AS
 SELECT "d"."decided_by" AS "actor_id",
    "d"."decision" AS "action_type",
    "count"(*) AS "action_count",
    "avg"(EXTRACT(epoch FROM ("d"."decided_at" - "e"."created_at"))) AS "avg_response_time_seconds",
    "min"("d"."decided_at") AS "first_action",
    "max"("d"."decided_at") AS "last_action"
   FROM ("public"."validation_decisions" "d"
     JOIN "public"."staging_extractions" "e" ON (("d"."extraction_id" = "e"."extraction_id")))
  WHERE (("d"."decided_by" <> 'system'::"text") AND ("d"."decider_type" = 'human'::"public"."decider_type"))
  GROUP BY "d"."decided_by", "d"."decision";


ALTER VIEW "public"."human_review_stats" OWNER TO "postgres";


COMMENT ON VIEW "public"."human_review_stats" IS 'Statistics on human review activity: who, what actions, response times';



CREATE TABLE IF NOT EXISTS "public"."kg_relationships" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "source_node_id" "uuid" NOT NULL,
    "target_node_id" "uuid" NOT NULL,
    "relationship_type" "public"."relationship_type" NOT NULL,
    "strength" numeric(3,2),
    "description" "text",
    "evidence_entry_id" "uuid",
    "cascade_domain" "text",
    "is_critical" boolean DEFAULT false,
    "created_at" timestamp without time zone DEFAULT "now"(),
    "updated_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."kg_relationships" OWNER TO "postgres";


COMMENT ON TABLE "public"."kg_relationships" IS 'ERV relationships between knowledge graph nodes';



COMMENT ON COLUMN "public"."kg_relationships"."strength" IS 'Relationship confidence/importance (0.0-1.0)';



COMMENT ON COLUMN "public"."kg_relationships"."is_critical" IS 'Part of critical cascade path for risk analysis';



CREATE TABLE IF NOT EXISTS "public"."knowledge_component_relationships" (
    "relationship_id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "knowledge_entity_id" "uuid" NOT NULL,
    "component_entity_id" "uuid" NOT NULL,
    "relationship_type" "text" NOT NULL,
    "aspect" "text",
    "relationship_strength" numeric(3,2),
    "confidence" numeric(3,2),
    "evidence_extraction_id" "uuid",
    "evidence_text" "text",
    "created_by" "text",
    "created_at" timestamp with time zone DEFAULT "now"(),
    CONSTRAINT "knowledge_component_relationships_confidence_check" CHECK ((("confidence" >= (0)::numeric) AND ("confidence" <= (1)::numeric))),
    CONSTRAINT "knowledge_component_relationships_relationship_strength_check" CHECK ((("relationship_strength" >= (0)::numeric) AND ("relationship_strength" <= (1)::numeric))),
    CONSTRAINT "knowledge_component_relationships_relationship_type_check" CHECK (("relationship_type" = ANY (ARRAY['describes_component'::"text", 'describes_behavior'::"text", 'describes_failure_mode'::"text", 'describes_interface'::"text", 'describes_constraint'::"text", 'describes_performance'::"text"])))
);


ALTER TABLE "public"."knowledge_component_relationships" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."knowledge_episode_relationships" (
    "relationship_id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "knowledge_entity_id" "uuid" NOT NULL,
    "episode_id" "uuid" NOT NULL,
    "relationship_type" "text" NOT NULL,
    "relationship_strength" numeric(3,2),
    "confidence" numeric(3,2),
    "evidence_extraction_id" "uuid",
    "evidence_text" "text",
    "created_by" "text",
    "created_at" timestamp with time zone DEFAULT "now"(),
    CONSTRAINT "knowledge_episode_relationships_confidence_check" CHECK ((("confidence" >= (0)::numeric) AND ("confidence" <= (1)::numeric))),
    CONSTRAINT "knowledge_episode_relationships_relationship_strength_check" CHECK ((("relationship_strength" >= (0)::numeric) AND ("relationship_strength" <= (1)::numeric))),
    CONSTRAINT "knowledge_episode_relationships_relationship_type_check" CHECK (("relationship_type" = ANY (ARRAY['observed_during'::"text", 'caused_by'::"text", 'affects'::"text", 'validates'::"text", 'contradicts'::"text"])))
);


ALTER TABLE "public"."knowledge_episode_relationships" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."learning_log" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "lesson_type" "text" NOT NULL,
    "lesson_summary" "text" NOT NULL,
    "lesson_details" "jsonb",
    "interaction_ids" "uuid"[],
    "example_count" integer DEFAULT 1,
    "applied_to_prompt" boolean DEFAULT false,
    "prompt_version" "text",
    "discovered_at" timestamp with time zone DEFAULT "now"(),
    "last_reinforced_at" timestamp with time zone
);


ALTER TABLE "public"."learning_log" OWNER TO "postgres";


CREATE OR REPLACE VIEW "public"."lineage_verification_status" WITH ("security_invoker"='true') AS
 SELECT "extraction_id",
    "candidate_key",
    "candidate_type",
    "lineage_verified",
    "lineage_confidence",
    "extraction_attempt",
    "is_reextraction",
    "requires_mandatory_review",
    "created_at"
   FROM "public"."staging_extractions"
  ORDER BY
        CASE
            WHEN "requires_mandatory_review" THEN 1
            ELSE 2
        END, "lineage_confidence" NULLS FIRST, "created_at" DESC;


ALTER VIEW "public"."lineage_verification_status" OWNER TO "postgres";


COMMENT ON VIEW "public"."lineage_verification_status" IS 'Overview of extraction lineage verification status, prioritizing issues';



CREATE TABLE IF NOT EXISTS "public"."messages" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "conversation_id" "uuid" NOT NULL,
    "role" "text" NOT NULL,
    "content" "text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "messages_role_check" CHECK (("role" = ANY (ARRAY['user'::"text", 'assistant'::"text", 'system'::"text"])))
);


ALTER TABLE "public"."messages" OWNER TO "postgres";


COMMENT ON TABLE "public"."messages" IS 'Individual messages within a conversation.';



CREATE OR REPLACE VIEW "public"."notion_sync_status" WITH ("security_invoker"='true') AS
 SELECT 'extraction'::"text" AS "item_type",
    ("staging_extractions"."extraction_id")::"text" AS "item_id",
    "staging_extractions"."candidate_key" AS "item_name",
    "staging_extractions"."created_at",
    "staging_extractions"."notion_synced_at",
    "staging_extractions"."notion_sync_error"
   FROM "public"."staging_extractions"
  WHERE (("staging_extractions"."notion_synced_at" IS NULL) AND ("staging_extractions"."status" = 'pending'::"public"."candidate_status"))
UNION ALL
 SELECT 'error'::"text" AS "item_type",
    ("curator_errors"."id")::"text" AS "item_id",
    "curator_errors"."url" AS "item_name",
    "curator_errors"."created_at",
    "curator_errors"."notion_synced_at",
    "curator_errors"."notion_sync_error"
   FROM "public"."curator_errors"
  WHERE ("curator_errors"."notion_synced_at" IS NULL)
UNION ALL
 SELECT 'report'::"text" AS "item_type",
    ("curator_reports"."id")::"text" AS "item_id",
    'Run Report'::"text" AS "item_name",
    "curator_reports"."run_date" AS "created_at",
    "curator_reports"."notion_synced_at",
    "curator_reports"."notion_sync_error"
   FROM "public"."curator_reports"
  WHERE ("curator_reports"."notion_synced_at" IS NULL)
  ORDER BY 4 DESC;


ALTER VIEW "public"."notion_sync_status" OWNER TO "postgres";


COMMENT ON VIEW "public"."notion_sync_status" IS 'Overview of all items awaiting Notion sync across all tables';



CREATE TABLE IF NOT EXISTS "public"."organization_members" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "organization_id" "uuid" NOT NULL,
    "user_id" "uuid" NOT NULL,
    "role" "text" DEFAULT 'member'::"text" NOT NULL,
    "display_name" "text",
    "title" "text",
    "is_primary_org" boolean DEFAULT false,
    "joined_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "organization_members_role_check" CHECK (("role" = ANY (ARRAY['admin'::"text", 'lead'::"text", 'engineer'::"text", 'researcher'::"text", 'member'::"text"])))
);


ALTER TABLE "public"."organization_members" OWNER TO "postgres";


COMMENT ON TABLE "public"."organization_members" IS 'User membership in organizations with role-based access';



CREATE TABLE IF NOT EXISTS "public"."organizations" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "name" "text" NOT NULL,
    "slug" "text" NOT NULL,
    "description" "text",
    "logo_url" "text",
    "primary_color" "text" DEFAULT '#3b82f6'::"text",
    "contact_email" "text",
    "website_url" "text",
    "org_type" "text" DEFAULT 'university'::"text",
    "settings" "jsonb" DEFAULT '{}'::"jsonb",
    "is_active" boolean DEFAULT true NOT NULL,
    "verified_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    CONSTRAINT "organizations_org_type_check" CHECK (("org_type" = ANY (ARRAY['university'::"text", 'research_lab'::"text", 'company'::"text", 'open_source'::"text", 'consortium'::"text"])))
);


ALTER TABLE "public"."organizations" OWNER TO "postgres";


COMMENT ON TABLE "public"."organizations" IS 'Universities, research labs, and teams that contribute to the collective knowledge base';



CREATE OR REPLACE VIEW "public"."pattern_storage_distribution" WITH ("security_invoker"='true') AS
 SELECT "pattern_storage",
    "count"(*) AS "count",
    "avg"("contact_strength") AS "avg_contact_strength",
    "avg"("staleness_risk") AS "avg_staleness_risk",
    "count"(*) FILTER (WHERE ("reenactment_required" = true)) AS "reenactment_count",
    "count"(*) FILTER (WHERE ("skill_transferability" = ANY (ARRAY['tacit_like'::"public"."transferability", 'local'::"public"."transferability"]))) AS "transfer_risk_count"
   FROM "public"."knowledge_epistemics"
  GROUP BY "pattern_storage"
  ORDER BY ("count"(*)) DESC;


ALTER VIEW "public"."pattern_storage_distribution" OWNER TO "postgres";


COMMENT ON VIEW "public"."pattern_storage_distribution" IS 'Distribution of knowledge by pattern storage location (internalized vs externalized)';



CREATE TABLE IF NOT EXISTS "public"."pipeline_runs" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "run_name" "text" NOT NULL,
    "run_type" "text" NOT NULL,
    "target_ecosystem" "public"."ecosystem_type",
    "target_source_url" "text",
    "started_at" timestamp without time zone DEFAULT "now"() NOT NULL,
    "completed_at" timestamp without time zone,
    "capture_status" "public"."stage_status" DEFAULT 'pending'::"public"."stage_status",
    "parse_status" "public"."stage_status" DEFAULT 'pending'::"public"."stage_status",
    "chunk_status" "public"."stage_status" DEFAULT 'pending'::"public"."stage_status",
    "embed_status" "public"."stage_status" DEFAULT 'pending'::"public"."stage_status",
    "graph_status" "public"."stage_status" DEFAULT 'pending'::"public"."stage_status",
    "score_status" "public"."stage_status" DEFAULT 'pending'::"public"."stage_status",
    "snapshots_captured" integer DEFAULT 0,
    "entities_created" integer DEFAULT 0,
    "chunks_created" integer DEFAULT 0,
    "embeddings_created" integer DEFAULT 0,
    "edges_created" integer DEFAULT 0,
    "error_count" integer DEFAULT 0,
    "last_error" "text",
    "triggered_by" "text",
    "notes" "text",
    "created_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."pipeline_runs" OWNER TO "postgres";


CREATE OR REPLACE VIEW "public"."promotion_statistics" WITH ("security_invoker"='true') AS
 SELECT "count"(*) FILTER (WHERE ("promoted_at" IS NOT NULL)) AS "total_promoted",
    "count"(*) FILTER (WHERE ("promotion_action" = 'created'::"text")) AS "entities_created",
    "count"(*) FILTER (WHERE ("promotion_action" = 'merged'::"text")) AS "entities_merged",
    "count"(*) FILTER (WHERE ("promotion_action" = 'error'::"text")) AS "promotion_errors",
    "count"(*) FILTER (WHERE ("promoted_at" IS NULL)) AS "awaiting_promotion",
    "min"("promoted_at") AS "first_promotion",
    "max"("promoted_at") AS "latest_promotion",
    ("avg"(EXTRACT(epoch FROM ("promoted_at" - "created_at"))) / (3600)::numeric) AS "avg_hours_to_promotion"
   FROM "public"."staging_extractions";


ALTER VIEW "public"."promotion_statistics" OWNER TO "postgres";


COMMENT ON VIEW "public"."promotion_statistics" IS 'Overall statistics on extraction promotion status';



CREATE TABLE IF NOT EXISTS "public"."raw_snapshots" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "source_url" "text" NOT NULL,
    "source_type" "public"."source_type" NOT NULL,
    "ecosystem" "public"."ecosystem_type" NOT NULL,
    "content_hash" "text" NOT NULL,
    "payload" "jsonb" NOT NULL,
    "payload_size_bytes" integer NOT NULL,
    "captured_at" timestamp without time zone DEFAULT "now"() NOT NULL,
    "captured_by_run_id" "uuid" NOT NULL,
    "source_commit_sha" "text",
    "source_etag" "text",
    "source_last_modified" timestamp without time zone,
    "status" "public"."snapshot_status" DEFAULT 'captured'::"public"."snapshot_status" NOT NULL,
    "created_at" timestamp without time zone DEFAULT "now"(),
    "fetched_by_thread_id" "text"
);


ALTER TABLE "public"."raw_snapshots" OWNER TO "postgres";


COMMENT ON COLUMN "public"."raw_snapshots"."fetched_by_thread_id" IS 'LangGraph thread ID that fetched this snapshot';



CREATE TABLE IF NOT EXISTS "public"."repository_scans" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "repo_url" "text" NOT NULL,
    "repo_name" "text" NOT NULL,
    "branch" "text" DEFAULT 'main'::"text",
    "commit_sha" "text",
    "scan_type" "text" NOT NULL,
    "started_at" timestamp without time zone NOT NULL,
    "completed_at" timestamp without time zone,
    "status" "text" NOT NULL,
    "risks_found" integer DEFAULT 0,
    "critical_count" integer DEFAULT 0,
    "high_count" integer DEFAULT 0,
    "medium_count" integer DEFAULT 0,
    "low_count" integer DEFAULT 0,
    "created_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."repository_scans" OWNER TO "postgres";


COMMENT ON TABLE "public"."repository_scans" IS 'Tracking table for repository scan runs';



CREATE TABLE IF NOT EXISTS "public"."validation_edits" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "extraction_id" "uuid" NOT NULL,
    "reviewer_id" "text" NOT NULL,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "before_payload" "jsonb" NOT NULL,
    "after_payload" "jsonb" NOT NULL,
    "edit_reason" "text",
    "fields_changed" "text"[] DEFAULT '{}'::"text"[]
);


ALTER TABLE "public"."validation_edits" OWNER TO "postgres";


COMMENT ON TABLE "public"."validation_edits" IS 'Audit log of payload edits made during human review. Separate from validation_decisions.';



COMMENT ON COLUMN "public"."validation_edits"."before_payload" IS 'Complete candidate_payload before this edit.';



COMMENT ON COLUMN "public"."validation_edits"."after_payload" IS 'Complete candidate_payload after this edit.';



COMMENT ON COLUMN "public"."validation_edits"."fields_changed" IS 'Array of field names that changed, for quick filtering.';



CREATE OR REPLACE VIEW "public"."review_queue_view" AS
 SELECT "e"."extraction_id",
    "e"."candidate_type",
    "e"."candidate_key",
    "e"."ecosystem",
    "e"."status",
    "e"."created_at",
    "e"."source_organization_id",
    "e"."candidate_payload",
    "jsonb_build_object"('raw_text', COALESCE(("e"."evidence" ->> 'raw_text'::"text"), ("e"."evidence" ->> 'raw_evidence'::"text"), ''::"text"), 'byte_offset', "e"."evidence_byte_offset", 'byte_length', "e"."evidence_byte_length", 'checksum', "e"."evidence_checksum", 'rationale_summary', "jsonb_build_object"('signals_observed', COALESCE((("e"."evidence" -> 'reasoning_trail'::"text") -> 'validation_patterns_checked'::"text"), '[]'::"jsonb"), 'comparisons_made', COALESCE((("e"."evidence" -> 'reasoning_trail'::"text") -> 'verified_entities_consulted'::"text"), '[]'::"jsonb"), 'uncertainty_factors', COALESCE((("e"."evidence" -> 'reasoning_trail'::"text") -> 'uncertainty_factors'::"text"), '[]'::"jsonb")), 'duplicate_check', COALESCE(("e"."evidence" -> 'duplicate_check'::"text"), "jsonb_build_object"('exact_matches', '[]'::"jsonb", 'similar_entities', '[]'::"jsonb", 'recommendation', 'create_new'))) AS "evidence",
    "jsonb_build_object"('verified', COALESCE("e"."lineage_verified", false), 'confidence', COALESCE("e"."lineage_confidence", (0)::numeric), 'verified_at', "e"."lineage_verified_at") AS "lineage",
    "jsonb_build_object"('snapshot_id', "s"."id", 'source_url', "s"."source_url", 'source_type', "s"."source_type", 'context_excerpt',
        CASE
            WHEN (("s"."payload" ->> 'content'::"text") IS NOT NULL) THEN SUBSTRING(("s"."payload" ->> 'content'::"text") FROM 1 FOR 2000)
            ELSE NULL::"text"
        END, 'captured_at', "s"."captured_at") AS "snapshot",
    "jsonb_build_object"('score', COALESCE("e"."confidence_score", (0)::numeric), 'reason', COALESCE("e"."confidence_reason", ''::"text")) AS "confidence",
    "jsonb_build_object"('observer', "jsonb_build_object"('id', "ke"."observer_id", 'type', "ke"."observer_type", 'contact_mode', "ke"."contact_mode", 'contact_strength', "ke"."contact_strength"), 'pattern', "jsonb_build_object"('storage', "ke"."pattern_storage", 'representation_media', "ke"."representation_media", 'signal_type', "ke"."signal_type"), 'dependencies', "jsonb_build_object"('entities', "ke"."dependencies", 'sequence_role', "ke"."sequence_role"), 'conditions', "jsonb_build_object"('validity_conditions', "ke"."validity_conditions", 'assumptions', "ke"."assumptions", 'scope', "ke"."scope"), 'temporal', "jsonb_build_object"('observed_at', "ke"."observed_at", 'valid_from', "ke"."valid_from", 'valid_to', "ke"."valid_to", 'refresh_trigger', "ke"."refresh_trigger", 'staleness_risk', "ke"."staleness_risk"), 'authorship', "jsonb_build_object"('author_id', "ke"."author_id", 'intent', "ke"."intent", 'uncertainty_notes', "ke"."uncertainty_notes"), 'transferability', "jsonb_build_object"('reenactment_required', "ke"."reenactment_required", 'practice_interval', "ke"."practice_interval", 'skill_transferability', "ke"."skill_transferability"), 'domain', "ke"."domain") AS "epistemics",
        CASE
            WHEN ("d"."decision_id" IS NOT NULL) THEN "jsonb_build_object"('decision_id', "d"."decision_id", 'decision', "d"."decision", 'decided_by', "d"."decided_by", 'decided_at', "d"."decided_at", 'rejection_category', "d"."rejection_category", 'decision_reason', "d"."decision_reason", 'human_confidence_override', "d"."human_confidence_override", 'confidence_override_reason', "d"."confidence_override_reason", 'source_flagged', "d"."source_flagged", 'source_flag_reason', "d"."source_flag_reason")
            ELSE NULL::"jsonb"
        END AS "latest_decision",
    ( SELECT "count"(*) AS "count"
           FROM "public"."validation_edits" "ve"
          WHERE ("ve"."extraction_id" = "e"."extraction_id")) AS "edit_count"
   FROM ((("public"."staging_extractions" "e"
     LEFT JOIN "public"."raw_snapshots" "s" ON (("e"."snapshot_id" = "s"."id")))
     LEFT JOIN "public"."validation_decisions" "d" ON (("e"."latest_decision_id" = "d"."decision_id")))
     LEFT JOIN "public"."knowledge_epistemics" "ke" ON (("e"."extraction_id" = "ke"."extraction_id")));


ALTER VIEW "public"."review_queue_view" OWNER TO "postgres";


COMMENT ON VIEW "public"."review_queue_view" IS 'Review queue with full epistemic metadata from 7 Knowledge Capture questions.';



CREATE TABLE IF NOT EXISTS "public"."risk_patterns" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "name" "text" NOT NULL,
    "pattern_type" "text" NOT NULL,
    "severity" "text" NOT NULL,
    "detection_method" "text" NOT NULL,
    "pattern_definition" "jsonb" NOT NULL,
    "fix_entry_id" "uuid",
    "fix_summary" "text",
    "related_cascade_domain" "text",
    "created_at" timestamp without time zone DEFAULT "now"(),
    "updated_at" timestamp without time zone DEFAULT "now"()
);


ALTER TABLE "public"."risk_patterns" OWNER TO "postgres";


COMMENT ON TABLE "public"."risk_patterns" IS 'Reusable risk detection patterns for the scanner';



CREATE TABLE IF NOT EXISTS "public"."staging_relationships" (
    "rel_id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "snapshot_id" "uuid" NOT NULL,
    "pipeline_run_id" "uuid",
    "src_extraction_id" "uuid",
    "src_text_ref" "text" NOT NULL,
    "src_type_hint" "text",
    "dst_extraction_id" "uuid",
    "dst_text_ref" "text" NOT NULL,
    "dst_type_hint" "text",
    "rel_type" "text" NOT NULL,
    "rel_direction" "text" DEFAULT 'directed'::"text",
    "confidence" numeric(3,2),
    "evidence" "jsonb" NOT NULL,
    "resolution_status" "text" DEFAULT 'unresolved'::"text",
    "resolution_attempts" integer DEFAULT 0,
    "last_resolution_attempt" timestamp with time zone,
    "resolution_details" "jsonb",
    "status" "public"."candidate_status" DEFAULT 'pending'::"public"."candidate_status",
    "created_at" timestamp with time zone DEFAULT "now"(),
    "updated_at" timestamp with time zone DEFAULT "now"(),
    "created_by_agent" "text",
    CONSTRAINT "src_or_dst_must_be_resolved" CHECK ((("resolution_status" <> 'resolved'::"text") OR (("src_extraction_id" IS NOT NULL) AND ("dst_extraction_id" IS NOT NULL)))),
    CONSTRAINT "staging_relationships_confidence_check" CHECK ((("confidence" >= (0)::numeric) AND ("confidence" <= (1)::numeric))),
    CONSTRAINT "unresolved_must_have_text_refs" CHECK ((("resolution_status" = 'resolved'::"text") OR (("src_text_ref" IS NOT NULL) AND ("dst_text_ref" IS NOT NULL))))
);


ALTER TABLE "public"."staging_relationships" OWNER TO "postgres";


COMMENT ON TABLE "public"."staging_relationships" IS 'Forward-looking relationship extraction: captures relationships even if target entities not extracted yet';



COMMENT ON COLUMN "public"."staging_relationships"."src_text_ref" IS 'Text description of source entity (e.g., "MSP430FR") for later resolution';



COMMENT ON COLUMN "public"."staging_relationships"."dst_text_ref" IS 'Text description of destination entity (e.g., "RP2350") for later resolution';



COMMENT ON COLUMN "public"."staging_relationships"."resolution_status" IS 'Tracks whether text references have been matched to actual extraction IDs';



CREATE OR REPLACE VIEW "public"."standard_mappings" WITH ("security_invoker"='true') AS
 SELECT "ce"."id" AS "entity_id",
    "ce"."canonical_key" AS "proves_key",
    "ce"."name" AS "proves_name",
    "ce"."entity_type",
    "ce"."ecosystem",
    "ke"."standard",
    "ke"."standard_version",
    "ke"."standard_key",
    "ke"."standard_name",
    "ke"."standard_constraints",
    "ke"."enriched_at",
    "ke"."enriched_by"
   FROM ("public"."knowledge_enrichment" "ke"
     JOIN "public"."core_entities" "ce" ON (("ke"."primary_entity_id" = "ce"."id")))
  WHERE (("ke"."enrichment_type" = 'standard_mapping'::"text") AND ("ce"."is_current" = true))
  ORDER BY "ke"."standard", "ke"."standard_key", "ke"."standard_name";


ALTER VIEW "public"."standard_mappings" OWNER TO "postgres";


COMMENT ON VIEW "public"."standard_mappings" IS 'All PROVES entities with standard format mappings (XTCE, SysML, OWL, etc.)';



CREATE TABLE IF NOT EXISTS "public"."sync_metadata" (
    "repo_key" "text" NOT NULL,
    "last_commit_sha" "text" NOT NULL,
    "last_sync_at" timestamp without time zone DEFAULT "now"(),
    "files_indexed" integer DEFAULT 0,
    "sync_stats" "jsonb"
);


ALTER TABLE "public"."sync_metadata" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."team_sources" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "team_id" "uuid",
    "created_by" "uuid",
    "source_type" "public"."team_source_type" NOT NULL,
    "name" "text" NOT NULL,
    "description" "text",
    "source_config" "jsonb" DEFAULT '{}'::"jsonb" NOT NULL,
    "auth_token_id" "uuid",
    "auth_method" "text" DEFAULT 'oauth'::"text",
    "crawl_schedule" "text",
    "crawl_depth" integer DEFAULT 3,
    "include_patterns" "text"[],
    "exclude_patterns" "text"[],
    "file_types" "text"[],
    "max_file_size_mb" integer DEFAULT 10,
    "is_active" boolean DEFAULT true NOT NULL,
    "last_crawl_at" timestamp with time zone,
    "last_crawl_status" "public"."crawl_status",
    "last_crawl_error" "text",
    "last_crawl_stats" "jsonb",
    "item_count" integer DEFAULT 0,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "organization_id" "uuid"
);


ALTER TABLE "public"."team_sources" OWNER TO "postgres";


COMMENT ON TABLE "public"."team_sources" IS 'Team/org-level sources for collective knowledge ingestion. Managed by admins.';



COMMENT ON COLUMN "public"."team_sources"."source_config" IS 'Provider-specific configuration as JSONB. Schema varies by source_type.';



COMMENT ON COLUMN "public"."team_sources"."crawl_schedule" IS 'Cron expression for scheduled crawls. NULL means manual-only.';



CREATE OR REPLACE VIEW "public"."temporal_validity_status" WITH ("security_invoker"='true') AS
 SELECT "ke"."extraction_id",
    "se"."candidate_key",
    "ke"."domain",
    "ke"."observed_at",
    "ke"."valid_from",
    "ke"."valid_to",
    "ke"."refresh_trigger",
    "ke"."staleness_risk",
        CASE
            WHEN (("ke"."valid_to" IS NOT NULL) AND ("ke"."valid_to" < "now"())) THEN 'expired'::"text"
            WHEN ("ke"."staleness_risk" > 0.7) THEN 'high_staleness_risk'::"text"
            WHEN (("ke"."refresh_trigger" IS NOT NULL) AND ("ke"."staleness_risk" > 0.4)) THEN 'needs_refresh'::"text"
            ELSE 'valid'::"text"
        END AS "validity_status",
        CASE
            WHEN ("ke"."valid_to" IS NOT NULL) THEN EXTRACT(day FROM ("ke"."valid_to" - "now"()))
            ELSE NULL::numeric
        END AS "days_until_expiration",
    "ke"."created_at"
   FROM ("public"."knowledge_epistemics" "ke"
     JOIN "public"."staging_extractions" "se" ON (("ke"."extraction_id" = "se"."extraction_id")))
  ORDER BY "ke"."staleness_risk" DESC,
        CASE
            WHEN ("ke"."valid_to" IS NOT NULL) THEN EXTRACT(day FROM ("ke"."valid_to" - "now"()))
            ELSE NULL::numeric
        END;


ALTER VIEW "public"."temporal_validity_status" OWNER TO "postgres";


COMMENT ON VIEW "public"."temporal_validity_status" IS 'Tracks when knowledge stops being reliable (Question 5)';



CREATE TABLE IF NOT EXISTS "public"."training_examples" (
    "id" "uuid" DEFAULT "public"."uuid_generate_v4"() NOT NULL,
    "interaction_id" "uuid",
    "instruction" "text" NOT NULL,
    "input" "text" NOT NULL,
    "output" "text" NOT NULL,
    "task_type" "text" NOT NULL,
    "is_correction" boolean DEFAULT false,
    "difficulty" "text",
    "confidence_score" numeric(3,2),
    "include_in_training" boolean DEFAULT true,
    "created_at" timestamp with time zone DEFAULT "now"(),
    "exported_at" timestamp with time zone
);


ALTER TABLE "public"."training_examples" OWNER TO "postgres";


CREATE OR REPLACE VIEW "public"."training_data_summary" WITH ("security_invoker"='true') AS
 SELECT "count"(*) AS "total_interactions",
    "count"(*) FILTER (WHERE ("human_decision" = 'approved'::"text")) AS "approved_count",
    "count"(*) FILTER (WHERE ("human_decision" = 'rejected'::"text")) AS "rejected_count",
    "count"(*) FILTER (WHERE ("human_decision" = 'corrected'::"text")) AS "corrected_count",
    "count"(*) FILTER (WHERE ("human_decision" IS NULL)) AS "pending_count",
    ( SELECT "count"(*) AS "count"
           FROM "public"."training_examples"
          WHERE ("training_examples"."include_in_training" = true)) AS "training_examples_ready",
    ( SELECT "count"(*) AS "count"
           FROM "public"."training_examples"
          WHERE ("training_examples"."is_correction" = true)) AS "corrections_count",
    ( SELECT "count"(*) AS "count"
           FROM "public"."learning_log") AS "lessons_learned"
   FROM "public"."training_interactions";


ALTER VIEW "public"."training_data_summary" OWNER TO "postgres";


CREATE OR REPLACE VIEW "public"."unresolved_relationships" WITH ("security_invoker"='true') AS
 SELECT "sr"."rel_id",
    "sr"."src_text_ref",
    "sr"."dst_text_ref",
    "sr"."rel_type",
    "sr"."confidence",
    "sr"."resolution_attempts",
    "sr"."snapshot_id",
    "rs"."source_url",
    "sr"."created_at"
   FROM ("public"."staging_relationships" "sr"
     JOIN "public"."raw_snapshots" "rs" ON (("sr"."snapshot_id" = "rs"."id")))
  WHERE ("sr"."resolution_status" = ANY (ARRAY['unresolved'::"text", 'partially_resolved'::"text", 'ambiguous'::"text"]))
  ORDER BY "sr"."confidence" DESC, "sr"."created_at" DESC;


ALTER VIEW "public"."unresolved_relationships" OWNER TO "postgres";


COMMENT ON VIEW "public"."unresolved_relationships" IS 'Relationships that need entity matching (text_refs not yet resolved to extraction IDs)';



CREATE OR REPLACE VIEW "public"."unresolved_risks" WITH ("security_invoker"='true') AS
 SELECT "dr"."id",
    "dr"."scan_id",
    "dr"."pattern_id",
    "dr"."file_path",
    "dr"."line_number",
    "dr"."code_snippet",
    "dr"."severity",
    "dr"."description",
    "dr"."suggested_fix",
    "dr"."cascade_risk",
    "dr"."affected_nodes",
    "dr"."resolved",
    "dr"."resolution_notes",
    "dr"."resolved_at",
    "dr"."created_at",
    "rp"."name" AS "pattern_name",
    "rp"."severity" AS "pattern_severity",
    "rs"."repo_name",
    "rs"."repo_url"
   FROM (("public"."detected_risks" "dr"
     JOIN "public"."risk_patterns" "rp" ON (("dr"."pattern_id" = "rp"."id")))
     JOIN "public"."repository_scans" "rs" ON (("dr"."scan_id" = "rs"."id")))
  WHERE ("dr"."resolved" = false)
  ORDER BY
        CASE "rp"."severity"
            WHEN 'critical'::"text" THEN 1
            WHEN 'high'::"text" THEN 2
            WHEN 'medium'::"text" THEN 3
            WHEN 'low'::"text" THEN 4
            ELSE NULL::integer
        END, "dr"."created_at" DESC;


ALTER VIEW "public"."unresolved_risks" OWNER TO "postgres";


CREATE TABLE IF NOT EXISTS "public"."urls_to_process" (
    "url" "text" NOT NULL,
    "status" "text" DEFAULT 'pending'::"text",
    "quality_score" double precision,
    "quality_reason" "text",
    "preview_components" "text"[],
    "preview_interfaces" "text"[],
    "preview_keywords" "text"[],
    "preview_summary" "text",
    "discovered_at" timestamp without time zone DEFAULT "now"(),
    "processed_at" timestamp without time zone,
    "error_message" "text",
    CONSTRAINT "valid_status" CHECK (("status" = ANY (ARRAY['pending'::"text", 'processing'::"text", 'completed'::"text", 'failed'::"text"])))
);


ALTER TABLE "public"."urls_to_process" OWNER TO "postgres";


COMMENT ON TABLE "public"."urls_to_process" IS 'Queue of documentation URLs discovered by WebFetch agent with extraction context';



COMMENT ON COLUMN "public"."urls_to_process"."preview_components" IS 'Component names found during page scan (helps extractor focus)';



COMMENT ON COLUMN "public"."urls_to_process"."preview_interfaces" IS 'Port/interface mentions (e.g., read(), write(), TlmChan)';



COMMENT ON COLUMN "public"."urls_to_process"."preview_keywords" IS 'Technical keywords for prioritization';



COMMENT ON COLUMN "public"."urls_to_process"."preview_summary" IS 'Brief summary of page content';



CREATE TABLE IF NOT EXISTS "public"."user_attachments" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "user_id" "uuid" NOT NULL,
    "team_id" "uuid",
    "conversation_id" "uuid" NOT NULL,
    "provider" "public"."attachment_provider" NOT NULL,
    "resource_type" "public"."attachment_resource_type" NOT NULL,
    "resource_id" "text" NOT NULL,
    "resource_path" "text",
    "display_name" "text" NOT NULL,
    "ref" "text",
    "permissions_snapshot" "jsonb",
    "provider_metadata" "jsonb",
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "last_used_at" timestamp with time zone DEFAULT "now"(),
    "is_active" boolean DEFAULT true NOT NULL
);


ALTER TABLE "public"."user_attachments" OWNER TO "postgres";


COMMENT ON TABLE "public"."user_attachments" IS 'User-scoped pointers to external resources (repos, files, docs). Private by default.';



COMMENT ON COLUMN "public"."user_attachments"."resource_id" IS 'Provider-native identifier. For GitHub: "owner/repo". For Drive: file ID.';



COMMENT ON COLUMN "public"."user_attachments"."ref" IS 'Optional version reference: branch name, commit SHA, or document version.';



COMMENT ON COLUMN "public"."user_attachments"."is_active" IS 'Whether attachment is currently active in the conversation. False = soft-deleted.';



CREATE TABLE IF NOT EXISTS "public"."user_oauth_tokens" (
    "id" "uuid" DEFAULT "gen_random_uuid"() NOT NULL,
    "user_id" "uuid" NOT NULL,
    "provider" "public"."attachment_provider" NOT NULL,
    "access_token" "text" NOT NULL,
    "refresh_token" "text",
    "token_expires_at" timestamp with time zone,
    "scopes" "text"[],
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL
);


ALTER TABLE "public"."user_oauth_tokens" OWNER TO "postgres";


COMMENT ON TABLE "public"."user_oauth_tokens" IS 'OAuth tokens for external provider connections. One per provider per user.';



CREATE TABLE IF NOT EXISTS "public"."user_profiles" (
    "id" "uuid" NOT NULL,
    "email" "text",
    "display_name" "text",
    "avatar_url" "text",
    "is_engineer" boolean DEFAULT false,
    "is_developer" boolean DEFAULT false,
    "is_researcher" boolean DEFAULT false,
    "is_admin" boolean DEFAULT false,
    "preferences" "jsonb" DEFAULT '{}'::"jsonb",
    "last_seen_at" timestamp with time zone,
    "created_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "updated_at" timestamp with time zone DEFAULT "now"() NOT NULL,
    "active_org_id" "uuid"
);


ALTER TABLE "public"."user_profiles" OWNER TO "postgres";


COMMENT ON TABLE "public"."user_profiles" IS 'User profiles with stackable capability flags for cross-org access and permissions';



COMMENT ON COLUMN "public"."user_profiles"."is_engineer" IS 'Engineer capability: can review/approve extractions for their lab';



COMMENT ON COLUMN "public"."user_profiles"."is_developer" IS 'Developer capability: can modify code/schema/deploy';



COMMENT ON COLUMN "public"."user_profiles"."is_researcher" IS 'Researcher capability: cross-lab visibility, analytics, manage sources';



COMMENT ON COLUMN "public"."user_profiles"."is_admin" IS 'Admin flag: full system access (separate from stackable capabilities)';



CREATE OR REPLACE VIEW "public"."v_confidence_calibration" WITH ("security_invoker"='true') AS
 SELECT "ecosystem",
    ("date_trunc"('week'::"text", "created_at"))::"date" AS "week",
    "count"(*) AS "extraction_count",
    "avg"("confidence_score") AS "avg_claimed_confidence",
    "avg"(
        CASE
            WHEN ("status" = 'accepted'::"public"."candidate_status") THEN 1.0
            ELSE 0.0
        END) AS "actual_acceptance_rate",
    ("avg"("confidence_score") - "avg"(
        CASE
            WHEN ("status" = 'accepted'::"public"."candidate_status") THEN 1.0
            ELSE 0.0
        END)) AS "calibration_error",
    "stddev"("confidence_score") AS "confidence_stddev"
   FROM "public"."staging_extractions"
  WHERE (("status" = ANY (ARRAY['accepted'::"public"."candidate_status", 'rejected'::"public"."candidate_status"])) AND ("confidence_score" IS NOT NULL))
  GROUP BY "ecosystem", ("date_trunc"('week'::"text", "created_at"))
  ORDER BY (("date_trunc"('week'::"text", "created_at"))::"date") DESC;


ALTER VIEW "public"."v_confidence_calibration" OWNER TO "postgres";


COMMENT ON VIEW "public"."v_confidence_calibration" IS 'Weekly confidence calibration metrics. Positive calibration_error means over-confident.';



CREATE OR REPLACE VIEW "public"."v_calibration_drift_alert" WITH ("security_invoker"='true') AS
 SELECT "ecosystem",
    "week",
    "extraction_count",
    "avg_claimed_confidence",
    "actual_acceptance_rate",
    "calibration_error",
    "confidence_stddev",
        CASE
            WHEN ("abs"("calibration_error") > 0.2) THEN 'critical'::"text"
            WHEN ("abs"("calibration_error") > 0.1) THEN 'warning'::"text"
            ELSE 'ok'::"text"
        END AS "alert_level",
        CASE
            WHEN ("calibration_error" > 0.1) THEN 'over_confident'::"text"
            WHEN ("calibration_error" < '-0.1'::numeric) THEN 'under_confident'::"text"
            ELSE 'well_calibrated'::"text"
        END AS "drift_direction"
   FROM "public"."v_confidence_calibration"
  WHERE ("extraction_count" >= 5);


ALTER VIEW "public"."v_calibration_drift_alert" OWNER TO "postgres";


COMMENT ON VIEW "public"."v_calibration_drift_alert" IS 'Alerts for weeks where confidence calibration drifted beyond thresholds.';



CREATE OR REPLACE VIEW "public"."v_entity_type_performance" WITH ("security_invoker"='true') AS
 SELECT "candidate_type",
    "ecosystem",
    "count"(*) AS "total_extractions",
    "count"(*) FILTER (WHERE ("status" = 'accepted'::"public"."candidate_status")) AS "accepted_count",
    "count"(*) FILTER (WHERE ("status" = 'rejected'::"public"."candidate_status")) AS "rejected_count",
    "round"(((100.0 * ("count"(*) FILTER (WHERE ("status" = 'accepted'::"public"."candidate_status")))::numeric) / (NULLIF("count"(*) FILTER (WHERE ("status" = ANY (ARRAY['accepted'::"public"."candidate_status", 'rejected'::"public"."candidate_status"]))), 0))::numeric), 1) AS "acceptance_rate",
    "avg"("confidence_score") AS "avg_confidence",
    "avg"("confidence_score") FILTER (WHERE ("status" = 'accepted'::"public"."candidate_status")) AS "avg_accepted_confidence",
    "avg"("confidence_score") FILTER (WHERE ("status" = 'rejected'::"public"."candidate_status")) AS "avg_rejected_confidence"
   FROM "public"."staging_extractions"
  WHERE ("status" = ANY (ARRAY['accepted'::"public"."candidate_status", 'rejected'::"public"."candidate_status", 'pending'::"public"."candidate_status"]))
  GROUP BY "candidate_type", "ecosystem"
  ORDER BY ("count"(*)) DESC;


ALTER VIEW "public"."v_entity_type_performance" OWNER TO "postgres";


COMMENT ON VIEW "public"."v_entity_type_performance" IS 'Extraction performance metrics broken down by entity type and ecosystem.';



CREATE OR REPLACE VIEW "public"."v_extraction_volume" WITH ("security_invoker"='true') AS
 SELECT "ecosystem",
    ("date_trunc"('day'::"text", "created_at"))::"date" AS "day",
    "count"(*) AS "total_extractions",
    "count"(*) FILTER (WHERE ("status" = 'pending'::"public"."candidate_status")) AS "pending_count",
    "count"(*) FILTER (WHERE ("status" = 'accepted'::"public"."candidate_status")) AS "accepted_count",
    "count"(*) FILTER (WHERE ("status" = 'rejected'::"public"."candidate_status")) AS "rejected_count",
    "avg"("confidence_score") AS "avg_confidence"
   FROM "public"."staging_extractions"
  GROUP BY "ecosystem", ("date_trunc"('day'::"text", "created_at"))
  ORDER BY (("date_trunc"('day'::"text", "created_at"))::"date") DESC;


ALTER VIEW "public"."v_extraction_volume" OWNER TO "postgres";


COMMENT ON VIEW "public"."v_extraction_volume" IS 'Daily extraction counts by ecosystem and status.';



CREATE OR REPLACE VIEW "public"."v_lineage_failures" WITH ("security_invoker"='true') AS
 SELECT "se"."extraction_id",
    "se"."candidate_key",
    "se"."candidate_type",
    "se"."ecosystem",
    "se"."confidence_score",
    "se"."created_at",
    "se"."status",
    "se"."lineage_verified",
    "se"."lineage_confidence",
    ("se"."evidence" ->> 'raw_evidence'::"text") AS "raw_evidence",
    "se"."snapshot_id",
    "rs"."source_url",
    "rs"."captured_at" AS "fetch_timestamp"
   FROM ("public"."staging_extractions" "se"
     LEFT JOIN "public"."raw_snapshots" "rs" ON (("se"."snapshot_id" = "rs"."id")))
  WHERE (("se"."lineage_verified" = false) OR ("se"."lineage_confidence" < 0.5))
  ORDER BY "se"."created_at" DESC;


ALTER VIEW "public"."v_lineage_failures" OWNER TO "postgres";


COMMENT ON VIEW "public"."v_lineage_failures" IS 'Extractions with failed or low-confidence lineage verification.';



CREATE OR REPLACE VIEW "public"."v_rejection_trend" WITH ("security_invoker"='true') AS
 SELECT "se"."ecosystem",
    "se"."candidate_type",
    ("date_trunc"('week'::"text", "se"."created_at"))::"date" AS "week",
    "count"(*) FILTER (WHERE ("se"."status" = 'rejected'::"public"."candidate_status")) AS "rejection_count",
    "count"(*) AS "total_count",
    "round"(((100.0 * ("count"(*) FILTER (WHERE ("se"."status" = 'rejected'::"public"."candidate_status")))::numeric) / (NULLIF("count"(*), 0))::numeric), 1) AS "rejection_rate",
    "mode"() WITHIN GROUP (ORDER BY "vd"."rejection_category") FILTER (WHERE ("se"."status" = 'rejected'::"public"."candidate_status")) AS "top_rejection_category",
    "mode"() WITHIN GROUP (ORDER BY "vd"."decision_reason") FILTER (WHERE ("se"."status" = 'rejected'::"public"."candidate_status")) AS "top_rejection_reason"
   FROM ("public"."staging_extractions" "se"
     LEFT JOIN "public"."validation_decisions" "vd" ON ((("se"."extraction_id" = "vd"."extraction_id") AND ("vd"."decision" = 'reject'::"public"."validation_decision_type"))))
  WHERE ("se"."status" = ANY (ARRAY['accepted'::"public"."candidate_status", 'rejected'::"public"."candidate_status"]))
  GROUP BY "se"."ecosystem", "se"."candidate_type", ("date_trunc"('week'::"text", "se"."created_at"))
 HAVING ("count"(*) >= 3)
  ORDER BY (("date_trunc"('week'::"text", "se"."created_at"))::"date") DESC, ("count"(*) FILTER (WHERE ("se"."status" = 'rejected'::"public"."candidate_status"))) DESC;


ALTER VIEW "public"."v_rejection_trend" OWNER TO "postgres";


COMMENT ON VIEW "public"."v_rejection_trend" IS 'Weekly rejection rates by ecosystem and entity type with structured rejection categories.';



CREATE OR REPLACE VIEW "public"."v_reviewer_patterns" WITH ("security_invoker"='true') AS
 SELECT "vd"."decided_by" AS "reviewer_id",
    ("date_trunc"('week'::"text", "vd"."decided_at"))::"date" AS "week",
    "count"(*) AS "decisions_made",
    "count"(*) FILTER (WHERE ("vd"."decision" = 'accept'::"public"."validation_decision_type")) AS "approvals",
    "count"(*) FILTER (WHERE ("vd"."decision" = 'reject'::"public"."validation_decision_type")) AS "rejections",
    "round"(((100.0 * ("count"(*) FILTER (WHERE ("vd"."decision" = 'accept'::"public"."validation_decision_type")))::numeric) / (NULLIF("count"(*), 0))::numeric), 1) AS "approval_rate",
    "avg"("se"."confidence_score") FILTER (WHERE ("vd"."decision" = 'accept'::"public"."validation_decision_type")) AS "avg_approved_confidence",
    "avg"("se"."confidence_score") FILTER (WHERE ("vd"."decision" = 'reject'::"public"."validation_decision_type")) AS "avg_rejected_confidence"
   FROM ("public"."validation_decisions" "vd"
     JOIN "public"."staging_extractions" "se" ON (("vd"."extraction_id" = "se"."extraction_id")))
  WHERE ("vd"."decider_type" = 'human'::"public"."decider_type")
  GROUP BY "vd"."decided_by", ("date_trunc"('week'::"text", "vd"."decided_at"))
  ORDER BY (("date_trunc"('week'::"text", "vd"."decided_at"))::"date") DESC, ("count"(*)) DESC;


ALTER VIEW "public"."v_reviewer_patterns" OWNER TO "postgres";


COMMENT ON VIEW "public"."v_reviewer_patterns" IS 'Human reviewer behavior patterns for trust calibration baseline.';



CREATE OR REPLACE VIEW "public"."xtce_mappings" WITH ("security_invoker"='true') AS
 SELECT "ce"."id" AS "entity_id",
    "ce"."canonical_key" AS "proves_key",
    "ce"."name" AS "proves_name",
    "ce"."entity_type",
    "ce"."ecosystem",
    "ke"."standard_key" AS "xtce_type",
    "ke"."standard_name" AS "xtce_name",
    "ke"."standard_version" AS "xtce_version",
    ("ke"."standard_constraints" ->> 'namespace'::"text") AS "xtce_namespace",
    ("ke"."standard_constraints" ->> 'container'::"text") AS "xtce_container",
    ("ke"."standard_constraints" ->> 'subsystem'::"text") AS "subsystem",
    "ke"."enriched_at",
    "ke"."enriched_by"
   FROM ("public"."knowledge_enrichment" "ke"
     JOIN "public"."core_entities" "ce" ON (("ke"."primary_entity_id" = "ce"."id")))
  WHERE (("ke"."enrichment_type" = 'standard_mapping'::"text") AND ("ke"."standard" = 'xtce'::"text") AND ("ce"."is_current" = true))
  ORDER BY ("ke"."standard_constraints" ->> 'namespace'::"text"), "ke"."standard_name";


ALTER VIEW "public"."xtce_mappings" OWNER TO "postgres";


COMMENT ON VIEW "public"."xtce_mappings" IS 'PROVES entities mapped to XTCE format for YAMCS mission control integration';



ALTER TABLE ONLY "public"."curator_errors" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."curator_errors_id_seq"'::"regclass");



ALTER TABLE ONLY "public"."curator_reports" ALTER COLUMN "id" SET DEFAULT "nextval"('"public"."curator_reports_id_seq"'::"regclass");



ALTER TABLE ONLY "neon_auth"."account"
    ADD CONSTRAINT "account_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "neon_auth"."invitation"
    ADD CONSTRAINT "invitation_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "neon_auth"."jwks"
    ADD CONSTRAINT "jwks_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "neon_auth"."member"
    ADD CONSTRAINT "member_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "neon_auth"."organization"
    ADD CONSTRAINT "organization_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "neon_auth"."organization"
    ADD CONSTRAINT "organization_slug_key" UNIQUE ("slug");



ALTER TABLE ONLY "neon_auth"."project_config"
    ADD CONSTRAINT "project_config_endpoint_id_key" UNIQUE ("endpoint_id");



ALTER TABLE ONLY "neon_auth"."project_config"
    ADD CONSTRAINT "project_config_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "neon_auth"."session"
    ADD CONSTRAINT "session_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "neon_auth"."session"
    ADD CONSTRAINT "session_token_key" UNIQUE ("token");



ALTER TABLE ONLY "neon_auth"."user"
    ADD CONSTRAINT "user_email_key" UNIQUE ("email");



ALTER TABLE ONLY "neon_auth"."user"
    ADD CONSTRAINT "user_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "neon_auth"."verification"
    ADD CONSTRAINT "verification_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."agent_capabilities"
    ADD CONSTRAINT "agent_capabilities_agent_name_capability_type_key" UNIQUE ("agent_name", "capability_type");



ALTER TABLE ONLY "public"."agent_capabilities"
    ADD CONSTRAINT "agent_capabilities_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."agent_proposals"
    ADD CONSTRAINT "agent_proposals_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."agent_trust_history"
    ADD CONSTRAINT "agent_trust_history_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."answer_evidence"
    ADD CONSTRAINT "answer_evidence_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."answer_metadata"
    ADD CONSTRAINT "answer_metadata_message_id_key" UNIQUE ("message_id");



ALTER TABLE ONLY "public"."answer_metadata"
    ADD CONSTRAINT "answer_metadata_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."app_settings"
    ADD CONSTRAINT "app_settings_pkey" PRIMARY KEY ("key");



ALTER TABLE ONLY "public"."builder_jobs"
    ADD CONSTRAINT "builder_jobs_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."checkpoint_blobs"
    ADD CONSTRAINT "checkpoint_blobs_pkey" PRIMARY KEY ("thread_id", "checkpoint_ns", "channel", "version");



ALTER TABLE ONLY "public"."checkpoint_migrations"
    ADD CONSTRAINT "checkpoint_migrations_pkey" PRIMARY KEY ("v");



ALTER TABLE ONLY "public"."checkpoint_writes"
    ADD CONSTRAINT "checkpoint_writes_pkey" PRIMARY KEY ("thread_id", "checkpoint_ns", "checkpoint_id", "task_id", "idx");



ALTER TABLE ONLY "public"."checkpoints"
    ADD CONSTRAINT "checkpoints_pkey" PRIMARY KEY ("thread_id", "checkpoint_ns", "checkpoint_id");



ALTER TABLE ONLY "public"."conversations"
    ADD CONSTRAINT "conversations_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."core_entities"
    ADD CONSTRAINT "core_entities_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."core_equivalences"
    ADD CONSTRAINT "core_equivalences_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."crawl_items"
    ADD CONSTRAINT "crawl_items_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."crawl_jobs"
    ADD CONSTRAINT "crawl_jobs_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."crawled_sources"
    ADD CONSTRAINT "crawled_sources_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."crawled_sources"
    ADD CONSTRAINT "crawled_sources_source_url_key" UNIQUE ("source_url");



ALTER TABLE ONLY "public"."curator_errors"
    ADD CONSTRAINT "curator_errors_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."curator_jobs"
    ADD CONSTRAINT "curator_jobs_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."curator_reports"
    ADD CONSTRAINT "curator_reports_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."derived_doc_chunks"
    ADD CONSTRAINT "derived_doc_chunks_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."derived_graph_edges"
    ADD CONSTRAINT "derived_graph_edges_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."derived_graph_nodes"
    ADD CONSTRAINT "derived_graph_nodes_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."derived_model_scores"
    ADD CONSTRAINT "derived_model_scores_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."detected_risks"
    ADD CONSTRAINT "detected_risks_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."entity_alias"
    ADD CONSTRAINT "entity_alias_pkey" PRIMARY KEY ("alias_id");



ALTER TABLE ONLY "public"."episodic_entities"
    ADD CONSTRAINT "episodic_entities_episode_key_key" UNIQUE ("episode_key");



ALTER TABLE ONLY "public"."episodic_entities"
    ADD CONSTRAINT "episodic_entities_pkey" PRIMARY KEY ("episode_id");



ALTER TABLE ONLY "public"."equivalences"
    ADD CONSTRAINT "equivalences_ecosystem_a_name_a_ecosystem_b_name_b_key" UNIQUE ("ecosystem_a", "name_a", "ecosystem_b", "name_b");



ALTER TABLE ONLY "public"."equivalences"
    ADD CONSTRAINT "equivalences_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."findings"
    ADD CONSTRAINT "findings_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."improvement_suggestions"
    ADD CONSTRAINT "improvement_suggestions_notion_page_id_key" UNIQUE ("notion_page_id");



ALTER TABLE ONLY "public"."improvement_suggestions"
    ADD CONSTRAINT "improvement_suggestions_pkey" PRIMARY KEY ("suggestion_id");



ALTER TABLE ONLY "public"."kg_relationships"
    ADD CONSTRAINT "kg_relationships_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."kg_relationships"
    ADD CONSTRAINT "kg_relationships_source_node_id_target_node_id_relationship_key" UNIQUE ("source_node_id", "target_node_id", "relationship_type");



ALTER TABLE ONLY "public"."knowledge_component_relationships"
    ADD CONSTRAINT "knowledge_component_relations_knowledge_entity_id_component_key" UNIQUE ("knowledge_entity_id", "component_entity_id", "relationship_type", "aspect");



ALTER TABLE ONLY "public"."knowledge_component_relationships"
    ADD CONSTRAINT "knowledge_component_relationships_pkey" PRIMARY KEY ("relationship_id");



ALTER TABLE ONLY "public"."knowledge_enrichment"
    ADD CONSTRAINT "knowledge_enrichment_pkey" PRIMARY KEY ("enrichment_id");



ALTER TABLE ONLY "public"."knowledge_episode_relationships"
    ADD CONSTRAINT "knowledge_episode_relationshi_knowledge_entity_id_episode_i_key" UNIQUE ("knowledge_entity_id", "episode_id", "relationship_type");



ALTER TABLE ONLY "public"."knowledge_episode_relationships"
    ADD CONSTRAINT "knowledge_episode_relationships_pkey" PRIMARY KEY ("relationship_id");



ALTER TABLE ONLY "public"."knowledge_epistemics"
    ADD CONSTRAINT "knowledge_epistemics_pkey" PRIMARY KEY ("extraction_id");



ALTER TABLE ONLY "public"."learning_log"
    ADD CONSTRAINT "learning_log_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."messages"
    ADD CONSTRAINT "messages_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."organization_members"
    ADD CONSTRAINT "organization_members_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."organizations"
    ADD CONSTRAINT "organizations_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."organizations"
    ADD CONSTRAINT "organizations_slug_key" UNIQUE ("slug");



ALTER TABLE ONLY "public"."pipeline_runs"
    ADD CONSTRAINT "pipeline_runs_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."raw_snapshots"
    ADD CONSTRAINT "raw_snapshots_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."repository_scans"
    ADD CONSTRAINT "repository_scans_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."risk_patterns"
    ADD CONSTRAINT "risk_patterns_name_key" UNIQUE ("name");



ALTER TABLE ONLY "public"."risk_patterns"
    ADD CONSTRAINT "risk_patterns_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."staging_extractions"
    ADD CONSTRAINT "staging_extractions_pkey" PRIMARY KEY ("extraction_id");



ALTER TABLE ONLY "public"."staging_relationships"
    ADD CONSTRAINT "staging_relationships_pkey" PRIMARY KEY ("rel_id");



ALTER TABLE ONLY "public"."sync_metadata"
    ADD CONSTRAINT "sync_metadata_pkey" PRIMARY KEY ("repo_key");



ALTER TABLE ONLY "public"."team_sources"
    ADD CONSTRAINT "team_sources_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."training_examples"
    ADD CONSTRAINT "training_examples_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."training_interactions"
    ADD CONSTRAINT "training_interactions_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."entity_alias"
    ADD CONSTRAINT "unique_alias_per_snapshot" UNIQUE ("alias_text", "source_snapshot_id");



ALTER TABLE ONLY "public"."user_attachments"
    ADD CONSTRAINT "unique_attachment_per_conversation" UNIQUE ("user_id", "conversation_id", "provider", "resource_id");



ALTER TABLE ONLY "public"."curator_errors"
    ADD CONSTRAINT "unique_error_per_url_time" UNIQUE ("url", "created_at");



ALTER TABLE ONLY "public"."crawl_items"
    ADD CONSTRAINT "unique_item_per_source" UNIQUE ("source_id", "external_id");



ALTER TABLE ONLY "public"."organization_members"
    ADD CONSTRAINT "unique_org_member" UNIQUE ("organization_id", "user_id");



ALTER TABLE ONLY "public"."user_oauth_tokens"
    ADD CONSTRAINT "unique_user_provider" UNIQUE ("user_id", "provider");



ALTER TABLE ONLY "public"."urls_to_process"
    ADD CONSTRAINT "urls_to_process_pkey" PRIMARY KEY ("url");



ALTER TABLE ONLY "public"."user_attachments"
    ADD CONSTRAINT "user_attachments_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."user_oauth_tokens"
    ADD CONSTRAINT "user_oauth_tokens_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."user_profiles"
    ADD CONSTRAINT "user_profiles_pkey" PRIMARY KEY ("id");



ALTER TABLE ONLY "public"."validation_decisions"
    ADD CONSTRAINT "validation_decisions_pkey" PRIMARY KEY ("decision_id");



ALTER TABLE ONLY "public"."validation_edits"
    ADD CONSTRAINT "validation_edits_pkey" PRIMARY KEY ("id");



CREATE INDEX "account_userId_idx" ON "neon_auth"."account" USING "btree" ("userId");



CREATE INDEX "invitation_email_idx" ON "neon_auth"."invitation" USING "btree" ("email");



CREATE INDEX "invitation_organizationId_idx" ON "neon_auth"."invitation" USING "btree" ("organizationId");



CREATE INDEX "member_organizationId_idx" ON "neon_auth"."member" USING "btree" ("organizationId");



CREATE INDEX "member_userId_idx" ON "neon_auth"."member" USING "btree" ("userId");



CREATE UNIQUE INDEX "organization_slug_uidx" ON "neon_auth"."organization" USING "btree" ("slug");



CREATE INDEX "session_userId_idx" ON "neon_auth"."session" USING "btree" ("userId");



CREATE INDEX "verification_identifier_idx" ON "neon_auth"."verification" USING "btree" ("identifier");



CREATE INDEX "checkpoint_blobs_thread_id_idx" ON "public"."checkpoint_blobs" USING "btree" ("thread_id");



CREATE INDEX "checkpoint_writes_thread_id_idx" ON "public"."checkpoint_writes" USING "btree" ("thread_id");



CREATE INDEX "checkpoints_thread_id_idx" ON "public"."checkpoints" USING "btree" ("thread_id");



CREATE INDEX "idx_agent_capabilities_agent" ON "public"."agent_capabilities" USING "btree" ("agent_name");



CREATE INDEX "idx_agent_capabilities_trust" ON "public"."agent_capabilities" USING "btree" ("trust_score");



CREATE INDEX "idx_agent_capabilities_type" ON "public"."agent_capabilities" USING "btree" ("capability_type");



CREATE INDEX "idx_agent_proposals_capability" ON "public"."agent_proposals" USING "btree" ("capability_id");



CREATE INDEX "idx_agent_proposals_created" ON "public"."agent_proposals" USING "btree" ("created_at" DESC);



CREATE INDEX "idx_agent_proposals_pending" ON "public"."agent_proposals" USING "btree" ("status") WHERE ("status" = 'pending'::"public"."proposal_status");



CREATE INDEX "idx_agent_proposals_status" ON "public"."agent_proposals" USING "btree" ("status");



CREATE INDEX "idx_alias_canonical" ON "public"."entity_alias" USING "btree" ("canonical_key");



CREATE INDEX "idx_alias_entity" ON "public"."entity_alias" USING "btree" ("canonical_entity_id");



CREATE INDEX "idx_alias_resolution" ON "public"."entity_alias" USING "btree" ("resolution_status");



CREATE INDEX "idx_alias_snapshot" ON "public"."entity_alias" USING "btree" ("source_snapshot_id");



CREATE INDEX "idx_alias_text" ON "public"."entity_alias" USING "btree" ("alias_text");



CREATE INDEX "idx_answer_evidence_conversation_id" ON "public"."answer_evidence" USING "btree" ("conversation_id");



CREATE INDEX "idx_answer_evidence_message_id" ON "public"."answer_evidence" USING "btree" ("message_id");



CREATE INDEX "idx_answer_evidence_source" ON "public"."answer_evidence" USING "btree" ("source_type", "source_id");



CREATE INDEX "idx_answer_metadata_message_id" ON "public"."answer_metadata" USING "btree" ("message_id");



CREATE INDEX "idx_builder_jobs_status" ON "public"."builder_jobs" USING "btree" ("status");



CREATE INDEX "idx_conversations_recent" ON "public"."conversations" USING "btree" ("user_id", "updated_at" DESC) WHERE ("is_active" = true);



CREATE INDEX "idx_conversations_user_id" ON "public"."conversations" USING "btree" ("user_id");



CREATE INDEX "idx_core_entities_ecosystem" ON "public"."core_entities" USING "btree" ("ecosystem");



CREATE UNIQUE INDEX "idx_core_entities_identity" ON "public"."core_entities" USING "btree" ("entity_type", "canonical_key") WHERE ("is_current" = true);



CREATE INDEX "idx_core_entities_notion_page" ON "public"."core_entities" USING "btree" ("notion_page_id") WHERE ("notion_page_id" IS NOT NULL);



CREATE INDEX "idx_core_entities_org" ON "public"."core_entities" USING "btree" ("contributed_by_org_id");



CREATE INDEX "idx_core_entities_type" ON "public"."core_entities" USING "btree" ("entity_type");



CREATE INDEX "idx_core_entities_verification_status" ON "public"."core_entities" USING "btree" ("verification_status");



CREATE INDEX "idx_core_entities_verified_at" ON "public"."core_entities" USING "btree" ("verified_at");



CREATE INDEX "idx_crawl_items_external_id" ON "public"."crawl_items" USING "btree" ("external_id");



CREATE INDEX "idx_crawl_items_source" ON "public"."crawl_items" USING "btree" ("source_id");



CREATE INDEX "idx_crawl_items_unprocessed" ON "public"."crawl_items" USING "btree" ("source_id", "processed_at") WHERE (("processed_at" IS NULL) AND ("is_deleted" = false));



CREATE INDEX "idx_crawl_jobs_pending" ON "public"."crawl_jobs" USING "btree" ("priority" DESC, "created_at") WHERE ("status" = 'pending'::"public"."crawl_status");



CREATE INDEX "idx_crawl_jobs_source" ON "public"."crawl_jobs" USING "btree" ("source_id");



CREATE INDEX "idx_crawl_jobs_status" ON "public"."crawl_jobs" USING "btree" ("status") WHERE ("status" = ANY (ARRAY['pending'::"public"."crawl_status", 'crawling'::"public"."crawl_status"]));



CREATE INDEX "idx_curator_errors_created" ON "public"."curator_errors" USING "btree" ("created_at" DESC);



CREATE INDEX "idx_curator_errors_notion_sync" ON "public"."curator_errors" USING "btree" ("notion_synced_at") WHERE ("notion_synced_at" IS NULL);



CREATE INDEX "idx_curator_jobs_status" ON "public"."curator_jobs" USING "btree" ("status");



CREATE INDEX "idx_curator_reports_date" ON "public"."curator_reports" USING "btree" ("run_date" DESC);



CREATE INDEX "idx_curator_reports_notion_sync" ON "public"."curator_reports" USING "btree" ("notion_synced_at") WHERE ("notion_synced_at" IS NULL);



CREATE INDEX "idx_decisions_decision" ON "public"."validation_decisions" USING "btree" ("decision");



CREATE INDEX "idx_decisions_extraction" ON "public"."validation_decisions" USING "btree" ("extraction_id");



CREATE INDEX "idx_decisions_lineage_check" ON "public"."validation_decisions" USING "btree" ("lineage_check_passed");



CREATE INDEX "idx_detected_risks_pattern" ON "public"."detected_risks" USING "btree" ("pattern_id");



CREATE INDEX "idx_detected_risks_resolved" ON "public"."detected_risks" USING "btree" ("resolved");



CREATE INDEX "idx_detected_risks_scan" ON "public"."detected_risks" USING "btree" ("scan_id");



CREATE INDEX "idx_epistemics_contact_mode" ON "public"."knowledge_epistemics" USING "btree" ("contact_mode");



CREATE INDEX "idx_epistemics_dependencies" ON "public"."knowledge_epistemics" USING "gin" ("dependencies");



CREATE INDEX "idx_epistemics_domain" ON "public"."knowledge_epistemics" USING "btree" ("domain");



CREATE INDEX "idx_epistemics_episode" ON "public"."knowledge_epistemics" USING "btree" ("episode_id") WHERE ("episode_id" IS NOT NULL);



CREATE INDEX "idx_epistemics_intent" ON "public"."knowledge_epistemics" USING "btree" ("intent");



CREATE INDEX "idx_epistemics_loss_modes" ON "public"."knowledge_epistemics" USING "gin" ("identified_loss_modes");



CREATE INDEX "idx_epistemics_pattern_storage" ON "public"."knowledge_epistemics" USING "btree" ("pattern_storage");



CREATE INDEX "idx_epistemics_reenactment" ON "public"."knowledge_epistemics" USING "btree" ("reenactment_required") WHERE ("reenactment_required" = true);



CREATE INDEX "idx_epistemics_staleness" ON "public"."knowledge_epistemics" USING "btree" ("staleness_risk") WHERE ("staleness_risk" > 0.5);



CREATE INDEX "idx_epistemics_validity_conditions" ON "public"."knowledge_epistemics" USING "gin" ("validity_conditions");



CREATE INDEX "idx_equivalences_lookup_a" ON "public"."equivalences" USING "btree" ("ecosystem_a", "name_a");



CREATE INDEX "idx_equivalences_lookup_b" ON "public"."equivalences" USING "btree" ("ecosystem_b", "name_b");



CREATE INDEX "idx_equivalences_status" ON "public"."equivalences" USING "btree" ("status");



CREATE INDEX "idx_extractions_checksum" ON "public"."staging_extractions" USING "btree" ("evidence_checksum");



CREATE INDEX "idx_extractions_lineage" ON "public"."staging_extractions" USING "btree" ("lineage_verified", "lineage_confidence");



CREATE INDEX "idx_extractions_mandatory_review" ON "public"."staging_extractions" USING "btree" ("requires_mandatory_review") WHERE ("requires_mandatory_review" = true);



CREATE INDEX "idx_extractions_reextraction" ON "public"."staging_extractions" USING "btree" ("is_reextraction", "extraction_attempt");



CREATE INDEX "idx_extractions_thread" ON "public"."staging_extractions" USING "btree" ("extracted_by_thread_id");



CREATE INDEX "idx_findings_ecosystem" ON "public"."findings" USING "btree" ("source_ecosystem");



CREATE INDEX "idx_findings_hash" ON "public"."findings" USING "btree" ("content_hash");



CREATE INDEX "idx_findings_raw" ON "public"."findings" USING "btree" ("status") WHERE ("status" = 'raw'::"public"."finding_status");



CREATE INDEX "idx_findings_status" ON "public"."findings" USING "btree" ("status");



CREATE INDEX "idx_findings_subject" ON "public"."findings" USING "btree" ("subject");



CREATE INDEX "idx_findings_text_search" ON "public"."findings" USING "gin" ("to_tsvector"('"english"'::"regconfig", "raw_text"));



CREATE INDEX "idx_findings_validated" ON "public"."findings" USING "btree" ("status") WHERE ("status" = 'validated'::"public"."finding_status");



CREATE INDEX "idx_kg_relationships_critical" ON "public"."kg_relationships" USING "btree" ("is_critical") WHERE ("is_critical" = true);



CREATE INDEX "idx_kg_relationships_source" ON "public"."kg_relationships" USING "btree" ("source_node_id");



CREATE INDEX "idx_kg_relationships_target" ON "public"."kg_relationships" USING "btree" ("target_node_id");



CREATE INDEX "idx_kg_relationships_type" ON "public"."kg_relationships" USING "btree" ("relationship_type");



CREATE INDEX "idx_knowledge_component_component" ON "public"."knowledge_component_relationships" USING "btree" ("component_entity_id");



CREATE INDEX "idx_knowledge_component_knowledge" ON "public"."knowledge_component_relationships" USING "btree" ("knowledge_entity_id");



CREATE INDEX "idx_knowledge_component_type" ON "public"."knowledge_component_relationships" USING "btree" ("relationship_type");



CREATE INDEX "idx_knowledge_enrichment_primary" ON "public"."knowledge_enrichment" USING "btree" ("primary_entity_id");



CREATE INDEX "idx_knowledge_enrichment_source" ON "public"."knowledge_enrichment" USING "btree" ("source_entity_id") WHERE ("source_entity_id" IS NOT NULL);



CREATE INDEX "idx_knowledge_enrichment_standard" ON "public"."knowledge_enrichment" USING "btree" ("standard", "standard_key") WHERE ("enrichment_type" = 'standard_mapping'::"text");



CREATE INDEX "idx_knowledge_enrichment_standard_constraints" ON "public"."knowledge_enrichment" USING "gin" ("standard_constraints") WHERE ("enrichment_type" = 'standard_mapping'::"text");



CREATE INDEX "idx_knowledge_enrichment_standard_name" ON "public"."knowledge_enrichment" USING "btree" ("standard", "standard_name") WHERE ("enrichment_type" = 'standard_mapping'::"text");



CREATE INDEX "idx_knowledge_enrichment_type" ON "public"."knowledge_enrichment" USING "btree" ("enrichment_type");



CREATE INDEX "idx_knowledge_episode_episode" ON "public"."knowledge_episode_relationships" USING "btree" ("episode_id");



CREATE INDEX "idx_knowledge_episode_knowledge" ON "public"."knowledge_episode_relationships" USING "btree" ("knowledge_entity_id");



CREATE INDEX "idx_knowledge_episode_type" ON "public"."knowledge_episode_relationships" USING "btree" ("relationship_type");



CREATE INDEX "idx_learning_log_type" ON "public"."learning_log" USING "btree" ("lesson_type");



CREATE INDEX "idx_messages_conversation_id" ON "public"."messages" USING "btree" ("conversation_id", "created_at");



CREATE INDEX "idx_org_members_org" ON "public"."organization_members" USING "btree" ("organization_id");



CREATE INDEX "idx_org_members_role" ON "public"."organization_members" USING "btree" ("organization_id", "role");



CREATE INDEX "idx_org_members_user" ON "public"."organization_members" USING "btree" ("user_id");



CREATE INDEX "idx_organizations_active" ON "public"."organizations" USING "btree" ("is_active") WHERE ("is_active" = true);



CREATE INDEX "idx_organizations_slug" ON "public"."organizations" USING "btree" ("slug");



CREATE INDEX "idx_raw_snapshots_ecosystem" ON "public"."raw_snapshots" USING "btree" ("ecosystem");



CREATE UNIQUE INDEX "idx_raw_snapshots_identity" ON "public"."raw_snapshots" USING "btree" ("source_url", "content_hash");



CREATE INDEX "idx_raw_snapshots_status" ON "public"."raw_snapshots" USING "btree" ("status");



CREATE INDEX "idx_raw_snapshots_url" ON "public"."raw_snapshots" USING "btree" ("source_url");



CREATE INDEX "idx_relationships_dst_extraction" ON "public"."staging_relationships" USING "btree" ("dst_extraction_id");



CREATE INDEX "idx_relationships_dst_text" ON "public"."staging_relationships" USING "btree" ("dst_text_ref");



CREATE INDEX "idx_relationships_evidence" ON "public"."staging_relationships" USING "gin" ("evidence");



CREATE INDEX "idx_relationships_resolution" ON "public"."staging_relationships" USING "btree" ("resolution_status");



CREATE INDEX "idx_relationships_snapshot" ON "public"."staging_relationships" USING "btree" ("snapshot_id");



CREATE INDEX "idx_relationships_src_extraction" ON "public"."staging_relationships" USING "btree" ("src_extraction_id");



CREATE INDEX "idx_relationships_src_text" ON "public"."staging_relationships" USING "btree" ("src_text_ref");



CREATE INDEX "idx_relationships_status" ON "public"."staging_relationships" USING "btree" ("status");



CREATE INDEX "idx_relationships_type" ON "public"."staging_relationships" USING "btree" ("rel_type");



CREATE INDEX "idx_risk_patterns_type" ON "public"."risk_patterns" USING "btree" ("pattern_type");



CREATE INDEX "idx_snapshots_thread" ON "public"."raw_snapshots" USING "btree" ("fetched_by_thread_id");



CREATE INDEX "idx_sources_ecosystem" ON "public"."crawled_sources" USING "btree" ("source_ecosystem");



CREATE INDEX "idx_sources_needs_crawl" ON "public"."crawled_sources" USING "btree" ("next_crawl_after") WHERE ("next_crawl_after" IS NOT NULL);



CREATE INDEX "idx_staging_confidence" ON "public"."staging_extractions" USING "btree" ("confidence_score" DESC);



CREATE INDEX "idx_staging_extractions_assigned" ON "public"."staging_extractions" USING "btree" ("assigned_to") WHERE ("assigned_to" IS NOT NULL);



CREATE INDEX "idx_staging_extractions_errors" ON "public"."staging_extractions" USING "btree" ("last_error_at") WHERE ("error_count" > 0);



CREATE INDEX "idx_staging_extractions_latest_decision" ON "public"."staging_extractions" USING "btree" ("latest_decision_id");



CREATE INDEX "idx_staging_extractions_notion_sync" ON "public"."staging_extractions" USING "btree" ("notion_synced_at") WHERE (("notion_synced_at" IS NULL) AND ("status" = 'pending'::"public"."candidate_status"));



CREATE INDEX "idx_staging_extractions_org" ON "public"."staging_extractions" USING "btree" ("source_organization_id");



CREATE INDEX "idx_staging_extractions_org_pending" ON "public"."staging_extractions" USING "btree" ("source_organization_id", "sharing_status") WHERE ("sharing_status" = 'pending_review'::"public"."sharing_status");



CREATE INDEX "idx_staging_extractions_review_decision" ON "public"."staging_extractions" USING "btree" ("review_decision") WHERE ("review_decision" IS NOT NULL);



CREATE INDEX "idx_staging_extractions_reviewed" ON "public"."staging_extractions" USING "btree" ("reviewed_at") WHERE ("reviewed_at" IS NOT NULL);



CREATE INDEX "idx_staging_extractions_revision" ON "public"."staging_extractions" USING "btree" ("current_revision");



CREATE INDEX "idx_staging_extractions_sharing" ON "public"."staging_extractions" USING "btree" ("sharing_status");



CREATE INDEX "idx_staging_pipeline" ON "public"."staging_extractions" USING "btree" ("pipeline_run_id");



CREATE INDEX "idx_staging_promoted_at" ON "public"."staging_extractions" USING "btree" ("promoted_at" DESC) WHERE ("promoted_at" IS NOT NULL);



CREATE INDEX "idx_staging_promoted_status" ON "public"."staging_extractions" USING "btree" ("status", "promoted_at") WHERE ("promoted_at" IS NULL);



CREATE INDEX "idx_staging_promoted_to_entity" ON "public"."staging_extractions" USING "btree" ("promoted_to_entity_id") WHERE ("promoted_to_entity_id" IS NOT NULL);



CREATE INDEX "idx_staging_status" ON "public"."staging_extractions" USING "btree" ("status");



CREATE INDEX "idx_suggestions_category" ON "public"."improvement_suggestions" USING "btree" ("category");



CREATE INDEX "idx_suggestions_errors" ON "public"."improvement_suggestions" USING "btree" ("last_error_at") WHERE ("error_count" > 0);



CREATE INDEX "idx_suggestions_notion_page_id" ON "public"."improvement_suggestions" USING "btree" ("notion_page_id") WHERE ("notion_page_id" IS NOT NULL);



CREATE INDEX "idx_suggestions_reviewed_at" ON "public"."improvement_suggestions" USING "btree" ("reviewed_at") WHERE ("reviewed_at" IS NOT NULL);



CREATE INDEX "idx_suggestions_status" ON "public"."improvement_suggestions" USING "btree" ("status");



CREATE INDEX "idx_team_sources_active" ON "public"."team_sources" USING "btree" ("is_active") WHERE ("is_active" = true);



CREATE INDEX "idx_team_sources_org" ON "public"."team_sources" USING "btree" ("organization_id");



CREATE INDEX "idx_team_sources_team" ON "public"."team_sources" USING "btree" ("team_id");



CREATE INDEX "idx_team_sources_type" ON "public"."team_sources" USING "btree" ("source_type");



CREATE INDEX "idx_training_examples_correction" ON "public"."training_examples" USING "btree" ("is_correction");



CREATE INDEX "idx_training_examples_include" ON "public"."training_examples" USING "btree" ("include_in_training");



CREATE INDEX "idx_training_examples_task" ON "public"."training_examples" USING "btree" ("task_type");



CREATE INDEX "idx_training_interactions_decision" ON "public"."training_interactions" USING "btree" ("human_decision");



CREATE INDEX "idx_training_interactions_model" ON "public"."training_interactions" USING "btree" ("model_used");



CREATE INDEX "idx_training_interactions_thread" ON "public"."training_interactions" USING "btree" ("thread_id");



CREATE INDEX "idx_training_interactions_timestamp" ON "public"."training_interactions" USING "btree" ("timestamp");



CREATE INDEX "idx_trust_history_capability" ON "public"."agent_trust_history" USING "btree" ("capability_id");



CREATE INDEX "idx_trust_history_created" ON "public"."agent_trust_history" USING "btree" ("created_at" DESC);



CREATE INDEX "idx_urls_discovered" ON "public"."urls_to_process" USING "btree" ("discovered_at");



CREATE INDEX "idx_urls_status" ON "public"."urls_to_process" USING "btree" ("status");



CREATE INDEX "idx_user_attachments_conversation" ON "public"."user_attachments" USING "btree" ("user_id", "conversation_id") WHERE ("is_active" = true);



CREATE INDEX "idx_user_attachments_recent" ON "public"."user_attachments" USING "btree" ("user_id", "last_used_at" DESC);



CREATE INDEX "idx_user_attachments_user_id" ON "public"."user_attachments" USING "btree" ("user_id");



CREATE INDEX "idx_user_profiles_active_org" ON "public"."user_profiles" USING "btree" ("active_org_id");



CREATE INDEX "idx_user_profiles_admin" ON "public"."user_profiles" USING "btree" ("is_admin") WHERE ("is_admin" = true);



CREATE INDEX "idx_user_profiles_email" ON "public"."user_profiles" USING "btree" ("email");



CREATE INDEX "idx_user_profiles_researcher" ON "public"."user_profiles" USING "btree" ("is_researcher") WHERE ("is_researcher" = true);



CREATE INDEX "idx_validation_decisions_action_type" ON "public"."validation_decisions" USING "btree" ("decision");



CREATE INDEX "idx_validation_decisions_actor" ON "public"."validation_decisions" USING "btree" ("decided_by");



CREATE INDEX "idx_validation_decisions_confidence_override" ON "public"."validation_decisions" USING "btree" ("human_confidence_override") WHERE ("human_confidence_override" IS NOT NULL);



CREATE INDEX "idx_validation_decisions_extraction" ON "public"."validation_decisions" USING "btree" ("extraction_id");



CREATE INDEX "idx_validation_decisions_rejection_category" ON "public"."validation_decisions" USING "btree" ("rejection_category") WHERE ("decision" = 'reject'::"public"."validation_decision_type");



CREATE INDEX "idx_validation_decisions_source" ON "public"."validation_decisions" USING "btree" ("source") WHERE ("source" IS NOT NULL);



CREATE INDEX "idx_validation_decisions_source_flagged" ON "public"."validation_decisions" USING "btree" ("source_flagged") WHERE ("source_flagged" = true);



CREATE INDEX "idx_validation_decisions_timestamp" ON "public"."validation_decisions" USING "btree" ("decided_at" DESC);



CREATE INDEX "idx_validation_edits_created" ON "public"."validation_edits" USING "btree" ("created_at" DESC);



CREATE INDEX "idx_validation_edits_extraction_id" ON "public"."validation_edits" USING "btree" ("extraction_id");



CREATE INDEX "idx_validation_edits_reviewer" ON "public"."validation_edits" USING "btree" ("reviewer_id");



CREATE UNIQUE INDEX "unique_webhook_source" ON "public"."validation_decisions" USING "btree" ("source") WHERE ("source" IS NOT NULL);



CREATE OR REPLACE TRIGGER "organizations_updated_at" BEFORE UPDATE ON "public"."organizations" FOR EACH ROW EXECUTE FUNCTION "public"."update_organizations_timestamp"();



CREATE OR REPLACE TRIGGER "staging_extractions_auto_org" BEFORE INSERT ON "public"."staging_extractions" FOR EACH ROW EXECUTE FUNCTION "public"."auto_assign_extraction_org"();



CREATE OR REPLACE TRIGGER "team_sources_updated_at" BEFORE UPDATE ON "public"."team_sources" FOR EACH ROW EXECUTE FUNCTION "public"."update_team_sources_timestamp"();



CREATE OR REPLACE TRIGGER "trg_finding_hash" BEFORE INSERT OR UPDATE ON "public"."findings" FOR EACH ROW EXECUTE FUNCTION "public"."generate_finding_hash"();



CREATE OR REPLACE TRIGGER "trigger_agent_capabilities_updated" BEFORE UPDATE ON "public"."agent_capabilities" FOR EACH ROW EXECUTE FUNCTION "public"."update_agent_oversight_timestamp"();



CREATE OR REPLACE TRIGGER "trigger_agent_proposals_updated" BEFORE UPDATE ON "public"."agent_proposals" FOR EACH ROW EXECUTE FUNCTION "public"."update_agent_oversight_timestamp"();



CREATE OR REPLACE TRIGGER "trigger_auto_resolve_relationships" AFTER INSERT ON "public"."staging_extractions" FOR EACH ROW EXECUTE FUNCTION "public"."auto_resolve_relationships"();



CREATE OR REPLACE TRIGGER "trigger_check_auto_approve" BEFORE INSERT ON "public"."agent_proposals" FOR EACH ROW EXECUTE FUNCTION "public"."check_auto_approve"();



CREATE OR REPLACE TRIGGER "trigger_check_url_queue" AFTER UPDATE OF "status" ON "public"."urls_to_process" FOR EACH ROW EXECUTE FUNCTION "public"."check_url_queue_empty"();



CREATE OR REPLACE TRIGGER "trigger_detect_loss_modes" BEFORE INSERT OR UPDATE ON "public"."knowledge_epistemics" FOR EACH ROW EXECUTE FUNCTION "public"."detect_loss_modes"();



CREATE OR REPLACE TRIGGER "trigger_notify_new_error" AFTER INSERT ON "public"."curator_errors" FOR EACH ROW EXECUTE FUNCTION "public"."notify_new_error"();



CREATE OR REPLACE TRIGGER "trigger_notify_new_extraction" AFTER INSERT ON "public"."staging_extractions" FOR EACH ROW EXECUTE FUNCTION "public"."notify_new_extraction"();



CREATE OR REPLACE TRIGGER "trigger_notify_new_report" AFTER INSERT ON "public"."curator_reports" FOR EACH ROW EXECUTE FUNCTION "public"."notify_new_report"();



CREATE OR REPLACE TRIGGER "trigger_update_suggestion_timestamp" BEFORE UPDATE ON "public"."improvement_suggestions" FOR EACH ROW EXECUTE FUNCTION "public"."update_suggestion_updated_at"();



CREATE OR REPLACE TRIGGER "trigger_update_trust_on_measurement" AFTER UPDATE ON "public"."agent_proposals" FOR EACH ROW EXECUTE FUNCTION "public"."update_agent_trust_on_measurement"();



CREATE OR REPLACE TRIGGER "trigger_update_trust_on_review" AFTER UPDATE ON "public"."agent_proposals" FOR EACH ROW EXECUTE FUNCTION "public"."update_agent_trust_on_review"();



CREATE OR REPLACE TRIGGER "update_kg_relationships_updated_at" BEFORE UPDATE ON "public"."kg_relationships" FOR EACH ROW EXECUTE FUNCTION "public"."update_updated_at_column"();



CREATE OR REPLACE TRIGGER "user_profiles_updated_at" BEFORE UPDATE ON "public"."user_profiles" FOR EACH ROW EXECUTE FUNCTION "public"."update_user_profiles_timestamp"();



ALTER TABLE ONLY "neon_auth"."account"
    ADD CONSTRAINT "account_userId_fkey" FOREIGN KEY ("userId") REFERENCES "neon_auth"."user"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "neon_auth"."invitation"
    ADD CONSTRAINT "invitation_inviterId_fkey" FOREIGN KEY ("inviterId") REFERENCES "neon_auth"."user"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "neon_auth"."invitation"
    ADD CONSTRAINT "invitation_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "neon_auth"."organization"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "neon_auth"."member"
    ADD CONSTRAINT "member_organizationId_fkey" FOREIGN KEY ("organizationId") REFERENCES "neon_auth"."organization"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "neon_auth"."member"
    ADD CONSTRAINT "member_userId_fkey" FOREIGN KEY ("userId") REFERENCES "neon_auth"."user"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "neon_auth"."session"
    ADD CONSTRAINT "session_userId_fkey" FOREIGN KEY ("userId") REFERENCES "neon_auth"."user"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."agent_proposals"
    ADD CONSTRAINT "agent_proposals_capability_id_fkey" FOREIGN KEY ("capability_id") REFERENCES "public"."agent_capabilities"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."agent_trust_history"
    ADD CONSTRAINT "agent_trust_history_capability_id_fkey" FOREIGN KEY ("capability_id") REFERENCES "public"."agent_capabilities"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."agent_trust_history"
    ADD CONSTRAINT "agent_trust_history_proposal_id_fkey" FOREIGN KEY ("proposal_id") REFERENCES "public"."agent_proposals"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."answer_evidence"
    ADD CONSTRAINT "answer_evidence_conversation_id_fkey" FOREIGN KEY ("conversation_id") REFERENCES "public"."conversations"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."answer_evidence"
    ADD CONSTRAINT "answer_evidence_message_id_fkey" FOREIGN KEY ("message_id") REFERENCES "public"."messages"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."answer_metadata"
    ADD CONSTRAINT "answer_metadata_message_id_fkey" FOREIGN KEY ("message_id") REFERENCES "public"."messages"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."conversations"
    ADD CONSTRAINT "conversations_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."core_entities"
    ADD CONSTRAINT "core_entities_contributed_by_org_id_fkey" FOREIGN KEY ("contributed_by_org_id") REFERENCES "public"."organizations"("id");



ALTER TABLE ONLY "public"."core_entities"
    ADD CONSTRAINT "core_entities_created_by_run_id_fkey" FOREIGN KEY ("created_by_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."core_entities"
    ADD CONSTRAINT "core_entities_source_snapshot_id_fkey" FOREIGN KEY ("source_snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."core_entities"
    ADD CONSTRAINT "core_entities_verified_by_user_id_fkey" FOREIGN KEY ("verified_by_user_id") REFERENCES "auth"."users"("id");



ALTER TABLE ONLY "public"."core_equivalences"
    ADD CONSTRAINT "core_equivalences_created_by_run_id_fkey" FOREIGN KEY ("created_by_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."core_equivalences"
    ADD CONSTRAINT "core_equivalences_entity_a_id_fkey" FOREIGN KEY ("entity_a_id") REFERENCES "public"."core_entities"("id");



ALTER TABLE ONLY "public"."core_equivalences"
    ADD CONSTRAINT "core_equivalences_entity_b_id_fkey" FOREIGN KEY ("entity_b_id") REFERENCES "public"."core_entities"("id");



ALTER TABLE ONLY "public"."core_equivalences"
    ADD CONSTRAINT "core_equivalences_source_snapshot_id_fkey" FOREIGN KEY ("source_snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."crawl_items"
    ADD CONSTRAINT "crawl_items_job_id_fkey" FOREIGN KEY ("job_id") REFERENCES "public"."crawl_jobs"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."crawl_items"
    ADD CONSTRAINT "crawl_items_source_id_fkey" FOREIGN KEY ("source_id") REFERENCES "public"."team_sources"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."crawl_jobs"
    ADD CONSTRAINT "crawl_jobs_source_id_fkey" FOREIGN KEY ("source_id") REFERENCES "public"."team_sources"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."curator_reports"
    ADD CONSTRAINT "curator_reports_pipeline_run_id_fkey" FOREIGN KEY ("pipeline_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."derived_doc_chunks"
    ADD CONSTRAINT "derived_doc_chunks_entity_id_fkey" FOREIGN KEY ("entity_id") REFERENCES "public"."core_entities"("id");



ALTER TABLE ONLY "public"."derived_doc_chunks"
    ADD CONSTRAINT "derived_doc_chunks_pipeline_run_id_fkey" FOREIGN KEY ("pipeline_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."derived_doc_chunks"
    ADD CONSTRAINT "derived_doc_chunks_source_snapshot_id_fkey" FOREIGN KEY ("source_snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."derived_graph_edges"
    ADD CONSTRAINT "derived_graph_edges_pipeline_run_id_fkey" FOREIGN KEY ("pipeline_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."derived_graph_edges"
    ADD CONSTRAINT "derived_graph_edges_source_node_id_fkey" FOREIGN KEY ("source_node_id") REFERENCES "public"."derived_graph_nodes"("id");



ALTER TABLE ONLY "public"."derived_graph_edges"
    ADD CONSTRAINT "derived_graph_edges_source_snapshot_id_fkey" FOREIGN KEY ("source_snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."derived_graph_edges"
    ADD CONSTRAINT "derived_graph_edges_target_node_id_fkey" FOREIGN KEY ("target_node_id") REFERENCES "public"."derived_graph_nodes"("id");



ALTER TABLE ONLY "public"."derived_graph_nodes"
    ADD CONSTRAINT "derived_graph_nodes_entity_id_fkey" FOREIGN KEY ("entity_id") REFERENCES "public"."core_entities"("id");



ALTER TABLE ONLY "public"."derived_graph_nodes"
    ADD CONSTRAINT "derived_graph_nodes_pipeline_run_id_fkey" FOREIGN KEY ("pipeline_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."derived_graph_nodes"
    ADD CONSTRAINT "derived_graph_nodes_source_snapshot_id_fkey" FOREIGN KEY ("source_snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."derived_model_scores"
    ADD CONSTRAINT "derived_model_scores_entity_id_fkey" FOREIGN KEY ("entity_id") REFERENCES "public"."core_entities"("id");



ALTER TABLE ONLY "public"."derived_model_scores"
    ADD CONSTRAINT "derived_model_scores_pipeline_run_id_fkey" FOREIGN KEY ("pipeline_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."derived_model_scores"
    ADD CONSTRAINT "derived_model_scores_source_snapshot_id_fkey" FOREIGN KEY ("source_snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."detected_risks"
    ADD CONSTRAINT "detected_risks_pattern_id_fkey" FOREIGN KEY ("pattern_id") REFERENCES "public"."risk_patterns"("id");



ALTER TABLE ONLY "public"."detected_risks"
    ADD CONSTRAINT "detected_risks_scan_id_fkey" FOREIGN KEY ("scan_id") REFERENCES "public"."repository_scans"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."entity_alias"
    ADD CONSTRAINT "entity_alias_canonical_entity_id_fkey" FOREIGN KEY ("canonical_entity_id") REFERENCES "public"."staging_extractions"("extraction_id");



ALTER TABLE ONLY "public"."entity_alias"
    ADD CONSTRAINT "entity_alias_source_snapshot_id_fkey" FOREIGN KEY ("source_snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."episodic_entities"
    ADD CONSTRAINT "episodic_entities_snapshot_id_fkey" FOREIGN KEY ("snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."equivalences"
    ADD CONSTRAINT "equivalences_evidence_finding_id_fkey" FOREIGN KEY ("evidence_finding_id") REFERENCES "public"."findings"("id");



ALTER TABLE ONLY "public"."findings"
    ADD CONSTRAINT "findings_duplicate_of_id_fkey" FOREIGN KEY ("duplicate_of_id") REFERENCES "public"."findings"("id");



ALTER TABLE ONLY "public"."findings"
    ADD CONSTRAINT "findings_promoted_to_relationship_id_fkey" FOREIGN KEY ("promoted_to_relationship_id") REFERENCES "public"."kg_relationships"("id");



ALTER TABLE ONLY "public"."knowledge_component_relationships"
    ADD CONSTRAINT "knowledge_component_relationships_component_entity_id_fkey" FOREIGN KEY ("component_entity_id") REFERENCES "public"."core_entities"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."knowledge_component_relationships"
    ADD CONSTRAINT "knowledge_component_relationships_evidence_extraction_id_fkey" FOREIGN KEY ("evidence_extraction_id") REFERENCES "public"."staging_extractions"("extraction_id");



ALTER TABLE ONLY "public"."knowledge_component_relationships"
    ADD CONSTRAINT "knowledge_component_relationships_knowledge_entity_id_fkey" FOREIGN KEY ("knowledge_entity_id") REFERENCES "public"."core_entities"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."knowledge_enrichment"
    ADD CONSTRAINT "knowledge_enrichment_primary_entity_id_fkey" FOREIGN KEY ("primary_entity_id") REFERENCES "public"."core_entities"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."knowledge_enrichment"
    ADD CONSTRAINT "knowledge_enrichment_source_entity_id_fkey" FOREIGN KEY ("source_entity_id") REFERENCES "public"."core_entities"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."knowledge_enrichment"
    ADD CONSTRAINT "knowledge_enrichment_source_extraction_id_fkey" FOREIGN KEY ("source_extraction_id") REFERENCES "public"."staging_extractions"("extraction_id");



ALTER TABLE ONLY "public"."knowledge_episode_relationships"
    ADD CONSTRAINT "knowledge_episode_relationships_episode_id_fkey" FOREIGN KEY ("episode_id") REFERENCES "public"."episodic_entities"("episode_id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."knowledge_episode_relationships"
    ADD CONSTRAINT "knowledge_episode_relationships_evidence_extraction_id_fkey" FOREIGN KEY ("evidence_extraction_id") REFERENCES "public"."staging_extractions"("extraction_id");



ALTER TABLE ONLY "public"."knowledge_episode_relationships"
    ADD CONSTRAINT "knowledge_episode_relationships_knowledge_entity_id_fkey" FOREIGN KEY ("knowledge_entity_id") REFERENCES "public"."core_entities"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."knowledge_epistemics"
    ADD CONSTRAINT "knowledge_epistemics_episode_id_fkey" FOREIGN KEY ("episode_id") REFERENCES "public"."episodic_entities"("episode_id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."knowledge_epistemics"
    ADD CONSTRAINT "knowledge_epistemics_extraction_id_fkey" FOREIGN KEY ("extraction_id") REFERENCES "public"."staging_extractions"("extraction_id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."messages"
    ADD CONSTRAINT "messages_conversation_id_fkey" FOREIGN KEY ("conversation_id") REFERENCES "public"."conversations"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."organization_members"
    ADD CONSTRAINT "organization_members_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "public"."organizations"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."organization_members"
    ADD CONSTRAINT "organization_members_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."raw_snapshots"
    ADD CONSTRAINT "raw_snapshots_captured_by_run_id_fkey" FOREIGN KEY ("captured_by_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."staging_extractions"
    ADD CONSTRAINT "staging_extractions_latest_decision_id_fkey" FOREIGN KEY ("latest_decision_id") REFERENCES "public"."validation_decisions"("decision_id");



ALTER TABLE ONLY "public"."staging_extractions"
    ADD CONSTRAINT "staging_extractions_original_extraction_id_fkey" FOREIGN KEY ("original_extraction_id") REFERENCES "public"."staging_extractions"("extraction_id");



ALTER TABLE ONLY "public"."staging_extractions"
    ADD CONSTRAINT "staging_extractions_pipeline_run_id_fkey" FOREIGN KEY ("pipeline_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."staging_extractions"
    ADD CONSTRAINT "staging_extractions_promoted_to_entity_id_fkey" FOREIGN KEY ("promoted_to_entity_id") REFERENCES "public"."core_entities"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."staging_extractions"
    ADD CONSTRAINT "staging_extractions_snapshot_id_fkey" FOREIGN KEY ("snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."staging_extractions"
    ADD CONSTRAINT "staging_extractions_source_organization_id_fkey" FOREIGN KEY ("source_organization_id") REFERENCES "public"."organizations"("id");



ALTER TABLE ONLY "public"."staging_extractions"
    ADD CONSTRAINT "staging_extractions_submitted_by_user_id_fkey" FOREIGN KEY ("submitted_by_user_id") REFERENCES "auth"."users"("id");



ALTER TABLE ONLY "public"."staging_extractions"
    ADD CONSTRAINT "staging_extractions_verified_by_user_id_fkey" FOREIGN KEY ("verified_by_user_id") REFERENCES "auth"."users"("id");



ALTER TABLE ONLY "public"."staging_relationships"
    ADD CONSTRAINT "staging_relationships_dst_extraction_id_fkey" FOREIGN KEY ("dst_extraction_id") REFERENCES "public"."staging_extractions"("extraction_id");



ALTER TABLE ONLY "public"."staging_relationships"
    ADD CONSTRAINT "staging_relationships_pipeline_run_id_fkey" FOREIGN KEY ("pipeline_run_id") REFERENCES "public"."pipeline_runs"("id");



ALTER TABLE ONLY "public"."staging_relationships"
    ADD CONSTRAINT "staging_relationships_snapshot_id_fkey" FOREIGN KEY ("snapshot_id") REFERENCES "public"."raw_snapshots"("id");



ALTER TABLE ONLY "public"."staging_relationships"
    ADD CONSTRAINT "staging_relationships_src_extraction_id_fkey" FOREIGN KEY ("src_extraction_id") REFERENCES "public"."staging_extractions"("extraction_id");



ALTER TABLE ONLY "public"."team_sources"
    ADD CONSTRAINT "team_sources_created_by_fkey" FOREIGN KEY ("created_by") REFERENCES "auth"."users"("id");



ALTER TABLE ONLY "public"."team_sources"
    ADD CONSTRAINT "team_sources_organization_id_fkey" FOREIGN KEY ("organization_id") REFERENCES "public"."organizations"("id");



ALTER TABLE ONLY "public"."training_examples"
    ADD CONSTRAINT "training_examples_interaction_id_fkey" FOREIGN KEY ("interaction_id") REFERENCES "public"."training_interactions"("id") ON DELETE SET NULL;



ALTER TABLE ONLY "public"."user_attachments"
    ADD CONSTRAINT "user_attachments_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."user_oauth_tokens"
    ADD CONSTRAINT "user_oauth_tokens_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."user_profiles"
    ADD CONSTRAINT "user_profiles_active_org_id_fkey" FOREIGN KEY ("active_org_id") REFERENCES "public"."organizations"("id");



ALTER TABLE ONLY "public"."user_profiles"
    ADD CONSTRAINT "user_profiles_id_fkey" FOREIGN KEY ("id") REFERENCES "auth"."users"("id") ON DELETE CASCADE;



ALTER TABLE ONLY "public"."validation_decisions"
    ADD CONSTRAINT "validation_decisions_extraction_id_fkey" FOREIGN KEY ("extraction_id") REFERENCES "public"."staging_extractions"("extraction_id");



ALTER TABLE ONLY "public"."validation_edits"
    ADD CONSTRAINT "validation_edits_extraction_id_fkey" FOREIGN KEY ("extraction_id") REFERENCES "public"."staging_extractions"("extraction_id") ON DELETE CASCADE;



CREATE POLICY "Admins can manage profiles" ON "public"."user_profiles" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles" "user_profiles_1"
  WHERE (("user_profiles_1"."id" = "auth"."uid"()) AND ("user_profiles_1"."is_admin" = true)))));



CREATE POLICY "Admins can view all profiles" ON "public"."user_profiles" FOR SELECT USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles" "user_profiles_1"
  WHERE (("user_profiles_1"."id" = "auth"."uid"()) AND ("user_profiles_1"."is_admin" = true)))));



CREATE POLICY "Executive cross-org access" ON "public"."core_entities" FOR SELECT USING ("public"."is_executive_or_admin"());



CREATE POLICY "Executive view all extractions" ON "public"."staging_extractions" FOR SELECT USING ("public"."is_executive_or_admin"());



CREATE POLICY "Service role full access to capabilities" ON "public"."agent_capabilities" TO "service_role" USING (true) WITH CHECK (true);



CREATE POLICY "Service role full access to proposals" ON "public"."agent_proposals" TO "service_role" USING (true) WITH CHECK (true);



CREATE POLICY "Service role full access to trust history" ON "public"."agent_trust_history" TO "service_role" USING (true) WITH CHECK (true);



CREATE POLICY "Service role full access to validation edits" ON "public"."validation_edits" TO "service_role" USING (true) WITH CHECK (true);



CREATE POLICY "Users can insert validation edits" ON "public"."validation_edits" FOR INSERT TO "authenticated" WITH CHECK ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



CREATE POLICY "Users can review proposals" ON "public"."agent_proposals" FOR UPDATE TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_admin" = true)))))) WITH CHECK ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_admin" = true))))));



CREATE POLICY "Users can view agent capabilities" ON "public"."agent_capabilities" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "Users can view agent proposals" ON "public"."agent_proposals" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "Users can view own profile" ON "public"."user_profiles" FOR SELECT USING (("auth"."uid"() = "id"));



CREATE POLICY "Users can view trust history" ON "public"."agent_trust_history" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "Users can view validation edits" ON "public"."validation_edits" FOR SELECT TO "authenticated" USING (true);



ALTER TABLE "public"."agent_capabilities" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."agent_proposals" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."agent_trust_history" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."answer_evidence" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "answer_evidence_insert_own" ON "public"."answer_evidence" FOR INSERT WITH CHECK ((EXISTS ( SELECT 1
   FROM "public"."conversations" "c"
  WHERE (("c"."id" = "answer_evidence"."conversation_id") AND ("c"."user_id" = "auth"."uid"())))));



CREATE POLICY "answer_evidence_select_own" ON "public"."answer_evidence" FOR SELECT USING ((EXISTS ( SELECT 1
   FROM "public"."conversations" "c"
  WHERE (("c"."id" = "answer_evidence"."conversation_id") AND ("c"."user_id" = "auth"."uid"())))));



ALTER TABLE "public"."answer_metadata" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "answer_metadata_insert_own" ON "public"."answer_metadata" FOR INSERT WITH CHECK ((EXISTS ( SELECT 1
   FROM ("public"."messages" "m"
     JOIN "public"."conversations" "c" ON (("c"."id" = "m"."conversation_id")))
  WHERE (("m"."id" = "answer_metadata"."message_id") AND ("c"."user_id" = "auth"."uid"())))));



CREATE POLICY "answer_metadata_select_own" ON "public"."answer_metadata" FOR SELECT USING ((EXISTS ( SELECT 1
   FROM ("public"."messages" "m"
     JOIN "public"."conversations" "c" ON (("c"."id" = "m"."conversation_id")))
  WHERE (("m"."id" = "answer_metadata"."message_id") AND ("c"."user_id" = "auth"."uid"())))));



ALTER TABLE "public"."app_settings" ENABLE ROW LEVEL SECURITY;


ALTER TABLE "public"."builder_jobs" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "builder_jobs_admin" ON "public"."builder_jobs" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."checkpoint_blobs" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "checkpoint_blobs_admin" ON "public"."checkpoint_blobs" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."checkpoint_migrations" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "checkpoint_migrations_admin" ON "public"."checkpoint_migrations" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."checkpoint_writes" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "checkpoint_writes_admin" ON "public"."checkpoint_writes" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."checkpoints" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "checkpoints_admin" ON "public"."checkpoints" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."conversations" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "conversations_delete_own" ON "public"."conversations" FOR DELETE USING (("user_id" = "auth"."uid"()));



CREATE POLICY "conversations_insert_own" ON "public"."conversations" FOR INSERT WITH CHECK (("user_id" = "auth"."uid"()));



CREATE POLICY "conversations_select_own" ON "public"."conversations" FOR SELECT USING (("user_id" = "auth"."uid"()));



CREATE POLICY "conversations_update_own" ON "public"."conversations" FOR UPDATE USING (("user_id" = "auth"."uid"())) WITH CHECK (("user_id" = "auth"."uid"()));



CREATE POLICY "core_entities_select" ON "public"."core_entities" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "core_entities_write" ON "public"."core_entities" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."core_equivalences" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "core_equivalences_select" ON "public"."core_equivalences" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "core_equivalences_write" ON "public"."core_equivalences" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."crawl_items" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "crawl_items_select" ON "public"."crawl_items" FOR SELECT TO "authenticated" USING (true);



ALTER TABLE "public"."crawl_jobs" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "crawl_jobs_select" ON "public"."crawl_jobs" FOR SELECT TO "authenticated" USING (true);



ALTER TABLE "public"."crawled_sources" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "crawled_sources_admin" ON "public"."crawled_sources" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."curator_errors" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "curator_errors_admin" ON "public"."curator_errors" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."curator_jobs" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "curator_jobs_admin" ON "public"."curator_jobs" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."curator_reports" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "curator_reports_admin" ON "public"."curator_reports" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."derived_doc_chunks" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "derived_doc_chunks_select" ON "public"."derived_doc_chunks" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "derived_doc_chunks_write" ON "public"."derived_doc_chunks" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."derived_graph_edges" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "derived_graph_edges_select" ON "public"."derived_graph_edges" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "derived_graph_edges_write" ON "public"."derived_graph_edges" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."derived_graph_nodes" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "derived_graph_nodes_select" ON "public"."derived_graph_nodes" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "derived_graph_nodes_write" ON "public"."derived_graph_nodes" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."derived_model_scores" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "derived_model_scores_select" ON "public"."derived_model_scores" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "derived_model_scores_write" ON "public"."derived_model_scores" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."detected_risks" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "detected_risks_select" ON "public"."detected_risks" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "detected_risks_write" ON "public"."detected_risks" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."entity_alias" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "entity_alias_select" ON "public"."entity_alias" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "entity_alias_write" ON "public"."entity_alias" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."episodic_entities" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "episodic_entities_select" ON "public"."episodic_entities" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "episodic_entities_write" ON "public"."episodic_entities" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."equivalences" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "equivalences_select" ON "public"."equivalences" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "equivalences_write" ON "public"."equivalences" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."findings" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "findings_select" ON "public"."findings" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "findings_write" ON "public"."findings" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."improvement_suggestions" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "improvement_suggestions_admin" ON "public"."improvement_suggestions" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."kg_relationships" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "kg_relationships_select" ON "public"."kg_relationships" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "kg_relationships_write" ON "public"."kg_relationships" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."knowledge_component_relationships" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "knowledge_component_relationships_select" ON "public"."knowledge_component_relationships" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "knowledge_component_relationships_write" ON "public"."knowledge_component_relationships" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."knowledge_enrichment" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "knowledge_enrichment_select" ON "public"."knowledge_enrichment" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "knowledge_enrichment_write" ON "public"."knowledge_enrichment" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."knowledge_episode_relationships" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "knowledge_episode_relationships_select" ON "public"."knowledge_episode_relationships" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "knowledge_episode_relationships_write" ON "public"."knowledge_episode_relationships" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."knowledge_epistemics" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "knowledge_epistemics_select" ON "public"."knowledge_epistemics" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "knowledge_epistemics_write" ON "public"."knowledge_epistemics" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."learning_log" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "learning_log_select" ON "public"."learning_log" FOR SELECT TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



CREATE POLICY "learning_log_write" ON "public"."learning_log" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."messages" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "messages_insert_own" ON "public"."messages" FOR INSERT WITH CHECK ((EXISTS ( SELECT 1
   FROM "public"."conversations" "c"
  WHERE (("c"."id" = "messages"."conversation_id") AND ("c"."user_id" = "auth"."uid"())))));



CREATE POLICY "messages_select_own" ON "public"."messages" FOR SELECT USING ((EXISTS ( SELECT 1
   FROM "public"."conversations" "c"
  WHERE (("c"."id" = "messages"."conversation_id") AND ("c"."user_id" = "auth"."uid"())))));



CREATE POLICY "org_members_manage" ON "public"."organization_members" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."organization_members" "om"
  WHERE (("om"."organization_id" = "organization_members"."organization_id") AND ("om"."user_id" = "auth"."uid"()) AND ("om"."role" = ANY (ARRAY['admin'::"text", 'lead'::"text"]))))));



CREATE POLICY "org_members_select" ON "public"."organization_members" FOR SELECT TO "authenticated" USING ((("user_id" = "auth"."uid"()) OR ("organization_id" IN ( SELECT "organization_members_1"."organization_id"
   FROM "public"."organization_members" "organization_members_1"
  WHERE ("organization_members_1"."user_id" = "auth"."uid"()))) OR "public"."is_executive_or_admin"()));



CREATE POLICY "organizations_admin_insert" ON "public"."organizations" FOR INSERT TO "authenticated" WITH CHECK (((EXISTS ( SELECT 1
   FROM "public"."organization_members" "om"
  WHERE (("om"."user_id" = "auth"."uid"()) AND ("om"."role" = 'admin'::"text")))) OR (NOT (EXISTS ( SELECT 1
   FROM "public"."organizations" "organizations_1")))));



CREATE POLICY "organizations_admin_update" ON "public"."organizations" FOR UPDATE TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."organization_members" "om"
  WHERE (("om"."organization_id" = "organizations"."id") AND ("om"."user_id" = "auth"."uid"()) AND ("om"."role" = 'admin'::"text")))));



CREATE POLICY "organizations_select" ON "public"."organizations" FOR SELECT TO "authenticated" USING ((("is_active" = true) OR "public"."is_executive_or_admin"()));



ALTER TABLE "public"."pipeline_runs" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "pipeline_runs_admin" ON "public"."pipeline_runs" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."raw_snapshots" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "raw_snapshots_admin" ON "public"."raw_snapshots" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



CREATE POLICY "raw_snapshots_anon_select" ON "public"."raw_snapshots" FOR SELECT TO "anon" USING (true);



ALTER TABLE "public"."repository_scans" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "repository_scans_admin" ON "public"."repository_scans" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."risk_patterns" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "risk_patterns_select" ON "public"."risk_patterns" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "risk_patterns_write" ON "public"."risk_patterns" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."staging_extractions" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "staging_extractions_anon_select" ON "public"."staging_extractions" FOR SELECT TO "anon" USING (true);



CREATE POLICY "staging_extractions_anon_update" ON "public"."staging_extractions" FOR UPDATE TO "anon" USING (true) WITH CHECK (true);



CREATE POLICY "staging_extractions_select" ON "public"."staging_extractions" FOR SELECT TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



CREATE POLICY "staging_extractions_write" ON "public"."staging_extractions" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."staging_relationships" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "staging_relationships_select" ON "public"."staging_relationships" FOR SELECT TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



CREATE POLICY "staging_relationships_write" ON "public"."staging_relationships" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."sync_metadata" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "sync_metadata_admin" ON "public"."sync_metadata" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."team_sources" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "team_sources_insert" ON "public"."team_sources" FOR INSERT TO "authenticated" WITH CHECK (((EXISTS ( SELECT 1
   FROM "public"."organization_members" "om"
  WHERE (("om"."organization_id" = "team_sources"."organization_id") AND ("om"."user_id" = "auth"."uid"()) AND ("om"."role" = ANY (ARRAY['admin'::"text", 'lead'::"text"]))))) OR (EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_admin" = true) OR ("user_profiles"."is_researcher" = true)))))));



CREATE POLICY "team_sources_select" ON "public"."team_sources" FOR SELECT TO "authenticated" USING (true);



CREATE POLICY "team_sources_update" ON "public"."team_sources" FOR UPDATE TO "authenticated" USING (((EXISTS ( SELECT 1
   FROM "public"."organization_members" "om"
  WHERE (("om"."organization_id" = "team_sources"."organization_id") AND ("om"."user_id" = "auth"."uid"()) AND ("om"."role" = ANY (ARRAY['admin'::"text", 'lead'::"text"]))))) OR (EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_admin" = true) OR ("user_profiles"."is_researcher" = true))))))) WITH CHECK (((EXISTS ( SELECT 1
   FROM "public"."organization_members" "om"
  WHERE (("om"."organization_id" = "team_sources"."organization_id") AND ("om"."user_id" = "auth"."uid"()) AND ("om"."role" = ANY (ARRAY['admin'::"text", 'lead'::"text"]))))) OR (EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_admin" = true) OR ("user_profiles"."is_researcher" = true)))))));



ALTER TABLE "public"."training_examples" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "training_examples_select" ON "public"."training_examples" FOR SELECT TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



CREATE POLICY "training_examples_write" ON "public"."training_examples" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."training_interactions" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "training_interactions_select" ON "public"."training_interactions" FOR SELECT TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



CREATE POLICY "training_interactions_write" ON "public"."training_interactions" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."urls_to_process" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "urls_to_process_admin" ON "public"."urls_to_process" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND ("user_profiles"."is_admin" = true)))));



ALTER TABLE "public"."user_attachments" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "user_attachments_delete_own" ON "public"."user_attachments" FOR DELETE USING (("user_id" = "auth"."uid"()));



CREATE POLICY "user_attachments_insert_own" ON "public"."user_attachments" FOR INSERT WITH CHECK (("user_id" = "auth"."uid"()));



CREATE POLICY "user_attachments_select_own" ON "public"."user_attachments" FOR SELECT USING (("user_id" = "auth"."uid"()));



CREATE POLICY "user_attachments_update_own" ON "public"."user_attachments" FOR UPDATE USING (("user_id" = "auth"."uid"())) WITH CHECK (("user_id" = "auth"."uid"()));



CREATE POLICY "user_oauth_tokens_delete_own" ON "public"."user_oauth_tokens" FOR DELETE USING (("user_id" = "auth"."uid"()));



CREATE POLICY "user_oauth_tokens_insert_own" ON "public"."user_oauth_tokens" FOR INSERT WITH CHECK (("user_id" = "auth"."uid"()));



CREATE POLICY "user_oauth_tokens_select_own" ON "public"."user_oauth_tokens" FOR SELECT USING (("user_id" = "auth"."uid"()));



CREATE POLICY "user_oauth_tokens_update_own" ON "public"."user_oauth_tokens" FOR UPDATE USING (("user_id" = "auth"."uid"())) WITH CHECK (("user_id" = "auth"."uid"()));



ALTER TABLE "public"."validation_decisions" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "validation_decisions_anon_insert" ON "public"."validation_decisions" FOR INSERT TO "anon" WITH CHECK (true);



CREATE POLICY "validation_decisions_anon_select" ON "public"."validation_decisions" FOR SELECT TO "anon" USING (true);



CREATE POLICY "validation_decisions_select" ON "public"."validation_decisions" FOR SELECT TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



CREATE POLICY "validation_decisions_write" ON "public"."validation_decisions" TO "authenticated" USING ((EXISTS ( SELECT 1
   FROM "public"."user_profiles"
  WHERE (("user_profiles"."id" = "auth"."uid"()) AND (("user_profiles"."is_engineer" = true) OR ("user_profiles"."is_researcher" = true) OR ("user_profiles"."is_admin" = true))))));



ALTER TABLE "public"."validation_edits" ENABLE ROW LEVEL SECURITY;


CREATE POLICY "validation_edits_anon_insert" ON "public"."validation_edits" FOR INSERT TO "anon" WITH CHECK (true);



CREATE POLICY "validation_edits_anon_select" ON "public"."validation_edits" FOR SELECT TO "anon" USING (true);





ALTER PUBLICATION "supabase_realtime" OWNER TO "postgres";






GRANT USAGE ON SCHEMA "public" TO "postgres";
GRANT USAGE ON SCHEMA "public" TO "anon";
GRANT USAGE ON SCHEMA "public" TO "authenticated";
GRANT USAGE ON SCHEMA "public" TO "service_role";



























































































































GRANT ALL ON FUNCTION "public"."activate_organization"("p_org_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."activate_organization"("p_org_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."activate_organization"("p_org_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."add_message"("p_conversation_id" "uuid", "p_role" "text", "p_content" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."add_message"("p_conversation_id" "uuid", "p_role" "text", "p_content" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."add_message"("p_conversation_id" "uuid", "p_role" "text", "p_content" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."add_standard_mapping"("p_entity_id" "uuid", "p_standard" "text", "p_standard_version" "text", "p_standard_key" "text", "p_standard_name" "text", "p_standard_constraints" "jsonb", "p_enriched_by" "text", "p_enrichment_notes" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."add_standard_mapping"("p_entity_id" "uuid", "p_standard" "text", "p_standard_version" "text", "p_standard_key" "text", "p_standard_name" "text", "p_standard_constraints" "jsonb", "p_enriched_by" "text", "p_enrichment_notes" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."add_standard_mapping"("p_entity_id" "uuid", "p_standard" "text", "p_standard_version" "text", "p_standard_key" "text", "p_standard_name" "text", "p_standard_constraints" "jsonb", "p_enriched_by" "text", "p_enrichment_notes" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."approve_for_sharing"("p_extraction_id" "uuid", "p_notes" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."approve_for_sharing"("p_extraction_id" "uuid", "p_notes" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."approve_for_sharing"("p_extraction_id" "uuid", "p_notes" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."attach_resource"("p_user_id" "uuid", "p_team_id" "uuid", "p_conversation_id" "uuid", "p_provider" "public"."attachment_provider", "p_resource_type" "public"."attachment_resource_type", "p_resource_id" "text", "p_resource_path" "text", "p_display_name" "text", "p_ref" "text", "p_provider_metadata" "jsonb") TO "anon";
GRANT ALL ON FUNCTION "public"."attach_resource"("p_user_id" "uuid", "p_team_id" "uuid", "p_conversation_id" "uuid", "p_provider" "public"."attachment_provider", "p_resource_type" "public"."attachment_resource_type", "p_resource_id" "text", "p_resource_path" "text", "p_display_name" "text", "p_ref" "text", "p_provider_metadata" "jsonb") TO "authenticated";
GRANT ALL ON FUNCTION "public"."attach_resource"("p_user_id" "uuid", "p_team_id" "uuid", "p_conversation_id" "uuid", "p_provider" "public"."attachment_provider", "p_resource_type" "public"."attachment_resource_type", "p_resource_id" "text", "p_resource_path" "text", "p_display_name" "text", "p_ref" "text", "p_provider_metadata" "jsonb") TO "service_role";



GRANT ALL ON FUNCTION "public"."auto_assign_extraction_org"() TO "anon";
GRANT ALL ON FUNCTION "public"."auto_assign_extraction_org"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."auto_assign_extraction_org"() TO "service_role";



GRANT ALL ON FUNCTION "public"."auto_resolve_relationships"() TO "anon";
GRANT ALL ON FUNCTION "public"."auto_resolve_relationships"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."auto_resolve_relationships"() TO "service_role";



GRANT ALL ON FUNCTION "public"."auto_setup_new_user"() TO "anon";
GRANT ALL ON FUNCTION "public"."auto_setup_new_user"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."auto_setup_new_user"() TO "service_role";



GRANT ALL ON FUNCTION "public"."calculate_epistemic_risk"("p_extraction_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."calculate_epistemic_risk"("p_extraction_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."calculate_epistemic_risk"("p_extraction_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."can_view_all_labs"("p_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."can_view_all_labs"("p_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."can_view_all_labs"("p_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."check_auto_approve"() TO "anon";
GRANT ALL ON FUNCTION "public"."check_auto_approve"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."check_auto_approve"() TO "service_role";



GRANT ALL ON FUNCTION "public"."check_url_queue_empty"() TO "anon";
GRANT ALL ON FUNCTION "public"."check_url_queue_empty"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."check_url_queue_empty"() TO "service_role";



GRANT ALL ON FUNCTION "public"."claim_next_crawl_job"() TO "anon";
GRANT ALL ON FUNCTION "public"."claim_next_crawl_job"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."claim_next_crawl_job"() TO "service_role";



GRANT ALL ON FUNCTION "public"."complete_crawl_job"("p_job_id" "uuid", "p_status" "public"."crawl_status", "p_items_found" integer, "p_items_processed" integer, "p_items_failed" integer, "p_error_message" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."complete_crawl_job"("p_job_id" "uuid", "p_status" "public"."crawl_status", "p_items_found" integer, "p_items_processed" integer, "p_items_failed" integer, "p_error_message" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."complete_crawl_job"("p_job_id" "uuid", "p_status" "public"."crawl_status", "p_items_found" integer, "p_items_processed" integer, "p_items_failed" integer, "p_error_message" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."create_team_source"("p_name" "text", "p_source_type" "public"."team_source_type", "p_source_config" "jsonb", "p_team_id" "uuid", "p_description" "text", "p_crawl_schedule" "text", "p_include_patterns" "text"[], "p_exclude_patterns" "text"[]) TO "anon";
GRANT ALL ON FUNCTION "public"."create_team_source"("p_name" "text", "p_source_type" "public"."team_source_type", "p_source_config" "jsonb", "p_team_id" "uuid", "p_description" "text", "p_crawl_schedule" "text", "p_include_patterns" "text"[], "p_exclude_patterns" "text"[]) TO "authenticated";
GRANT ALL ON FUNCTION "public"."create_team_source"("p_name" "text", "p_source_type" "public"."team_source_type", "p_source_config" "jsonb", "p_team_id" "uuid", "p_description" "text", "p_crawl_schedule" "text", "p_include_patterns" "text"[], "p_exclude_patterns" "text"[]) TO "service_role";



GRANT ALL ON FUNCTION "public"."create_training_example"("p_interaction_id" "uuid", "p_task_type" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."create_training_example"("p_interaction_id" "uuid", "p_task_type" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."create_training_example"("p_interaction_id" "uuid", "p_task_type" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."derive_confidence_level"("score" numeric) TO "anon";
GRANT ALL ON FUNCTION "public"."derive_confidence_level"("score" numeric) TO "authenticated";
GRANT ALL ON FUNCTION "public"."derive_confidence_level"("score" numeric) TO "service_role";



GRANT ALL ON FUNCTION "public"."detach_resource"("p_user_id" "uuid", "p_attachment_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."detach_resource"("p_user_id" "uuid", "p_attachment_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."detach_resource"("p_user_id" "uuid", "p_attachment_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."detect_loss_modes"() TO "anon";
GRANT ALL ON FUNCTION "public"."detect_loss_modes"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."detect_loss_modes"() TO "service_role";



GRANT ALL ON FUNCTION "public"."expire_batch_claims"() TO "anon";
GRANT ALL ON FUNCTION "public"."expire_batch_claims"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."expire_batch_claims"() TO "service_role";



GRANT ALL ON FUNCTION "public"."export_training_jsonl"("p_task_type" "text", "p_only_corrections" boolean) TO "anon";
GRANT ALL ON FUNCTION "public"."export_training_jsonl"("p_task_type" "text", "p_only_corrections" boolean) TO "authenticated";
GRANT ALL ON FUNCTION "public"."export_training_jsonl"("p_task_type" "text", "p_only_corrections" boolean) TO "service_role";



GRANT ALL ON FUNCTION "public"."generate_finding_hash"() TO "anon";
GRANT ALL ON FUNCTION "public"."generate_finding_hash"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."generate_finding_hash"() TO "service_role";



GRANT ALL ON FUNCTION "public"."get_active_org_id"() TO "anon";
GRANT ALL ON FUNCTION "public"."get_active_org_id"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_active_org_id"() TO "service_role";



GRANT ALL ON FUNCTION "public"."get_all_organizations_for_graph"() TO "anon";
GRANT ALL ON FUNCTION "public"."get_all_organizations_for_graph"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_all_organizations_for_graph"() TO "service_role";



GRANT ALL ON FUNCTION "public"."get_all_orgs_activity"() TO "anon";
GRANT ALL ON FUNCTION "public"."get_all_orgs_activity"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_all_orgs_activity"() TO "service_role";



GRANT ALL ON FUNCTION "public"."get_answer_evidence"("p_message_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."get_answer_evidence"("p_message_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_answer_evidence"("p_message_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."get_graph_category_counts"("p_organization_id" "uuid", "p_verified_only" boolean) TO "anon";
GRANT ALL ON FUNCTION "public"."get_graph_category_counts"("p_organization_id" "uuid", "p_verified_only" boolean) TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_graph_category_counts"("p_organization_id" "uuid", "p_verified_only" boolean) TO "service_role";



GRANT ALL ON FUNCTION "public"."get_graph_data"("p_organization_id" "uuid", "p_domain" "text", "p_category" "text", "p_verified_only" boolean, "p_node_limit" integer, "p_edge_limit" integer) TO "anon";
GRANT ALL ON FUNCTION "public"."get_graph_data"("p_organization_id" "uuid", "p_domain" "text", "p_category" "text", "p_verified_only" boolean, "p_node_limit" integer, "p_edge_limit" integer) TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_graph_data"("p_organization_id" "uuid", "p_domain" "text", "p_category" "text", "p_verified_only" boolean, "p_node_limit" integer, "p_edge_limit" integer) TO "service_role";



GRANT ALL ON FUNCTION "public"."get_graph_edges"("p_organization_id" "uuid", "p_verified_only" boolean, "p_limit" integer) TO "anon";
GRANT ALL ON FUNCTION "public"."get_graph_edges"("p_organization_id" "uuid", "p_verified_only" boolean, "p_limit" integer) TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_graph_edges"("p_organization_id" "uuid", "p_verified_only" boolean, "p_limit" integer) TO "service_role";



GRANT ALL ON FUNCTION "public"."get_graph_nodes"("p_organization_id" "uuid", "p_domain" "text", "p_category" "text", "p_verified_only" boolean, "p_limit" integer) TO "anon";
GRANT ALL ON FUNCTION "public"."get_graph_nodes"("p_organization_id" "uuid", "p_domain" "text", "p_category" "text", "p_verified_only" boolean, "p_limit" integer) TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_graph_nodes"("p_organization_id" "uuid", "p_domain" "text", "p_category" "text", "p_verified_only" boolean, "p_limit" integer) TO "service_role";



GRANT ALL ON FUNCTION "public"."get_ingestion_stats"() TO "anon";
GRANT ALL ON FUNCTION "public"."get_ingestion_stats"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_ingestion_stats"() TO "service_role";



GRANT ALL ON FUNCTION "public"."get_or_create_conversation"("p_user_id" "uuid", "p_conversation_id" "uuid", "p_title" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."get_or_create_conversation"("p_user_id" "uuid", "p_conversation_id" "uuid", "p_title" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_or_create_conversation"("p_user_id" "uuid", "p_conversation_id" "uuid", "p_title" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."get_org_review_queue"("p_organization_id" "uuid", "p_status" "text", "p_limit" integer) TO "anon";
GRANT ALL ON FUNCTION "public"."get_org_review_queue"("p_organization_id" "uuid", "p_status" "text", "p_limit" integer) TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_org_review_queue"("p_organization_id" "uuid", "p_status" "text", "p_limit" integer) TO "service_role";



GRANT ALL ON FUNCTION "public"."get_org_stats"("p_organization_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."get_org_stats"("p_organization_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_org_stats"("p_organization_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."get_pipeline_stats"() TO "anon";
GRANT ALL ON FUNCTION "public"."get_pipeline_stats"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_pipeline_stats"() TO "service_role";



GRANT ALL ON FUNCTION "public"."get_recent_attachments"("p_user_id" "uuid", "p_limit" integer) TO "anon";
GRANT ALL ON FUNCTION "public"."get_recent_attachments"("p_user_id" "uuid", "p_limit" integer) TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_recent_attachments"("p_user_id" "uuid", "p_limit" integer) TO "service_role";



GRANT ALL ON FUNCTION "public"."get_user_organizations"("p_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."get_user_organizations"("p_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_user_organizations"("p_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."get_user_profile_with_orgs"("p_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."get_user_profile_with_orgs"("p_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."get_user_profile_with_orgs"("p_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."grant_capabilities"("p_user_email" "text", "p_is_engineer" boolean, "p_is_developer" boolean, "p_is_researcher" boolean, "p_is_admin" boolean) TO "anon";
GRANT ALL ON FUNCTION "public"."grant_capabilities"("p_user_email" "text", "p_is_engineer" boolean, "p_is_developer" boolean, "p_is_researcher" boolean, "p_is_admin" boolean) TO "authenticated";
GRANT ALL ON FUNCTION "public"."grant_capabilities"("p_user_email" "text", "p_is_engineer" boolean, "p_is_developer" boolean, "p_is_researcher" boolean, "p_is_admin" boolean) TO "service_role";



GRANT ALL ON FUNCTION "public"."handle_new_user"() TO "anon";
GRANT ALL ON FUNCTION "public"."handle_new_user"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."handle_new_user"() TO "service_role";



GRANT ALL ON FUNCTION "public"."has_provider_connection"("p_user_id" "uuid", "p_provider" "public"."attachment_provider") TO "anon";
GRANT ALL ON FUNCTION "public"."has_provider_connection"("p_user_id" "uuid", "p_provider" "public"."attachment_provider") TO "authenticated";
GRANT ALL ON FUNCTION "public"."has_provider_connection"("p_user_id" "uuid", "p_provider" "public"."attachment_provider") TO "service_role";



GRANT ALL ON FUNCTION "public"."is_developer"("p_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."is_developer"("p_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."is_developer"("p_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."is_engineer"("p_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."is_engineer"("p_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."is_engineer"("p_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."is_executive_or_admin"("p_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."is_executive_or_admin"("p_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."is_executive_or_admin"("p_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."is_researcher"("p_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."is_researcher"("p_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."is_researcher"("p_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."is_sandbox_mode"() TO "anon";
GRANT ALL ON FUNCTION "public"."is_sandbox_mode"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."is_sandbox_mode"() TO "service_role";



GRANT ALL ON FUNCTION "public"."is_system_admin"("p_user_id" "uuid") TO "anon";
GRANT ALL ON FUNCTION "public"."is_system_admin"("p_user_id" "uuid") TO "authenticated";
GRANT ALL ON FUNCTION "public"."is_system_admin"("p_user_id" "uuid") TO "service_role";



GRANT ALL ON FUNCTION "public"."log_error"("error_data" "jsonb") TO "anon";
GRANT ALL ON FUNCTION "public"."log_error"("error_data" "jsonb") TO "authenticated";
GRANT ALL ON FUNCTION "public"."log_error"("error_data" "jsonb") TO "service_role";



GRANT ALL ON FUNCTION "public"."make_admin"("p_user_email" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."make_admin"("p_user_email" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."make_admin"("p_user_email" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."make_developer"("p_user_email" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."make_developer"("p_user_email" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."make_developer"("p_user_email" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."make_engineer"("p_user_email" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."make_engineer"("p_user_email" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."make_engineer"("p_user_email" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."make_researcher"("p_user_email" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."make_researcher"("p_user_email" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."make_researcher"("p_user_email" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."map_to_knowledge_category"("p_entity_type" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."map_to_knowledge_category"("p_entity_type" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."map_to_knowledge_category"("p_entity_type" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."mark_error_synced"("p_error_id" integer, "p_notion_page_id" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."mark_error_synced"("p_error_id" integer, "p_notion_page_id" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."mark_error_synced"("p_error_id" integer, "p_notion_page_id" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."mark_extraction_synced"("p_extraction_id" "uuid", "p_notion_page_id" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."mark_extraction_synced"("p_extraction_id" "uuid", "p_notion_page_id" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."mark_extraction_synced"("p_extraction_id" "uuid", "p_notion_page_id" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."mark_report_synced"("p_report_id" integer, "p_notion_page_id" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."mark_report_synced"("p_report_id" integer, "p_notion_page_id" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."mark_report_synced"("p_report_id" integer, "p_notion_page_id" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."mark_sync_failed"("p_table_name" "text", "p_item_id" "text", "p_error_message" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."mark_sync_failed"("p_table_name" "text", "p_item_id" "text", "p_error_message" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."mark_sync_failed"("p_table_name" "text", "p_item_id" "text", "p_error_message" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."notify_batch_expiring"() TO "anon";
GRANT ALL ON FUNCTION "public"."notify_batch_expiring"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."notify_batch_expiring"() TO "service_role";



GRANT ALL ON FUNCTION "public"."notify_new_error"() TO "anon";
GRANT ALL ON FUNCTION "public"."notify_new_error"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."notify_new_error"() TO "service_role";



GRANT ALL ON FUNCTION "public"."notify_new_extraction"() TO "anon";
GRANT ALL ON FUNCTION "public"."notify_new_extraction"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."notify_new_extraction"() TO "service_role";



GRANT ALL ON FUNCTION "public"."notify_new_report"() TO "anon";
GRANT ALL ON FUNCTION "public"."notify_new_report"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."notify_new_report"() TO "service_role";



GRANT ALL ON FUNCTION "public"."promote_to_verified_knowledge"("p_extraction_id" "uuid", "p_verified_by" "text", "p_approval_source" "text", "p_notion_page_id" "text", "p_epistemic_notes" "text", "p_dimensional_adjustments" "jsonb") TO "anon";
GRANT ALL ON FUNCTION "public"."promote_to_verified_knowledge"("p_extraction_id" "uuid", "p_verified_by" "text", "p_approval_source" "text", "p_notion_page_id" "text", "p_epistemic_notes" "text", "p_dimensional_adjustments" "jsonb") TO "authenticated";
GRANT ALL ON FUNCTION "public"."promote_to_verified_knowledge"("p_extraction_id" "uuid", "p_verified_by" "text", "p_approval_source" "text", "p_notion_page_id" "text", "p_epistemic_notes" "text", "p_dimensional_adjustments" "jsonb") TO "service_role";



GRANT ALL ON FUNCTION "public"."record_answer_evidence"("p_conversation_id" "uuid", "p_message_id" "uuid", "p_sources" "jsonb") TO "anon";
GRANT ALL ON FUNCTION "public"."record_answer_evidence"("p_conversation_id" "uuid", "p_message_id" "uuid", "p_sources" "jsonb") TO "authenticated";
GRANT ALL ON FUNCTION "public"."record_answer_evidence"("p_conversation_id" "uuid", "p_message_id" "uuid", "p_sources" "jsonb") TO "service_role";



GRANT ALL ON FUNCTION "public"."record_human_decision"("p_extraction_id" "uuid", "p_action_type" "text", "p_actor_id" "text", "p_reason" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_webhook_source" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."record_human_decision"("p_extraction_id" "uuid", "p_action_type" "text", "p_actor_id" "text", "p_reason" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_webhook_source" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."record_human_decision"("p_extraction_id" "uuid", "p_action_type" "text", "p_actor_id" "text", "p_reason" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_webhook_source" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."record_review_decision"("p_extraction_id" "uuid", "p_decision" "text", "p_reviewer_id" "text", "p_rejection_category" "public"."rejection_category", "p_decision_reason" "text", "p_human_confidence_override" numeric, "p_confidence_override_reason" "text", "p_source_flagged" boolean, "p_source_flag_reason" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."record_review_decision"("p_extraction_id" "uuid", "p_decision" "text", "p_reviewer_id" "text", "p_rejection_category" "public"."rejection_category", "p_decision_reason" "text", "p_human_confidence_override" numeric, "p_confidence_override_reason" "text", "p_source_flagged" boolean, "p_source_flag_reason" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."record_review_decision"("p_extraction_id" "uuid", "p_decision" "text", "p_reviewer_id" "text", "p_rejection_category" "public"."rejection_category", "p_decision_reason" "text", "p_human_confidence_override" numeric, "p_confidence_override_reason" "text", "p_source_flagged" boolean, "p_source_flag_reason" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."record_review_edit"("p_extraction_id" "uuid", "p_reviewer_id" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_edit_reason" "text", "p_apply_to_extraction" boolean) TO "anon";
GRANT ALL ON FUNCTION "public"."record_review_edit"("p_extraction_id" "uuid", "p_reviewer_id" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_edit_reason" "text", "p_apply_to_extraction" boolean) TO "authenticated";
GRANT ALL ON FUNCTION "public"."record_review_edit"("p_extraction_id" "uuid", "p_reviewer_id" "text", "p_before_payload" "jsonb", "p_after_payload" "jsonb", "p_edit_reason" "text", "p_apply_to_extraction" boolean) TO "service_role";



GRANT ALL ON FUNCTION "public"."rls_auto_enable"() TO "anon";
GRANT ALL ON FUNCTION "public"."rls_auto_enable"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."rls_auto_enable"() TO "service_role";



GRANT ALL ON FUNCTION "public"."trigger_crawl"("p_source_id" "uuid", "p_triggered_by" "text", "p_priority" integer) TO "anon";
GRANT ALL ON FUNCTION "public"."trigger_crawl"("p_source_id" "uuid", "p_triggered_by" "text", "p_priority" integer) TO "authenticated";
GRANT ALL ON FUNCTION "public"."trigger_crawl"("p_source_id" "uuid", "p_triggered_by" "text", "p_priority" integer) TO "service_role";



GRANT ALL ON FUNCTION "public"."update_agent_oversight_timestamp"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_agent_oversight_timestamp"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_agent_oversight_timestamp"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_agent_trust_on_measurement"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_agent_trust_on_measurement"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_agent_trust_on_measurement"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_agent_trust_on_review"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_agent_trust_on_review"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_agent_trust_on_review"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_organizations_timestamp"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_organizations_timestamp"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_organizations_timestamp"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_suggestion_updated_at"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_suggestion_updated_at"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_suggestion_updated_at"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_team_sources_timestamp"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_team_sources_timestamp"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_team_sources_timestamp"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_updated_at"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_updated_at"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_updated_at"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_updated_at_column"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_updated_at_column"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_updated_at_column"() TO "service_role";



GRANT ALL ON FUNCTION "public"."update_user_profiles_timestamp"() TO "anon";
GRANT ALL ON FUNCTION "public"."update_user_profiles_timestamp"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."update_user_profiles_timestamp"() TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_generate_v1"() TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_generate_v1"() TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_generate_v1"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_generate_v1"() TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_generate_v1mc"() TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_generate_v1mc"() TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_generate_v1mc"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_generate_v1mc"() TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_generate_v3"("namespace" "uuid", "name" "text") TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_generate_v3"("namespace" "uuid", "name" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_generate_v3"("namespace" "uuid", "name" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_generate_v3"("namespace" "uuid", "name" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_generate_v4"() TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_generate_v4"() TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_generate_v4"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_generate_v4"() TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_generate_v5"("namespace" "uuid", "name" "text") TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_generate_v5"("namespace" "uuid", "name" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_generate_v5"("namespace" "uuid", "name" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_generate_v5"("namespace" "uuid", "name" "text") TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_nil"() TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_nil"() TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_nil"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_nil"() TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_ns_dns"() TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_ns_dns"() TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_ns_dns"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_ns_dns"() TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_ns_oid"() TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_ns_oid"() TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_ns_oid"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_ns_oid"() TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_ns_url"() TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_ns_url"() TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_ns_url"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_ns_url"() TO "service_role";



GRANT ALL ON FUNCTION "public"."uuid_ns_x500"() TO "postgres";
GRANT ALL ON FUNCTION "public"."uuid_ns_x500"() TO "anon";
GRANT ALL ON FUNCTION "public"."uuid_ns_x500"() TO "authenticated";
GRANT ALL ON FUNCTION "public"."uuid_ns_x500"() TO "service_role";



GRANT ALL ON FUNCTION "public"."webhook_already_processed"("p_webhook_source" "text") TO "anon";
GRANT ALL ON FUNCTION "public"."webhook_already_processed"("p_webhook_source" "text") TO "authenticated";
GRANT ALL ON FUNCTION "public"."webhook_already_processed"("p_webhook_source" "text") TO "service_role";


















GRANT ALL ON TABLE "public"."agent_capabilities" TO "anon";
GRANT ALL ON TABLE "public"."agent_capabilities" TO "authenticated";
GRANT ALL ON TABLE "public"."agent_capabilities" TO "service_role";



GRANT ALL ON TABLE "public"."agent_proposals" TO "anon";
GRANT ALL ON TABLE "public"."agent_proposals" TO "authenticated";
GRANT ALL ON TABLE "public"."agent_proposals" TO "service_role";



GRANT ALL ON TABLE "public"."agent_trust_history" TO "anon";
GRANT ALL ON TABLE "public"."agent_trust_history" TO "authenticated";
GRANT ALL ON TABLE "public"."agent_trust_history" TO "service_role";



GRANT ALL ON TABLE "public"."improvement_suggestions" TO "anon";
GRANT ALL ON TABLE "public"."improvement_suggestions" TO "authenticated";
GRANT ALL ON TABLE "public"."improvement_suggestions" TO "service_role";



GRANT ALL ON TABLE "public"."staging_extractions" TO "anon";
GRANT ALL ON TABLE "public"."staging_extractions" TO "authenticated";
GRANT ALL ON TABLE "public"."staging_extractions" TO "service_role";



GRANT ALL ON TABLE "public"."all_errors" TO "anon";
GRANT ALL ON TABLE "public"."all_errors" TO "authenticated";
GRANT ALL ON TABLE "public"."all_errors" TO "service_role";



GRANT ALL ON TABLE "public"."answer_evidence" TO "anon";
GRANT ALL ON TABLE "public"."answer_evidence" TO "authenticated";
GRANT ALL ON TABLE "public"."answer_evidence" TO "service_role";



GRANT ALL ON TABLE "public"."answer_metadata" TO "anon";
GRANT ALL ON TABLE "public"."answer_metadata" TO "authenticated";
GRANT ALL ON TABLE "public"."answer_metadata" TO "service_role";



GRANT ALL ON TABLE "public"."app_settings" TO "anon";
GRANT ALL ON TABLE "public"."app_settings" TO "authenticated";
GRANT ALL ON TABLE "public"."app_settings" TO "service_role";



GRANT ALL ON TABLE "public"."knowledge_epistemics" TO "anon";
GRANT ALL ON TABLE "public"."knowledge_epistemics" TO "authenticated";
GRANT ALL ON TABLE "public"."knowledge_epistemics" TO "service_role";



GRANT ALL ON TABLE "public"."authorship_intent_analysis" TO "anon";
GRANT ALL ON TABLE "public"."authorship_intent_analysis" TO "authenticated";
GRANT ALL ON TABLE "public"."authorship_intent_analysis" TO "service_role";



GRANT ALL ON TABLE "public"."builder_jobs" TO "anon";
GRANT ALL ON TABLE "public"."builder_jobs" TO "authenticated";
GRANT ALL ON TABLE "public"."builder_jobs" TO "service_role";



GRANT ALL ON TABLE "public"."checkpoint_blobs" TO "anon";
GRANT ALL ON TABLE "public"."checkpoint_blobs" TO "authenticated";
GRANT ALL ON TABLE "public"."checkpoint_blobs" TO "service_role";



GRANT ALL ON TABLE "public"."checkpoint_migrations" TO "anon";
GRANT ALL ON TABLE "public"."checkpoint_migrations" TO "authenticated";
GRANT ALL ON TABLE "public"."checkpoint_migrations" TO "service_role";



GRANT ALL ON TABLE "public"."checkpoint_writes" TO "anon";
GRANT ALL ON TABLE "public"."checkpoint_writes" TO "authenticated";
GRANT ALL ON TABLE "public"."checkpoint_writes" TO "service_role";



GRANT ALL ON TABLE "public"."checkpoints" TO "anon";
GRANT ALL ON TABLE "public"."checkpoints" TO "authenticated";
GRANT ALL ON TABLE "public"."checkpoints" TO "service_role";



GRANT ALL ON TABLE "public"."complete_epistemic_profile" TO "anon";
GRANT ALL ON TABLE "public"."complete_epistemic_profile" TO "authenticated";
GRANT ALL ON TABLE "public"."complete_epistemic_profile" TO "service_role";



GRANT ALL ON TABLE "public"."conversations" TO "anon";
GRANT ALL ON TABLE "public"."conversations" TO "authenticated";
GRANT ALL ON TABLE "public"."conversations" TO "service_role";



GRANT ALL ON TABLE "public"."core_entities" TO "anon";
GRANT ALL ON TABLE "public"."core_entities" TO "authenticated";
GRANT ALL ON TABLE "public"."core_entities" TO "service_role";



GRANT ALL ON TABLE "public"."core_equivalences" TO "anon";
GRANT ALL ON TABLE "public"."core_equivalences" TO "authenticated";
GRANT ALL ON TABLE "public"."core_equivalences" TO "service_role";



GRANT ALL ON TABLE "public"."training_interactions" TO "anon";
GRANT ALL ON TABLE "public"."training_interactions" TO "authenticated";
GRANT ALL ON TABLE "public"."training_interactions" TO "service_role";



GRANT ALL ON TABLE "public"."correction_patterns" TO "anon";
GRANT ALL ON TABLE "public"."correction_patterns" TO "authenticated";
GRANT ALL ON TABLE "public"."correction_patterns" TO "service_role";



GRANT ALL ON TABLE "public"."crawl_items" TO "anon";
GRANT ALL ON TABLE "public"."crawl_items" TO "authenticated";
GRANT ALL ON TABLE "public"."crawl_items" TO "service_role";



GRANT ALL ON TABLE "public"."crawl_jobs" TO "anon";
GRANT ALL ON TABLE "public"."crawl_jobs" TO "authenticated";
GRANT ALL ON TABLE "public"."crawl_jobs" TO "service_role";



GRANT ALL ON TABLE "public"."crawled_sources" TO "anon";
GRANT ALL ON TABLE "public"."crawled_sources" TO "authenticated";
GRANT ALL ON TABLE "public"."crawled_sources" TO "service_role";



GRANT ALL ON TABLE "public"."curator_errors" TO "anon";
GRANT ALL ON TABLE "public"."curator_errors" TO "authenticated";
GRANT ALL ON TABLE "public"."curator_errors" TO "service_role";



GRANT ALL ON SEQUENCE "public"."curator_errors_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."curator_errors_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."curator_errors_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."curator_jobs" TO "anon";
GRANT ALL ON TABLE "public"."curator_jobs" TO "authenticated";
GRANT ALL ON TABLE "public"."curator_jobs" TO "service_role";



GRANT ALL ON TABLE "public"."curator_reports" TO "anon";
GRANT ALL ON TABLE "public"."curator_reports" TO "authenticated";
GRANT ALL ON TABLE "public"."curator_reports" TO "service_role";



GRANT ALL ON SEQUENCE "public"."curator_reports_id_seq" TO "anon";
GRANT ALL ON SEQUENCE "public"."curator_reports_id_seq" TO "authenticated";
GRANT ALL ON SEQUENCE "public"."curator_reports_id_seq" TO "service_role";



GRANT ALL ON TABLE "public"."derived_doc_chunks" TO "anon";
GRANT ALL ON TABLE "public"."derived_doc_chunks" TO "authenticated";
GRANT ALL ON TABLE "public"."derived_doc_chunks" TO "service_role";



GRANT ALL ON TABLE "public"."derived_graph_edges" TO "anon";
GRANT ALL ON TABLE "public"."derived_graph_edges" TO "authenticated";
GRANT ALL ON TABLE "public"."derived_graph_edges" TO "service_role";



GRANT ALL ON TABLE "public"."derived_graph_nodes" TO "anon";
GRANT ALL ON TABLE "public"."derived_graph_nodes" TO "authenticated";
GRANT ALL ON TABLE "public"."derived_graph_nodes" TO "service_role";



GRANT ALL ON TABLE "public"."derived_model_scores" TO "anon";
GRANT ALL ON TABLE "public"."derived_model_scores" TO "authenticated";
GRANT ALL ON TABLE "public"."derived_model_scores" TO "service_role";



GRANT ALL ON TABLE "public"."detected_risks" TO "anon";
GRANT ALL ON TABLE "public"."detected_risks" TO "authenticated";
GRANT ALL ON TABLE "public"."detected_risks" TO "service_role";



GRANT ALL ON TABLE "public"."entity_alias" TO "anon";
GRANT ALL ON TABLE "public"."entity_alias" TO "authenticated";
GRANT ALL ON TABLE "public"."entity_alias" TO "service_role";



GRANT ALL ON TABLE "public"."knowledge_enrichment" TO "anon";
GRANT ALL ON TABLE "public"."knowledge_enrichment" TO "authenticated";
GRANT ALL ON TABLE "public"."knowledge_enrichment" TO "service_role";



GRANT ALL ON TABLE "public"."entity_aliases" TO "anon";
GRANT ALL ON TABLE "public"."entity_aliases" TO "authenticated";
GRANT ALL ON TABLE "public"."entity_aliases" TO "service_role";



GRANT ALL ON TABLE "public"."episodic_entities" TO "anon";
GRANT ALL ON TABLE "public"."episodic_entities" TO "authenticated";
GRANT ALL ON TABLE "public"."episodic_entities" TO "service_role";



GRANT ALL ON TABLE "public"."equivalences" TO "anon";
GRANT ALL ON TABLE "public"."equivalences" TO "authenticated";
GRANT ALL ON TABLE "public"."equivalences" TO "service_role";



GRANT ALL ON TABLE "public"."validation_decisions" TO "anon";
GRANT ALL ON TABLE "public"."validation_decisions" TO "authenticated";
GRANT ALL ON TABLE "public"."validation_decisions" TO "service_role";



GRANT ALL ON TABLE "public"."extraction_edit_history" TO "anon";
GRANT ALL ON TABLE "public"."extraction_edit_history" TO "authenticated";
GRANT ALL ON TABLE "public"."extraction_edit_history" TO "service_role";



GRANT ALL ON TABLE "public"."extractions_awaiting_promotion" TO "anon";
GRANT ALL ON TABLE "public"."extractions_awaiting_promotion" TO "authenticated";
GRANT ALL ON TABLE "public"."extractions_awaiting_promotion" TO "service_role";



GRANT ALL ON TABLE "public"."extractions_awaiting_review" TO "anon";
GRANT ALL ON TABLE "public"."extractions_awaiting_review" TO "authenticated";
GRANT ALL ON TABLE "public"."extractions_awaiting_review" TO "service_role";



GRANT ALL ON TABLE "public"."findings" TO "anon";
GRANT ALL ON TABLE "public"."findings" TO "authenticated";
GRANT ALL ON TABLE "public"."findings" TO "service_role";



GRANT ALL ON TABLE "public"."human_review_stats" TO "anon";
GRANT ALL ON TABLE "public"."human_review_stats" TO "authenticated";
GRANT ALL ON TABLE "public"."human_review_stats" TO "service_role";



GRANT ALL ON TABLE "public"."kg_relationships" TO "anon";
GRANT ALL ON TABLE "public"."kg_relationships" TO "authenticated";
GRANT ALL ON TABLE "public"."kg_relationships" TO "service_role";



GRANT ALL ON TABLE "public"."knowledge_component_relationships" TO "anon";
GRANT ALL ON TABLE "public"."knowledge_component_relationships" TO "authenticated";
GRANT ALL ON TABLE "public"."knowledge_component_relationships" TO "service_role";



GRANT ALL ON TABLE "public"."knowledge_episode_relationships" TO "anon";
GRANT ALL ON TABLE "public"."knowledge_episode_relationships" TO "authenticated";
GRANT ALL ON TABLE "public"."knowledge_episode_relationships" TO "service_role";



GRANT ALL ON TABLE "public"."learning_log" TO "anon";
GRANT ALL ON TABLE "public"."learning_log" TO "authenticated";
GRANT ALL ON TABLE "public"."learning_log" TO "service_role";



GRANT ALL ON TABLE "public"."lineage_verification_status" TO "anon";
GRANT ALL ON TABLE "public"."lineage_verification_status" TO "authenticated";
GRANT ALL ON TABLE "public"."lineage_verification_status" TO "service_role";



GRANT ALL ON TABLE "public"."messages" TO "anon";
GRANT ALL ON TABLE "public"."messages" TO "authenticated";
GRANT ALL ON TABLE "public"."messages" TO "service_role";



GRANT ALL ON TABLE "public"."notion_sync_status" TO "anon";
GRANT ALL ON TABLE "public"."notion_sync_status" TO "authenticated";
GRANT ALL ON TABLE "public"."notion_sync_status" TO "service_role";



GRANT ALL ON TABLE "public"."organization_members" TO "anon";
GRANT ALL ON TABLE "public"."organization_members" TO "authenticated";
GRANT ALL ON TABLE "public"."organization_members" TO "service_role";



GRANT ALL ON TABLE "public"."organizations" TO "anon";
GRANT ALL ON TABLE "public"."organizations" TO "authenticated";
GRANT ALL ON TABLE "public"."organizations" TO "service_role";



GRANT ALL ON TABLE "public"."pattern_storage_distribution" TO "anon";
GRANT ALL ON TABLE "public"."pattern_storage_distribution" TO "authenticated";
GRANT ALL ON TABLE "public"."pattern_storage_distribution" TO "service_role";



GRANT ALL ON TABLE "public"."pipeline_runs" TO "anon";
GRANT ALL ON TABLE "public"."pipeline_runs" TO "authenticated";
GRANT ALL ON TABLE "public"."pipeline_runs" TO "service_role";



GRANT ALL ON TABLE "public"."promotion_statistics" TO "anon";
GRANT ALL ON TABLE "public"."promotion_statistics" TO "authenticated";
GRANT ALL ON TABLE "public"."promotion_statistics" TO "service_role";



GRANT ALL ON TABLE "public"."raw_snapshots" TO "anon";
GRANT ALL ON TABLE "public"."raw_snapshots" TO "authenticated";
GRANT ALL ON TABLE "public"."raw_snapshots" TO "service_role";



GRANT ALL ON TABLE "public"."repository_scans" TO "anon";
GRANT ALL ON TABLE "public"."repository_scans" TO "authenticated";
GRANT ALL ON TABLE "public"."repository_scans" TO "service_role";



GRANT ALL ON TABLE "public"."validation_edits" TO "anon";
GRANT ALL ON TABLE "public"."validation_edits" TO "authenticated";
GRANT ALL ON TABLE "public"."validation_edits" TO "service_role";



GRANT ALL ON TABLE "public"."review_queue_view" TO "anon";
GRANT ALL ON TABLE "public"."review_queue_view" TO "authenticated";
GRANT ALL ON TABLE "public"."review_queue_view" TO "service_role";



GRANT ALL ON TABLE "public"."risk_patterns" TO "anon";
GRANT ALL ON TABLE "public"."risk_patterns" TO "authenticated";
GRANT ALL ON TABLE "public"."risk_patterns" TO "service_role";



GRANT ALL ON TABLE "public"."staging_relationships" TO "anon";
GRANT ALL ON TABLE "public"."staging_relationships" TO "authenticated";
GRANT ALL ON TABLE "public"."staging_relationships" TO "service_role";



GRANT ALL ON TABLE "public"."standard_mappings" TO "anon";
GRANT ALL ON TABLE "public"."standard_mappings" TO "authenticated";
GRANT ALL ON TABLE "public"."standard_mappings" TO "service_role";



GRANT ALL ON TABLE "public"."sync_metadata" TO "anon";
GRANT ALL ON TABLE "public"."sync_metadata" TO "authenticated";
GRANT ALL ON TABLE "public"."sync_metadata" TO "service_role";



GRANT ALL ON TABLE "public"."team_sources" TO "anon";
GRANT ALL ON TABLE "public"."team_sources" TO "authenticated";
GRANT ALL ON TABLE "public"."team_sources" TO "service_role";



GRANT ALL ON TABLE "public"."temporal_validity_status" TO "anon";
GRANT ALL ON TABLE "public"."temporal_validity_status" TO "authenticated";
GRANT ALL ON TABLE "public"."temporal_validity_status" TO "service_role";



GRANT ALL ON TABLE "public"."training_examples" TO "anon";
GRANT ALL ON TABLE "public"."training_examples" TO "authenticated";
GRANT ALL ON TABLE "public"."training_examples" TO "service_role";



GRANT ALL ON TABLE "public"."training_data_summary" TO "anon";
GRANT ALL ON TABLE "public"."training_data_summary" TO "authenticated";
GRANT ALL ON TABLE "public"."training_data_summary" TO "service_role";



GRANT ALL ON TABLE "public"."unresolved_relationships" TO "anon";
GRANT ALL ON TABLE "public"."unresolved_relationships" TO "authenticated";
GRANT ALL ON TABLE "public"."unresolved_relationships" TO "service_role";



GRANT ALL ON TABLE "public"."unresolved_risks" TO "anon";
GRANT ALL ON TABLE "public"."unresolved_risks" TO "authenticated";
GRANT ALL ON TABLE "public"."unresolved_risks" TO "service_role";



GRANT ALL ON TABLE "public"."urls_to_process" TO "anon";
GRANT ALL ON TABLE "public"."urls_to_process" TO "authenticated";
GRANT ALL ON TABLE "public"."urls_to_process" TO "service_role";



GRANT ALL ON TABLE "public"."user_attachments" TO "anon";
GRANT ALL ON TABLE "public"."user_attachments" TO "authenticated";
GRANT ALL ON TABLE "public"."user_attachments" TO "service_role";



GRANT ALL ON TABLE "public"."user_oauth_tokens" TO "anon";
GRANT ALL ON TABLE "public"."user_oauth_tokens" TO "authenticated";
GRANT ALL ON TABLE "public"."user_oauth_tokens" TO "service_role";



GRANT ALL ON TABLE "public"."user_profiles" TO "anon";
GRANT ALL ON TABLE "public"."user_profiles" TO "authenticated";
GRANT ALL ON TABLE "public"."user_profiles" TO "service_role";



GRANT ALL ON TABLE "public"."v_confidence_calibration" TO "anon";
GRANT ALL ON TABLE "public"."v_confidence_calibration" TO "authenticated";
GRANT ALL ON TABLE "public"."v_confidence_calibration" TO "service_role";



GRANT ALL ON TABLE "public"."v_calibration_drift_alert" TO "anon";
GRANT ALL ON TABLE "public"."v_calibration_drift_alert" TO "authenticated";
GRANT ALL ON TABLE "public"."v_calibration_drift_alert" TO "service_role";



GRANT ALL ON TABLE "public"."v_entity_type_performance" TO "anon";
GRANT ALL ON TABLE "public"."v_entity_type_performance" TO "authenticated";
GRANT ALL ON TABLE "public"."v_entity_type_performance" TO "service_role";



GRANT ALL ON TABLE "public"."v_extraction_volume" TO "anon";
GRANT ALL ON TABLE "public"."v_extraction_volume" TO "authenticated";
GRANT ALL ON TABLE "public"."v_extraction_volume" TO "service_role";



GRANT ALL ON TABLE "public"."v_lineage_failures" TO "anon";
GRANT ALL ON TABLE "public"."v_lineage_failures" TO "authenticated";
GRANT ALL ON TABLE "public"."v_lineage_failures" TO "service_role";



GRANT ALL ON TABLE "public"."v_rejection_trend" TO "anon";
GRANT ALL ON TABLE "public"."v_rejection_trend" TO "authenticated";
GRANT ALL ON TABLE "public"."v_rejection_trend" TO "service_role";



GRANT ALL ON TABLE "public"."v_reviewer_patterns" TO "anon";
GRANT ALL ON TABLE "public"."v_reviewer_patterns" TO "authenticated";
GRANT ALL ON TABLE "public"."v_reviewer_patterns" TO "service_role";



GRANT ALL ON TABLE "public"."xtce_mappings" TO "anon";
GRANT ALL ON TABLE "public"."xtce_mappings" TO "authenticated";
GRANT ALL ON TABLE "public"."xtce_mappings" TO "service_role";









ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON SEQUENCES TO "service_role";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON FUNCTIONS TO "service_role";






ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "postgres";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "anon";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "authenticated";
ALTER DEFAULT PRIVILEGES FOR ROLE "postgres" IN SCHEMA "public" GRANT ALL ON TABLES TO "service_role";



































