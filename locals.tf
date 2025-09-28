locals {
  normalized_roles_keys = merge([for _, roleval in var.roles :
    contains(keys(var.keys), roleval.key) ? {
      "${var.name}-${roleval.key}" = var.keys[roleval.key]
      } : {
      "${var.name}-${roleval.key}" = {}
    }
  ]...)

  # Normalize explicitly declared key name
  normalized_keys = merge([
    for keyname, keyval in var.keys : {
      "${var.name}-${keyname}" = keyval,
    }
  ]...)

  # Merge all declared normalized key name with
  keys = merge([
    local.normalized_keys,
    local.normalized_roles_keys,
  ]...)

  # Make roles use normalized key names
  roles = { for rolekey, roleval in var.roles :
    "${var.name}-${rolekey}" => merge([
      roleval,
      {
        key = "${var.name}-${roleval.key}"
      }
    ]...)
  }
}
