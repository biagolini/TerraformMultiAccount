resource "aws_s3_bucket" "account_1_bucket" {
  provider = aws.account_1
  bucket   = "multi-account-poc-account1-${data.aws_caller_identity.account_1.account_id}"
}

resource "aws_s3_bucket" "account_2_bucket" {
  provider = aws.account_2
  bucket   = "multi-account-poc-account2-${data.aws_caller_identity.account_2.account_id}"
}
