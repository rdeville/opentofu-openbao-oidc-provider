locals {
  # Normalize key name
  keys = merge([
    for keyname, keyval in var.keys : {
      "${var.name}-${keyname}" = keyval,
    }
  ]...)
}
