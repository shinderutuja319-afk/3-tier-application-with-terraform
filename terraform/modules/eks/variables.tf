variable "project_name" {
  type = string
}

variable "cluster_role_arn" {
  type = string
}

variable "node_role_arn" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "cluster_version" {
  type    = string
  default = "1.37"
}
variable "cluster_endpoint_public_access_cidrs" {
  description = "Allowed public IP CIDRs for EKS API access"
  type        = list(string)
}
