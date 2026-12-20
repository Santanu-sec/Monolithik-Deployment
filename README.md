# Monolithik-Deployment

Reusable Terraform infrastructure for **3 Azure Linux VMs with Nginx installed** across **DEV**, **QA**, and **PROD** environments (1 VM per environment by default), paired with GitHub Actions pipelines for infrastructure provisioning and frontend deployment.

> **Defaults assumed:** Azure (`azurerm` ~> 4.0), 1 Ubuntu 22.04 Nginx VM per environment (3 VMs total), GitHub Actions CI/CD, and local Terraform state (commented `azurerm` remote backend included in each `provider.tf`).

## Repository Structure

```text
Monolithik-Deployment/
├── modules/                        # Reusable child modules (one folder per resource)
│   ├── resource_group/             # Azure Resource Group
│   ├── virtual_network/            # Virtual Network
│   ├── subnet/                     # Subnet
│   ├── network_security_group/     # Network Security Group (dynamic rules)
│   ├── public_ip/                  # Static Standard Public IP
│   ├── network_interface/          # Network Interface
│   ├── nsg_association/            # NIC-to-NSG association
│   └── linux_vm/                   # Ubuntu VM + cloud-init-nginx.tftpl
├── environments/
│   ├── DEV/                        # 10.10.0.0/16 -> vm-frontend-dev-01
│   ├── QA/                         # 10.20.0.0/16 -> vm-frontend-qa-01
│   └── PROD/                       # 10.30.0.0/16 -> vm-frontend-prod-01
├── frontend/
│   └── index.html                  # Sample frontend app deployed to /var/www/frontend
└── .github/workflows/
    ├── terraform-infra.yml         # Format, validate, plan, apply, destroy
    └── deploy-frontend.yml         # Package & deploy frontend via rsync + reload Nginx
```

## Scaling VMs per Environment

Each environment uses `for_each = var.vms` for `public_ip`, `network_interface`, `nsg_association`, and `linux_vm`. To run multiple VMs in an environment (for example, 3 VMs per environment), add entries to `vms` in `environments/<ENV>/terraform.tfvars`.

## Local Usage

```bash
export ARM_SUBSCRIPTION_ID="<your-subscription-id>"
export TF_VAR_ssh_public_key="$(cat ~/.ssh/id_rsa.pub)"

cd environments/DEV   # or QA / PROD
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
```

After apply, Terraform outputs `frontend_urls` (e.g. `http://<public-ip>`). Check `http://<public-ip>/health` to confirm Nginx is serving.

## GitHub Actions Setup

Create three GitHub Environments in repository settings: **`DEV`**, **`QA`**, and **`PROD`** (add required reviewers on `PROD` for approval gates).

### Secrets for `terraform-infra.yml` (per environment or repository level)
| Secret | Purpose |
| --- | --- |
| `ARM_CLIENT_ID` | Azure Service Principal client ID |
| `ARM_CLIENT_SECRET` | Azure Service Principal secret |
| `ARM_SUBSCRIPTION_ID` | Target Azure subscription ID |
| `ARM_TENANT_ID` | Azure AD tenant ID |
| `SSH_PUBLIC_KEY` | SSH public key installed on the VMs (`TF_VAR_ssh_public_key`) |

### Secrets for `deploy-frontend.yml` (per GitHub Environment: `DEV`, `QA`, `PROD`)
| Secret | Purpose |
| --- | --- |
| `VM_HOSTS` | Public IP or DNS name of the VM (comma-separated for multiple VMs) |
| `VM_USER` | SSH username (default: `azureuser`) |
| `VM_SSH_PRIVATE_KEY` | Matching SSH private key for `SSH_PUBLIC_KEY` |
| `VM_SSH_KNOWN_HOSTS` | *(Optional, recommended for PROD)* Pinned `ssh-keyscan` output |

## Security Notes

- **SSH access:** `allowed_ssh_source` defaults to `"*"` for initial setup. Restrict it to your IP/CIDR or CI/CD runner IP in `environments/PROD/terraform.tfvars` (and ideally `DEV`/`QA`).
- **Remote state:** Uncomment the `backend "azurerm"` block in each environment's `provider.tf` before running production CI/CD applies so state is stored centrally and locked.
- **Secrets:** Never commit `.tfstate`, private keys, or real credentials to Git.
