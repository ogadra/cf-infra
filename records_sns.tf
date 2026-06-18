resource "cloudflare_dns_record" "sns_cname" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "sns.ogadra.com"
  type    = "CNAME"
  content = "68451ccb-90bd-4f46-ad79-ed245c8bcff3.cfargotunnel.com"
  ttl     = 1
  proxied = true
}
