# audit-logging

The "you cannot secure what you cannot see" module:

- Multi-region CloudTrail with global service events and log file validation,
  so tampering with delivered logs is detectable.
- Trail events also stream to a KMS-encrypted CloudWatch log group retained
  for one year (via a role scoped to that log group), so they can be reviewed
  and alarmed on, not just archived.
- An encrypted SNS topic receives trail delivery notifications and
  object-created events from the log buckets.
- Logs land in a versioned S3 bucket encrypted with a customer-managed KMS
  key (automatic rotation on, explicit key policy), all public access
  blocked, TLS-only bucket policy, and a lifecycle rule so retention is
  explicit, not accidental.
- Bucket policy allows writes only from CloudTrail for this account.
- S3 server access logging records access to the audit bucket itself into a
  dedicated, equally hardened access-log bucket.

Documented Checkov skips: cross-region replication (`CKV_AWS_144`) is out of
scope for this single-account baseline, and the access-log bucket does not
log to itself (`CKV_AWS_18`). Everything else is fixed in code.

Maps to NIST SP 800-53 AU-2/AU-3 (audit events/content), AU-6 (audit review),
AU-9 (protection of audit information), SC-12/SC-13 (key management /
cryptographic protection), and SC-28 (protection of information at rest).
