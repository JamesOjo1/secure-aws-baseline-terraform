output "security_auditor_policy_arn" {
  description = "ARN of the read-only security auditor policy."
  value       = aws_iam_policy.security_auditor.arn
}
