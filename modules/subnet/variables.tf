variable "name" {
  description = "Name of the Subnet."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the parent Virtual Network."
  type        = string
}

variable "address_prefixes" {
  description = "CIDR address prefixes for the Subnet."
  type        = list(string)
}
