-- Talentra additive RBAC catalogue and mappings
-- Safe to run repeatedly. Existing rows and mappings are never removed or replaced.

BEGIN;

DO $$
DECLARE
    missing_roles text[];
BEGIN
    SELECT array_agg(required_role)
    INTO missing_roles
    FROM unnest(ARRAY[
        'super_admin',
        'admin',
        'account_admin',
        'employer',
        'recruiter',
        'consultant',
        'candidate',
        'tpo'
    ]) AS required_role
    WHERE NOT EXISTS (
        SELECT 1
        FROM public.roles r
        WHERE r.code = required_role
    );

    IF missing_roles IS NOT NULL THEN
        RAISE EXCEPTION 'Missing required Talentra roles: %', missing_roles;
    END IF;
END;
$$;

CREATE TEMP TABLE talentra_missing_permission_checks (
    code text PRIMARY KEY,
    module_name text NOT NULL,
    description text NOT NULL
) ON COMMIT DROP;

INSERT INTO talentra_missing_permission_checks (code, module_name, description) VALUES
    ('organisation.read', 'organisation', 'View the current organisation'),
    ('organisation.update', 'organisation', 'Update the current organisation'),
    ('membership.read', 'organisation', 'View organisation memberships'),
    ('membership.manage', 'organisation', 'Manage organisation memberships'),
    ('job.read', 'jobs', 'View job postings'),
    ('job.create', 'jobs', 'Create job postings'),
    ('job.update', 'jobs', 'Update job postings'),
    ('job.publish', 'jobs', 'Publish, close, or cancel job postings'),
    ('candidate_profile.read', 'candidates', 'View candidate profiles'),
    ('candidate_profile.update', 'candidates', 'Update candidate profiles'),
    ('candidate_document.read', 'candidates', 'View candidate documents'),
    ('candidate_document.manage', 'candidates', 'Manage candidate documents'),
    ('application.submit', 'applications', 'Submit applications for published jobs'),
    ('application.read', 'applications', 'View applications in scope'),
    ('application.manage', 'applications', 'Manage application status and recruitment workflow'),
    ('application.withdraw', 'applications', 'Withdraw an owned submitted application'),
    ('interview.manage', 'interviews', 'Create and update interviews'),
    ('analytics.read', 'analytics', 'View analytics reports'),
    ('role.manage', 'rbac', 'Manage roles and permission mappings'),
    ('user.manage', 'users', 'Manage platform users')
ON CONFLICT (code) DO NOTHING;

INSERT INTO public.permissions (code, module_name, description)
SELECT code, module_name, description
FROM talentra_missing_permission_checks
ON CONFLICT (code) DO NOTHING;

-- Super administrators receive the full catalogue.
INSERT INTO public.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM public.roles r
CROSS JOIN public.permissions p
WHERE r.code = 'super_admin'
ON CONFLICT (role_id, permission_id) DO NOTHING;

-- Platform administration is broad but remains an explicit role mapping.
INSERT INTO public.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM public.roles r
JOIN public.permissions p ON p.code IN (
    'organisation.read', 'organisation.update',
    'membership.read', 'membership.manage',
    'job.read', 'job.create', 'job.update', 'job.publish',
    'candidate_profile.read', 'candidate_profile.update',
    'candidate_document.read', 'candidate_document.manage',
    'application.submit', 'application.read', 'application.manage',
    'application.withdraw', 'interview.manage', 'analytics.read',
    'role.manage', 'user.manage'
)
WHERE r.code = 'admin'
ON CONFLICT (role_id, permission_id) DO NOTHING;

INSERT INTO public.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM public.roles r
JOIN public.permissions p ON p.code IN (
    'organisation.read', 'organisation.update',
    'membership.read', 'membership.manage',
    'job.read', 'job.create', 'job.update', 'job.publish',
    'candidate_profile.read', 'candidate_profile.update',
    'candidate_document.read', 'candidate_document.manage',
    'application.read', 'application.manage',
    'interview.manage', 'analytics.read'
)
WHERE r.code = 'account_admin'
ON CONFLICT (role_id, permission_id) DO NOTHING;

INSERT INTO public.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM public.roles r
JOIN public.permissions p ON p.code IN (
    'organisation.read', 'membership.read',
    'job.read', 'job.create', 'job.update', 'job.publish',
    'candidate_profile.read', 'candidate_document.read',
    'application.read', 'application.manage', 'interview.manage', 'analytics.read'
)
WHERE r.code = 'employer'
ON CONFLICT (role_id, permission_id) DO NOTHING;

INSERT INTO public.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM public.roles r
JOIN public.permissions p ON p.code IN (
    'organisation.read', 'membership.read',
    'job.read', 'job.create', 'job.update', 'job.publish',
    'candidate_profile.read', 'candidate_document.read',
    'application.read', 'application.manage', 'interview.manage', 'analytics.read'
)
WHERE r.code = 'recruiter'
ON CONFLICT (role_id, permission_id) DO NOTHING;

INSERT INTO public.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM public.roles r
JOIN public.permissions p ON p.code IN (
    'organisation.read', 'membership.read', 'job.read',
    'candidate_profile.read', 'candidate_document.read',
    'application.read', 'interview.manage', 'analytics.read'
)
WHERE r.code = 'consultant'
ON CONFLICT (role_id, permission_id) DO NOTHING;

INSERT INTO public.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM public.roles r
JOIN public.permissions p ON p.code IN (
    'job.read', 'candidate_profile.read', 'candidate_profile.update',
    'candidate_document.read', 'candidate_document.manage',
    'application.submit', 'application.read', 'application.withdraw'
)
WHERE r.code = 'candidate'
ON CONFLICT (role_id, permission_id) DO NOTHING;

INSERT INTO public.role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM public.roles r
JOIN public.permissions p ON p.code IN (
    'organisation.read', 'membership.read', 'job.read',
    'candidate_profile.read', 'candidate_document.read',
    'application.read', 'analytics.read'
)
WHERE r.code = 'tpo'
ON CONFLICT (role_id, permission_id) DO NOTHING;

COMMIT;
