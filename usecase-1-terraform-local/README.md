# Use Case 1 – Local Terraform on GCP
See the root README for login and deployment commands. Dev creates a custom VPC, subnet and private Debian VM. Storage is optional and disabled by default; the existing storage module prevents destruction. Prod has separate local state and compute/storage disabled by default. IAM and OPA examples remain optional.
