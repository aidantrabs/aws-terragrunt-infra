include "root" {
    path = find_in_parent_folders("_env/terragrunt.hcl")
}

terraform {
    source = "../../../../modules/vpc"
}

inputs = {
    vpc_name   = "dev-vpc"
    cidr_block = "10.0.0.0/16"

    azs = [
        "us-east-1a",
        "us-east-1b",
    ]

    public_subnets = [
        "10.0.1.0/24",
        "10.0.2.0/24",
    ]

    private_subnets = [
        "10.0.10.0/24",
        "10.0.11.0/24",
    ]

    enable_nat_gateway = true

    tags = {
        Project = "intern-infrastructure"
    }
}
