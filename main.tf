# Module to deploy OIDC keys
module "oidc_keys" {
  source         = "./modules/key"
  for_each       = local.keys
  namespace_path = var.namespace_path

  name             = each.key
  algorithm        = try(each.value.algorithm, null)
  rotation_period  = try(each.value.rotation_period, null)
  verification_ttl = try(each.value.verification_ttl, null)
}

# Module to deploy OIDC Roles
module "oidc_roles" {
  source         = "./modules/role"
  for_each       = local.roles
  namespace_path = var.namespace_path

  name     = each.key
  key      = module.oidc_keys[each.value.key].name
  template = each.value.template
  ttl      = each.value.ttl
}

# Module do deploy OIDC Clients
module "oidc_clients" {
  source         = "./modules/client"
  for_each       = local.clients
  namespace_path = var.namespace_path

  name             = each.key
  redirect_uris    = each.value.redirect_uris
  access_token_ttl = each.value.access_token_ttl
  id_token_ttl     = each.value.id_token_ttl
  member_group_ids = each.value.member_group_ids
  key              = module.oidc_keys[each.value.key].name
}

# Module to deploy OIDC Scopes
module "oidc_scopes" {
  source         = "./modules/scope"
  for_each       = local.scopes
  namespace_path = var.namespace_path

  name        = each.key
  description = try(each.value.description, null)
  template    = try(each.value.template, null)
}

# Module that setup a single OIDC provider from previously deployed resources
module "oidc_provider" {
  source         = "./modules/provider"
  namespace_path = var.namespace_path

  name          = var.name
  issuer        = var.issuer
  https_enabled = var.https_enabled
  allowed_client_ids = [for client in module.oidc_clients :
    client.client_id
  ]
  scopes_supported = [
    for scope in module.oidc_scopes : scope.name
  ]
}
