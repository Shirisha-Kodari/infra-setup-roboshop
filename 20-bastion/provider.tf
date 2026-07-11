terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "5.98.0"
    }
  }

  backend "s3" {
    # bucket = "sr-devops-state-dev1"
    # key    = "roboshop-dev-bastion"
    bucket = "sr-backend-state-dev"
    key = "roboshop-bastion-key"
    region = "us-east-1"
    encrypt      = true  
    use_lockfile = true 
  }
  }


provider "aws" {
  # Configuration options
  region = "us-east-1"
}