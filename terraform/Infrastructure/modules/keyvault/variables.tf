variable "kv_name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "secrets" {
  description = "Map of secret names and values"
  type        = map(string)
  default     = {}
}
