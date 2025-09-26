# Module to deploy OIDC keys
module "oidc_keys" {
  source         = "./modules/key"
  for_each       = local.keys
  namespace_path = var.namespace_path

  name             = each.key
  algorithm        = each.value.algorithm
  rotation_period  = each.value.rotation_period
  verification_ttl = each.value.verification_ttl
}
