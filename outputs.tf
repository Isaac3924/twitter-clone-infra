output "cloud_run_url" {
  description = "The public URL of the Terraform-managed API"
  value       = google_cloud_run_v2_service.api.uri
}