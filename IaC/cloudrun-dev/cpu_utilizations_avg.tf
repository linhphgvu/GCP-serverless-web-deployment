# Create a new Datadog template-skeleton monitor
resource "datadog_monitor" "cpu_utilizations_avg" {
  name               = "Average CPU utilization to high"
  type               = "metric alert"
  count              = var.activated_cpu_utilizations_avg == "true" ? 1 : 0
  message            = format("%s Notify: %s", var.message_cpu_utilizations_avg, (var.notify_cpu_utilizations_avg != "" ? var.notify_cpu_utilizations_avg : var.notify_to))
  escalation_message = format("%s", (var.escalation_message_cpu_utilizations_avg != "" ? var.escalation_message_cpu_utilizations_avg : var.escalation_message))

  query = "${var.function_cpu_utilizations_avg}(${var.timeframe_cpu_utilizations_avg}):${var.spatial_aggregation_cpu_utilizations_avg}:gcp.run.container.cpu.utilizations.avg{${format("%s", (var.scope_cpu_utilizations_avg != "" ? var.scope_cpu_utilizations_avg : format("service_name:%s", var.service_name)))}} ${var.group_by_cpu_utilizations_avg} >= ${var.threshold_critical_cpu_utilizations_avg}"

  monitor_thresholds {
    critical_recovery = var.threshold_critical_recovery_cpu_utilizations_avg
    critical          = var.threshold_critical_cpu_utilizations_avg
  }

  evaluation_delay    = var.evaluation_delay
  new_group_delay     = var.new_group_delay
  no_data_timeframe   = var.no_data_timeframe_cpu_utilizations_avg
  notify_no_data      = var.notify_no_data_cpu_utilizations_avg
  renotify_interval   = format("%s", (var.renotify_interval_cpu_utilizations_avg != -42 ? var.renotify_interval_cpu_utilizations_avg : var.renotify_interval))
  include_tags        = var.include_tags
  require_full_window = false
  notify_audit        = true
  timeout_h           = 0


  tags = (concat(
    tolist(["monitor_resource_name:cpu_utilizations_avg",
      "template:${var.template}",
      "isprod:${format("%s", (var.isprod_cpu_utilizations_avg != "" ? var.isprod_cpu_utilizations_avg : var.isprod))}",
      "severity:${var.severity_cpu_utilizations_avg}",
      "category:${format("%s", (var.category_cpu_utilizations_avg != "" ? var.category_cpu_utilizations_avg : var.category))}",
      "type:${var.type_cpu_utilizations_avg}",
      "irp:${format("%s", (var.irp != "" ? var.irp : var.irp_cpu_utilizations_avg))}",
      "kb:${format("%s", (var.kb != "" ? var.kb : var.kb_cpu_utilizations_avg))}",
    ]),
    var.extra_tags_cpu_utilizations_avg
  ))
}
