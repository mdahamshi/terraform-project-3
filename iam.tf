


import {
  to = aws_iam_role.lambda_role
  id = "terraform-lambda-role-0bziu70k"
}
# run this to get the basic resource config
# terraform plan -generate-config-out=generated.tf


resource "aws_iam_role" "lambda_role" {
  assume_role_policy = data.aws_iam_policy_document.assume_lambda_execution_role.json
  name               = "terraform-lambda-role-0bziu70k"
  path               = "/service-role/"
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
