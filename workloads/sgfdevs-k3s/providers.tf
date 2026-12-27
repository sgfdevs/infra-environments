provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = true
}

provider "aws" {
  region = var.aws_region
}

provider "b2" {}

provider "cloudflare" {
  alias = "sgfdevs"
}

provider "cloudflare" {
  alias     = "opensgf"
  api_token = var.cloudflare_opensgf_api_token
}
