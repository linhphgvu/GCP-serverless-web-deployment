output "lb_ip"          { value = google_compute_global_address.lb_ip.address }
output "https_hostname" { value = local.primary_domain }
output "forwarding_rule_name" { value = google_compute_global_forwarding_rule.https_fr.name }
output "url_map"        { value = google_compute_url_map.urlmap.name }
output "lb-rrdatas" {
    value = google_compute_global_address.lb_ip.address
}