variable "project_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "allowed_cidr" {
  description = "IP range allowed to access the web application"
  type        = string
  default     = "0.0.0.0/0"
}
variable "allowed_ssh_cidr" {
  description = "Public IP allowed for SSH access"
  type        = string
}
