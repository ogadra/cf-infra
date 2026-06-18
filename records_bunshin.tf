resource "cloudflare_dns_record" "bunshin_cname" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "bunshin.ogadra.com"
  type    = "CNAME"
  content = "dp6ucjgzzhi54.cloudfront.net"
  ttl     = 1
}

resource "cloudflare_dns_record" "bunshin_acm_validation_cname" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "_0d8d818552a1141a19f71eacc7940c84.bunshin.ogadra.com"
  type    = "CNAME"
  content = "_60c56332da94b3f42b23e99563d90ed0.jkddzztszm.acm-validations.aws"
  ttl     = 1
  comment = "ogadra / bunshin.ogadra.com"
}
