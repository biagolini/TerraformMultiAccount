# Terraform Multi-Account Management

This project demonstrates how to manage AWS resources across multiple accounts using a single Terraform state file with provider aliases and role assumption.

## 📖 Full Tutorial

For a complete step-by-step guide including IAM setup, configuration details, and best practices, read the full article on Medium:

**[How to Manage Multiple AWS Accounts with a Single Terraform Project](https://medium.com/@biagolini)**

Find more articles about Terraform and cloud computing at [medium.com/@biagolini](https://medium.com/@biagolini)

## What This Project Demonstrates

- Single Terraform state file managing resources in multiple AWS accounts
- Provider aliases for account-specific resource deployment
- IAM role assumption for cross-account access
- Centralized state management in S3
- Dynamic resource naming using account IDs

## Architecture Overview

**Execution Account**: Hosts the Terraform state file and executes Terraform commands

**Target Accounts**: Multiple AWS accounts where resources are deployed via assumed roles

**Key Components**:
- Two AWS provider aliases (`account_1` and `account_2`)
- Cross-account IAM roles with trust policies
- S3 backend for centralized state management
- One S3 bucket per target account as demonstration

## Quick Start

### Prerequisites

- Three AWS accounts (one execution account and two target accounts)
- AWS CLI configured with credentials for the execution account
- Terraform >= 1.0 installed

### Configuration

1. **Create IAM roles** in both target accounts with trust policy allowing the execution account

2. **Update `environments/dev/main.tf`** with your role ARNs:
   ```hcl
   module "multi_account" {
     source = "../../infrastructure"

     aws_region = "us-east-1"

     account_1_role_arn = "arn:aws:iam::<target-account-1-id>:role/TerraformMultiAccountRole"
     account_2_role_arn = "arn:aws:iam::<target-account-2-id>:role/TerraformMultiAccountRole"
   }
   ```

3. **Update `environments/dev/config.tf`** with your S3 backend bucket:
   ```hcl
   backend "s3" {
     bucket = "<your-terraform-state-bucket>"
     key    = "multi-account-poc/terraform.tfstate"
     region = "us-east-1"
   }
   ```

4. **Configure AWS credentials** for your execution account

### Deploy

```bash
cd environments/dev

terraform init
terraform plan
terraform apply
```

### Verify

Check outputs to see the created buckets and account IDs:
```bash
terraform output
```

## Project Structure

```
TerraformMultiAccount/
├── README.md
├── LICENSE
├── .gitignore
├── environments/
│   └── dev/
│       ├── config.tf    # Backend and provider configuration
│       └── main.tf      # Module instantiation and outputs
└── infrastructure/
    ├── providers.tf     # Provider aliases with assume_role
    ├── variables.tf     # Input variables
    ├── data.tf          # Data sources
    ├── aws_s3.tf        # S3 bucket resources
    └── outputs.tf       # Module outputs
```

## Key Code Snippets

### Module Usage (environments/dev/main.tf)

```hcl
module "multi_account" {
  source = "../../infrastructure"

  aws_region = "us-east-1"

  account_1_role_arn = "arn:aws:iam::<target-account-1-id>:role/TerraformMultiAccountRole"
  account_2_role_arn = "arn:aws:iam::<target-account-2-id>:role/TerraformMultiAccountRole"
}
```

### Provider Aliases (infrastructure/providers.tf)

```hcl
provider "aws" {
  alias  = "account_1"
  region = var.aws_region
  assume_role {
    role_arn = var.account_1_role_arn
  }
}
```

### Resource Assignment (infrastructure/aws_s3.tf)

```hcl
resource "aws_s3_bucket" "account_1_bucket" {
  provider = aws.account_1
  bucket   = "multi-account-poc-account1-${data.aws_caller_identity.account_1.account_id}"
}
```

## Best Practices Demonstrated

1. **Single State File**: Unified visibility and dependency management across accounts
2. **Provider Aliases**: Clean separation of account-specific resources
3. **Role Assumption**: Secure cross-account access without hardcoded credentials
4. **Dynamic Naming**: Using account IDs to ensure unique resource names
5. **Least Privilege**: Each role has only necessary permissions (expandable for production)

## Learn More

For detailed explanations, troubleshooting tips, and production considerations, read the full tutorial on Medium:

**[medium.com/@biagolini](https://medium.com/@biagolini)**

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.