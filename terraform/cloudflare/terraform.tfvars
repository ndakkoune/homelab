cloudflare_account_id = "4e8dba2c5b434d439691e1c541421418"
bitwarden_project_id  = "8b97febb-0e71-493c-b1e7-b3a5015813b2"
tunnel_name           = "homelab"
secret_note           = "Managed by the homelab repository under terraform/cloudflare."

service_tokens = [
  "obsidian-livesync",
]

access_apps = {
  obsidian = {
    hostname      = "obsidian.ndakkoune.com"
    service       = "https://traefik.traefik.svc.cluster.local:443"
    service_token = "obsidian-livesync"
  }
  podinfo = {
    hostname      = "podinfo.ndakkoune.com"
    service       = "https://traefik.traefik.svc.cluster.local:443"
    allowed_emails = ["podinfo@ndakkoune.com"]
  }
}

api_tokens = {
  cert-manager = {
    permission_groups_ids = [
      "c8fed203ed3043cba015a93ad1616f1f",
      "4755a26eedb94da69e1066d98aa820be",
    ]
  }
  external-dns = {
    permission_groups_ids = [
      "c8fed203ed3043cba015a93ad1616f1f",
      "4755a26eedb94da69e1066d98aa820be",
    ]
  }
}
