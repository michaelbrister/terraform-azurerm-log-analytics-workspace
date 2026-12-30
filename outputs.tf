output "id" {
  description = "Id of the log analytics workspace."
  value       = azurerm_log_analytics_workspace.this.id
}

output "name" {
  description = "Name of the log analytics workspace."
  value       = azurerm_log_analytics_workspace.this.name
}

output "monitor_metric_alert_ids" {
  description = "Monitor metric alert ids."
  value       = { for name, rule in module.monitor_metric_alert : name => rule.id }
}

output "query_alert_ids" {
  description = "Query alert ids."
  value       = { for key, rule in module.query_alert : key => rule.id }
}
