provider "aws" {
  region = var.aws_region

  default_tags {
    tags = merge(
      {
        Project     = var.project_name
        Environment = var.environment
        ManagedBy   = "terraform"
        Baseline    = "secure-aws-baseline"
      },
      var.tags,
    )
  }
}

locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

module "account_baseline" {
  source = "./modules/account-baseline"
}

module "audit_logging" {
  source = "./modules/audit-logging"

  name_prefix    = local.name_prefix
  retention_days = var.audit_log_retention_days
}

module "network" {
  source = "./modules/network"

  name_prefix               = local.name_prefix
  vpc_cidr_block            = var.vpc_cidr_block
  allowed_https_cidr_blocks = var.allowed_https_cidr_blocks
  kms_key_arn               = module.audit_logging.kms_key_arn
}

module "iam_examples" {
  source = "./modules/iam-examples"

  name_prefix      = local.name_prefix
  audit_bucket_arn = module.audit_logging.bucket_arn
  trail_arn        = module.audit_logging.trail_arn
}
