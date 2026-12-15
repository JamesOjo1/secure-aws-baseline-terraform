# Minimal usage example. Review the plan before applying anywhere real.
module "secure_baseline" {
  source = "../../"

  aws_region                = "us-east-1"
  project_name              = "secure-baseline"
  environment               = "dev"
  vpc_cidr_block            = "10.20.0.0/16"
  allowed_https_cidr_blocks = ["10.20.0.0/16"]
  audit_log_retention_days  = 365

  tags = {
    Owner = "security-engineering"
  }
}

output "cloudtrail_arn" {
  value = module.secure_baseline.cloudtrail_arn
}

output "vpc_id" {
  value = module.secure_baseline.vpc_id
}
