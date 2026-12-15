variable "name_prefix" {
  description = "Prefix for resource names."
  type        = string
}

variable "retention_days" {
  description = "Days before audit log objects expire via lifecycle rule."
  type        = number
  default     = 365
}
