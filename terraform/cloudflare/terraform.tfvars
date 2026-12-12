cloudflare_account_id = "4e8dba2c5b434d439691e1c541421418"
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
