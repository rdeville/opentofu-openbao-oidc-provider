resource "vault_identity_oidc_provider" "this" {
  namespace = var.namespace_path

  name               = var.name
  issuer_host        = var.issuer
  https_enabled      = var.https_enabled
  allowed_client_ids = var.allowed_client_ids
  scopes_supported   = var.scopes_supported
}
