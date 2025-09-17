aws_account_id = "626556194700" #real/existing account ID. 
aws_region = "eu-central-1" 

bucket_name = "myappform-bucket-131411" #must be globally unique
origin_id = "S3OriginMyAppContactForm1" #needs to be unique inside the CloudFront distribution

# IAM Role for Lambda execution
lambda_exec_role_name = "myappform-lambda-exec-role"

# IAM Policy for DynamoDB access
lambda_dynamo_policy_name = "myappform-lambda-dynamo-policy"

# Lambda function names
contact_lambda_name = "myappform-contact-lambda"
get_lambda_name  = "myappform-get-lambda"

# Runtime 
lambda_runtime = "python3.12"

# DynamoDB table name (must be unique per AWS account + region)
dynamodb_table_name = "MyAppContactsForm"

# API Gateway name
api_gateway_name = "MyAppContactAPI"

