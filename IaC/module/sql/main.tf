resource "random_password" "db_password" {
  length  = 16
  special = false
}

resource "google_sql_database_instance" "pg" {
  name             = "${var.name_prefix}-pg"
  database_version = "POSTGRES_15"
  region           = var.region

  settings {
    tier = var.db_tier

    ip_configuration {
      ipv4_enabled    = false
      private_network = var.vpc_self_link
    }

    backup_configuration {
      enabled = true
      start_time = "03:00"
      point_in_time_recovery_enabled = false
      backup_retention_settings { retained_backups = var.backup_retention_days }
    }

    database_flags {
      name  = "log_statement"
      value = var.enable_debug_logging ? "all" : "none"
    }

    deletion_protection_enabled = var.deletion_protection
  }
}

resource "google_sql_database" "db" {
  name     = var.db_name
  instance = google_sql_database_instance.pg.name
}

resource "google_sql_user" "user" {
  name     = var.db_user
  instance = google_sql_database_instance.pg.name
  password = random_password.db_password.result
}

locals {
  private_ip = one([
    for a in google_sql_database_instance.pg.ip_address : a.ip_address
    if a.type == "PRIVATE"
  ])
}
