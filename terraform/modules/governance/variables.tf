variable "environment" {
  description = "Subscription environment label (management, prod, non-prod, data)."
  type        = string
}

variable "required_tag_keys" {
  description = "Mandatory tag keys enforced by Azure Policy."
  type        = list(string)
  default     = ["Environment", "Owner", "CostCenter", "RegionRole"]
}

variable "monthly_budget_amount" {
  description = "Monthly Cost Management budget threshold."
  type        = number
  default     = 5000
}

variable "budget_start_date" {
  description = "First day of the month for budget tracking (YYYY-MM-01T00:00:00Z)."
  type        = string
  default     = "2026-01-01T00:00:00Z"
}

variable "budget_alert_emails" {
  description = "Recipient email addresses for Cost Management budget alerts."
  type        = list(string)
}

variable "defender_resource_types" {
  description = "Microsoft Defender for Cloud resource plans to enable."
  type        = list(string)
  default     = ["VirtualMachines", "SqlServers", "AppServices", "StorageAccounts", "Containers", "KeyVaults"]
}
