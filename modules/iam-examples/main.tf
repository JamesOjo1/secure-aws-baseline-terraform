# Example of least privilege done on purpose: a security auditor can review
# trails, configuration, and audit logs - and change nothing. No wildcards on
# actions, and every statement is resource-scoped where the AWS API supports
# it; the single remaining "*" is for an API that does not.
data "aws_caller_identity" "current" {}
data "aws_partition" "current" {}

data "aws_iam_policy_document" "security_auditor" {
  statement {
    sid    = "ReadAuditTrail"
    effect = "Allow"
    actions = [
      "cloudtrail:DescribeTrails",
      "cloudtrail:GetTrailStatus",
    ]
    resources = [var.trail_arn]
  }

  statement {
    sid       = "LookupTrailEvents"
    effect    = "Allow"
    actions   = ["cloudtrail:LookupEvents"]
    resources = ["*"] # LookupEvents does not support resource-level scoping.
  }

  statement {
    sid    = "ReadConfiguration"
    effect = "Allow"
    actions = [
      "config:DescribeConfigRules",
      "config:DescribeComplianceByConfigRule",
      "config:GetComplianceDetailsByConfigRule",
    ]
    resources = [
      "arn:${data.aws_partition.current.partition}:config:*:${data.aws_caller_identity.current.account_id}:config-rule/*",
    ]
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
