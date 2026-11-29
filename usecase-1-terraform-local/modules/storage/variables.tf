variable "project_id" {
  type = string
}
variable "bucket_name" {
  type = string
}
variable "location" {
  type    = string
  default = "ASIA-SOUTH1"
}
variable "labels" {
  type    = map(string)
  default = {}
}
variable "versioning_enabled" {
  type    = bool
  default = true
}
