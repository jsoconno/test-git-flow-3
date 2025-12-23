variable "resource_group_name" {
  type        = string
  description = "The name of the Azure resource group"
  default     = "rg-terraform-example"
}

variable "location" {
  type        = string
  description = "The Azure region where the resource group will be created"
  default     = "East US"
}

variable "tags" {
  type        = map(string)
  description = "A mapping of tags to assign to all resources"
  default = {
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}

variable "key_vault_name" {
  type        = string
  description = "The name of the Azure Key Vault"
  default     = "kv-terraform-example"

  validation {
    condition     = can(regex("^[a-zA-Z0-9-]{3,24}$", var.key_vault_name))
    error_message = "Key Vault name must be between 3 and 24 characters and contain only alphanumeric characters and hyphens."
  }
}

variable "key_vault_sku_name" {
  type        = string
  description = "The SKU name of the Key Vault"
  default     = "standard"

  validation {
    condition     = contains(["standard", "premium"], var.key_vault_sku_name)
    error_message = "Key Vault SKU name must be either 'standard' or 'premium'."
  }
}

variable "soft_delete_retention_days" {
  type        = number
  description = "The number of days that items should be retained for once soft-deleted"
  default     = 7

  validation {
    condition     = var.soft_delete_retention_days >= 7 && var.soft_delete_retention_days <= 90
    error_message = "Soft delete retention days must be between 7 and 90."
  }
}

variable "purge_protection_enabled" {
  type        = bool
  description = "Whether purge protection is enabled for this Key Vault"
  default     = false
}

variable "assign_current_user_permissions" {
  type        = bool
  description = "Whether to assign Key Vault Administrator role to the current user"
  default     = true
}