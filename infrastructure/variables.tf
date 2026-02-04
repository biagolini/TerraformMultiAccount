variable "aws_region" {
  description = "AWS region for resource deployment"
  type        = string
  default     = "us-east-1"
}

variable "account_1_role_arn" {
  description = "IAM role ARN for target account 1"
  type        = string
}

variable "account_2_role_arn" {
  description = "IAM role ARN for target account 2"
  type        = string
}
