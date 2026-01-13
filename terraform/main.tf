resource "azurerm_network_interface" "nic" {
  name                = "nic-dev-vm01"
  location            = var.location
  resource_group_name = module.network.rg_name
  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = module.network.subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

/*
resource "azurerm_template_deployment" "policy" {
  name                = "policy-deployment"
  resource_group_name = azurerm_resource_group.rg.name
  deployment_mode     = "Incremental"
  template_body       = file("${path.module}/policy.json")
}
*/

module "network" {
  environment   = var.environment
  source        = "./modules/network"
  rg_name       = var.rg_name
  location      = var.location
  vnet_name     = var.vnet_name
  address_space = var.address_space
  subnet_name   = var.subnet_name
  subnet_prefix = var.subnet_prefix
  nsg_name      = var.nsg_name
}

module "storage" {
  source       = "./modules/storage"
  storage_name = var.storage_name
  rg_name      = module.network.rg_name
  location     = var.location
}

module "vm" {
  source      = "./modules/compute"
  vm_name     = var.vm_name
  rg_name     = module.network.rg_name
  location    = var.location
  vm_size     = var.vm_size
  admin_user  = var.admin_user
  ssh_pub_key = var.ssh_pub_key
  nic_id      = azurerm_network_interface.nic.id
}
