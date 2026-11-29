resource "google_artifact_registry_repository" "apps" {
  project       = var.project_id
  location      = var.region
  repository_id = "hackathon-apps"
  description   = "Docker repository for hackathon microservices"
  format        = "DOCKER"

  labels = var.labels
}

resource "google_artifact_registry_repository_iam_member" "gke_reader" {
  project    = var.project_id
  location   = google_artifact_registry_repository.apps.location
  repository = google_artifact_registry_repository.apps.name

  role   = "roles/artifactregistry.reader"
  member = "serviceAccount:hackathon-gke-node-sa@${var.project_id}.iam.gserviceaccount.com"

  depends_on = [module.gke]
}