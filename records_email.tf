resource "cloudflare_dns_record" "send_mx" {
  zone_id  = data.cloudflare_zone.zone.id
  name     = "send.ogadra.com"
  type     = "MX"
  content  = "feedback-smtp.us-east-1.amazonses.com"
  ttl      = 1
  priority = 10
}

resource "cloudflare_dns_record" "send_spf_txt" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "send.ogadra.com"
  type    = "TXT"
  content = "\"v=spf1 include:amazonses.com -all\""
  ttl     = 1
}

resource "cloudflare_dns_record" "dmarc_txt" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "_dmarc.ogadra.com"
  type    = "TXT"
  content = "\"v=DMARC1; p=reject;\""
  ttl     = 1
}

resource "cloudflare_dns_record" "apex_spf_txt" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "ogadra.com"
  type    = "TXT"
  content = "\"v=spf1 include:_spf.mx.cloudflare.net ~all\""
  ttl     = 1
}

resource "cloudflare_dns_record" "resend_domainkey_txt" {
  zone_id = data.cloudflare_zone.zone.id
  name    = "resend._domainkey.ogadra.com"
  type    = "TXT"
  content = "\"p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDS9t6Wh9Mh1WrmQn4omC3s+Rl607uQR+86mn22j0SgcxO3vxGRRyBQBdLo9TnuRAxy/ZGZpvF/Gs0X/jL3eNax/pBfZryhzOLUVtXTX4X5q0XNl48Blx0OWcbkowD55eo42HtV9U7MKP9j4s5hiGAnfA049R63Cf6LbdiyR+V3JQIDAQAB\""
  ttl     = 1
}
