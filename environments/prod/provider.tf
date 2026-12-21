terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-nextops-tfstate"
    storage_account_name = "value"
    container_name       = "value"
    key                  = "prod.terraform.tfstate"
  }
}

provider "azurerm" {

  features {}
}
