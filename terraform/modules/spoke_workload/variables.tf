variable "spoke_tier" {
  description = "Spoke tier per HLD: applications, data, or analytics."
  type        = string
}

variable "region_code" {
  description = "Short region code (ind or usa)."
  type        = string
}

variable "location" {
  description = "Azure region name."
  type        = string
}

variable "environment" {
  description = "Environment name (dev, test, prod)."
  type        = string
}

variable "spoke_address_space" {
  description = "CIDR block for the Spoke VNet."
  type        = string
}

variable "subnets" {
  description = "Map of subnet names to CIDR prefixes."
  type        = map(string)
}

variable "hub_vnet_id" {
  description = "Resource ID of the regional Hub VNet."
  type        = string
}

variable "hub_vnet_name" {
  description = "Name of the regional Hub VNet."
  type        = string
}

variable "hub_resource_group_name" {
  description = "Resource Group name of the regional Hub VNet."
  type        = string
}

variable "firewall_private_ip" {
  description = "Private IP of Hub Azure Firewall for egress inspection."
  type        = string
}

variable "use_remote_gateways" {
  description = "Use Hub VPN/ExpressRoute Gateway for on-prem routing."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Mandatory governance tags."
  type        = map(string)
}
