resource "cloudflare_zero_trust_access_application" "this" {
  for_each = var.access_apps

  account_id = var.cloudflare_account_id
  name       = each.key
  domain     = each.value.hostname
  type       = "self_hosted"

  policies = each.value.service_token != null ? [{
    name     = each.value.service_token
    decision = "non_identity"
    include = [{
      service_token = {
        token_id = cloudflare_zero_trust_access_service_token.this[each.value.service_token].id
      }
    }]
    }] : [{
    name     = each.key
    decision = "allow"
    include = [for email in each.value.allowed_emails : {
      email = { email = email }
    }]
  }]
}
