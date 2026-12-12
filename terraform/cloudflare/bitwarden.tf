resource "bitwarden-secrets_secret" "cloudflare_tunnel_token" {
  key        = "cloudflare-tunnel-token"
  value      = data.cloudflare_zero_trust_tunnel_cloudflared_token.this.token
  project_id = var.bitwarden_project_id
  note       = "Managed by the homelab repository under terraform/cloudflare."
}

# resource "bitwarden-secrets_secret" "service_token_client_id" {
#   for_each   = cloudflare_zero_trust_access_service_token.this
#   key        = "${each.key}-client-id"
#   value      = each.value.client_id
#   project_id = var.bitwarden_project_id
# }