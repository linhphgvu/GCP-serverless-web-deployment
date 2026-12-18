
module "datadog-integration" {
  source                    = "./gcp-datadog-module"
  project_id                = "prj-application-infra"
  dataflow_job_name         = "datadog-export-job"
  dataflow_temp_bucket_name = "pg-tutorials-dev"
  topic_name                = "datadog-export-topic"
  subscription_name         = "datadog-export-sub"
  vpc_name                  = "tutorials-dev-vpc"
  subnet_name               = "tutorials-dev-vpc-subnet"
  subnet_region             = "asia-southeast1" 
  datadog_api_key           = var.datadog_api_key
  datadog_site_url          = "https://http-intake.logs.us5.datadoghq.com"
  log_sink_in_folder        = false
  folder_id                 = ""
  inclusion_filter          = ""
}
