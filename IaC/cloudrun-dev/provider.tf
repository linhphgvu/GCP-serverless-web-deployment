terraform {
  required_version = ">= 1"

  backend "gcs" {
    bucket = "pg-tutorials-dev"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
    datadog = {
      source = "DataDog/datadog"
    }
  }
}



# Configure the Datadog provider
provider "datadog" {
  api_key = var.datadog_api_key
  app_key = var.datadog_app_key
  api_url = "https://api.us5.datadoghq.com"
}

provider "google" {
  project = var.project_id
  region  = var.region
}
