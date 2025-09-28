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
  description = "String to set the name of the OIDC client."
}

variable "key" {
  type        = string
  description = <<-EOM
  A configured named key, the key must already exist before tokens can be
  issued.
  EOM
}

variable "redirect_uris" {
  type        = set(string)
  description = <<-EOM
  Set of string, optional, redirection URI values used by the client. One of
  these values must exactly match the redirect_uri parameter value used in each
  authentication request.
  EOM

  default = []
}

variable "id_token_ttl" {
  type        = number
  description = <<-EOM
  String, optional, the time-to-live for ID tokens obtained by the client. The
  value should be less than the verification_ttl on the key.
  EOM

  default = 24 * 3600
}

variable "access_token_ttl" {
  type        = number
  description = <<-EOM
  String, optional, the time-to-live for access tokens
    obtained by the client.
  EOM

  default = 24 * 3600
}

variable "client_type" {
  type        = string
  description = <<-EOM
  String, optional, the client type based on its ability to maintain
  confidentiality of credentials. The following client types are supported:
  confidential, public. Defaults to confidential.
  EOM

  default = "confidential"
}

variable "member_group_ids" {
  type        = set(string)
  description = "A set of OpenBao group IDs assigned to this OIDC Identity"

  default = []
}
