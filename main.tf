resource "azurerm_log_analytics_workspace" "this" {
  name                = local.name
  resource_group_name = var.resource_group_name
  location            = var.location
  retention_in_days   = var.retention_in_days
  tags                = local.tags
  sku                 = "PerGB2018"
}
