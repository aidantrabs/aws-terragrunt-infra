terraform {
    required_version = ">= 1.0"

    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
}

module "vpc" {
    source  = "terraform-aws-modules/vpc/aws"
    version = "5.16.0"

    name = var.vpc_name
    cidr = var.cidr_block

    azs             = var.azs
    public_subnets  = var.public_subnets
    private_subnets = var.private_subnets

    enable_nat_gateway = var.enable_nat_gateway
    single_nat_gateway = true

    enable_dns_hostnames = true
    enable_dns_support   = true

    tags = merge(var.tags, {
        ManagedBy = "terraform"
    })
}
