resource "aws_dynamodb_table" "submissions" {
  name = var.dynamodb_table_name
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "email"

  attribute {
    name = "email"
    type = "S"
  }

  tags = {
    Environment = "dev"
    Name = "ContactFormSubmissions"
  }
}
