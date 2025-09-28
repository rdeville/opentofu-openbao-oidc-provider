# Manage assignment name with a identity group
resource "vault_identity_oidc_assignment" "this" {
  namespace = var.namespace_path

  name      = var.name
  group_ids = var.member_group_ids
}

# Manage OIDC client
resource "vault_identity_oidc_client" "this" {
  namespace = var.namespace_path

  name             = var.name
  redirect_uris    = var.redirect_uris
  access_token_ttl = var.access_token_ttl
  id_token_ttl     = var.id_token_ttl
  client_type      = var.client_type
  key              = var.key
  assignments = [
    vault_identity_oidc_assignment.this.name
  ]
}
