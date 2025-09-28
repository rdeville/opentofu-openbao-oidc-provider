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

variable "keys" {
  type = map(object({
    algorithm        = optional(string, "RS256")
    rotation_period  = optional(number, 24 * 3600)
    verification_ttl = optional(number, 24 * 3600)
  }))
  description = <<-EOM
  Map of object to creates an Identity OIDC Named Key for OpenBao Identity
  secrets engine which is used by a role to sign identity tokens and assign
  client to use created keys.
  Object support following attributes:
  * `algorithm`: String, optional, signing algorithm to use. Signing algorithm
    to use. Allowed values are: RS256 (default), RS384, RS512, ES256, ES384,
    ES512, EdDSA.
  * `rotation_period`: Number, optional, how often to generate a new signing key
    in number of seconds
  * `verification_ttl`: Number, optional, controls how long the public portion
    of a signing key will be available for verification after being rotated in
    seconds.
  EOM

  default = {}
}

variable "roles" {
  type = map(object({
    key      = string
    template = optional(string, null)
    ttl      = optional(number, 24 * 3600)
  }))
  description = <<-EOM
  Map of Object to creates an Identity OIDC Role for OpenBao Identity secrets
  engine to issue identity tokens.
  Object support following attributes:
  * `key`: A configured named key, the key must already exist before tokens can
    be issued.
  * `template`: string, optional, the template string to use for generating
    tokens. This may be in string-ified JSON or base64 format.
    See the [documentation](https://openbao.org/docs/secrets/identity/) for the
  template format.
  * `ttl`: Number, optional, TTL of the tokens generated against the role in
    number of seconds.
  EOM

  default = {}
}
