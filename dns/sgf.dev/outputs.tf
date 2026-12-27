output "cloudflare_zone_id" {
  description = "Cloudflare zone ID for managed zone"
  value       = data.cloudflare_zone.this.id
}

output "public_edge_target" {
  description = "Shared edge target hostname for public platform CNAMEs"
  value       = var.public_edge_target
}
