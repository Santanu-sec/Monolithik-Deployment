variable "network_interface_id" {
  description = "ID of the Network Interface."
  type        = string
}

variable "network_security_group_id" {
  description = "ID of the Network Security Group to associate with the NIC."
  type        = string
}
