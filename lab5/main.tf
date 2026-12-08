data "azurerm_resource_group" "lab" {
  name = "rg-lab-${var.learner}"
}

resource "azurerm_virtual_network" "lab" {
  name                = "vnet-lab5-test-wus-${var.learner}"
  location            = data.azurerm_resource_group.lab.location
  resource_group_name = data.azurerm_resource_group.lab.name
  address_space       = ["10.100.0.0/16"]

  tags = {
    environment = "test"
    lab         = "5b"
    owner       = var.learner
  }
}

resource "azurerm_subnet" "app" {
  name                 = "snet-app-test-wus-${var.learner}"
  resource_group_name  = data.azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.lab.name
  address_prefixes     = ["10.100.1.0/24"]
}
