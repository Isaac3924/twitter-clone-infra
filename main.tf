provider "google" {
  project     = var.project_id
  region      = "us-central1"
  credentials = file("gcp-key.json")
}

# ------------------------------------------------------------------------------
# 1. ENABLE REQUIRED GCP APIS
# ------------------------------------------------------------------------------

resource "google_project_service" "run_api" {
  service            = "run.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "iam_api" {
  service            = "iam.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "cloudbuild_api" {
  service            = "cloudbuild.googleapis.com"
  disable_on_destroy = false
}

# ------------------------------------------------------------------------------
# 2. CREATE GITHUB ACTIONS SERVICE ACCOUNT
# ------------------------------------------------------------------------------
resource "google_service_account" "github_actions" {
  account_id   = "github-actions-tf-deployer"
  display_name = "GitHub Actions Deployer (Managed by Terraform)"
  description  = "Service account used by GitHub Actions CI/CD to deploy the API to Cloud Run"
}

# ------------------------------------------------------------------------------
# 3. GRANT PERMISSIONS TO THE SERVICE ACCOUNT
# ------------------------------------------------------------------------------
resource "google_project_iam_member" "run_admin" {
  project = var.project_id
  role    = "roles/run.admin"
  member  = "serviceAccount:${google_service_account.github_actions.email}"
}

resource "google_project_iam_member" "service_account_user" {
  project = var.project_id
  role    = "roles/iam.serviceAccountUser"
  member  = "serviceAccount:${google_service_account.github_actions.email}"
}

# ------------------------------------------------------------------------------
# 4. CREATE CLOUD RUN SERVICE
# ------------------------------------------------------------------------------
resource "google_cloud_run_v2_service" "api" {
  name     = "twitter-clone-api-tf"
  location = "us-central1"
  project  = var.project_id

  template {
    containers {
      # This is a temporary placeholder image to get the server booted
      image = "us-docker.pkg.dev/cloudrun/container/hello"

      env {
        name  = "DATABASE_URL"
        value = var.database_url
      }

      env {
        name  = "MEDIA_BUCKET_NAME"
        value = google_storage_bucket.media_bucket.name
      }
    }
  }

  #Tell Terraform to ignore future code deployments from GitHub 
  lifecycle {
    ignore_changes = [
      template[0].containers[0].image,
    ]
  }
}

# ------------------------------------------------------------------------------
# 5. MAKE THE API PUBLICLY ACCESSIBLE
# ------------------------------------------------------------------------------
resource "google_cloud_run_v2_service_iam_member" "public_access" {
  name     = google_cloud_run_v2_service.api.name
  location = google_cloud_run_v2_service.api.location
  project  = google_cloud_run_v2_service.api.project
  role     = "roles/run.invoker"
  member   = "allUsers"
}