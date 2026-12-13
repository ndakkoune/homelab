output "tunnel_id" {
  value = cloudflare_zero_trust_tunnel_cloudflared.this.id
}

output "service_token_client_ids" {
  value = { for name, token in cloudflare_zero_trust_access_service_token.this : name => token.client_id }
}

output "tunnel_token" {
  value     = data.cloudflare_zero_trust_tunnel_cloudflared_token.this.token
  sensitive = true
}

output "service_token_client_secrets" {
  value     = { for name, token in cloudflare_zero_trust_access_service_token.this : name => token.client_secret }
  sensitive = true
}

output "api_tokens" {
  value     = { for name, token in cloudflare_api_token.this : name => token.value }
  sensitive = true
}
