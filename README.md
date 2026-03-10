# aws-terragrunt-infra

aws infrastructure as code (iac) repository using terraform and terragrunt.

## objectives

- establish an enterprise-style folder structure for all projects going forward
- configure terragrunt for environment management
- deploy a single vpc in the dev environment (us-east-1)

## project structure

```
aws-terragrunt-infra/
├── _env/
│   └── terragrunt.hcl
├── accounts/
│   └── dev/
│       ├── account.hcl
│       └── us-east-1/
│           └── vpc/
│               └── terragrunt.hcl
├── modules/
│   └── vpc/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
```

## usage

```bash
cd accounts/dev/us-east-1/vpc
terragrunt apply
```
