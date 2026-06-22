# 1. Provision the GCS Bucket
resource "google_storage_bucket" "media_bucket" {
  # Bucket names must be globally unique across all of Google Cloud
  # Appending the project ID is standard practice to ensure uniqueness.
  name     = "twitter-clone-media-bucket-${var.project_id}"
  location = "us-central1" # Align this with the Cloud Run region

  # Set to true in order to tear down the environment w/out having to manually delete the photos first
  force_destroy = true

  # Enforces IAM policies across the whole bucket rather than per-file
  uniform_bucket_level_access = true

  # CORS configuration so the React frontend can cleanly render the images
  cors {
    origin          = ["*"] # Can restrict this to the exact Vercel/localhost URL later for security
    method          = ["GET", "OPTIONS"]
    response_header = ["*"]
    max_age_seconds = 3600
  }
}

# 2. Make the bucket Publicly Readable
# This allows anyone visiting the site to actually see the image w/out needing an auth token
resource "google_storage_bucket_iam_member" "public_read" {
  bucket = google_storage_bucket.media_bucket.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}