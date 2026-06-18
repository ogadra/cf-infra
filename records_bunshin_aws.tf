resource "cloudflare_dns_record" "bunshin_aws_cname" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "bunshin-aws.ogadra.com"
  type    = "CNAME"
  content = "e2gfwyd1vq5t8b.cloudfront.net"
  ttl     = 1
}

resource "cloudflare_dns_record" "bunshin_aws_acm_validation_cname" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "_15e0895a5621f97efda36e3c547bf809.bunshin-aws.ogadra.com"
  type    = "CNAME"
  content = "_c5f54edeb1f39b950e0cb2ff343f6bde.jkddzztszm.acm-validations.aws"
  ttl     = 1
}

resource "cloudflare_dns_record" "bunshin_aws_txt" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "_bunshin-aws.ogadra.com"
  type    = "TXT"
  content = "\"E2GFWYD1VQ5T8B.cloudfront.net\""
  ttl     = 1
}
