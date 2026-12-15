# Copy to terraform.tfvars (gitignored) and adjust. No secrets belong here -
# authenticate with AWS SSO / assumed roles, never static keys in files.
aws_region                = "us-east-1"
project_name              = "secure-baseline"
environment               = "dev"
vpc_cidr_block            = "10.20.0.0/16"
allowed_https_cidr_blocks = ["10.20.0.0/16"]
audit_log_retention_days  = 365
