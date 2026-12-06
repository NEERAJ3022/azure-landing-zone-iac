output "hub_vnet_id" {
  description = "Resource ID of the Hub Virtual Network."
  value       = azurerm_virtual_network.hub.id
}

output "hub_vnet_name" {
  description = "Name of the Hub Virtual Network."
  value       = azurerm_virtual_network.hub.name
}

output "hub_resource_group_name" {
  description = "Name of the Hub Resource Group."
  value       = azurerm_resource_group.hub.name
}

output "firewall_private_ip" {
  description = "Private IP of the Hub Azure Firewall for Spoke UDR next hop."
  value       = azurerm_firewall.hub.ip_configuration[0].private_ip_address
}

output "log_analytics_workspace_id" {
  description = "Resource ID of the central Hub Log Analytics Workspace."
  value       = azurerm_log_analytics_workspace.hub.id
}

output "key_vault_id" {
  description = "Resource ID of the Hub Key Vault."
  value       = azurerm_key_vault.hub.id
}
