
#creating the bucket (enabling website hosting)

resource "aws_s3_bucket" "static_site" {
    bucket = var.bucket_name
    force_destroy = true 
    tags = {
        Name = "Simple Website Hosting"
    }
    
}

resource "aws_s3_bucket_website_configuration" "static_site" {
  bucket = aws_s3_bucket.static_site.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

#Disabling default public access settings

resource "aws_s3_bucket_public_access_block" "disable_block_public_access" {

    bucket = aws_s3_bucket.static_site.id

    block_public_acls = false
    block_public_policy = false
    ignore_public_acls = false
    restrict_public_buckets = false
}

#Configuring public-read policy 

resource "aws_s3_bucket_policy" "public_read" {
  bucket = aws_s3_bucket.static_site.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Sid = "PublicReadGetObject",
        Effect = "Allow",
        Principal = "*",
        Action = "s3:GetObject",
        Resource = "${aws_s3_bucket.static_site.arn}/*"
      }
    ]
  })
}


#Uploading files to the bucket

resource "aws_s3_object" "site_files" {
  for_each = fileset(var.content_dir, "**")

  bucket = aws_s3_bucket.static_site.id
  key = each.value
  source = "${var.content_dir}/${each.value}"
  etag = filemd5("${var.content_dir}/${each.value}")
  content_type = lookup(var.mime_types, regex("\\.[^.]+$", each.value), "text/plain")
  force_destroy = true
}

resource "aws_s3_object" "logic_file" {
  bucket = aws_s3_bucket.static_site.id
  key = "index.js"

  content = replace(file("${var.content_dir}/logic/${var.logic_document}"), "__API_BASE_URL__", var.api_base_url)
  etag = md5(replace(file("${var.content_dir}/logic/${var.logic_document}"), "__API_BASE_URL__", var.api_base_url))
  content_type = lookup(var.mime_types, ".js", "application/javascript")
  force_destroy = true
}
