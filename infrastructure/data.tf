data "aws_caller_identity" "account_1" {
  provider = aws.account_1
}

data "aws_caller_identity" "account_2" {
  provider = aws.account_2
}
