# ==============================================================================
# Input Variables — AWS VPC & Public Subnet Infrastructure
# ==============================================================================

variable "aws_region" {
  description = "Target AWS region where the VPC, subnet, and internet gateway will be provisioned."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "Primary IPv4 CIDR block allocated to the custom VPC (default /16 provides 65,536 IP addresses)."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "IPv4 CIDR block carved out for the public subnet (must be a non-overlapping subset of vpc_cidr)."
  type        = string
  default     = "10.0.0.0/24"
}
