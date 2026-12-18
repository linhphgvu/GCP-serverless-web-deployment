terraform {
  backend "gcs" {
    bucket = "prj-application-infra-terraform-state"
    prefix = "terraform/dev"
  }
}
