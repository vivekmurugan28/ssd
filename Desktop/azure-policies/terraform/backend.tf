terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "tfstatestorage1235"
    container_name       = "tfstate"
    key                  = "azure-policies/terraform.tfstate"
  }
}
