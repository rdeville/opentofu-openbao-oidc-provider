# Module Specific variables
# -----------------------------------------------------------------------------
variable "namespace_path" {
  type        = string
  description = <<-EOM
  Namespace where to deploy the identity if not the namespace set in the
  provider.
  EOM

  default = null
}

variable "name" {
  type        = string
  description = <<-EOM
  String to set the name of the OIDC Application.
  Will be used for all OIDC Provider associated resources (key, role, etc).
  EOM
}

variable "issuer" {
  type        = string
  description = "The host for the issuer. Can be either host or host:port."

  default = null
}


variable "https_enabled" {
  type        = bool
  description = "String, set to true if the issuer endpoint uses HTTPS."

  default = null
}

variable "allowed_client_ids" {
  type        = set(string)
  description = <<-EOM
  Set of string, optional, the client IDs that are permitted to
  use the provider. If empty, no clients are allowed. If [*], all clients are
  allowed.
  EOM

  default = []
}

variable "scopes_supported" {
  type        = set(string)
  description = <<-EOM
  Set of string, optional, the scopes available for requesting on the provider.
  EOM

  default = []
}
