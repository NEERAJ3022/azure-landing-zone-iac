variable "region_code" {
  description = "Short region code (e.g., ind for India Primary, usa for USA DR)."
  type        = string
}

variable "location" {
  description = "Azure region name."
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev, test, prod)."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra ID tenant UUID."
  type        = string
}

variable "hub_address_space" {
  description = "CIDR block for the Hub VNet."
  type        = string
}

variable "firewall_subnet_prefix" {
  description = "CIDR prefix for AzureFirewallSubnet."
  type        = string
}

variable "gateway_subnet_prefix" {
  description = "CIDR prefix for GatewaySubnet (VPN / ExpressRoute)."
  type        = string
}

variable "bastion_subnet_prefix" {
  description = "CIDR prefix for AzureBastionSubnet."
  type        = string
}

variable "appgw_subnet_prefix" {
  description = "CIDR prefix for Application Gateway WAF subnet."
  type        = string
}

variable "log_retention_days" {
  description = "Retention period in days for Log Analytics."
  type        = number
  default     = 90
}

variable "tags" {
  description = "Mandatory governance tags applied to all Hub resources."
  type        = map(string)
}
