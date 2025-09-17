variable "lambda_contact_arn" {
  type = string
}

variable "lambda_get_arn" {
  type = string
}

variable "region" {
  type = string
  default = "eu-central-1"
}

variable "api_gateway_name" {
  description = "Name of the API Gateway"
  type = string
}

variable "cloudfront_domain_name" {
  type = string
}