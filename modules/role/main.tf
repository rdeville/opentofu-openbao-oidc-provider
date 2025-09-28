# Manage OIDC role
resource "vault_identity_oidc_role" "this" {
  namespace = var.namespace_path

  name     = var.name
  key      = var.key
  ttl      = var.ttl
  template = var.template
}

# Manage attachment between an OIDC Key and an OIDC role
resource "vault_identity_oidc_key_allowed_client_id" "role" {
  namespace = var.namespace_path

  key_name          = var.key
  allowed_client_id = vault_identity_oidc_role.this.client_id
}
