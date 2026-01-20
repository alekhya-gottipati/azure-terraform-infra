variable "rg_name" {}
variable "location" {}
variable "vm_name" {}
variable "vm_size" {}
variable "admin_user" {}
variable "ssh_pub_key" {}
variable "subnet_id" {}
variable "nsg_id" {}


# Autoscale policy (simulation)
# resource "azurerm_monitor_autoscale_setting" "this" {
#   min = var.min_instances
#   max = var.max_instances
# }