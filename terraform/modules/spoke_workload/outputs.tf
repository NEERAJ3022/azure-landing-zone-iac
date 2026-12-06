output "spoke_vnet_id" {
  description = "Resource ID of the Spoke Virtual Network."
  value       = azurerm_virtual_network.spoke.id
}

output "spoke_subnet_ids" {
  description = "Map of subnet names to Resource IDs."
  value       = { for k, s in azurerm_subnet.workload : k => s.id }
}
