variable "project_id" {
  type = string
}
variable "kubernetes_namespace" {
  type = string
}
variable "kubernetes_service_account" {
  type = string
}
variable "google_service_account_id" {
  type = string
}
variable "google_service_account_display_name" {
  type    = string
  default = "GKE workload identity service account"
}
variable "roles" {
  type    = list(string)
  default = []
}
