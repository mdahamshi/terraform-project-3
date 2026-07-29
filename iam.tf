


import {
  to = aws_iam_role.lambda_role
  id = "terraform-lambda-role-0bziu70k"
}
# run this to get the basic resource config
# terraform plan -generate-config-out=generated.tf


resource "aws_iam_role" "lambda_role" {
  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
  name = "terraform-lambda-role-0bziu70k"
  path = "/service-role/"
}
