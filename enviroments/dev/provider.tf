terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.52.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-anil"
    storage_account_name = "anilterraformstate12"
    container_name       = "tfstatefile"
    key                  = "dev.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "0fed9206-7606-41d6-bea8-83033d2b432f"
}


