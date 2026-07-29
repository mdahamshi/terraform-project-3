


import {
  to = aws_iam_role.lambda_role
  id = "terraform-lambda-role-0bziu70k"
}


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
