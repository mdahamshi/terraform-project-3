


import {
  to = aws_iam_role.lambda_role
  id = "terraform-lambda-role-0bziu70k"
}
# run this to get the basic resource config
# terraform plan -generate-config-out=generated.tf


import {
  to = aws_iam_policy.lambda_execution
  id = "arn:aws:iam::953907014716:policy/service-role/AWSLambdaBasicExecutionRole-fc1bc675-3503-48bf-ac18-d8cd248398d0"
}

resource "aws_iam_role" "lambda_role" {
  assume_role_policy  = data.aws_iam_policy_document.assume_lambda_execution_role.json
  name                = "terraform-lambda-role-0bziu70k"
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


resource "aws_iam_policy" "lambda_execution" {
  name = "AWSLambdaBasicExecutionRole-fc1bc675-3503-48bf-ac18-d8cd248398d0"
  path = "/service-role/"
  policy = jsonencode({
    Statement = [{
      Action   = "logs:CreateLogGroup"
      Effect   = "Allow"
      Resource = "arn:aws:logs:eu-west-1:953907014716:*"
      }, {
      Action   = ["logs:CreateLogStream", "logs:PutLogEvents"]
      Effect   = "Allow"
      Resource = ["arn:aws:logs:eu-west-1:953907014716:log-group:/aws/lambda/terraform-lambda:*"]
    }]
    Version = "2012-10-17"
  })
}
