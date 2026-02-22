locals {
  # Cloudflare Access OIDC callback/logout URLs for your Zero Trust team domain.
  cf_access_callback_url = "https://${var.cloudflare_team_name}.cloudflareaccess.com/cdn-cgi/access/callback"
  cf_access_logout_url   = "https://${var.cloudflare_team_name}.cloudflareaccess.com/cdn-cgi/access/logout"

  # Auth0 OIDC endpoints consumed by Cloudflare Access IdP integration.
  auth0_authorize_url = "https://${var.auth0_domain}/authorize"
  auth0_token_url     = "https://${var.auth0_domain}/oauth/token"
  auth0_jwks_url      = "https://${var.auth0_domain}/.well-known/jwks.json"
}

resource "auth0_client" "cloudflare_access_oidc" {
  name     = var.app_name
  app_type = "regular_web"

  oidc_conformant = true

  callbacks = [
    local.cf_access_callback_url
  ]

  allowed_logout_urls = concat(
    [local.cf_access_logout_url],
    var.session_logout_urls
  )
}

# Fetches/rotates client credentials for the Auth0 application so Cloudflare
# can authenticate against Auth0 as an OIDC client.
resource "auth0_client_credentials" "cloudflare_access_oidc" {
  client_id = auth0_client.cloudflare_access_oidc.client_id
}

resource "cloudflare_zero_trust_access_identity_provider" "auth0_oidc" {
  account_id = var.cloudflare_account_id
  name       = var.cloudflare_oidc_idp_name
  type       = "oidc"

  config = {
    client_id     = auth0_client.cloudflare_access_oidc.client_id
    client_secret = auth0_client_credentials.cloudflare_access_oidc.client_secret
    auth_url      = local.auth0_authorize_url
    token_url     = local.auth0_token_url
    certs_url     = local.auth0_jwks_url
    scopes        = var.cloudflare_oidc_scopes
    pkce_enabled  = var.cloudflare_oidc_pkce_enabled
  }
}
