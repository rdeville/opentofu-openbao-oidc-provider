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
  description = "String, the name of the OIDC key."
}

variable "algorithm" {
  type        = string
  description = <<-EOM
  String, optional, signing algorithm to use. Signing algorithm to use. Allowed
  values are: RS256 (default), RS384, RS512, ES256, ES384, ES512, EdDSA.
  EOM

  default = "RS256"
}

variable "rotation_period" {
  type        = number
  description = <<-EOM
  Number, optional, how often to generate a new signing key in number of seconds
  EOM

  default = 24 * 3600
}

variable "verification_ttl" {
  type        = number
  description = <<-EOM
  Number, optional, controls how long the public portion of a signing key will
  be available for verification after being rotated in seconds.
  EOM

  default = 24 * 3600
}
