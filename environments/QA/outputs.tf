output "resource_group_name" {
  description = "Name of the environment Resource Group."
  value       = module.resource_group.name
}

output "vm_public_ips" {
  description = "Public IP addresses of the Nginx VMs in this environment."
  value       = { for k, v in module.public_ip : k => v.ip_address }
}

output "vm_private_ips" {
  description = "Private IP addresses of the Nginx VMs in this environment."
  value       = { for k, v in module.linux_vm : k => v.private_ip_address }
}

output "frontend_urls" {
  description = "HTTP URLs serving the Nginx frontend."
  value       = { for k, v in module.public_ip : k => "http://${v.ip_address}" }
}
