locals {
  name_prefix = "hackathon-${var.environment}"
  common_labels = merge(var.labels, {
    environment = var.environment
    managed_by  = "terraform"
    project     = "gcp-devops-hackathon"
  })
}

module "network" {
  source              = "../../modules/network"
  project_id          = var.project_id
  network_name        = var.network_name
  subnet_name         = "${local.name_prefix}-subnet"
  region              = var.region
  subnet_cidr         = var.subnet_cidr
  labels              = local.common_labels
  secondary_ip_ranges = var.secondary_ip_ranges
}
module "compute" {
  count            = var.create_compute ? 1 : 0
  source           = "../../modules/compute"
  project_id       = var.project_id
  name             = "${local.name_prefix}-vm"
  zone             = var.zone
  machine_type     = "e2-micro"
  subnet_self_link = module.network.subnet_self_link
  labels           = local.common_labels
}

module "storage" {
  count              = var.create_storage ? 1 : 0
  source             = "../../modules/storage"
  project_id         = var.project_id
  bucket_name        = var.bucket_name
  location           = upper(replace(var.region, "-", "-"))
  labels             = local.common_labels
  versioning_enabled = true
}
