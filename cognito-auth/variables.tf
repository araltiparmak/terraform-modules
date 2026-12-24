variable "name_prefix" {
  description = "Prefix for resource names, e.g. app-prod"
  type        = string
}

variable "google_client_id" {
  description = "Google OAuth client id (Google Cloud Console)"
  type        = string
}

variable "google_client_secret" {
  description = "Google OAuth client secret"
  type        = string
  sensitive   = true
}

variable "callback_urls" {
  description = "Allowed OAuth callback URLs (frontend origins)"
  type        = list(string)
}

variable "logout_urls" {
  description = "Allowed sign-out redirect URLs"
  type        = list(string)
}

variable "id_token_validity_hours" {
  description = "Lifetime of the ID and access tokens, in hours"
  type        = number
  default     = 1
}

variable "refresh_token_validity_days" {
  description = "Lifetime of the refresh token, in days"
  type        = number
  default     = 30
}

variable "tags" {
  description = "Tags applied to the user pool"
  type        = map(string)
  default     = {}
}
