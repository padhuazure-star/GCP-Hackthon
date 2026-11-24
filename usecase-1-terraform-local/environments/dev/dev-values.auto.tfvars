project_id    = "project-6310d550-060c-4d43-9ac"
region        = "asia-south1"
zone          = "asia-south1-a"
environment   = "dev"
network_name  = "hackathon-dev-vpc"
subnet_cidr   = "10.10.1.0/24"
bucket_name   = "gcp-dev-hackathon"
create_compute = true
create_storage = false
labels = {
  owner = "hackathon"
  team  = "platform"
}