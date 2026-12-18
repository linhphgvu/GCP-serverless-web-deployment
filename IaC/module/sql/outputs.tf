output "instance_name" { value = google_sql_database_instance.pg.name }
output "private_ip"    { value = local.private_ip }
output "db_name"       { value = google_sql_database.db.name }
output "db_user"       { value = google_sql_user.user.name }
output "db_password"   { value = google_sql_user.user.password }
