variable "subscription_id" {
  description = "Azure Subscription ID. Leave null to read from ARM_SUBSCRIPTION_ID environment variable."
  type        = string
  default     = null
}

variable "project_name" {
  description = "Project prefix used in resource names."
  type        = string
}

variable "environment" {
  description = "Environment name (DEV, QA, PROD)."
  type        = string
}

variable "location" {
  description = "Azure region for all resources in this environment."
  type        = string
}

variable "vnet_address_space" {
  description = "CIDR address space for the Virtual Network."
  type        = list(string)
}

variable "subnet_address_prefixes" {
  description = "CIDR address prefixes for the frontend Subnet."
  type        = list(string)
}

variable "allowed_ssh_source" {
  description = "Source IP/CIDR allowed to access port 22 (SSH). Restrict to your IP or CI/CD runner in production."
  type        = string
  default     = "*"
}

variable "admin_username" {
  description = "Admin SSH username for the Linux VMs."
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key for VM authentication. Supply via TF_VAR_ssh_public_key or secrets.tfvars."
  type        = string
  sensitive   = true
}

variable "web_root" {
  description = "Nginx web root directory where the frontend is deployed."
  type        = string
  default     = "/var/www/frontend"
}

variable "vms" {
  description = "Map of VM definitions to deploy in this environment. Add entries to scale beyond 1 VM per environment."
  type = map(object({
    size         = optional(string, "Standard_B1s")
    os_disk_type = optional(string, "Standard_LRS")
  }))
}

variable "tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
  default     = {}
}
