# Create a new Datadog cloudsql monitor
resource "datadog_monitor" "cloudsql_postgresql_database_state" {
  name               = "database.state anormal"
  type               = "service check"
  count              = var.activated_cloudsql_postgresql_database_state == "true" ? 1 : 0
  message            = format("%s Notify: %s", var.message_cloudsql_postgresql_database_state, (var.notify_cloudsql_postgresql_database_state != "" ? var.notify_cloudsql_postgresql_database_state : var.notify_to))
  escalation_message = format("%s", (var.escalation_message_cloudsql_postgresql_database_state != "" ? var.escalation_message_cloudsql_postgresql_database_state : var.escalation_message))

  query = "\"gcp.cloudsql.database.state\".over(\"database_id:${var.database_name}\").by(${var.group_by_cloudsql_postgresql_database_state}).last(${var.timeframe_cloudsql_postgresql_database_state}).count_by_status()"

  monitor_thresholds {
    warning  = var.threshold_warning_cloudsql_postgresql_database_state
    critical = var.threshold_critical_cloudsql_postgresql_database_state
    ok       = var.threshold_ok_cloudsql_postgresql_database_state
  }

  evaluation_delay  = var.evaluation_delay
  no_data_timeframe = var.no_data_timeframe_cloudsql_postgresql_database_state
  notify_no_data    = var.notify_no_data_cloudsql_postgresql_database_state
  renotify_interval = 40
  include_tags      = false
  notify_audit      = true
  timeout_h         = 0


  tags = (concat(
    tolist(["monitor_resource_name:cloudsql_postgresql_database_state",
      "template:${var.template}",
      "isprod:${format("%s", (var.isprod_cloudsql_postgresql_database_state != "" ? var.isprod_cloudsql_postgresql_database_state : var.isprod))}",
      "severity:${var.severity_cloudsql_postgresql_database_state}",
      "category:${var.category_cloudsql_postgresql_database_state}",
      "type:${var.type_cloudsql_postgresql_database_state}",
      "irp:${var.irp_cloudsql_postgresql_database_state}",
      "kb:${var.kb_cloudsql_postgresql_database_state}",
    ]),
    var.extra_tags_cloudsql_postgresql_database_state
  ))
}
