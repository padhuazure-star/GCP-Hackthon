package terraform.gcp.labels

deny[msg] {
  resource := input.resource_changes[_]
  startswith(resource.type, "google_")
  after := resource.change.after
  not after.labels.owner
  msg := sprintf("%s must include labels.owner", [resource.name])
}
