module "network" {
  source        = "./modules/network"
  project_id    = var.project_id
  region        = var.region
  network_name  = var.network_name
  subnet_name   = var.subnet_name
  subnet_cidr   = var.subnet_cidr
  pods_cidr     = var.pods_cidr
  services_cidr = var.services_cidr
}

module "gke" {
  source                  = "./modules/gke"
  project_id              = var.project_id
  region                  = var.region
  cluster_name            = var.cluster_name
  network                 = module.network.network_name
  subnetwork              = module.network.subnet_name
  pods_range_name         = module.network.pods_range_name
  services_range_name     = module.network.services_range_name
  release_channel         = var.release_channel
  deletion_protection     = var.deletion_protection
  labels                  = var.labels
  depends_on              = [module.network]
  authorized_network_cidr = var.authorized_network_cidr
}

output "cluster_name" {
  value = module.gke.cluster_name
}
output "workload_identity_pool" {
  value = module.gke.workload_identity_pool
}

module "order_iam" {
  source = "./modules/iam"

  project_id                          = var.project_id
  kubernetes_namespace                = "dev"
  kubernetes_service_account          = "order-ksa"
  google_service_account_id           = "order-workload"
  google_service_account_display_name = "Order Workload Service Account"

  roles = []

  depends_on = [module.gke]
}

module "payment_iam" {
  source = "./modules/iam"

  project_id                          = var.project_id
  kubernetes_namespace                = "dev"
  kubernetes_service_account          = "payment-ksa"
  google_service_account_id           = "payment-workload"
  google_service_account_display_name = "Payment Workload Service Account"

  roles = []

  depends_on = [module.gke]
}