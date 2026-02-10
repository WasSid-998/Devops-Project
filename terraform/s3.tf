resource "aws_s3_bucket" "dev_s3_proj" {
    bucket = var.website_bucket_name
  
}

resource "aws_s3_bucket_website_configuration" "bucket_config" {
  bucket = aws_s3_bucket.dev_s3_proj.id

  index_document {
    suffix = "index.html"
  }
}