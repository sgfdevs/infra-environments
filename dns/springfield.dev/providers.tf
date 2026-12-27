provider "cloudflare" {
  api_token = var.cloudflare_sgfdevs_api_token
}

data "cloudflare_zone" "this" {
  filter = {
    name = var.zone_name
  }
}
