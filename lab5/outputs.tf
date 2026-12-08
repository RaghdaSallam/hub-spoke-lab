output "vnet_name" {
  description = "Name of the lab virtual network"
  value       = azurerm_virtual_network.lab.name
}

output "vnet_id" {
  description = "Resource ID of the lab virtual network"
  value       = azurerm_virtual_network.lab.id
}
