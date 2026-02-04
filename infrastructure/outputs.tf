output "account_1_bucket_name" {
  description = "Name of the S3 bucket in target account 1"
  value       = aws_s3_bucket.account_1_bucket.id
}

output "account_2_bucket_name" {
  description = "Name of the S3 bucket in target account 2"
  value       = aws_s3_bucket.account_2_bucket.id
}

output "account_1_id" {
  description = "Target account 1 ID"
  value       = data.aws_caller_identity.account_1.account_id
}

output "account_2_id" {
  description = "Target account 2 ID"
  value       = data.aws_caller_identity.account_2.account_id
}
