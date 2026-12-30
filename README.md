# Azure Log Analytics workspace

## Usage

Place the calling root beside this module, configure AzureRM there and replace the sample values.

```hcl
module "log_analytics_workspace" {
  source              = "../terraform-azurerm-log-analytics-workspace"
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders-dev-eus-01"
  location            = "eastus"
  retention_in_days   = 45
}
```

See the [basic example](examples/basic) and [complete example](examples/complete) for full configurations.

## Optional monitoring

Terraform downloads the Metric Alert and Scheduled Query Rule modules from GitHub at `v0.1.0` during initialization. Omitting `monitoring` creates no alerts. Each entry in `monitoring.alerts` supplies the metric name and a threshold or dynamic threshold. This module supplies the scope and namespace. The following fragment belongs inside the module call.

```hcl
monitoring = {
  action_group_ids = [module.on_call.id]
  alerts = {
    ingestion-high = {
      metric_name = "Ingestion Volume"
      aggregation = "Count"
      threshold   = 1000000
      window_size = "PT1H"
    }
  }
}
```

Rule names should be unique across services in the resource group. Override `action_group_ids` per rule to route it separately. Setting a rule's `enabled` to false retains its resource. Setting `monitoring.enabled` to false omits all monitoring resources owned by this module. The `monitor_metric_alert_ids` output is keyed by rule name.

Supply `monitoring.query_alerts` keyed by rule name with a KQL query, threshold and optional evaluation settings. Queries target this workspace.

## Terratest

Run `make test` for offline input checks. Run `make test-integration` for the Go suite, including mocked Terraform plans and validation of both examples. The tests use temporary directories and do not provision Azure resources.

## Module checks

Run `make docs` after changing the interface. Run `make check` for formatting, validation, TFLint, mocked tests, documentation drift and a Trivy configuration scan. Run `make test-integration` for the provider-backed mock suite. See the CI workflow for tool versions.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_monitor_metric_alert"></a> [monitor\_metric\_alert](#module\_monitor\_metric\_alert) | git::https://github.com/michaelbrister/terraform-azurerm-monitor-metric-alert.git | v0.1.0 |
| <a name="module_query_alert"></a> [query\_alert](#module\_query\_alert) | git::https://github.com/michaelbrister/terraform-azurerm-monitor-scheduled-query-rule.git | v0.1.0 |

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_log_analytics_workspace.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/log_analytics_workspace) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_enable_default_tags"></a> [enable\_default\_tags](#input\_enable\_default\_tags) | When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags. | `bool` | `true` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod). | `string` | n/a | yes |
| <a name="input_instance"></a> [instance](#input\_instance) | Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01). | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Location for the log analytics workspace. | `string` | n/a | yes |
| <a name="input_location_short"></a> [location\_short](#input\_location\_short) | Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter. | `string` | `null` | no |
| <a name="input_monitoring"></a> [monitoring](#input\_monitoring) | Optional metric rules scoped to this resource. Per-rule action groups override the shared list. | <pre>object({<br/>    query_alerts = optional(map(object({<br/>      query                 = string<br/>      threshold             = number<br/>      enabled               = optional(bool, true)<br/>      severity              = optional(number, 2)<br/>      operator              = optional(string, "GreaterThan")<br/>      window_duration       = optional(string, "PT5M")<br/>      evaluation_frequency  = optional(string, "PT5M")<br/>      skip_query_validation = optional(bool, false)<br/>      action_group_ids      = optional(list(string))<br/>    })), {})<br/>    enabled          = optional(bool, true)<br/>    instance         = optional(string)<br/>    action_group_ids = optional(list(string), [])<br/>    alerts = optional(map(object({<br/>      metric_name    = string<br/>      aggregation    = optional(string, "Average")<br/>      operator       = optional(string, "GreaterThanOrEqual")<br/>      threshold      = optional(number)<br/>      severity_alias = optional(string)<br/>      dynamic_threshold = optional(object({<br/>        alert_sensitivity        = optional(string, "Medium")<br/>        evaluation_total_count   = optional(number, 4)<br/>        evaluation_failure_count = optional(number, 4)<br/>        ignore_data_before       = optional(string)<br/>      }))<br/>      severity           = optional(number, 2)<br/>      enabled            = optional(bool, true)<br/>      description        = optional(string)<br/>      frequency          = optional(string, "PT1M")<br/>      window_size        = optional(string, "PT5M")<br/>      runbook_url        = optional(string)<br/>      webhook_properties = optional(map(string), {})<br/>      dimensions         = optional(map(object({ operator = optional(string, "Include"), values = list(string) })), {})<br/>      action_group_ids   = optional(list(string))<br/>    })), {})<br/>  })</pre> | `{}` | no |
| <a name="input_name_override"></a> [name\_override](#input\_name\_override) | Optional explicit name using the log CAF prefix. Azure length and character limits still apply. | `string` | `null` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group name for the log analytics workspace. | `string` | n/a | yes |
| <a name="input_retention_in_days"></a> [retention\_in\_days](#input\_retention\_in\_days) | Retention in days for the log analytics workspace. | `number` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of resource tags to apply to the resources. Overrides default tags on matching keys. | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | Short workload or application name used in CAF naming (log-<workload>-<environment>[-<location\_short>][-<instance>]). | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Id of the log analytics workspace. |
| <a name="output_monitor_metric_alert_ids"></a> [monitor\_metric\_alert\_ids](#output\_monitor\_metric\_alert\_ids) | Monitor metric alert ids. |
| <a name="output_name"></a> [name](#output\_name) | Name of the log analytics workspace. |
| <a name="output_query_alert_ids"></a> [query\_alert\_ids](#output\_query\_alert\_ids) | Query alert ids. |
<!-- END_TF_DOCS -->