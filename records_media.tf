resource "cloudflare_dns_record" "media_cname" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "media.ogadra.com"
  type    = "CNAME"
  content = "17bd3d63-dbca-43a1-aa1c-7b4c151eaa30.cfargotunnel.com"
  ttl     = 1
  proxied = true
}
