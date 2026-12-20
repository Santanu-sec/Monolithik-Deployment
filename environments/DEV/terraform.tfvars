project_name            = "monolithik"
environment             = "DEV"
location                = "eastus"
vnet_address_space      = ["10.10.0.0/16"]
subnet_address_prefixes = ["10.10.1.0/24"]
admin_username          = "azureuser"
web_root                = "/var/www/frontend"

# Restrict SSH in production/shared environments, e.g. "203.0.113.10/32"
allowed_ssh_source = "*"

# Supply ssh_public_key securely via:
#   export TF_VAR_ssh_public_key="$(cat ~/.ssh/id_rsa.pub)"
# or in a gitignored secrets.tfvars file.

vms = {
  "vm-frontend-dev-01" = {
    size         = "Standard_B1s"
    os_disk_type = "Standard_LRS"
  }
}
