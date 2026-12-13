terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "nextops-dev-tfstate-rg"
    storage_account_name = "nextopsdevtfstate"
    container_name       = "tfstate123"
    key                  = "prod.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}
