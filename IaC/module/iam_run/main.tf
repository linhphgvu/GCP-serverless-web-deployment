resource "google_service_account" "run_sa" {
  account_id   = "${var.name_prefix}-run-sa"
  display_name = "Cloud Run SA for ${var.name_prefix}"
}

resource "google_project_iam_member" "ar_reader" {
  project = var.project_id
  role    = "roles/artifactregistry.reader"
  member  = "serviceAccount:${google_service_account.run_sa.email}"
}

resource "google_project_iam_member" "vpcaccess_user" {
  project = var.project_id
  role    = "roles/vpcaccess.user"
  member  = "serviceAccount:${google_service_account.run_sa.email}"
}

# Secret Manager accessor (set var.grant_secret_accessor = true)
resource "google_project_iam_member" "secret_accessor" {
  count   = var.grant_secret_accessor ? 1 : 0
  project = var.project_id
  role    = "roles/secretmanager.secretAccessor"
  member  = "serviceAccount:${google_service_account.run_sa.email}"
}
