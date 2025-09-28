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

variable "key" {
  type        = string
  description = <<-EOM
  A configured named key, the key must already exist before tokens can be
  issued.
  EOM
}

variable "template" {
  type        = string
  description = <<-EOM
  The template string to use for generating tokens. This may be in string-ified
  JSON or base64 format. See the documentation for the template format.
  EOM

  default = "{}"
}

variable "ttl" {
  type        = string
  description = <<-EOM
  TTL of the tokens generated against the role in number of seconds.
  EOM

  default = 24 * 3600
}
