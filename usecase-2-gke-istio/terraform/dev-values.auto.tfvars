project_id          = "your-gcp-project-id"
region              = "asia-south1"
environment         = "dev"
cluster_name        = "hackathon-gke-dev"
network_name        = "hackathon-gke-dev-vpc"
subnet_name         = "hackathon-gke-dev-subnet"
subnet_cidr         = "10.30.0.0/20"
pods_cidr           = "10.40.0.0/16"
services_cidr       = "10.50.0.0/20"
release_channel     = "REGULAR"
deletion_protection = false

labels = {
  managed_by = "terraform"
  project = "gke-hackathon"
}
