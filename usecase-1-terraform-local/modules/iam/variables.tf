variable "project_id" {
  type = string
}
variable "role_id" {
  type = string
}
variable "title" {
  type = string
}
variable "description" {
  type    = string
  default = "Managed by Terraform"
}
variable "permissions" {
  type = list(string)
}
variable "member" {
  type = string
}
