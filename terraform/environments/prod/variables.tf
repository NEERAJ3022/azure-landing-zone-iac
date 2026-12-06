variable "tenant_id" {
  description = "Microsoft Entra ID tenant UUID."
  type        = string
}

variable "india_location" {
  description = "Primary Azure region in India."
  type        = string
  default     = "centralindia"
}

variable "usa_location" {
  description = "DR / Secondary Azure region in USA."
  type        = string
  default     = "eastus2"
}

variable "monthly_budget_amount" {
  description = "Monthly subscription budget alert threshold."
  type        = number
  default     = 10000
}

variable "budget_alert_emails" {
  description = "Alert recipients for Cost Management."
  type        = list(string)
}

variable "common_tags" {
  description = "Standard governance tags."
  type        = map(string)
}
