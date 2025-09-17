variable "lambda_exec_role_name" {
  description = "Name for the Lambda execution IAM role"
  type = string
}

variable "lambda_dynamo_policy_name" {
  description = "Name for the Lambda DynamoDB access policy"
  type  = string
}

variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table"
  type  = string
}

variable "aws_region" {
  description = "AWS region"
  type  = string
  default = "eu-central-1"
}

variable "aws_account_id" {
  description = "AWS account ID"
  type = string
}

variable "allowed_origin" {
  description = "The allowed origin for CORS requests"
  type   = string
  default  = "*" 
}

variable "contact_lambda_name" {
  description = "Name for the contact submission Lambda function"
  type  = string
}

variable "get_lambda_name" {
  description = "Name for the get submissions Lambda function"
  type  = string
}

variable "lambda_runtime" {
  description = "Runtime for Lambda functions"
  type        = string
  default     = "python3.12"
}