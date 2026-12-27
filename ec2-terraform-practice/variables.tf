variable "instance_name" {
  type = string
}

variable "instance_count" {
  description = "Number of identical EC2 instances to manage."
  type        = number
  default     = 1
  nullable    = false

  validation {
    condition     = var.instance_count >= 1 && floor(var.instance_count) == var.instance_count
    error_message = "Instance_count must be a positive whole number."
  }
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

variable "region" {
  type = string
}

variable "ami" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "key_name" {
  type = string
}

variable "ssh_cidr" {
  type = string
}

variable "volume_size" {
  type = number
}

variable "volume_type" {
  type = string
}
