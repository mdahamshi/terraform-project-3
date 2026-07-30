


import {
  to = aws_iam_role.lambda_role
  id = local.imported_lambda_role
}
# run this to get the basic resource config
# terraform plan -generate-config-out=generated.tf


import {
  to = aws_iam_policy.lambda_execution
  id = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/service-role/${local.imported_lambda_policy}"
}

resource "aws_iam_role" "lambda_role" {
  assume_role_policy  = data.aws_iam_policy_document.assume_lambda_execution_role.json
  name                = local.imported_lambda_role
  path                = "/service-role/"
  managed_policy_arns = [aws_iam_policy.lambda_execution.arn]
}


data "aws_iam_policy_document" "assume_lambda_execution_role" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }

}
data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

data "aws_iam_policy_document" "lambda_execution" {
  statement {
    effect    = "Allow"
    resources = ["arn:aws:logs:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:*"]
    actions   = ["logs:CreateLogGroup"]
  }

  statement {
    effect    = "Allow"
    resources = ["${aws_cloudwatch_log_group.lambda.arn}:*"]
    actions   = ["logs:CreateLogStream", "logs:PutLogEvents"]
  }

}



resource "aws_iam_policy" "lambda_execution" {
  name   = local.imported_lambda_policy
  path   = "/service-role/"
  policy = data.aws_iam_policy_document.lambda_execution.json
}
