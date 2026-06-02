# ── Core ─────────────────────────────────────────────────────────────────────

variable "name" {
  description = "Base name prefix applied to every resource."
  type        = string
  default     = "agent-radar"
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Name of the Resource Group to create."
  type        = string
  default     = "rg-agent-radar"
}

variable "tags" {
  description = "Additional tags to apply to all resources."
  type        = map(string)
  default     = {}
}

# ── Networking ────────────────────────────────────────────────────────────────

variable "vnet_address_space" {
  description = "Address space for the Virtual Network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "container_apps_subnet_cidr" {
  description = "CIDR for the Container Apps delegated subnet (min /27)."
  type        = string
  default     = "10.0.0.0/23"
}

variable "postgres_subnet_cidr" {
  description = "CIDR for the PostgreSQL delegated subnet."
  type        = string
  default     = "10.0.2.0/24"
}

# ── Container ─────────────────────────────────────────────────────────────────

variable "image" {
  description = "Docker image for the agent-radar API."
  type        = string
  default     = "ghcr.io/stark256-spec/agent-radar:latest"
}

variable "container_cpu" {
  description = "Container App CPU allocation (0.25 | 0.5 | 0.75 | 1.0 | 1.25 | 1.5 | 1.75 | 2.0)."
  type        = number
  default     = 0.5
}

variable "container_memory" {
  description = "Container App memory allocation (e.g. '1Gi', '2Gi')."
  type        = string
  default     = "1Gi"
}

variable "min_replicas" {
  description = "Minimum number of Container App replicas."
  type        = number
  default     = 1
}

variable "max_replicas" {
  description = "Maximum number of Container App replicas."
  type        = number
  default     = 3
}

variable "cors_origins" {
  description = "Comma-separated allowed CORS origins."
  type        = string
  default     = "*"
}

# ── Database ──────────────────────────────────────────────────────────────────

variable "postgres_sku" {
  description = "SKU for Azure Database for PostgreSQL Flexible Server."
  type        = string
  default     = "B_Standard_B1ms"
}

variable "postgres_version" {
  description = "PostgreSQL engine version."
  type        = string
  default     = "16"
}

variable "postgres_storage_mb" {
  description = "Storage in MiB for the PostgreSQL server."
  type        = number
  default     = 32768
}

variable "postgres_db_name" {
  description = "PostgreSQL database name."
  type        = string
  default     = "radar"
}

variable "postgres_admin_login" {
  description = "PostgreSQL administrator login."
  type        = string
  default     = "radaradmin"
}

variable "postgres_backup_retention_days" {
  description = "Backup retention days for PostgreSQL."
  type        = number
  default     = 7
}
