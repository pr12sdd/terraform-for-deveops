terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.13.0"
    }
  }

  backend "s3"{
    bucket="gautam-bucket-123"
    key = "terraform.tfstate"
    region = "us-east-2"
    dynamodb_table="mydynamodb-table"
  }
}