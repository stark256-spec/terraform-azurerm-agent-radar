# terraform-azurerm-agent-radar

One-click deployment of [AgentRadar](https://github.com/stark256-spec/agent-radar) — open-source, vendor-neutral observability for enterprise AI agent fleets — on Azure using Container Apps, Azure Database for PostgreSQL Flexible Server, and Key Vault.

## Architecture

```
Internet
   │
   ▼
[Container Apps Ingress] ──► [Container App: API]
                                      │
                              [Azure DB for PostgreSQL]
                                      │
                              [Key Vault: secrets]
                              (JWT key, DB password)
                                      │
                            [Managed Identity: access]
```

Everything runs inside a **VNet**. PostgreSQL is private (delegated subnet). Container Apps has a public ingress endpoint with TLS managed by Azure automatically.

## Usage

```hcl
module "agent_radar" {
  source  = "stark256-spec/agent-radar/azurerm"
  version = "~> 1.0"

  name                = "agent-radar"
  location            = "eastus"
  resource_group_name = "rg-agent-radar"
}

output "api_url" { value = module.agent_radar.api_url }
```

Then browse to `https://<api_url>/docs` for the OpenAPI UI. Azure Container Apps provisions TLS automatically — no certificate management required.

## Scaling

```hcl
module "agent_radar" {
  source       = "stark256-spec/agent-radar/azurerm"
  min_replicas = 1
  max_replicas = 10
}
```

## Larger database

```hcl
module "agent_radar" {
  source       = "stark256-spec/agent-radar/azurerm"
  postgres_sku = "GP_Standard_D4s_v3"
  postgres_storage_mb = 131072  # 128 GiB
  postgres_backup_retention_days = 35
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5 |
| azurerm | >= 3.90 |

## Inputs

| Name | Description | Default |
|------|-------------|---------|
| `name` | Resource name prefix | `"agent-radar"` |
| `location` | Azure region | `"eastus"` |
| `resource_group_name` | Resource Group name | `"rg-agent-radar"` |
| `image` | Docker image | `"ghcr.io/stark256-spec/agent-radar:latest"` |
| `container_cpu` | vCPU allocation | `0.5` |
| `container_memory` | Memory allocation | `"1Gi"` |
| `min_replicas` | Minimum replicas | `1` |
| `max_replicas` | Maximum replicas | `3` |
| `postgres_sku` | PostgreSQL SKU | `"B_Standard_B1ms"` |
| `postgres_version` | PostgreSQL version | `"16"` |

## Outputs

| Name | Description |
|------|-------------|
| `api_url` | AgentRadar API HTTPS URL |
| `api_fqdn` | Container App FQDN |
| `postgres_fqdn` | PostgreSQL server FQDN |
| `key_vault_uri` | Key Vault URI |
| `db_password_secret_id` | Key Vault secret ID for DB password |
| `jwt_secret_id` | Key Vault secret ID for JWT key |
| `managed_identity_client_id` | Managed Identity client ID |

## License

Apache 2.0
