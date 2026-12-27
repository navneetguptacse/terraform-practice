variable "region" {
  type = string
}

variable "access_key" {
  type      = string
  sensitive = true
  default   = null
}

variable "secret_key" {
  type      = string
  sensitive = true
  default   = null
}

variable "bucket_name" {
  type = string
}

variable "bucket_count" {
  description = "Total number of S3 buckets to manage."
  type        = number
  default     = 1
  nullable    = false

  validation {
    condition     = var.bucket_count >= 1 && floor(var.bucket_count) == var.bucket_count
    error_message = "bucket_count must be a positive whole number."
  }
}
