package terraform.gcp.storage

deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "google_storage_bucket"
  after := resource.change.after
  after.public_access_prevention != "enforced"
  msg := sprintf("Bucket %s must enforce public access prevention", [resource.name])
}
