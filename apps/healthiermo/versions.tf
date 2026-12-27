terraform {
  required_version = ">= 1.12"

  backend "s3" {}

  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "~> 5.13"
    }
    random = {
      source = "hashicorp/random"
    }
  }
}
