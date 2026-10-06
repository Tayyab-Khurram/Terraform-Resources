terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.66.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_s3_bucket" "hamari-bucket" {
  bucket = "sarkari-khazana"
}

resource "aws_s3_object" "hamara-webpage" {
  bucket       = aws_s3_bucket.hamari-bucket.bucket
  source       = "./index.html" # this is the local file in the directory
  content_type = "text/html"
  key          = "index.html" # this is the name of the file in the S3 bucket
}

resource "aws_s3_bucket_public_access_block" "hamari-policy" {
  bucket = aws_s3_bucket.hamari-bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_website_configuration" "website-config" {
  bucket = aws_s3_bucket.hamari-bucket.id
  index_document {
    suffix = "index.html"
  }
}

resource "aws_s3_bucket_policy" "public_read" {
  bucket = aws_s3_bucket.hamari-bucket.id

  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Sid" : "PublicReadGetObject",
        "Effect" : "Allow",
        "Principal" : "*",
        "Action" : "s3:GetObject",
        "Resource" : "arn:aws:s3:::sarkari-khazana/*"
      }
    ]
  })
}

output "website_url" {
  description = "The public URL of the static website"
  value       = aws_s3_bucket_website_configuration.website-config.website_endpoint
}
