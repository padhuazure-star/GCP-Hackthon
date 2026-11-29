variable "project_id" {
  type = string
}
variable "name" {
  type = string
}
variable "zone" {
  type = string
}
variable "machine_type" {
  type    = string
  default = "e2-micro"
}
variable "subnet_self_link" {
  type = string
}
variable "service_account_email" {
  type    = string
  default = null
}
variable "tags" {
  type    = list(string)
  default = ["managed-by-terraform"]
}
variable "labels" {
  type    = map(string)
  default = {}
}
variable "startup_script" {
  type    = string
  default = ""
}
