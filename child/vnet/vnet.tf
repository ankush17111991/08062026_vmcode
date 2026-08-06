
# Create a virtual network within the resource group
resource "azurerm_virtual_network" "mkvnet" {
    for_each = var.vnets
  name                = each.value.vnet_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  address_space       = each.value.address_space
}

variable "vnets" {
  
}