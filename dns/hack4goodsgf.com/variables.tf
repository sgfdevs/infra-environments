variable "cloudflare_sgfdevs_api_token" {
  description = "Cloudflare API token with DNS edit and Tunnel read permissions"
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

variable "public_edge_target" {
  description = "Shared edge target hostname for public platform CNAMEs"
  type        = string
}

variable "k3s_tunnel_name" {
  type = string
}

variable "mxroute" {
  type = object({
    primary   = string
    secondary = string
  })
}
