The root module, allows to split terraform project into several modules, since it connects all modules together in one. 

!!!!!!! Instructions how to use the code: 

The user in their own AWS account needs to be assigned the AdministratorAccess and AmazonS3FullAccess permissions.
For the code to work you have to change in the file "terraform.tfvars" the value of "aws_account_id" to your account ID. 


1. Type in CLI: cd infra
2. terraform init
3. terraform apply 

To view the website, open the link provided in the CLI outputs under the variable 'cloudfront_domain_name'.