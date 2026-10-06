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

resource "aws_s3_object" "hamara-data" {
  bucket = aws_s3_bucket.hamari-bucket.bucket
  source = "./sample-data.md"
  key    = "hamara-sample-data.md"
}

