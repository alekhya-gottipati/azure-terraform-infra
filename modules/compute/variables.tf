variable "vm_name" {}
variable "rg_name" {}
variable "location" {}
variable "vm_size" {}
variable "admin_user" {}
variable "ssh_pub_key" {}
variable "nic_id" {
      description = "Network Interface ID for the VM"
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev, prod)"
  type        = string
  default     = "dev"
}
