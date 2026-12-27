locals {
  records = {
    legacy_2020 = {
      name    = "2020"
      type    = "CNAME"
      content = "2020-methodconf.netlify.app"
      proxied = false
      ttl     = 1
    }
    cms = {
      name    = "cms"
      type    = "CNAME"
      content = local.k3s_tunnel_target
      proxied = true
      ttl     = 1
    }
    cms_staging = {
      name    = "cms-staging"
      type    = "CNAME"
      content = local.k3s_tunnel_target
      proxied = true
      ttl     = 1
    }
    media = {
      name    = "media"
      type    = "CNAME"
      content = local.k3s_tunnel_target
      proxied = true
      ttl     = 1
    }
    media_staging = {
      name    = "media-staging"
      type    = "CNAME"
      content = local.k3s_tunnel_target
      proxied = true
      ttl     = 1
    }
    links = {
      name    = "links"
      type    = "CNAME"
      content = local.k3s_tunnel_target
      proxied = true
      ttl     = 1
    }
    apex = {
      name    = "@"
      type    = "CNAME"
      content = local.k3s_tunnel_target
      proxied = true
      ttl     = 1
    }
    staging = {
      name    = "staging"
      type    = "CNAME"
      content = local.k3s_tunnel_target
      proxied = true
      ttl     = 1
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
