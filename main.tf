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
