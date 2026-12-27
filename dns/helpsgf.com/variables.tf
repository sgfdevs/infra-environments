variable "cloudflare_sgfdevs_api_token" {
  description = "Cloudflare API token with DNS edit permissions for this zone"
  type        = string
  sensitive   = true
  ephemeral   = true
}

variable "zone_name" {
  type = string
}

variable "comment" {
  description = "Comment applied to managed DNS records"
  type        = string
}
