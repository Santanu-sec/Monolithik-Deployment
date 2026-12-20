output "id" {
  description = "ID of the Network Interface."
  value       = azurerm_network_interface.this.id
}

output "name" {
  description = "Name of the Network Interface."
  value       = azurerm_network_interface.this.name
}

output "private_ip_address" {
  description = "Private IP address assigned to the Network Interface."
  value       = azurerm_network_interface.this.private_ip_address
}
