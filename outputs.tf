output "api_url" {
  description = "HTTPS URL for the AgentRadar API."
  value       = "https://${azurerm_container_app.api.ingress[0].fqdn}"
}

output "api_fqdn" {
  description = "FQDN of the Container App ingress."
  value       = azurerm_container_app.api.ingress[0].fqdn
}

output "container_app_name" {
  description = "Name of the Container App."
  value       = azurerm_container_app.api.name
}

output "container_app_environment_id" {
  description = "ID of the Container Apps Environment."
  value       = azurerm_container_app_environment.this.id
}

output "postgres_fqdn" {
  description = "FQDN of the PostgreSQL Flexible Server."
  value       = azurerm_postgresql_flexible_server.this.fqdn
}

output "postgres_db_name" {
  description = "Name of the PostgreSQL database."
  value       = azurerm_postgresql_flexible_server_database.this.name
}

output "key_vault_uri" {
  description = "URI of the Key Vault."
  value       = azurerm_key_vault.this.vault_uri
}

output "db_password_secret_id" {
  description = "Key Vault secret ID for the database password."
  value       = azurerm_key_vault_secret.db_password.id
}

output "jwt_secret_id" {
  description = "Key Vault secret ID for the JWT signing key."
  value       = azurerm_key_vault_secret.jwt_secret.id
}

output "resource_group_name" {
  description = "Name of the Resource Group."
  value       = azurerm_resource_group.this.name
}

output "log_analytics_workspace_id" {
  description = "ID of the Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.this.id
}

output "managed_identity_client_id" {
  description = "Client ID of the User-Assigned Managed Identity."
  value       = azurerm_user_assigned_identity.api.client_id
}
