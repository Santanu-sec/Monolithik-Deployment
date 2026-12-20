variable "name" {
  description = "Name of the Linux Virtual Machine."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "location" {
  description = "Azure region where the VM will be created."
  type        = string
}

variable "size" {
  description = "Azure VM size."
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Administrator username for SSH access."
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key for administrator login."
  type        = string
}

variable "network_interface_ids" {
  description = "List of Network Interface IDs attached to the VM."
  type        = list(string)
}

variable "os_disk_type" {
  description = "Storage account type for the OS disk."
  type        = string
  default     = "Standard_LRS"
}

variable "image_publisher" {
  description = "Source image publisher."
  type        = string
  default     = "Canonical"
}

variable "image_offer" {
  description = "Source image offer."
  type        = string
  default     = "0001-com-ubuntu-server-jammy"
}

variable "image_sku" {
  description = "Source image SKU."
  type        = string
  default     = "22_04-lts-gen2"
}

variable "image_version" {
  description = "Source image version."
  type        = string
  default     = "latest"
}

variable "environment" {
  description = "Deployment environment label (DEV, QA, PROD)."
  type        = string
}

variable "web_root" {
  description = "Nginx web root directory used for frontend deployment."
  type        = string
  default     = "/var/www/frontend"
}

variable "tags" {
  description = "Tags to apply to the VM."
  type        = map(string)
  default     = {}
}
