variable "bucket_name" {
    type = string
    description= "Globally unique S3 bucket name"
}

variable "origin_id" {
  description = "Unique identifier for the CloudFront origin"
  type = string
}

variable "bucket_id" {}
variable "bucket_arn" {}
variable "bucket_domain_name" {}