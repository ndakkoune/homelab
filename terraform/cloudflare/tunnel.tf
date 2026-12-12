resource "cloudflare_zero_trust_tunnel_cloudflared" "this" {
  account_id = var.cloudflare_account_id
  name       = var.tunnel_name
  config_src = "cloudflare"
}

data "cloudflare_zero_trust_tunnel_cloudflared_token" "this" {
  account_id = var.cloudflare_account_id
  tunnel_id  = cloudflare_zero_trust_tunnel_cloudflared.this.id
}

resource "cloudflare_zero_trust_tunnel_cloudflared_config" "this" {
  account_id = var.cloudflare_account_id
  tunnel_id  = cloudflare_zero_trust_tunnel_cloudflared.this.id

  config = {
    ingress = concat(
      [for name, app in var.access_apps : {
        hostname = app.hostname
        service  = app.service
        origin_request = {
          no_tls_verify = true // TODO: disable once cert-manager provides certificate to traefik for the *.ndakkoune.com domain
        }
      }],
      [{
        service = "http_status:404"
      }]
    )
  }
}
