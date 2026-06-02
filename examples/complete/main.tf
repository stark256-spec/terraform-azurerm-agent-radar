provider "azurerm" {
  features {}
}

module "agent_radar" {
  source  = "stark256-spec/agent-radar/azurerm"
  version = "~> 1.0"

  name                = "agent-radar-prod"
  location            = "eastus"
  resource_group_name = "rg-agent-radar-prod"

  # Container
  image            = "ghcr.io/stark256-spec/agent-radar:latest"
  container_cpu    = 1.0
  container_memory = "2Gi"
  min_replicas     = 1
  max_replicas     = 5

  # Database
  postgres_sku                   = "GP_Standard_D2s_v3"
  postgres_backup_retention_days = 14

  tags = {
    environment = "production"
    team        = "platform"
  }
}

output "api_url" { value = module.agent_radar.api_url }
output "postgres_fqdn" { value = module.agent_radar.postgres_fqdn }
output "key_vault_uri" { value = module.agent_radar.key_vault_uri }
