
locals { name_prefix = "${lower(var.app_name)}-${lower(var.environment)}" }

module "api" {
  source = "../../module/api"
}
module "artifact_registry" {
  source    = "../../module/artifact_registry"
  region    = var.region
  repo_name = "tutorials-repo"
}

module "network" {
  source     = "../../module/network"
  name       = "${local.name_prefix}-vpc"
  region     = var.region
  depends_on = [module.api]
  # outputs: vpc_self_link, subnetwork
}

module "service_networking" {
  source            = "../../module/service_networking"
  project_id        = var.project_id
  network_self_link = module.network.vpc_self_link
  name_prefix       = local.name_prefix
  depends_on        = [module.api, module.network]
}

module "vpc_connector" {
  source       = "../../module/vpc_connector"
  network_name = module.network.vpc_name
  name_prefix  = local.name_prefix
  region       = var.region
  cidr         = "10.8.0.0/28"
  depends_on   = [module.api, module.network]
}

module "iam_run" {
  source      = "../../module/iam_run"
  project_id  = var.project_id
  name_prefix = local.name_prefix
  # outputs: run_sa_email
}

module "sql" {
  source        = "../../module/sql"
  project_id    = var.project_id
  region        = var.region
  name_prefix   = local.name_prefix
  vpc_self_link = module.network.vpc_self_link
  db_tier       = var.db_tier
  depends_on    = [module.api, module.service_networking]
  # outputs: private_ip, db_name, db_user, db_password
}

module "run_backend" {
  source                = "../../module/run_backend"
  region                = var.region
  service_name          = "${local.name_prefix}-api"
  image                 = var.backend_image
  service_account_email = module.iam_run.run_sa_email
  environment           = var.environment
  vpc_connector_name    = module.vpc_connector.name
  db_host               = module.sql.private_ip
  db_port               = 5432
  db_name               = module.sql.db_name
  db_user               = module.sql.db_user
  db_password           = module.sql.db_password

  public_invoker = true
}


module "lb-http" {
  source  = "../../module/lb-http"
  project_id        = var.project_id
  region            = var.region
  service_name = module.run_backend.service_name
  domains = ["tutorial.vitlab.site"]
  dns_zone       = "vitlab-site"
}

