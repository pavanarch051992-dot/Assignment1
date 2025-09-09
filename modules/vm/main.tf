resource "azurerm_resource_group" "virtualmachine" {
  name     = "${terraform.workspace}-resource-group"
  location = "${terraform.workspace}-location"
}

resource "azurerm_virtual_network" "virtualmachine" {
  name                = module.network.main.vnet_name
  address_space       = var.address_space
  location            = azurerm_resource_group.virtualmachine.location
  resource_group_name = azurerm_resource_group.virtualmachine.name
}

resource "azurerm_subnet" "virtualmachine" {
  name                 = "${terraform.workspace}-subnet_name"
  resource_group_name  = azurerm_resource_group.virtualmachine.name
  virtual_network_name = azurerm_virtual_network.virtualmachine.name
  address_prefixes     = var.subnet_address_prefixes
}

resource "azurerm_network_interface" "virtualmachine" {
  name                = module.network.main.nic_name
  location            = azurerm_resource_group.virtualmachine.location
  resource_group_name = azurerm_resource_group.virtualmachine.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.virtualmachine.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "virtualmachine" {
  name                = "${terraform.workspace}-vm_name"
  resource_group_name = azurerm_resource_group.virtualmachine.name
  location            = azurerm_resource_group.virtualmachine.location
  size                = "${terraform.workspace}-vm_size"
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  network_interface_ids = [
    azurerm_network_interface.virtualmachine.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    create_option        = "FromImage"
  }

  source_image_reference {
    publisher = var.image_publisher
    offer     = var.image_offer
    sku       = var.image_sku
    version   = "latest"
  }

  provision_vm_agent = true
  allow_extension_operations = true

  custom_data = file("${path.module}/../../cloud-init/nginx.yaml")
}