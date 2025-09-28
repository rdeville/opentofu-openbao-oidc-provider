# Manage OIDC key
resource "vault_identity_oidc_key" "this" {
  namespace = var.namespace_path

  name             = var.name
  algorithm        = var.algorithm
  rotation_period  = var.rotation_period
  verification_ttl = var.verification_ttl

  # Allowed clients IDs are set to null since association between keys and
  # clients will be done with resource 'vault_identity_oidc_key_allowed_client_id'
  allowed_client_ids = null
}
