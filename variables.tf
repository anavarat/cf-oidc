variable "auth0_domain" {
  description = "Your Auth0 tenant domain, e.g. dev-abc123.us.auth0.com"
  type        = string
}

# Auth0 Management API credentials (from a Machine-to-Machine app authorized for the Management API)
variable "auth0_mgmt_client_id" {
  type        = string
  sensitive   = true
  description = "Auth0 Management API client_id"
}

variable "auth0_mgmt_client_secret" {
  type        = string
  sensitive   = true
  description = "Auth0 Management API client_secret"
}

variable "cloudflare_api_token" {
  description = "Cloudflare API token with Zero Trust Access write permissions on the target account"
  type        = string
  sensitive   = true
}

variable "cloudflare_account_id" {
  description = "Cloudflare account ID where Zero Trust is configured"
  type        = string
}

variable "cloudflare_team_name" {
  description = "Your Cloudflare Access team name (the subdomain of *.cloudflareaccess.com)"
  type        = string
}

variable "app_name" {
  description = "Auth0 application name"
  type        = string
}

variable "cloudflare_oidc_idp_name" {
  description = "Display name for the Cloudflare Zero Trust OIDC identity provider"
  type        = string
  default     = "Auth0 OIDC"
}

variable "cloudflare_oidc_scopes" {
  description = "OIDC scopes Cloudflare requests from Auth0"
  type        = list(string)
  default     = ["openid", "profile", "email"]
}

variable "cloudflare_oidc_pkce_enabled" {
  description = "Enable PKCE for the Cloudflare OIDC identity provider"
  type        = bool
  default     = false
}

variable "session_logout_urls" {
  description = "Optional additional allowed logout URLs"
  type        = list(string)
  default     = []
}
