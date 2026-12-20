-- Additive authenticated-user registration policies.
-- Run once with a migration/administrator role. Existing policies are preserved.

BEGIN;

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_policies
        WHERE schemaname = 'public'
          AND tablename = 'users'
          AND policyname = 'users_insert_authenticated'
    ) THEN
        EXECUTE 'CREATE POLICY users_insert_authenticated ON public.users FOR INSERT TO talentra_app WITH CHECK (auth_user_id = NULLIF(current_setting(''app.auth_user_id'', true), '''')::uuid)';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_policies
        WHERE schemaname = 'public'
          AND tablename = 'users'
          AND policyname = 'users_select_authenticated'
    ) THEN
        EXECUTE 'CREATE POLICY users_select_authenticated ON public.users FOR SELECT TO talentra_app USING (auth_user_id = NULLIF(current_setting(''app.auth_user_id'', true), '''')::uuid)';
    END IF;
END;
$$;

COMMIT;
