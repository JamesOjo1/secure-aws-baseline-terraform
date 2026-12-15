# account-baseline

Account-wide guardrails, applied once per AWS account:

- IAM password policy: 14+ characters, mixed case/numbers/symbols, 90-day
  maximum age, last 24 passwords cannot be reused.
- S3 account-level Block Public Access: all four settings on, so no bucket in
  the account can be made public by ACL or bucket policy.

Maps to NIST SP 800-53 IA-5 (authenticator management) and AC-3/AC-6
(access enforcement / least privilege) themes.
