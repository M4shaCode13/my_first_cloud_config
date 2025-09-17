
variable "bucket_name" {
    type = string
    description= "Globally unique S3 bucket name"
}

variable "api_base_url" {
  type  = string
  description = "API Gateway Base URL to inject into frontend JS"
}

variable "index_document" {
  type = string
  default = "index.html"
}

variable "error_document" {
  type  = string
  default = "error.html"
}

variable "logic_document" {
  type  = string
  default = "index.js"
}

variable "content_dir" {
  type = string
  default = "../frontend"
}

variable "mime_types" {
  type = map(string)
  default = {
    ".html" = "text/html"
    ".css" = "text/css"
    ".js" = "application/javascript"
    ".png" = "image/png"
    ".jpg" = "image/jpeg"
    ".svg" = "image/svg+xml"
  }
}