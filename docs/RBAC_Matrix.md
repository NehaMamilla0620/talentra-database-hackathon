# Talentra RBAC Permission Matrix

This matrix reflects the additive catalogue in `database/security/rbac_permissions.sql`.
It does not remove mappings that already exist in the database.

| Permission | super_admin | admin | account_admin | employer | recruiter | consultant | candidate | tpo |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| organisation.read | Yes | Yes | Yes | Yes | Yes | Yes | No | Yes |
| organisation.update | Yes | Yes | Yes | No | No | No | No | No |
| membership.read | Yes | Yes | Yes | Yes | Yes | Yes | No | Yes |
| membership.manage | Yes | Yes | Yes | No | No | No | No | No |
| job.read | Yes | Yes | Yes | Yes | Yes | Yes | Yes | Yes |
| job.create | Yes | Yes | Yes | Yes | Yes | No | No | No |
| job.update | Yes | Yes | Yes | Yes | Yes | No | No | No |
| job.publish | Yes | Yes | Yes | Yes | Yes | No | No | No |
| candidate_profile.read | Yes | Yes | Yes | Yes | Yes | Yes | Own | Yes |
| candidate_profile.update | Yes | Yes | Yes | No | No | No | Own | No |
| candidate_document.read | Yes | Yes | Yes | Yes | Yes | Yes | Own | Yes |
| candidate_document.manage | Yes | Yes | Yes | No | No | No | Own | No |
| application.submit | Yes | Yes | No | No | No | No | Yes | No |
| application.read | Yes | Yes | Yes | Yes | Yes | Yes | Own | Yes |
| application.manage | Yes | Yes | Yes | Yes | Yes | No | No | No |
| application.withdraw | Yes | Yes | No | No | No | No | Own | No |
| interview.manage | Yes | Yes | Yes | Yes | Yes | Yes | No | No |
| analytics.read | Yes | Yes | Yes | Yes | Yes | Yes | No | Yes |
| role.manage | Yes | Yes | No | No | No | No | No | No |
| user.manage | Yes | Yes | No | No | No | No | No | No |

## Scope rules

- RLS remains the final authorization boundary.
- `candidate_profile.read` and `candidate_document.read` for organisation roles are limited to candidates associated with applications for jobs in the selected organisation.
- Job creation, update, and publishing require an active membership in the selected organisation and the corresponding role.
- Application status changes require the existing organisation/application helper and valid workflow transitions.
- Withdrawal is limited to the owner and the `submitted` status.
- Super-admin access is platform-level; organisation-specific RLS still requires a valid application scope unless a service role is explicitly used.
