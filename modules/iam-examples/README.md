# iam-examples

A read-only security-auditor policy showing least privilege in practice:
named read actions only, S3 scoped to the audit bucket, and comments where an
AWS API genuinely does not support resource-level permissions (so the `*` is a
documented decision, not an accident).

Attach it to a role assumed through your identity provider - this project
intentionally creates no IAM users and no long-lived access keys.

Maps to NIST SP 800-53 AC-6 (least privilege) and AC-2 (account management)
themes.
