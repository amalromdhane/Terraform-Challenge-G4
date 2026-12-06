terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-challenge-g4-state-cim-c"
    key          = "challenge-g4/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
    profile      = "terraform-lab"
  }
}

provider "aws" {
  profile = "terraform-lab"
  region  = "us-east-1"
}