terraform {
  backend "azurerm" {
    storage_account_name = "terraformstateaks"
    container_name      = "terraform-state"
    key                = "aks-terraform.tfstate"
    resource_group_name = "terraform-state-rg"
  }
}
