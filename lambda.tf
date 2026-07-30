import {
  to = aws_lambda_function.this
  id = "terraform-lambda"
}

data "archive_file" "lambda" {
  type        = "zip"
  source_file = "${path.root}/build/index.mjs"
  output_path = "${path.root}/lambda.zip"
}

# role             = "arn:aws:iam::953907014716:role/service-role/terraform-lambda-role-0bziu70k"
resource "aws_lambda_function" "this" {
  architectures    = ["x86_64"]
  description      = "A starter AWS Lambda function."
  filename         = "lambda.zip"
  function_name    = "terraform-lambda"
  handler          = "index.handler"
  role             = aws_iam_role.lambda_role.arn
  runtime          = "nodejs22.x"
  source_code_hash = data.archive_file.lambda.output_base64sha256
  tags = {
    "lambda-console:blueprint" = "hello-world"
  }
  tags_all = {
    "lambda-console:blueprint" = "hello-world"
  }
  logging_config {
    log_format = "Text"
    log_group  = aws_cloudwatch_log_group.lambda.name
  }
}


resource "aws_lambda_function_url" "this" {
  function_name      = aws_lambda_function.this.function_name
  authorization_type = "NONE"
}


resource "aws_lambda_permission" "function_url_invoke_function" {
  statement_id  = "FunctionURLAllowPublicAccessInvokeFunction"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.this.function_name
  principal     = "*"
}
