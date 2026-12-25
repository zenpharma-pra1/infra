variable "db_password" {
  description = "Master password for the RDS PostgreSQL database"
  type        = string
  sensitive   = true
}

variable "jwt_secret" {
  description = "JWT signing secret for the application"
  type        = string
  sensitive   = true
}

variable "github_org" {
  description = "GitHub username or organization that owns frontend and backend"
  type        = string
  default     = "zenpharma"
}

variable "github_actions_oidc_provider_arn" {
  description = "ARN of the existing GitHub Actions IAM OIDC provider"
  type        = string
  default     = "arn:aws:iam::902651842240:oidc-provider/token.actions.githubusercontent.com"

  validation {
    condition     = length(trimspace(var.github_actions_oidc_provider_arn)) > 0
    error_message = "Set github_actions_oidc_provider_arn to the ARN of the existing GitHub Actions OIDC provider."
  }
}

variable "ecr_repositories" {
  description = "List of GitHub repositories to create"
  type        = list(string)
  default = [
    "api-gateway",
    "auth-service",
    "drug-catalog-service",
    "inventory-service",
    "manufacturing-service",
    "notification-service",
    "pharma-ui",
    "supplier-service",
    "qc-service",
  ]
}