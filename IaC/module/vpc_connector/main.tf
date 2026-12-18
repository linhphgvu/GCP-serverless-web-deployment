resource "random_id" "suffix" { byte_length = 2 }

resource "google_vpc_access_connector" "this" {
  name          = "${substr(var.name_prefix, 0, 8)}-cn-${random_id.suffix.hex}"
  region        = var.region
  network       = var.network_name
  ip_cidr_range = var.cidr
  min_throughput = 200
  max_throughput = 300
}
