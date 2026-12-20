variable "name" {
  description = "Name of the Virtual Network."
  type        = string
}

variable "location" {
  description = "Azure region where the Virtual Network will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "address_space" {
  description = "CIDR address space for the Virtual Network."
  type        = list(string)
}

variable "tags" {
  description = "Tags to apply to the Virtual Network."
  type        = map(string)
  default     = {}
}
