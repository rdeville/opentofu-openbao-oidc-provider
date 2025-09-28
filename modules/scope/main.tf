resource "vault_identity_oidc_scope" "this" {
  namespace = var.namespace_path

  name        = var.name
  description = var.description
  template    = var.template
}
