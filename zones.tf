data "cloudflare_zone" "zone" {
  filter = {
    account = {
      id = var.account_id
    }
    name = "ogadra.com"
  }
}
