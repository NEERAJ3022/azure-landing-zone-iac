terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

data "azurerm_subscription" "current" {}

# Require mandatory tags across subscriptions (Azure Policy)
resource "azurerm_subscription_policy_assignment" "require_tags" {
  for_each             = toset(var.required_tag_keys)
  name                 = "require-tag-${lower(each.key)}"
  subscription_id      = data.azurerm_subscription.current.id
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/871b6d14-10aa-478d-b590-94f262ecfa99"
  display_name         = "Require '${each.key}' tag on resources"

  parameters = jsonencode({
    tagName = {
      value = each.key
    }
  })
}

# Cost Management Budget & Alert
resource "azurerm_consumption_budget_subscription" "monthly" {
  name            = "budget-${var.environment}-monthly"
  subscription_id = data.azurerm_subscription.current.id
  amount          = var.monthly_budget_amount
  time_grain      = "Monthly"

  time_period {
    start_date = var.budget_start_date
  }

  notification {
    enabled        = true
    threshold      = 80
    operator       = "GreaterThan"
    threshold_type = "Actual"
    contact_emails = var.budget_alert_emails
  }

  notification {
    enabled        = true
    threshold      = 100
    operator       = "GreaterThan"
    threshold_type = "Forecasted"
    contact_emails = var.budget_alert_emails
  }
}

# Microsoft Defender for Cloud (Standard tier)
resource "azurerm_security_center_subscription_pricing" "defender" {
  for_each      = toset(var.defender_resource_types)
  tier          = "Standard"
  resource_type = each.key
}
