project_id          = "project-6310d550-060c-4d43-9ac"
region              = "asia-south1"
environment         = "dev"
cluster_name        = "hackathon-gke-dev"
network_name        = "hackathon-dev-vpc"
subnet_name         = "hackathon-dev-subnet"
subnet_cidr         = "10.10.1.0/24"
pods_cidr           = "10.20.0.0/16"
services_cidr       = "10.30.0.0/20"
release_channel     = "REGULAR"
deletion_protection = false

labels = {
  managed_by = "terraform"
  project    = "gke-hackathon"
}