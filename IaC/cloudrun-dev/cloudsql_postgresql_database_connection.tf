# Create a new Datadog cloudsql monitor
resource "datadog_monitor" "cloudsql_postgresql_database_connection" {
  name               = "database.connection usage anormal"
  type               = "metric alert"
  count              = var.activated_cloudsql_postgresql_database_connection == "true" ? 1 : 0
  message            = format("%s Notify: %s", var.message_cloudsql_postgresql_database_connection, (var.notify_cloudsql_postgresql_database_connection != "" ? var.notify_cloudsql_postgresql_database_connection : var.notify_to))
  escalation_message = format("%s", (var.escalation_message_cloudsql_postgresql_database_connection != "" ? var.escalation_message_cloudsql_postgresql_database_connection : var.escalation_message))

  query = "avg(${var.timeframe_cloudsql_postgresql_database_connection}):avg:gcp.cloudsql.database.postgresql.num_backends{database_id:${var.database_name}}  > ${var.threshold_critical_cloudsql_postgresql_database_connection}"

  monitor_thresholds {
    critical_recovery = var.threshold_critical_recovery_cloudsql_postgresql_database_connection
    critical          = var.threshold_critical_cloudsql_postgresql_database_connection
  }

  evaluation_delay  = var.evaluation_delay
  no_data_timeframe = var.no_data_timeframe_cloudsql_postgresql_database_connection
  notify_no_data    = var.notify_no_data_cloudsql_postgresql_database_connection
  renotify_interval = 40
  include_tags      = false
  notify_audit      = true
  timeout_h         = 0


  tags = (concat(
    tolist(["monitor_resource_name:cloudsql_postgresql_database_connection",
      "template:${var.template}",
      "isprod:${format("%s", (var.isprod_cloudsql_postgresql_database_connection != "" ? var.isprod_cloudsql_postgresql_database_connection : var.isprod))}",
      "severity:${var.severity_cloudsql_postgresql_database_connection}",
      "category:${var.category_cloudsql_postgresql_database_connection}",
      "type:${var.type_cloudsql_postgresql_database_connection}",
      "irp:${var.irp_cloudsql_postgresql_database_connection}",
      "kb:${var.kb_cloudsql_postgresql_database_connection}",
    ]),
    var.extra_tags_cloudsql_postgresql_database_connection
  ))
}
