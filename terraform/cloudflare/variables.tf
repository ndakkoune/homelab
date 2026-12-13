variable "cloudflare_account_id" {
  type = string
}

variable "bitwarden_project_id" {
  type = string
}

variable "tunnel_name" {
  type = string
}

variable "access_apps" {
  type = map(object({
    hostname       = string
    service        = string
    service_token  = optional(string)
    allowed_emails = optional(list(string), [])
  }))
}

variable "service_tokens" {
  type = list(string)
}

variable "api_tokens" {
  type = map(object({
    permission_groups_ids = list(string)
  }))
}

variable "secret_note" {
  type = string
}
