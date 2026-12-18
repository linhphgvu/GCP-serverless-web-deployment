output "environment" {
  value = var.environment
}

output "region" {
  value = var.region
}

# Artifact Registry
output "artifact_registry_repo" {
  value       = module.artifact_registry.repository_id
  description = "Artifact Registry repository ID used for container images."
}

# Networking
output "vpc_name" {
  value       = module.network.vpc_name
  description = "Name of the VPC used by the stack."
}

output "subnet_name" {
  value       = module.network.subnet_name
  description = "Name of the subnetwork used by the stack."
}

output "vpc_connector_name" {
  value       = module.vpc_connector.name
  description = "Serverless VPC Access connector name used by Cloud Run."
}

# Cloud SQL (private IP)
output "cloudsql_instance" {
  value       = module.sql.instance_name
  description = "Cloud SQL instance name."
}

output "cloudsql_private_ip" {
  value       = module.sql.private_ip
  description = "Private IP address of the Cloud SQL instance."
}

output "db_name" {
  value       = module.sql.db_name
  description = "Application database name."
}

output "db_user" {
  value       = module.sql.db_user
  description = "Application database user."
}

# Mark password output as sensitive so it won't print in plaintext.
output "db_password" {
  value       = module.sql.db_password
  sensitive   = true
  description = "Application database password (sensitive)."
}

# Cloud Run URLs
output "backend_url" {
  value       = module.run_backend.url
  description = "Public URL of the backend Cloud Run service."
}

