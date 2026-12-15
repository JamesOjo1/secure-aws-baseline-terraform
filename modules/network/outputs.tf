output "vpc_id" {
  description = "ID of the VPC."
  value       = aws_vpc.main.id
}

output "application_security_group_id" {
  description = "ID of the application security group."
  value       = aws_security_group.application.id
}
