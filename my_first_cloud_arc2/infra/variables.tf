variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table"
  type = string
}
variable "api_gateway_name" {
  description = "Name of the API Gateway"
  type = string
}

variable "origin_id" {
  description = "Unique identifier for the CloudFront origin"
  type = string
}
variable "aws_account_id" {
  description = "AWS account ID"
  type = string
}
variable "aws_region" {
  description = "AWS region"
  type  = string
  default = "eu-central-1"
}

variable "bucket_name" {
    type = string
    description= "Globally unique S3 bucket name"
}
variable "lambda_exec_role_name" {
  description = "Name for the Lambda execution IAM role"
  type = string
}

variable "lambda_dynamo_policy_name" {
  description = "Name for the Lambda DynamoDB access policy"
  type  = string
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