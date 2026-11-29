variable "project_id" {
  type = string
  validation {
    condition     = var.project_id != "your-gcp-project-id" && length(trimspace(var.project_id)) > 0
    error_message = "Set project_id in the environment values file to your existing GCP project ID."
  }
}
variable "region" {
  type    = string
  default = "asia-south1"
}
variable "environment" {
  type    = string
  default = "dev"
}
variable "cluster_name" {
  type    = string
  default = "hackathon-gke"
}
variable "network_name" {
  type    = string
  default = "hackathon-gke-vpc"
}
variable "subnet_name" {
  type    = string
  default = "hackathon-gke-subnet"
}
variable "subnet_cidr" {
  type    = string
  default = "10.30.0.0/20"
}
variable "pods_cidr" {
  type    = string
  default = "10.40.0.0/16"
}
variable "services_cidr" {
  type    = string
  default = "10.50.0.0/20"
}
variable "release_channel" {
  type    = string
  default = "REGULAR"
  validation {
    condition     = contains(["RAPID", "REGULAR", "STABLE"], var.release_channel)
    error_message = "Choose RAPID, REGULAR or STABLE."
  }
}
variable "deletion_protection" {
  type    = bool
  default = true
}
variable "labels" {
  type = map(string)
  default = {
    managed_by = "terraform"
    project    = "gke-hackathon"
  }
}
variable "authorized_network_cidr" {
  description = "Authorized local network CIDR"
  type        = string
  sensitive   = true
}