#root

provider "aws" {
  region = "eu-central-1" 
  profile = "default"
}


module "s3_site" {
    source = "./modules/s3_site"
    bucket_name = var.bucket_name
    api_base_url = module.api_gateway.base_url
}

module "lambdas" {
    source = "./modules/lambdas"
    dynamodb_table_name = var.dynamodb_table_name
    lambda_exec_role_name = var.lambda_exec_role_name
    aws_account_id = var.aws_account_id
    contact_lambda_name = var.contact_lambda_name
    get_lambda_name = var.get_lambda_name
    lambda_dynamo_policy_name = var.lambda_dynamo_policy_name

}

module "api_gateway" {
    source = "./modules/api_gateway"
    lambda_contact_arn = module.lambdas.lambda_contact_arn
    lambda_get_arn  = module.lambdas.lambda_get_arn
    api_gateway_name = var.api_gateway_name
    cloudfront_domain_name = module.cloud_front.cloudfront_domain_name
}

module "dynamodb" {
    source = "./modules/dynamodb"
    dynamodb_table_name = var.dynamodb_table_name
}

module "cloud_front" {
    source = "./modules/cloud_front"
    bucket_name = var.bucket_name
    origin_id = var.origin_id
    bucket_id = module.s3_site.bucket_id
    bucket_arn = module.s3_site.bucket_arn
    bucket_domain_name = module.s3_site.bucket_domain_name
}