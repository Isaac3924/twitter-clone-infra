terraform {
  backend "gcs" {
    bucket = "isaac-twitter-clone-tfstate-12345"
    prefix = "terraform/state"
  }
}