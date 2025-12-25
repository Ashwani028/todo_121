terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
  backend "azurerm" {
    resource_group_name = "Storage-Backend-Setup-RG"
    tenant_id = "626ab0a1-5c0b-40d3-8149-55bc50aa2dc7"
    storage_account_name = "backendstorage59"
    container_name = "backendcontainer"
    key = "Ajayinfra.tfstate"
  }
}


provider "azurerm" {
  features {}
  subscription_id = "177162d2-442f-4873-adc5-638825d5f936"
}