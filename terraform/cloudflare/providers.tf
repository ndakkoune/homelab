# Required:
#   CLOUDFLARE_API_TOKEN
#   BW_ACCESS_TOKEN
#   BW_ORGANIZATION_ID     - d572a8f6-d91d-4c78-b40b-b35700eccbed
#   BW_API_URL             - https://vault.bitwarden.eu/api
#   BW_IDENTITY_API_URL    - https://vault.bitwarden.eu/identity

provider "cloudflare" {}

provider "bitwarden-secrets" {}
