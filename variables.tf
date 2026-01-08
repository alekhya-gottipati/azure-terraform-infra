# Root module variables
variable "rg_name" {}
variable "location" {}
variable "vnet_name" {}
variable "address_space" {}
variable "subnet_name" {}
variable "subnet_prefix" {}
variable "nsg_name" {}
variable "storage_name" {}
variable "vm_name" {}
variable "vm_size" {}
variable "admin_user" {}
variable "ssh_pub_key" {}
variable "environment" {
  type = string
}