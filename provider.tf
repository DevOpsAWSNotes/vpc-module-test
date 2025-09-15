terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.9.0"
    }
  }
}

terraform {
  backend "s3" {
    bucket = "82s-remote-state-ng"
    key    = "vpc-test"  
    region = "us-east-1"
    dynamodb_table  = "daws-82s-state-locking"
  }
}
provider "aws" {
  # Configuration options
  region = "us-east-1"
}