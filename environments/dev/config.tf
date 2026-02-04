provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = {
      "project"   = "multi-account-poc"
      "managedby" = "terraform"
    }
  }
}

terraform {
  required_version = ">=1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "<your-terraform-state-bucket>"
    key    = "multi-account-poc/terraform.tfstate"
    region = "us-east-1"
  }
}

