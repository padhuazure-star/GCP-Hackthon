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
variable "zone" {
  type    = string
  default = "asia-south1-a"
}
variable "environment" {
  type = string
}
variable "network_name" {
  type = string
}
variable "subnet_cidr" {
  type = string
}
variable "bucket_name" {
  type = string
}
variable "create_compute" {
  type    = bool
  default = false
}
variable "create_storage" {
  type    = bool
  default = false
}
variable "labels" {
  type    = map(string)
  default = {}
}
variable "secondary_ip_ranges" {
  type = list(object({
    range_name    = string
    ip_cidr_range = string
  }))
  default = []
}