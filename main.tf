terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-2"
}

resource "aws_instance" "git_demo" {
  ami           = "ami-01e91451091c0f65a"
  instance_type = "t3.micro"
  tags = {
    Name = "Git-Terraform-Demo"
  }
}
