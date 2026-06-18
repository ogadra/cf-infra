resource "cloudflare_dns_record" "slide_dev_wildcard_a" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "*.slide-dev.ogadra.com"
  type    = "A"
  content = "192.0.2.0"
  ttl     = 1
  proxied = true
}

resource "cloudflare_dns_record" "slide_wildcard_a" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "*.slide.ogadra.com"
  type    = "A"
  content = "192.0.2.0"
  ttl     = 1
  proxied = true
}
