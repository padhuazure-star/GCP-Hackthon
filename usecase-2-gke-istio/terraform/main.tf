module "network" {
  source         = "./modules/network"
  project_id     = var.project_id
  region         = var.region
  network_name   = var.network_name
  subnet_name    = var.subnet_name
  subnet_cidr    = var.subnet_cidr
  pods_cidr      = var.pods_cidr
  services_cidr  = var.services_cidr
}

module "gke" {
  source              = "./modules/gke"
  project_id          = var.project_id
  region              = var.region
  cluster_name        = var.cluster_name
  network             = module.network.network_name
  subnetwork          = module.network.subnet_name
  pods_range_name     = module.network.pods_range_name
  services_range_name = module.network.services_range_name
  release_channel     = var.release_channel
  deletion_protection = var.deletion_protection
  labels              = var.labels
}

output "cluster_name" {
  value = module.gke.cluster_name
}
output "workload_identity_pool" {
  value = module.gke.workload_identity_pool
}
