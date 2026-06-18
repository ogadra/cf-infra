resource "cloudflare_dns_record" "portfolio_apex_cname" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "ogadra.com"
  type    = "CNAME"
  content = "portfolio-dwd.pages.dev"
  ttl     = 1
  proxied = true
}
