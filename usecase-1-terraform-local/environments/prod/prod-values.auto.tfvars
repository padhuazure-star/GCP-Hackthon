project_id     = "your-gcp-project-id"
region         = "asia-south1"
zone           = "asia-south1-a"
environment    = "prod"
network_name   = "hackathon-prod-vpc"
subnet_cidr    = "10.20.1.0/24"
bucket_name    = "your-gcp-project-id-prod-hackathon"
create_compute = false
create_storage = false
labels = {
  owner = "hackathon"
  team  = "platform"
}
