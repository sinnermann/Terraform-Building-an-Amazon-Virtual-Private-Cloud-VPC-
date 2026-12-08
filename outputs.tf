# ==============================================================================
# Stack Outputs — Provisioned Resource Identifiers
# ==============================================================================

output "vpc_id" {
  description = "Unique identifier of the custom Amazon VPC (e.g., vpc-0123456789abcdef0)."
  value       = aws_vpc.project_vpc.id
}

output "public_subnet_id" {
  description = "Unique identifier of the public subnet deployed inside the VPC."
  value       = aws_subnet.public_subnet.id
}

output "public_subnet_az" {
  description = "Availability Zone dynamically selected for the public subnet."
  value       = aws_subnet.public_subnet.availability_zone
}

output "internet_gateway_id" {
  description = "Unique identifier of the Internet Gateway attached to the custom VPC."
  value       = aws_internet_gateway.project_igw.id
}
