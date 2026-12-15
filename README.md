# Secure AWS Baseline with Terraform

A small, opinionated Terraform baseline that turns on the AWS guardrails I
want in place *before* the first workload lands: audit logging you can trust,
encryption with keys you control, public access blocked by default, a network
boundary with no silent holes, and least-privilege IAM examples.

Built as portfolio work by **James Ojo**, DevSecOps Engineer (cybersecurity
focus). It distills patterns from my day-to-day work - RMF/ATO support, DISA
STIG hardening, ACAS vulnerability scanning, and CI/CD security gates in
GitLab/GitHub workflows - into clean, reviewable infrastructure code. No
employer code, accounts, or data are included.

## What it creates

| Module | What it does |
| --- | --- |
| `modules/account-baseline` | IAM password policy (14+ chars, 90-day age, 24-password reuse prevention) and account-level S3 Block Public Access |
| `modules/audit-logging` | Multi-region CloudTrail with log-file validation; versioned, KMS-encrypted (customer-managed key, rotation on), TLS-only S3 log bucket with explicit retention |
| `modules/network` | VPC with flow logs, default security group stripped of all rules, least-privilege application security group (HTTPS from scoped CIDRs only) |
| `modules/iam-examples` | Read-only security-auditor policy: named actions, S3 scoped to the audit bucket, documented exceptions where AWS APIs cannot be resource-scoped |

## Security decisions worth noticing

- **Fail closed on ingress.** The root module *refuses* `0.0.0.0/0` in
  `allowed_https_cidr_blocks` via variable validation - the insecure choice
  is a plan-time error, not a code-review hope.
- **Audit logs are evidence.** Log-file validation, versioning, KMS
  encryption, and a bucket policy that lets only CloudTrail write (and denies
  non-TLS access) treat logs the way an assessor would.
- **No IAM users, no static keys.** The auditor example is a policy to attach
  to a federated role. Authentication is expected via AWS SSO / assumed roles.
- **Policy checks in CI.** `.github/workflows/terraform.yml` runs
  `terraform fmt -check`, `terraform validate`, and a Checkov IaC scan on
  every change - the infrastructure equivalent of the SAST/DAST/container
  gates I run in application pipelines.

## Control mapping (themes, not a compliance claim)

This is a baseline, not an authorization package. The mapping shows which
NIST SP 800-53 control families each piece supports - the same framing used
in RMF/ATO and FedRAMP-style assessments:

| Control | Theme | Where |
| --- | --- | --- |
| AC-2 / AC-6 | Account management, least privilege | `iam-examples`, `account-baseline` |
| AC-3 / AC-4 | Access & information-flow enforcement | S3 public access blocks, security groups |
| AU-2 / AU-3 / AU-6 | Audit events, content, review | CloudTrail + flow logs |
| AU-9 | Protection of audit information | Versioned, KMS-encrypted, TLS-only log bucket |
| CM-6 | Configuration settings | Secure defaults codified in Terraform, checked in CI |
| IA-5 | Authenticator management | IAM password policy |
| SC-7 | Boundary protection | VPC, default SG lockdown, scoped ingress |
| SC-12 / SC-13 | Key management, cryptographic protection | Customer-managed KMS key with rotation |
| SC-28 | Protection of information at rest | SSE-KMS on audit logs |
| SI-4 | System monitoring | CloudTrail + VPC flow logs feeding review |

## Usage

> **Warning:** `terraform apply` creates real resources in a real account and
> some of them cost money (CloudTrail data events are off, but S3 storage,
> KMS key, and CloudWatch Logs are not free). Start with `plan`, use a
> sandbox account, and read the plan like an assessor would.

```bash
cp example.tfvars terraform.tfvars   # adjust values; never put secrets here
terraform init
terraform plan
# terraform apply   # only in an account you own, after reviewing the plan
```

Or use the worked example in `examples/complete/`.

Key variables: `aws_region`, `project_name`, `environment`,
`vpc_cidr_block`, `allowed_https_cidr_blocks`, `audit_log_retention_days`,
`tags`. See `variables.tf` for validation rules and defaults.

## Limitations / next steps

- Single-account scope. A production landing zone would add AWS Organizations
  SCPs, aggregated CloudTrail/Config, and centralized log archive accounts.
- No AWS Config rules, GuardDuty, or Security Hub yet - natural next modules
  for continuous monitoring (the cloud analogue of ACAS scanning cadence).
- The example VPC has no subnets/NAT/endpoints; it demonstrates boundary
  controls, not a workload network design.

## License

MIT - see `LICENSE`.
