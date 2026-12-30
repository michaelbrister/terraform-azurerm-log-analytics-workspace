provider "azurerm" {
  features {}
}

module "log_analytics_workspace" {
  source              = "../.."
  workload            = "orders"
  environment         = "dev"
  location_short      = "eus"
  instance            = "01"
  resource_group_name = "rg-orders-dev-eus-01"
  location            = "eastus"
  retention_in_days   = 45
  tags                = { ManagedBy = "platform" }
}
