variable "project_id" {
  type = string
}
variable "region" {
  type = string
}
variable "cluster_name" {
  type = string
}
variable "network" {
  type = string
}
variable "subnetwork" {
  type = string
}
variable "pods_range_name" {
  type = string
}
variable "services_range_name" {
  type = string
}
variable "release_channel" {
  type = string
}
variable "deletion_protection" {
  type    = bool
  default = true
}
variable "labels" {
  type    = map(string)
  default = {}
}
variable "authorized_network_cidr" {
  description = "Authorized network for GKE access"
  type        = string
  sensitive   = true
}