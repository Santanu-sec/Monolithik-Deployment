variable "name" {
  description = "Name of the Network Interface."
  type        = string
}

variable "location" {
  description = "Azure region where the Network Interface will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "ip_configuration_name" {
  description = "Name of the primary IP configuration."
  type        = string
  default     = "internal"
}

variable "subnet_id" {
  description = "ID of the Subnet to attach the NIC to."
  type        = string
}

variable "private_ip_address_allocation" {
  description = "Private IP allocation method (Dynamic or Static)."
  type        = string
  default     = "Dynamic"
}

variable "public_ip_address_id" {
  description = "Optional ID of a Public IP address to associate with the NIC."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to the Network Interface."
  type        = map(string)
  default     = {}
}
