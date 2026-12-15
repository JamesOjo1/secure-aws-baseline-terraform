output "cloudtrail_arn" {
  description = "ARN of the multi-region CloudTrail trail."
  value       = module.audit_logging.trail_arn
}

output "audit_log_bucket" {
  description = "Name of the KMS-encrypted S3 bucket holding audit logs."
  value       = module.audit_logging.bucket_name
}

output "audit_kms_key_arn" {
  description = "ARN of the customer-managed KMS key encrypting audit logs (automatic rotation enabled)."
  value       = module.audit_logging.kms_key_arn
}

output "vpc_id" {
  description = "ID of the example VPC (flow logs on, default security group locked down)."
  value       = module.network.vpc_id
}

output "application_security_group_id" {
  description = "ID of the least-privilege example application security group (HTTPS from scoped CIDRs only)."
  value       = module.network.application_security_group_id
}

output "security_auditor_policy_arn" {
  description = "ARN of the read-only security auditor IAM policy example."
  value       = module.iam_examples.security_auditor_policy_arn
}
