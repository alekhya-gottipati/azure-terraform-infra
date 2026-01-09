/*
terraform {
  backend "azurerm" {
    resource_group_name  = "iac-practice-rg"
#    storage_account_name = "<your_storage_account>"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}
*/