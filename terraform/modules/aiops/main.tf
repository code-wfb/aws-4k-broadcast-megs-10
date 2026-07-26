variable "lambda_role_arn" { type = string }

resource "aws_lambda_function" "aiops_bedrock_engine" {
  filename      = "lambda_aiops.zip"
  function_name = "func-aiops-bedrock-diagnostics-4k"
  role          = var.lambda_role_arn
  handler       = "handler.lambda_handler"
  runtime       = "python3.11"
  timeout       = 30
}

output "lambda_arn" { value = aws_lambda_function.aiops_bedrock_engine.arn }