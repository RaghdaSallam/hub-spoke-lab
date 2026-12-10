terraform {
  backend "azurerm" {
    use_azuread_auth     = true
    storage_account_name = "sttfstateu1129162"
    container_name       = "tfstate"
    key                  = "hub-spoke-test.terraform.tfstate"
  }
}