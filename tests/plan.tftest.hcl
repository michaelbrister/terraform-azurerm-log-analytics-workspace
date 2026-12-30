mock_provider "azurerm" {}

variables {
  workload            = "Orders"
  environment         = "dev"
  location_short      = "eus"
  instance            = "01"
  resource_group_name = "rg-orders-dev-eus-01"
  location            = "eastus"
  retention_in_days   = 45
  tags                = { ManagedBy = "platform" }
}

run "resolved_name" {
  command = plan
  assert {
    condition     = output.name == "log-orders-dev-eus-01"
    error_message = "Failed resolved name check."
  }
}

run "log_analytics_workspace_settings" {
  command = plan
  assert {
    condition     = azurerm_log_analytics_workspace.this.sku == "PerGB2018" && azurerm_log_analytics_workspace.this.retention_in_days == 45
    error_message = "Failed log analytics workspace settings check."
  }
}
