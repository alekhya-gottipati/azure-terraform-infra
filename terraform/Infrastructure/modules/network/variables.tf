variable "rg_name" {}
variable "location" {}
variable "vnet_name" {}
variable "address_space" {}
variable "subnet_name" {}
variable "subnet_prefix" {}
variable "nsg_name" {}
variable "environment" {
  description = "Deployment environment (dev, prod)"
  type        = string
  default     = "dev"
}
