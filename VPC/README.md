# Terraform AWS VPC Module

This Terraform module creates a customizable AWS VPC with optional NAT Gateway support. It is designed for production-grade infrastructure deployments and supports tagging, CIDR configuration, DNS settings, and more.

## Features

- Creates a VPC with customizable CIDR block
- Enables DNS support and hostnames
- Optionally provisions:
  - Internet Gateway
  - Elastic IP (for NAT Gateway)
- Fully taggable resources

## Usage

```hcl
module "vpc" {
  source = "./vpc"

  vpc_name           = "my-vpc"
  vpc_cidr           = "10.0.0.0/16"
  enable_nat_gateway = true
  tags = {
    environment = "dev"
    owner       = "mehmetsumer"
  }
}
