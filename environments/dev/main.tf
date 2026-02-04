module "multi_account" {
  source = "../../infrastructure"

  aws_region = "us-east-1"

  account_1_role_arn = "arn:aws:iam::<target-account-1-id>:role/TerraformMultiAccountRole"
  account_2_role_arn = "arn:aws:iam::<target-account-2-id>:role/TerraformMultiAccountRole"
}

output "account_1_bucket_name" {
  description = "Name of the S3 bucket in target account 1"
  value       = module.multi_account.account_1_bucket_name
}

output "account_2_bucket_name" {
  description = "Name of the S3 bucket in target account 2"
  value       = module.multi_account.account_2_bucket_name
}

output "account_1_id" {
  description = "Target account 1 ID"
  value       = module.multi_account.account_1_id
}

output "account_2_id" {
  description = "Target account 2 ID"
  value       = module.multi_account.account_2_id
}
