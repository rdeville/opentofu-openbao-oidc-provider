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

variable "description" {
  type        = string
  description = "String, a description of the scope."

  default = ""
}

variable "template" {
  type        = string
  description = <<-EOM
  String, optional, The template string for the scope. This may be provided as
  escaped JSON or base64 encoded JSON.
  EOM

  default  = "{}"
  nullable = false
}
