import {
  to = aws_lambda_function.this
  id = "terraform-lambda"
}



resource "aws_lambda_function" "this" {
  architectures = ["x86_64"]
  description   = "A starter AWS Lambda function."
  filename      = null
  function_name = "terraform-lambda"
  handler       = "index.handler"
  role          = "arn:aws:iam::953907014716:role/service-role/terraform-lambda-role-0bziu70k"
  runtime       = "nodejs22.x"
  tags = {
    "lambda-console:blueprint" = "hello-world"
  }
  tags_all = {
    "lambda-console:blueprint" = "hello-world"
  }
  logging_config {
    log_format = "Text"
    log_group  = "/aws/lambda/terraform-lambda"
  }
}
