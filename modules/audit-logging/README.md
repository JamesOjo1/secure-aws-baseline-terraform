# audit-logging

The "you cannot secure what you cannot see" module:

- Multi-region CloudTrail with global service events and log file validation,
  so tampering with delivered logs is detectable.
- Logs land in a versioned S3 bucket encrypted with a customer-managed KMS
  key (automatic rotation on), all public access blocked, TLS-only bucket
  policy, and a lifecycle rule so retention is explicit, not accidental.
- Bucket policy allows writes only from CloudTrail for this account.

Maps to NIST SP 800-53 AU-2/AU-3 (audit events/content), AU-6 (audit review),
AU-9 (protection of audit information), SC-12/SC-13 (key management /
cryptographic protection), and SC-28 (protection of information at rest).
