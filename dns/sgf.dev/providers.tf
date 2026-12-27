variable "aws_profile" {
  type    = string
  default = null
}

provider "aws" {
  profile = var.aws_profile
  region  = var.aws_region
}

provider "cloudflare" {
  api_token = var.cloudflare_sgfdevs_api_token
}

data "cloudflare_zone" "this" {
  filter = {
    name = var.zone_name
  }
}
