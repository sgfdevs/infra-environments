variable "zone_name" {
  type = string
}

variable "comment" {
  description = "Comment applied to managed DNS records"
  type        = string
}

variable "public_edge_target" {
  description = "Shared edge target hostname for public platform CNAMEs"
  type        = string
}
