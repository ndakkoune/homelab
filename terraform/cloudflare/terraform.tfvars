cloudflare_account_id = "REPLACE_WITH_ACCOUNT_ID"
bitwarden_project_id  = "8b97febb-0e71-493c-b1e7-b3a5015813b2"
tunnel_name           = "homelab"

service_tokens = [
  "obsidian-livesync",
]

access_apps = {
  obsidian = {
    hostname      = "obsidian.ndakkoune.com"
    service       = "https://traefik.kube-system.svc.cluster.local:443" // TODO: update after installing traefik natively on its own namespace
    service_token = "obsidian-livesync"
  }
}
