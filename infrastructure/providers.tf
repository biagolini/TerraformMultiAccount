provider "aws" {
  alias  = "account_1"
  region = var.aws_region
  assume_role {
    role_arn = var.account_1_role_arn
  }
}

provider "aws" {
  alias  = "account_2"
  region = var.aws_region
  assume_role {
    role_arn = var.account_2_role_arn
  }
}
