
output "website_url" {
  description = "The URL of the S3 static website"
  value = module.s3_site.website_url
}

output "table_name" {
  value = module.dynamodb.table_name
}

output "lambda_contact_arn" {
  value = module.lambdas.lambda_contact_arn
}

output "lambda_get_arn" {
  value = module.lambdas.lambda_get_arn
}
output "base_url" {
  value = module.api_gateway.base_url
}

output "cloudfront_domain_name" {
  value = module.cloud_front.cloudfront_domain_name
}