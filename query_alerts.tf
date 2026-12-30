module "query_alert" {
  source                = "git::https://github.com/michaelbrister/tf-module-azurerm-monitor-scheduled-query-rule.git?ref=v0.1.0"
  for_each              = var.monitoring.enabled ? var.monitoring.query_alerts : {}
  workload              = var.workload
  environment           = var.environment
  location_short        = var.location_short
  instance              = var.instance
  resource_group_name   = var.resource_group_name
  location              = var.location
  scope_id              = azurerm_log_analytics_workspace.this.id
  rule_name             = each.key
  enabled               = each.value.enabled
  severity              = each.value.severity
  threshold             = each.value.threshold
  operator              = each.value.operator
  query                 = each.value.query
  evaluation_frequency  = each.value.evaluation_frequency
  window_duration       = each.value.window_duration
  skip_query_validation = each.value.skip_query_validation
  action_group_ids      = each.value.action_group_ids == null ? var.monitoring.action_group_ids : each.value.action_group_ids
  tags                  = var.tags
  enable_default_tags   = var.enable_default_tags
}
