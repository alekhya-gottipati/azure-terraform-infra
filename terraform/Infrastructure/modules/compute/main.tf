########################################
# Compute Module
# - Virtual Machine definition
# - Scaling-ready structure
# - Monitoring-ready placeholders
########################################

variable "vm_name" {
  type = string
}

variable "vm_size" {
  type    = string
  default = "Standard_DS1_v2"
}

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

########################################
# Virtual Machine (Primary Compute)
########################################

resource "azurerm_linux_virtual_machine" "this" {
  name                = var.vm_name
  location            = "eastus"
  resource_group_name = "rg-sample"
  size                = var.vm_size
  admin_username      = "adminuser"

  network_interface_ids = [
    "nic-placeholder-id"
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts"
    version   = "latest"
  }

  ########################################
  # Security / Secrets intentionally omitted
  ########################################
}

########################################
# Autoscaling (Structure Only)
########################################

# resource "azurerm_monitor_autoscale_setting" "this" {
#   count = var.enable_autoscale ? 1 : 0
#
#   name                = "${var.vm_name}-autoscale"
#   resource_group_name = "rg-sample"
#   location            = "eastus"
#   target_resource_id  = azurerm_linux_virtual_machine.this.id
#
#   profile {
#     name = "default"
#
#     capacity {
#       minimum = var.min_instances
#       maximum = var.max_instances
#       default = var.min_instances
#     }
#   }
# }

########################################
# Outputs
########################################

output "vm_id" {
  value = azurerm_linux_virtual_machine.this.id
}

output "autoscale_enabled" {
  value = var.enable_autoscale
}
