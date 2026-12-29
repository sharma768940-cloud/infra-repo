terraform {
  # required_version = ">= 1.12.2"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.42.0"
    }
  }
  #   backend "azurerm" {}
}

provider "azurerm" {
  features {}
  subscription_id = "27e3e280-7b2c-43c7-8310-b1a02c9c9e05
"
}