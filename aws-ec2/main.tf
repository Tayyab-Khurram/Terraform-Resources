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

resource "aws_instance" "Mera-Server" {
  ami           = "ami-07ba4be829b9bf20a"
  instance_type = "t3.micro"
  tags = {
    Name = "Mera-Server"
  }
}
