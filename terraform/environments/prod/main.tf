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

# India (Primary Region) Hub & Spokes
module "hub_india" {
  source                = "../../modules/hub_network"
  region_code           = "ind"
  location              = var.india_location
  environment           = "prod"
  tenant_id             = var.tenant_id
  hub_address_space     = "10.10.0.0/16"
  firewall_subnet_prefix = "10.10.1.0/26"
  gateway_subnet_prefix  = "10.10.2.0/27"
  bastion_subnet_prefix  = "10.10.3.0/26"
  appgw_subnet_prefix    = "10.10.4.0/24"
  tags                  = merge(var.common_tags, { RegionRole = "Primary-India" })
}

module "spoke_applications_india" {
  source                  = "../../modules/spoke_workload"
  spoke_tier              = "applications"
  region_code             = "ind"
  location                = var.india_location
  environment             = "prod"
  spoke_address_space     = "10.11.0.0/16"
  subnets                 = { "snet-vms" = "10.11.1.0/24", "snet-appservice" = "10.11.2.0/24", "snet-aks" = "10.11.4.0/22" }
  hub_vnet_id             = module.hub_india.hub_vnet_id
  hub_vnet_name           = module.hub_india.hub_vnet_name
  hub_resource_group_name = module.hub_india.hub_resource_group_name
  firewall_private_ip     = module.hub_india.firewall_private_ip
  tags                    = merge(var.common_tags, { RegionRole = "Primary-India", Tier = "Applications" })
}

module "spoke_data_india" {
  source                  = "../../modules/spoke_workload"
  spoke_tier              = "data"
  region_code             = "ind"
  location                = var.india_location
  environment             = "prod"
  spoke_address_space     = "10.12.0.0/16"
  subnets                 = { "snet-azuresql" = "10.12.1.0/24", "snet-cosmosdb" = "10.12.2.0/24" }
  hub_vnet_id             = module.hub_india.hub_vnet_id
  hub_vnet_name           = module.hub_india.hub_vnet_name
  hub_resource_group_name = module.hub_india.hub_resource_group_name
  firewall_private_ip     = module.hub_india.firewall_private_ip
  tags                    = merge(var.common_tags, { RegionRole = "Primary-India", Tier = "Data" })
}

module "spoke_analytics_india" {
  source                  = "../../modules/spoke_workload"
  spoke_tier              = "analytics"
  region_code             = "ind"
  location                = var.india_location
  environment             = "prod"
  spoke_address_space     = "10.13.0.0/16"
  subnets                 = { "snet-adf" = "10.13.1.0/24", "snet-synapse" = "10.13.2.0/24", "snet-storage" = "10.13.3.0/24" }
  hub_vnet_id             = module.hub_india.hub_vnet_id
  hub_vnet_name           = module.hub_india.hub_vnet_name
  hub_resource_group_name = module.hub_india.hub_resource_group_name
  firewall_private_ip     = module.hub_india.firewall_private_ip
  tags                    = merge(var.common_tags, { RegionRole = "Primary-India", Tier = "Analytics" })
}

# USA (DR / Secondary Region) Hub & Spokes
module "hub_usa" {
  source                 = "../../modules/hub_network"
  region_code            = "usa"
  location               = var.usa_location
  environment            = "prod"
  tenant_id              = var.tenant_id
  hub_address_space      = "10.20.0.0/16"
  firewall_subnet_prefix = "10.20.1.0/26"
  gateway_subnet_prefix  = "10.20.2.0/27"
  bastion_subnet_prefix  = "10.20.3.0/26"
  appgw_subnet_prefix    = "10.20.4.0/24"
  tags                   = merge(var.common_tags, { RegionRole = "DR-USA" })
}

module "spoke_applications_usa" {
  source                  = "../../modules/spoke_workload"
  spoke_tier              = "applications"
  region_code             = "usa"
  location                = var.usa_location
  environment             = "prod"
  spoke_address_space     = "10.21.0.0/16"
  subnets                 = { "snet-vms" = "10.21.1.0/24", "snet-appservice" = "10.21.2.0/24", "snet-aks" = "10.21.4.0/22" }
  hub_vnet_id             = module.hub_usa.hub_vnet_id
  hub_vnet_name           = module.hub_usa.hub_vnet_name
  hub_resource_group_name = module.hub_usa.hub_resource_group_name
  firewall_private_ip     = module.hub_usa.firewall_private_ip
  tags                    = merge(var.common_tags, { RegionRole = "DR-USA", Tier = "Applications" })
}

module "governance" {
  source                = "../../modules/governance"
  environment           = "prod"
  monthly_budget_amount = var.monthly_budget_amount
  budget_alert_emails   = var.budget_alert_emails
}
