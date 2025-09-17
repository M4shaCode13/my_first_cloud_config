
output "website_url" {
  description = "The URL of the S3 static website"
  value = aws_s3_bucket_website_configuration.static_site.website_endpoint
}

output "bucket_id" {
  value = aws_s3_bucket.static_site.id
}

output "bucket_arn" {
  value = aws_s3_bucket.static_site.arn
}

output "bucket_domain_name" {
  value = aws_s3_bucket.static_site.bucket_regional_domain_name
}