terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_availability_zones" "dispo" {
  state = "available"
}

output "zones" {
  value = data.aws_availability_zones.dispo.names
}