locals {
  primary_domain = one(var.domains)
}

#global IPv4 for LB
resource "google_compute_global_address" "lb_ip" {
  name = "lb-ip"
}

# SSL cert
resource "google_compute_managed_ssl_certificate" "cert" {
  name = "lb-cert"
  managed { domains = var.domains }
}

#serverless NEG
resource "google_compute_region_network_endpoint_group" "cr_neg" {
  name                  = "neg-${var.service_name}"
  region                = var.region
  network_endpoint_type = "SERVERLESS"
  cloud_run { service = var.service_name }
}

# backend service 
resource "google_compute_backend_service" "be" {
  name                  = "lb-be"
  load_balancing_scheme = "EXTERNAL_MANAGED"
  protocol              = "HTTP"
  log_config { 
    enable = true
    sample_rate = 1.0 
    }
}

#URL map
resource "google_compute_url_map" "urlmap" {
  name            = "lb-map"
  default_service = google_compute_backend_service.be.id
}

# HTTPS proxy 
resource "google_compute_target_https_proxy" "https_proxy" {
  name             = "lb-https-proxy"
  url_map          = google_compute_url_map.urlmap.id
  ssl_certificates = [google_compute_managed_ssl_certificate.cert.id]
}

# global forwarding rule
resource "google_compute_global_forwarding_rule" "https_fr" {
  name             = "lb-https-fr"
  target           = google_compute_target_https_proxy.https_proxy.id
  ip_address       = google_compute_global_address.lb_ip.address
  port_range       = "443"
  load_balancing_scheme = "EXTERNAL_MANAGED"
  ip_protocol           = "TCP"
  
}

data "google_dns_managed_zone" "zone" {
   name    = "vitlab-site"
}

resource "google_dns_record_set" "a_records" {
  for_each     = toset(var.domains)
  name         = "${each.value}."
  type         = "A"
  ttl          = 300
  managed_zone = data.google_dns_managed_zone.zone.name  
  rrdatas = [google_compute_global_address.lb_ip.address]     
}