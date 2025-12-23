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
  description = "A mapping of tags to assign to the resource group"
  default = {
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}