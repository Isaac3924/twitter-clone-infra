provider "google" {
  project = "twitter-clone-api"
  region = "us-central1"
  credentials = file("gcp-key.json")
}