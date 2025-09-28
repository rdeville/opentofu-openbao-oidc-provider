output "client_id" {
  value       = vault_identity_oidc_client.this.client_id
  description = "String, the ID key of the client"
}
