output "trail_arn" {
  description = "ARN of the CloudTrail trail."
  value       = aws_cloudtrail.main.arn
}

output "bucket_name" {
  description = "Name of the audit log bucket."
  value       = aws_s3_bucket.audit_logs.id
}

output "bucket_arn" {
  description = "ARN of the audit log bucket."
  value       = aws_s3_bucket.audit_logs.arn
}

output "kms_key_arn" {
  description = "ARN of the KMS key encrypting audit logs."
  value       = aws_kms_key.audit_logs.arn
}
