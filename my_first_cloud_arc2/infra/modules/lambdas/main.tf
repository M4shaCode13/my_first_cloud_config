# IAM Role + Policy for Lambdas
resource "aws_iam_role" "lambda_exec" {
  name = var.lambda_exec_role_name
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action = "sts:AssumeRole",
      Effect = "Allow",
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
}

# Attach basic execution policy
resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role = aws_iam_role.lambda_exec.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# More restrictive DynamoDB access policy
resource "aws_iam_policy" "dynamo_access" {
  name  = var.lambda_dynamo_policy_name
  description = "Policy for Lambda to access specific DynamoDB table"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action = [
          "dynamodb:GetItem",
          "dynamodb:PutItem",
          "dynamodb:UpdateItem",
          "dynamodb:Scan"
        ],
        Effect = "Allow",
        Resource = [
          "arn:aws:dynamodb:${var.aws_region}:${var.aws_account_id}:table/${var.dynamodb_table_name}",
          "arn:aws:dynamodb:${var.aws_region}:${var.aws_account_id}:table/${var.dynamodb_table_name}/index/*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_dynamo" {
  role = aws_iam_role.lambda_exec.name
  policy_arn = aws_iam_policy.dynamo_access.arn
}

# Lambda function for contact submissions
resource "aws_lambda_function" "lambda_contact" {
  filename = "${path.module}/contact_function3.zip"
  function_name = var.contact_lambda_name
  role = aws_iam_role.lambda_exec.arn
  handler = "contact.lambda_handler"
  runtime = var.lambda_runtime
  source_code_hash = filebase64sha256("${path.module}/contact_function3.zip")
  timeout = 10 # seconds
  memory_size = 128

  environment {
    variables = {
      TABLE_NAME = var.dynamodb_table_name
      MAX_SUBMISSIONS_PER_DAY = 10
      ALLOWED_ORIGIN  = var.allowed_origin
    }
  }

  lifecycle {
    ignore_changes = [
      last_modified, # Ignore changes to prevent recreation when code changes
      source_code_hash 
    ]
  }
}

# Lambda function for retrieving submissions
resource "aws_lambda_function" "lambda_get" {
  filename  = "${path.module}/get_function3.zip"
  function_name = var.get_lambda_name
  role = aws_iam_role.lambda_exec.arn
  handler = "get.lambda_handler"
  runtime = var.lambda_runtime
  source_code_hash = filebase64sha256("${path.module}/get_function3.zip")
  timeout = 10 # seconds
  memory_size = 128

  environment {
    variables = {
      TABLE_NAME = var.dynamodb_table_name
      ALLOWED_ORIGIN = var.allowed_origin
    }
  }
}

# Lambda permissions for API Gateway
resource "aws_lambda_permission" "api_gateway_contact" {
  statement_id = "AllowExecutionFromAPIGateway_Contact"
  action = "lambda:InvokeFunction"
  function_name = aws_lambda_function.lambda_contact.function_name
  principal = "apigateway.amazonaws.com"
  # source_arn = "${aws_api_gateway_rest_api.your_api.execution_arn}/*/*/*"
}

resource "aws_lambda_permission" "api_gateway_get" {
  statement_id  = "AllowExecutionFromAPIGateway_Get"
  action = "lambda:InvokeFunction"
  function_name = aws_lambda_function.lambda_get.function_name
  principal = "apigateway.amazonaws.com"
  # source_arn = "${aws_api_gateway_rest_api.your_api.execution_arn}/*/*/*"
}