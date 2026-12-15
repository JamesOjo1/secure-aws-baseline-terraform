variable "aws_region" {
  description = "AWS region for the baseline resources. CloudTrail is multi-region regardless of this setting."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short name used to prefix resource names. Lowercase letters, numbers, and hyphens only."
  type        = string
  default     = "secure-baseline"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,30}$", var.project_name))
    error_message = "project_name must be 2-31 chars of lowercase letters, numbers, or hyphens, starting alphanumeric."
  }
}

variable "environment" {
  description = "Environment label used in names and tags (for example: dev, test, prod)."
  type        = string
  default     = "dev"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the example VPC."
  type        = string
  default     = "10.20.0.0/16"
}

variable "allowed_https_cidr_blocks" {
  description = "CIDR blocks allowed to reach the example application security group on TCP 443. Defaults to the VPC range only - never 0.0.0.0/0."
  type        = list(string)
  default     = ["10.20.0.0/16"]

  validation {
    condition     = !contains(var.allowed_https_cidr_blocks, "0.0.0.0/0")
    error_message = "Refusing 0.0.0.0/0: scope HTTPS ingress to known networks instead of the whole internet."
  }
}

variable "audit_log_retention_days" {
  description = "Days to retain audit logs in S3 before lifecycle expiration."
  type        = number
  default     = 365

  validation {
    condition     = var.audit_log_retention_days >= 90
    error_message = "Audit logs should be retained for at least 90 days."
  }
}

variable "tags" {
  description = "Additional tags applied to all resources."
  type        = map(string)
  default     = {}
}
