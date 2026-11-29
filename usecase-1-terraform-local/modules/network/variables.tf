variable "project_id" {
  type = string
}
variable "network_name" {
  type = string
}
variable "subnet_name" {
  type = string
}
variable "region" {
  type = string
}
variable "subnet_cidr" {
  type = string
}
variable "routing_mode" {
  type    = string
  default = "REGIONAL"
  validation {
    condition     = contains(["REGIONAL", "GLOBAL"], var.routing_mode)
    error_message = "routing_mode must be REGIONAL or GLOBAL."
  }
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