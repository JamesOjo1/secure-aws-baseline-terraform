variable "name_prefix" {
  description = "Prefix for resource names."
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "allowed_https_cidr_blocks" {
  description = "CIDR blocks allowed inbound HTTPS to the application security group."
  type        = list(string)
}

variable "kms_key_arn" {
  description = "ARN of the customer-managed KMS key encrypting the VPC flow log group. The root module passes the audit-logging key."
  type        = string
}
