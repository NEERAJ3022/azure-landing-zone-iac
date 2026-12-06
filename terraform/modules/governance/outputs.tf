output "budget_id" {
  description = "Resource ID of the subscription Cost Management budget."
  value       = azurerm_consumption_budget_subscription.monthly.id
}
