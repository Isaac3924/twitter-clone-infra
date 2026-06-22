variable "project_id" {
  description = "The GCP Project ID"
  type        = string
  default     = "twitter-clone-api-495419"
}

variable "database_url" {
  description = "The Neon PostgreSAL Database URL"
  type        = string
  sensitive   = true
}