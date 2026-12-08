# ==============================================================================
# Terraform & Provider Configuration
# ==============================================================================

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# ==============================================================================
# Data Sources
# ==============================================================================

# Dynamically queries all active Availability Zones in the selected AWS region.
# Using an index from this data source avoids hardcoding region-specific AZ names
# (such as "us-east-1a" or "eu-central-1a"), keeping the template portable.
data "aws_availability_zones" "available" {
  state = "available"
}

# ==============================================================================
# Core Networking Resources
# ==============================================================================

# 1. Custom Virtual Private Cloud (VPC)
# Creates an isolated virtual network boundary in AWS.
# DNS support and hostnames are enabled so future EC2 instances receive internal
# and public AWS DNS hostnames automatically.
resource "aws_vpc" "project_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name    = "First-VPC-Project-Challenge"
    Project = "AWS-VPC-Networking"
  }
}

# 2. Public Subnet
# Carves out a /24 network segment inside the custom VPC in the first available AZ.
# Setting map_public_ip_on_launch = true ensures every EC2 instance launched into
# this subnet automatically receives a public IPv4 address at boot.
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.project_vpc.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name    = "ProjectChallengePublic1"
    Tier    = "Public"
    Project = "AWS-VPC-Networking"
  }
}

# 3. Internet Gateway (IGW)
# Provisions a horizontally scaled, redundant Internet Gateway and attaches it
# directly to the custom VPC via vpc_id, establishing the network bridge between
# the isolated VPC and the public internet.
resource "aws_internet_gateway" "project_igw" {
  vpc_id = aws_vpc.project_vpc.id

  tags = {
    Name    = "ProjectChallengeIG"
    Project = "AWS-VPC-Networking"
  }
}
