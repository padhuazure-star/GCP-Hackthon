output "network_name" {
  value = data.google_compute_network.this.name
}

output "subnet_name" {
  value = data.google_compute_subnetwork.this.name
}

output "pods_range_name" {
  value = one([
    for r in data.google_compute_subnetwork.this.secondary_ip_range :
    r.range_name if r.ip_cidr_range == var.pods_cidr
  ])
}

output "services_range_name" {
  value = one([
    for r in data.google_compute_subnetwork.this.secondary_ip_range :
    r.range_name if r.ip_cidr_range == var.services_cidr
  ])
}