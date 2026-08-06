rgs = {
  rg01 = {
    resource_group_name = "mkrg01"
    location            = "central india"

  }
  rg02 = {
    resource_group_name = "mkrg02"
    location            = "eastus"

  }
}

vnets = {
  vnet1 = {
    address_space       = ["10.0.0.0/16"]
    resource_group_name = "mkrg01"
    location            = "central india"
    vnet_name           = "mkvnet01"
  }
  vnet2 = {
    address_space       = ["10.2.0.0/16"]
    resource_group_name = "mkrg01"
    location            = "central india"
    vnet_name           = "mkvnet02"
  }
}
subnets = {
  subnet1 = {
    address_prefixes     = ["10.0.1.0/24"]
    resource_group_name  = "mkrg01"
    virtual_network_name = "mkvnet01"
    subnet_name          = "femksubnet01"
  }
  subnet2 = {
    address_prefixes     = ["10.0.2.0/24"]
    resource_group_name  = "mkrg01"
    virtual_network_name = "mkvnet01"
    subnet_name          = "bemksubnet01"
  }
}

nics = {
  nic01 = {
    nic_name             = "mknic01"
    location             = "central india"
    resource_group_name  = "mkrg01"
    m_name               = "vmlmk01"
    admin_username       = "moksh"
    admin_password       = "Moksh1234"
    virtual_network_name = "mkvnet01"
    subnet_name          = "femksubnet01"

  }
  nic02 = {
    nic_name             = "mknic02"
    location             = "central india"
    resource_group_name  = "mkrg01"
    m_name               = "vmlmk02"
    admin_username       = "moksh"
    admin_password       = "Moksh1234"
    virtual_network_name = "mkvnet01"
    subnet_name          = "femksubnet01"

  }
}