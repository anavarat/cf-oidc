output "auth0_client_id" {
  value       = auth0_client.cloudflare_access_oidc.client_id
  description = "Use this as App ID in Cloudflare OIDC settings"
}

output "cf_access_callback_url" {
  value       = local.cf_access_callback_url
  description = "Put this into Auth0 Allowed Callback URLs (already configured by TF)"
}

output "cloudflare_identity_provider_id" {
  value       = cloudflare_zero_trust_access_identity_provider.auth0_oidc.id
  description = "Cloudflare Zero Trust identity provider ID"
}

output "cloudflare_identity_provider_redirect_url" {
  value       = cloudflare_zero_trust_access_identity_provider.auth0_oidc.config.redirect_url
  description = "Cloudflare-generated redirect URL for the IdP"
}
