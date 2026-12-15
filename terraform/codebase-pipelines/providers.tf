terraform {
  required_version = "~> 1.9, <= 1.17.3" # Consult DBTP-3714 before changing this

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6, <= 6.75.0" # Consult DBTP-3714 before changing this
    }
  }
}
