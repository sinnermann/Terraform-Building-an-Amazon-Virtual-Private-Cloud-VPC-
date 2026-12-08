# Terraform Implementation: Building an Amazon Virtual Private Cloud (VPC)

This repository contains a declarative **Terraform** (Infrastructure as Code) setup for the **AWS VPC Networking Challenge**, provisioning a custom isolated **VPC (`10.0.0.0/16`)**, a **Public Subnet (`10.0.0.0/24`)** with auto-assigned public IPv4 addresses, and an **Internet Gateway** in `us-east-1`.

---

## Architecture & Resource Summary

- **Dynamic AZ Lookup (`data.aws_availability_zones.available`)**: Selects the first active Availability Zone at runtime.
- **Custom VPC (`aws_vpc.project_vpc`)**: Configured with DNS support and hostnames enabled.
- **Public Subnet (`aws_subnet.public_subnet`)**: Enables automatic public IPv4 assignment on launch.
- **Internet Gateway (`aws_internet_gateway.project_igw`)**: Attaches directly to the VPC for internet connectivity.

---

## Quick Start & Deployment Workflow

1. **Initialize and Validate:**
   ```powershell
   terraform init
   terraform validate
   ```
2. **Apply Configuration:**
   ```powershell
   terraform plan
   terraform apply -auto-approve
   ```
3. **Verify and Teardown:**
   ```powershell
   terraform output
   terraform destroy -auto-approve
   ```
