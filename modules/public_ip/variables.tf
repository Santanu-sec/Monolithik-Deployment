variable "name" {
  description = "Name of the Public IP address."
  type        = string
}

variable "location" {
  description = "Azure region where the Public IP will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "allocation_method" {
  description = "Allocation method for the Public IP (must be Static for Standard SKU)."
  type        = string
  default     = "Static"
}

variable "sku" {
  description = "SKU of the Public IP (Standard or Basic)."
  type        = string
  default     = "Standard"
}

variable "tags" {
  description = "Tags to apply to the Public IP."
  type        = map(string)
  default     = {}
}
