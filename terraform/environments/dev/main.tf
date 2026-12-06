terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {}
}

module "hub_nonprod" {
  source                 = "../../modules/hub_network"
  region_code            = "ind"
  location               = var.location
  environment            = "dev"
  tenant_id              = var.tenant_id
  hub_address_space      = "10.30.0.0/16"
  firewall_subnet_prefix = "10.30.1.0/26"
  gateway_subnet_prefix  = "10.30.2.0/27"
  bastion_subnet_prefix  = "10.30.3.0/26"
  appgw_subnet_prefix    = "10.30.4.0/24"
  log_retention_days     = 30
  tags                   = var.common_tags
}

module "spoke_applications_dev" {
  source                  = "../../modules/spoke_workload"
  spoke_tier              = "applications"
  region_code             = "ind"
  location                = var.location
  environment             = "dev"
  spoke_address_space     = "10.31.0.0/16"
  subnets                 = { "snet-vms" = "10.31.1.0/24", "snet-appservice" = "10.31.2.0/24", "snet-aks" = "10.31.4.0/22" }
  hub_vnet_id             = module.hub_nonprod.hub_vnet_id
  hub_vnet_name           = module.hub_nonprod.hub_vnet_name
  hub_resource_group_name = module.hub_nonprod.hub_resource_group_name
  firewall_private_ip     = module.hub_nonprod.firewall_private_ip
  tags                    = var.common_tags
}
