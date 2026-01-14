variable "enable_autoscale" {
  type    = bool
  default = false
}

variable "min_instances" {
  type    = number
  default = 1
}

variable "max_instances" {
  type    = number
  default = 3
}

# Autoscale policy (simulation)
# resource "azurerm_monitor_autoscale_setting" "this" {
#   min = var.min_instances
#   max = var.max_instances
# }