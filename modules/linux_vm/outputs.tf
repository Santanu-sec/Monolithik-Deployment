output "id" {
  description = "ID of the Linux Virtual Machine."
  value       = azurerm_linux_virtual_machine.this.id
}

output "name" {
  description = "Name of the Linux Virtual Machine."
  value       = azurerm_linux_virtual_machine.this.name
}

output "private_ip_address" {
  description = "Primary private IP address of the VM."
  value       = azurerm_linux_virtual_machine.this.private_ip_address
}

output "public_ip_address" {
  description = "Primary public IP address of the VM."
  value       = azurerm_linux_virtual_machine.this.public_ip_address
}
