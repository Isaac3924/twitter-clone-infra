# Twitter Clone Infrastructure 🏗️

This repository contains the Infrastucture as Code (IaC) configurations for the Twitter Clone ecosystem It completely decouples infrastructure provisioning from application deployment,ensuring a reproducible, secure, and scalable cloud environment.

## 🛠 Tech Stack
* **Tooling:** Terraform
* **Cloud Provider:** Google Cloud Platform (GCP)
* **State Management:** Remote state stored securely in a dedicated Google Cloud Storage (GCS) bucket.

## 🗺️ Managed Resources:
This Terraform configuration actively manages the following foundational GCP resources:
* **API Enablement:** Automatically provisions `run.googleapis.com`, `iam.googleapis.com`, and `cloudbuild.googleapis.com`.
* **Identity and Access Management (IAM):** Enforces the principle of least privilege by provisioning dedicated Service Accounts for CI/CD pipelines.
* **Role Bindings:** Manages strict IAM role assignments (e.g. `roles/run.admin`, `roles/iam.serviceAccountUser`) to secure automated deployment flows.
* **Compute Shells:** Provisions the serverless Cloud Run environments that host the backend API containers.

## 🚀 Local Execution
To modify or apply infrastucture locally, you must have the Terraform CLI installed and a valid GCP Service Account JSON key with the `Editor` and `Project IAM Admin` roles.

### 1. Initialize the working directory
Connects to the remote GCS state bucket:
`terraform init`

### 2. Review the execution plan
Generates a dry-run of the proposed infrastructure changes:
`terraform plan`

### 3. Apply the configuration
Provisions the resources in Google Cloud:
`terraform apply`