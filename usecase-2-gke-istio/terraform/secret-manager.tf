resource "google_secret_manager_secret" "payment_api_key" {
  project   = var.project_id
  secret_id = "payment-api-key"

  replication {
    auto {}
  }

  labels = var.labels
}

resource "google_secret_manager_secret_iam_member" "payment_secret_access" {
  project   = var.project_id
  secret_id = google_secret_manager_secret.payment_api_key.secret_id
  role      = "roles/secretmanager.secretAccessor"

  member = "serviceAccount:payment-workload@${var.project_id}.iam.gserviceaccount.com"

  depends_on = [module.payment_iam]
}

output "payment_secret_id" {
  value = google_secret_manager_secret.payment_api_key.id
}