variable "name_prefix" {
  description = "Prefix for resource names."
  type        = string
}

variable "audit_bucket_arn" {
  description = "ARN of the audit log bucket the auditor policy may read."
  type        = string
}

variable "trail_arn" {
  description = "ARN of the CloudTrail trail the auditor policy may inspect."
  type        = string
}
