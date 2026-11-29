resource "google_service_account" "github_cicd" {
  project      = var.project_id
  account_id   = "github-cicd-sa"
  display_name = "GitHub Actions CI/CD Service Account"
}

resource "google_artifact_registry_repository_iam_member" "github_writer" {
  project    = var.project_id
  location   = google_artifact_registry_repository.apps.location
  repository = google_artifact_registry_repository.apps.name

  role   = "roles/artifactregistry.writer"
  member = "serviceAccount:${google_service_account.github_cicd.email}"
}

resource "google_project_iam_member" "github_gke_viewer" {
  project = var.project_id
  role    = "roles/container.clusterViewer"
  member  = "serviceAccount:${google_service_account.github_cicd.email}"
}

output "github_cicd_service_account" {
  value = google_service_account.github_cicd.email
}
