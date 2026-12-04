########################################
# iam module — Service Accounts & IAM bindings (least-privilege runtime SAs)
########################################
resource "google_service_account" "sa_web" {
  account_id   = var.sa_web_name
  display_name = "Kong Web (Next.js/GraphQL) runtime"
}

# Service account for jobs (db-migrate) - kept for future use
resource "google_service_account" "sa_jobs" {
  account_id   = var.sa_jobs_name
  display_name = "Kong Jobs (db-migrate/admin) runtime"
}

# No project-level roles for the runtime service accounts.
# Cloud Run pulls images with its own service agent, and the app reads no
# secrets from Secret Manager, so project-wide artifactregistry.reader and
# secretmanager.secretAccessor only widened the blast radius of a web
# compromise (they exposed every image in the project).
# Grant narrowly scoped, resource-level roles here if a need arises.
