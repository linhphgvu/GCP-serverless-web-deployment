variable "app_name" {
  description = "value"
  type        = string
  default     = "tutorials"
}

variable "environment" {
  description = "dev/staging env"
  type        = string
  default     = "dev"
}

variable "region" {
  description = "region"
  type        = string
  default     = "asia-southeast1"
}

variable "project_id" {
  description = "project id"
  type        = string
  default     = "prj-application-infra"
}

variable "backend_image" { type = string }
variable "frontend_image" {
  type    = string
  default = null
}

variable "db_tier" {
  type    = string
  default = "db-f1-micro"
}
variable "backup_retention_days" {
  type    = number
  default = 7
}
variable "enable_debug_logging" {
  type    = bool
  default = true
}
variable "deletion_protection" {
  type    = bool
  default = false
}