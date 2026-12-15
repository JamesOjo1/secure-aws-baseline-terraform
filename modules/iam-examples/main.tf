# Example of least privilege done on purpose: a security auditor can review
# trails, configuration, and audit logs - and change nothing. No wildcards on
# actions, and S3 read is scoped to the audit bucket instead of "*".
data "aws_iam_policy_document" "security_auditor" {
  statement {
    sid    = "ReadAuditTrail"
    effect = "Allow"
    actions = [
      "cloudtrail:DescribeTrails",
      "cloudtrail:GetTrailStatus",
      "cloudtrail:LookupEvents",
    ]
    resources = ["*"] # CloudTrail read APIs do not support resource-level scoping.
  }

  statement {
    sid    = "ReadConfiguration"
    effect = "Allow"
    actions = [
      "config:DescribeConfigRules",
      "config:DescribeComplianceByConfigRule",
      "config:GetComplianceDetailsByConfigRule",
    ]
    resources = ["*"] # AWS Config read APIs do not support resource-level scoping.
  }

  statement {
    sid    = "ReadAuditLogsOnly"
    effect = "Allow"
    actions = [
      "s3:ListBucket",
      "s3:GetObject",
    ]
    resources = [
      var.audit_bucket_arn,
      "${var.audit_bucket_arn}/*",
    ]
  }
}

resource "aws_iam_policy" "security_auditor" {
  name        = "${var.name_prefix}-security-auditor"
  description = "Read-only security audit access: trails, config compliance, and audit logs. No write actions."
  policy      = data.aws_iam_policy_document.security_auditor.json
}
