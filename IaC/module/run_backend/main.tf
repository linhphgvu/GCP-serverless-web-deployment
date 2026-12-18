resource "google_cloud_run_service" "svc" {
  name     = var.service_name
  location = var.region

  template {
    metadata {
      annotations = {
        "autoscaling.knative.dev/maxScale"      = tostring(var.max_scale)
        "run.googleapis.com/vpc-access-connector" = var.vpc_connector_name
        "run.googleapis.com/vpc-access-egress"    = "private-ranges-only"
      }
    }
    spec {
      service_account_name = var.service_account_email

      containers {
        image = var.image

        ports { 
            container_port = 8080 
            }


        env { 
            name = "NODE_ENV"    
            value = var.environment 
            }
        
        env { 
            name = "LOG_LEVEL"   
            value = (var.enable_debug_logging ? "debug" : "info") 
            }

        env { 
            name = "DB_HOST"     
            value = var.db_host 
            }
        env { 
            name = "DB_PORT"     
            value = tostring(var.db_port) 
            }
        env { 
            name = "DB_NAME"     
            value = var.db_name 
        }
        env { 
            name = "DB_USER"     
            value = var.db_user 
            }
        env { 
            name = "DB_PASSWORD" 
            value = var.db_password 
            }
      }
    }
  }

  traffic { 
    percent = 100
    latest_revision = true 
    }
}

resource "google_cloud_run_service_iam_member" "public" {
  count    = var.public_invoker ? 1 : 0
  service  = google_cloud_run_service.svc.name
  location = var.region
  role     = "roles/run.invoker"
  member   = "allUsers"
}
