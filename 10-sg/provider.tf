terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.98.0"
    }
  }

  backend "s3" {
    bucket = "sr-backend-state-dev"
    key    = "roboshop-sg-key"
    # key    = "roboshop-dev-sg"
    region = "us-east-1"
    encrypt      = true  
    use_lockfile = true 
  }
  }


provider "aws" {
  # Configuration options
  region = "us-east-1"
}