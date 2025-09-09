terraform {
  backend "azurerm" {
    resource_group_name  = "test-rg"
    storage_account_name = "backendtestsa"
    container_name       = "backendcontainertest"
    key                  = "terraform.tfstate"
  }
}