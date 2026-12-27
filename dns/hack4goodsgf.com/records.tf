locals {
  records = {
    apex = {
      name    = "@"
      type    = "CNAME"
      content = local.k3s_tunnel_target
      proxied = true
      ttl     = 1
    }
    score = {
      name    = "score"
      type    = "CNAME"
      content = "h4g1.logic40.net"
      proxied = false
      ttl     = 1
    }
    staging = {
      name    = "staging"
      type    = "CNAME"
      content = var.public_edge_target
      proxied = false
      ttl     = 300
    }
    www = {
      name    = "www"
      type    = "CNAME"
      content = local.k3s_tunnel_target
      proxied = true
      ttl     = 1
    }
  }
}

resource "cloudflare_dns_record" "core" {
  for_each = local.records

  zone_id  = data.cloudflare_zone.this.id
  name     = each.value.name
  type     = each.value.type
  content  = each.value.content
  priority = try(each.value.priority, null)
  comment  = var.comment
  proxied  = each.value.proxied
  ttl      = each.value.ttl
}
