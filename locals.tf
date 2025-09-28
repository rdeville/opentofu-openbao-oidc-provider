locals {
  normalized_roles_keys = merge([for _, roleval in var.roles :
    contains(keys(var.keys), roleval.key) ? {
      "${var.name}-${roleval.key}" = var.keys[roleval.key]
      } : {
      "${var.name}-${roleval.key}" = {}
    }
  ]...)

  # Generate list of keys if referenced in clients and normalize scopes names
  # based on provider name
  normalized_clients_keys = merge([for _, clientval in var.clients :
    contains(keys(var.keys), clientval.key) ? {
      "${var.name}-${clientval.key}" = var.keys[clientval.key]
      } : {
      "${var.name}-${clientval.key}" = {}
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
    local.normalized_roles_keys,
    local.normalized_clients_keys,
    local.normalized_keys,
  ]...)

  # Make roles use normalized key names and normalize role name.
  roles = { for rolekey, roleval in var.roles :
    "${var.name}-${rolekey}" => merge([
      roleval,
      {
        key = "${var.name}-${roleval.key}"
      }
    ]...)
  }

  # Make clients use normalized key names and normalize client name.
  clients = { for clientkey, clientval in var.clients :
    "${var.name}-${clientkey}" => merge([
      clientval,
      {
        key = "${var.name}-${clientval.key}"
      }
    ]...)
  }

  # Make normalize scope name.
  scopes = { for scopekey, scopeval in var.scopes :
    "${var.name}-${scopekey}" => scopeval
  }
}
