 variable "nics" {}
data "azurerm_subnet" "mksubnet" {
    for_each = var.nics
  name                 = each.value.subnet_name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
}
resource "azurerm_network_interface" "mknic" {
    for_each = var.nics
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.mksubnet[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

data "azurerm_network_interface" "mknic" {
    for_each = var.nics
    name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
  
}

resource "azurerm_linux_virtual_machine" "mkvml" {
    for_each = var.nics
  name                = each.value.m_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = "Standard_D2as_v5"
  admin_username      = each.value.admin_username
  admin_password = each.value.admin_password
  disable_password_authentication = false
  network_interface_ids = [
    data.azurerm_network_interface.mknic[each.key].id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}