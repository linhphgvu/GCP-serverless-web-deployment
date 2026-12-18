locals {
  name_prefix = "${lower(var.app_name)}-${lower(var.environment)}"
}

module "apis" {
  source = "../../module/api"
}

module "artifact_registry" {
  source    = "../../module/artifact_registry"
  region    = var.region
  repo_name = "tutorials-repo"
}

module "network" {
  source = "../../module/network"
  name   = "${local.name_prefix}-vpc"
  region = var.region
  cidr   = "10.0.0.0/24"
}

# Private Service Access: peering for Cloud SQL Private IP
module "psa" {
  source            = "../../module/service_networking"
  project_id        = var.project_id
  network_self_link = module.net.vpc_self_link
  name_prefix       = local.name_prefix
}

# Serverless VPC Access connector
module "connector" {
  source       = "../../module/vpc_connector"
  name_prefix  = local.name_prefix
  region       = var.region
  network_name = module.net.vpc_name
  cidr         = "10.8.0.0/28"
}

module "iam" {
  source                 = "../../module/iam_run"
  project_id             = var.project_id
  name_prefix            = local.name_prefix
  grant_secret_accessor  = false
}

module "sql" {
  source                = "../../module/sql"
  project_id            = var.project_id
  region                = var.region
  name_prefix           = local.name_prefix
  vpc_self_link         = module.net.vpc_self_link

  db_name               = var.app_name
  db_user               = "${var.app_name}_user"
  db_tier               = var.db_tier
  backup_retention_days = var.backup_retention_days
  deletion_protection   = var.deletion_protection
  enable_debug_logging  = var.enable_debug_logging

  depends_on = [module.psa]
}

module "backend" {
  source                = "../../module/run_backend"
  region                = var.region
  service_name          = "${local.name_prefix}-backend"
  image                 = var.backend_image
  service_account_email = module.iam.run_sa_email
  vpc_connector_name    = module.connector.name

  environment           = var.environment
  enable_debug_logging  = var.enable_debug_logging
  max_scale             = 5
  public_invoker        = true

  db_host               = module.sql.private_ip
  db_port               = 5432
  db_name               = module.sql.db_name
  db_user               = module.sql.db_user
  db_password           = module.sql.db_password

  depends_on            = [module.apis]
}


output "backend_url"  { value = module.backend.url }
output "frontend_url" { value = try(module.frontend[0].url, null) }
output "cloudsql_private_ip" { value = module.sql.private_ip }
