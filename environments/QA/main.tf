locals {
  env_lower = lower(var.environment)
  common_tags = merge(var.tags, {
    Environment = var.environment
    Project     = var.project_name
    ManagedBy   = "Terraform"
  })

  nsg_rules = [
    {
      name                   = "Allow-SSH"
      priority               = 100
      direction              = "Inbound"
      access                 = "Allow"
      protocol               = "Tcp"
      destination_port_range = "22"
      source_address_prefix  = var.allowed_ssh_source
      description            = "Allow SSH access for administration and CI/CD deployment"
    },
    {
      name                   = "Allow-HTTP"
      priority               = 110
      direction              = "Inbound"
      access                 = "Allow"
      protocol               = "Tcp"
      destination_port_range = "80"
      source_address_prefix  = "*"
      description            = "Allow HTTP traffic to Nginx frontend"
    },
    {
      name                   = "Allow-HTTPS"
      priority               = 120
      direction              = "Inbound"
      access                 = "Allow"
      protocol               = "Tcp"
      destination_port_range = "443"
      source_address_prefix  = "*"
      description            = "Allow HTTPS traffic to Nginx frontend"
    }
  ]
}

module "resource_group" {
  source = "../../modules/resource_group"

  name     = "rg-${var.project_name}-${local.env_lower}"
  location = var.location
  tags     = local.common_tags
}

module "virtual_network" {
  source = "../../modules/virtual_network"

  name                = "vnet-${var.project_name}-${local.env_lower}"
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  address_space       = var.vnet_address_space
  tags                = local.common_tags
}

module "subnet" {
  source = "../../modules/subnet"

  name                 = "snet-frontend-${local.env_lower}"
  resource_group_name  = module.resource_group.name
  virtual_network_name = module.virtual_network.name
  address_prefixes     = var.subnet_address_prefixes
}

module "network_security_group" {
  source = "../../modules/network_security_group"

  name                = "nsg-frontend-${local.env_lower}"
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  security_rules      = local.nsg_rules
  tags                = local.common_tags
}

module "public_ip" {
  source   = "../../modules/public_ip"
  for_each = var.vms

  name                = "pip-${each.key}"
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.common_tags
}

module "network_interface" {
  source   = "../../modules/network_interface"
  for_each = var.vms

  name                 = "nic-${each.key}"
  location             = module.resource_group.location
  resource_group_name  = module.resource_group.name
  subnet_id            = module.subnet.id
  public_ip_address_id = module.public_ip[each.key].id
  tags                 = local.common_tags
}

module "nsg_association" {
  source   = "../../modules/nsg_association"
  for_each = var.vms

  network_interface_id      = module.network_interface[each.key].id
  network_security_group_id = module.network_security_group.id
}

module "linux_vm" {
  source   = "../../modules/linux_vm"
  for_each = var.vms

  name                  = each.key
  resource_group_name   = module.resource_group.name
  location              = module.resource_group.location
  size                  = each.value.size
  os_disk_type          = each.value.os_disk_type
  admin_username        = var.admin_username
  ssh_public_key        = var.ssh_public_key
  network_interface_ids = [module.network_interface[each.key].id]
  environment           = var.environment
  web_root              = var.web_root
  tags                  = local.common_tags

  depends_on = [module.nsg_association]
}
