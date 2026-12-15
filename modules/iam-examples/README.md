# iam-examples

A read-only security-auditor policy showing least privilege in practice:
named read actions only, scoped to the trail ARN, this account's config
rules, and the audit bucket. The one remaining `*` is `cloudtrail:LookupEvents`,
which does not support resource-level permissions - a documented decision,
not an accident.

Attach it to a role assumed through your identity provider - this project
intentionally creates no IAM users and no long-lived access keys.

Maps to NIST SP 800-53 AC-6 (least privilege) and AC-2 (account management)
themes.
