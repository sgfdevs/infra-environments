provider "aws" {
  region = var.aws_region
}

provider "cloudflare" {}

data "cloudflare_zone" "this" {
  filter = {
    name = var.zone_name
  }
}
