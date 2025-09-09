resource "azurerm_virtual_network" "main" {
  name                = "${terraform.workspace}-vnet_name"
  address_space       = var.vnet_address_space
  location            = "${terraform.workspace}-location"
  resource_group_name = "${terraform.workspace}-resource-group"
}

resource "azurerm_subnet" "main" {
  name                 = "${terraform.workspace}-subnet_name"
  resource_group_name  = "${terraform.workspace}-resource-group"
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = var.subnet_address_prefixes
}

resource "azurerm_network_interface" "main" {
  name                = var.nic_name
  location            = "${terraform.workspace}-location"
  resource_group_name = "${terraform.workspace}-resource-group"

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic"
  }
}