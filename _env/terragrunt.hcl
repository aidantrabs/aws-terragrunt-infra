locals {
    account_vars = read_terragrunt_config(find_in_parent_folders("account.hcl"))
    account_name = local.account_vars.locals.account_name
    aws_region   = local.account_vars.locals.aws_region
}

# generate aws provider for all child modules
generate "provider" {
    path      = "provider.tf"
    if_exists = "overwrite_terragrunt"
    contents  = <<-EOF
        provider "aws" {
            region = "${local.aws_region}"

            default_tags {
                tags = {
                    Environment = "${local.account_name}"
                    ManagedBy   = "terragrunt"
                }
            }
        }
    EOF
}

# s3 remote state with per component state files
remote_state {
    backend = "s3"
    generate = {
        path      = "backend.tf"
        if_exists = "overwrite_terragrunt"
    }

    config = {
        bucket         = "terraform-state-${local.account_name}"
        key            = "${path_relative_to_include()}/terraform.tfstate"
        region         = local.aws_region
        encrypt        = true
        dynamodb_table = "terraform-locks"
    }
}
