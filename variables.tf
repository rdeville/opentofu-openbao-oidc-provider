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

variable "keys" {
  type = map(object({
    algorithm        = optional(string, "RS256")
    rotation_period  = optional(number, 24 * 3600)
    verification_ttl = optional(number, 24 * 3600)
  }))
  description = <<-EOM
  Map of object to creates an Identity OIDC Named Key for OpenBao Identity
  secrets engine which is used by a role to sign identity tokens and assign
  client to use created keys. The name of the keys will be prefixed with the
  provider name.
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
  engine to issue identity tokens. The name of the roles will be prefixed by the
  provider name.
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

variable "clients" {
  type = map(object({
    redirect_uris    = optional(set(string), [])
    id_token_ttl     = optional(number, 3600)
    access_token_ttl = optional(number, 2 * 3600)
    client_type      = optional(string, "confidential")
    member_group_ids = optional(set(string), [])
    key              = string
  }))

  description = <<-EOM
  Map of object to manages OIDC Clients in a OpenBao server. The key is the name
  of the client, prefixed with the OIDC provider name.
  Object support following attributes:
  * `redirect_uris`: Set of string, optional, redirection URI values used by the
    client. One of these values must exactly match the redirect_uri parameter
    value used in each authentication request.
  * `id_token_ttl`: String, optional, the time-to-live for ID tokens obtained by
    the client. The value should be less than the verification_ttl on the key.
  * `access_token_ttl`: String, optional, the time-to-live for access tokens
    obtained by the client.
  * `client_type`: String, optional, the client type based on its ability to
    maintain confidentiality of credentials. The following client types are
    supported: confidential, public. Defaults to confidential.
  * `allowed_group_ids`: A set of OpenBao group IDs assigned to this OIDC
    Identity
  EOM

  default = {}
}

variable "scopes" {
  type = map(object({
    description = string
    template    = optional(string, "{}")
  }))

  description = <<-EOM
  Map of object to manages OIDC Scopes in a OpenBao server. The key is the name
  of the scope to assign to the scope. The name of the scopes will be prefixed
  with the OIDC provider name.
  Object support following attributes:
  * `description`: String, a description of the scope.
  * `template`: String, optional, The template string for the scope. This may be
    provided as escaped JSON or base64 encoded JSON.
  EOM

  default = {}
}
