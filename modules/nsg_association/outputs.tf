output "id" {
  description = "ID of the NIC-NSG association."
  value       = azurerm_network_interface_security_group_association.this.id
}
