-- Talentra additive RLS corrections
-- Existing policies and functions are preserved. This script adds only missing policies.

BEGIN;

DO $$
BEGIN
    IF to_regrole('talentra_app') IS NULL THEN
        RAISE EXCEPTION 'Required database role talentra_app does not exist';
    END IF;
END;
$$;

-- Candidate profile creation and ownership
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies
        WHERE schemaname = 'candidate_recruitment'
          AND tablename = 'candidate_profiles'
          AND policyname = 'candidate_profiles_insert_own'
    ) THEN
        EXECUTE 'CREATE POLICY candidate_profiles_insert_own ON candidate_recruitment.candidate_profiles FOR INSERT TO talentra_app WITH CHECK (user_id = app_private.current_user_id())';
    END IF;
END;
$$;

-- Organisation recruiters/employers can read resumes for applications in their organisation.
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies
        WHERE schemaname = 'candidate_recruitment'
          AND tablename = 'candidate_resumes'
          AND policyname = 'candidate_resumes_select_scoped'
    ) THEN
        EXECUTE 'CREATE POLICY candidate_resumes_select_scoped ON candidate_recruitment.candidate_resumes FOR SELECT TO talentra_app USING (app_private.can_access_candidate(candidate_id))';
    END IF;
END;
$$;

-- Candidate-owned child-record mutation policies
DO $$
DECLARE
    table_name text;
BEGIN
    FOREACH table_name IN ARRAY ARRAY[
        'candidate_education',
        'candidate_experience',
        'candidate_projects',
        'candidate_resumes',
        'candidate_skills'
    ]
    LOOP
        IF NOT EXISTS (
            SELECT 1 FROM pg_policies
            WHERE schemaname = 'candidate_recruitment'
              AND tablename = table_name
              AND policyname = table_name || '_update_own'
        ) THEN
            EXECUTE format(
                'CREATE POLICY %I ON candidate_recruitment.%I FOR UPDATE TO talentra_app USING (app_private.is_own_candidate(candidate_id)) WITH CHECK (app_private.is_own_candidate(candidate_id))',
                table_name || '_update_own',
                table_name
            );
        END IF;

        IF NOT EXISTS (
            SELECT 1 FROM pg_policies
            WHERE schemaname = 'candidate_recruitment'
              AND tablename = table_name
              AND policyname = table_name || '_delete_own'
        ) THEN
            EXECUTE format(
                'CREATE POLICY %I ON candidate_recruitment.%I FOR DELETE TO talentra_app USING (app_private.is_own_candidate(candidate_id))',
                table_name || '_delete_own',
                table_name
            );
        END IF;
    END LOOP;
END;
$$;

-- Table privileges are required in addition to RLS policies for candidate deletion.
GRANT DELETE ON TABLE
    candidate_recruitment.candidate_education,
    candidate_recruitment.candidate_experience,
    candidate_recruitment.candidate_projects,
    candidate_recruitment.candidate_resumes,
    candidate_recruitment.candidate_skills
TO talentra_app;

-- Organisation administrators may manage memberships inside their selected organisation.
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies
        WHERE schemaname = 'public'
          AND tablename = 'organisation_memberships'
          AND policyname = 'memberships_insert_admin'
    ) THEN
        EXECUTE 'CREATE POLICY memberships_insert_admin ON public.organisation_memberships FOR INSERT TO talentra_app WITH CHECK (organisation_id = app_private.current_organisation_id() AND app_private.has_organisation_permission(''membership.manage''))';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_policies
        WHERE schemaname = 'public'
          AND tablename = 'organisation_memberships'
          AND policyname = 'memberships_update_admin'
    ) THEN
        EXECUTE 'CREATE POLICY memberships_update_admin ON public.organisation_memberships FOR UPDATE TO talentra_app USING (organisation_id = app_private.current_organisation_id() AND app_private.has_organisation_permission(''membership.manage'')) WITH CHECK (organisation_id = app_private.current_organisation_id() AND app_private.has_organisation_permission(''membership.manage''))';
    END IF;
END;
$$;

-- Explicitly forbid assigning the platform super_admin role through organisation
-- membership policies. Organisation administrators are allowed to manage only
-- organisation-scoped roles.
ALTER POLICY memberships_insert_admin ON public.organisation_memberships
    WITH CHECK (
        organisation_id = app_private.current_organisation_id()
        AND app_private.has_organisation_permission('membership.manage')
        AND NOT EXISTS (
            SELECT 1
            FROM public.roles r
            WHERE r.role_id = role_id
              AND r.code = 'super_admin'
        )
    );

ALTER POLICY memberships_update_admin ON public.organisation_memberships
    USING (
        organisation_id = app_private.current_organisation_id()
        AND app_private.has_organisation_permission('membership.manage')
    )
    WITH CHECK (
        organisation_id = app_private.current_organisation_id()
        AND app_private.has_organisation_permission('membership.manage')
        AND NOT EXISTS (
            SELECT 1
            FROM public.roles r
            WHERE r.role_id = role_id
              AND r.code = 'super_admin'
        )
    );

-- Recruitment stages are workflow control data, not application-user data.
-- Remove mutable privileges from the application role; stage changes require
-- a restricted database role or migration.
REVOKE INSERT, UPDATE, DELETE ON TABLE
    candidate_recruitment.recruitment_stages
TO talentra_app;

COMMIT;
