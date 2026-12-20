terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  # Uncomment and configure when moving from local state to Azure Storage remote state:
  # backend "azurerm" {
  #   resource_group_name  = "rg-tfstate-shared"
  #   storage_account_name = "sttfstatemonolithik"
  #   container_name       = "tfstate"
  #   key                  = "prod/terraform.tfstate"
  # }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}
