resource "cloudflare_zero_trust_access_service_token" "this" {
  for_each = toset(var.service_tokens)

  account_id = var.cloudflare_account_id
  name       = each.key
}
