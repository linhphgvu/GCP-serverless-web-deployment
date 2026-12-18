output "url" { value = google_cloud_run_service.svc.status[0].url }
output "service_name" {
  value = google_cloud_run_service.svc.name
}
