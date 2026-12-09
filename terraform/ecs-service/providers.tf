terraform {
  required_version = "~> 1.9, <= 1.17.3" # Don't change this without consulting DBTP-3714 first

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6, <= 6.75.0" # Don't change this without consulting DBTP-3714 first
    }
  }
}
