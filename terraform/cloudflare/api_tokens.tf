resource "cloudflare_api_token" "this" {
  for_each =  var.api_tokens

  name = each.key
  policies = [{
    effect = "allow"
    permission_groups = [for id in each.value.permission_groups_ids: { id = id }]
    resources = jsonencode({
      "com.cloudflare.api.account.zone.492734e9d90e232ededae346dd3f756c" = "*"
    })
  }]
}
