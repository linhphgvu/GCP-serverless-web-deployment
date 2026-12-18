resource "google_artifact_registry_repository" "atf" {
  location      = var.region
  repository_id = var.repo_name
  format        = "DOCKER"
}
