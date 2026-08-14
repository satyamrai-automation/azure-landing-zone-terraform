rgs = {
  rg1 = {
    name     = "rg-notebook"
    location = "centralindia"
  }
}

vnets = {
  v1 = {
    name                = "Notevnet"
    location            = "centralindia"
    resource_group_name = "rg-notebook"
    address_space       = ["10.22.0.0/16"]
  }
}

pips = {

  pip3 = {
    name                = "bastion-pip"
    resource_group_name = "rg-notebook"
    location            = "centralindia"
    allocation_method   = "Static"

  }
  pip4 = {
    name                = "appgw-pip"
    resource_group_name = "rg-notebook"
    location            = "centralindia"
    allocation_method   = "Static"

  }
}

subnets = {
  s1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "rg-notebook"
    virtual_network_name = "Notevnet"
    address_prefixes     = ["10.22.1.0/24"]
  }
  s2 = {
    name                 = "backend-subnet"
    resource_group_name  = "rg-notebook"
    virtual_network_name = "Notevnet"
    address_prefixes     = ["10.22.2.0/24"]
  }
  s3 = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "rg-notebook"
    virtual_network_name = "Notevnet"
    address_prefixes     = ["10.22.3.0/26"]
  }
  s4 = {
    name                 = "AppGwSubnet"
    resource_group_name  = "rg-notebook"
    virtual_network_name = "Notevnet"
    address_prefixes     = ["10.22.4.0/24"]
  }
}

vms = {
  vm1 = {
    nic_name            = "frontend-nic"
    location            = "centralindia"
    resource_group_name = "rg-notebook"
    vnet_name           = "Notevnet"
    subnet_name         = "frontend-subnet"

    vm_name         = "frontend-vm"
    vm_size         = "Standard_F1als_v7"
    admin_username  = "Satyam"
    admin_password  = "satyam@123456"
    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"
  }

  vm2 = {
    nic_name            = "backend-nic"
    location            = "centralindia"
    resource_group_name = "rg-notebook"
    vnet_name           = "Notevnet"
    subnet_name         = "backend-subnet"

    vm_name         = "backend-vm"
    vm_size         = "Standard_F1als_v7"
    admin_username  = "Satyam"
    admin_password  = "satyam@123456"
    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts"
    image_version   = "latest"
  }
}

nsgs = {
  nsg1 = {
    name                = "frontend-nsg"
    location            = "centralindia"
    resource_group_name = "rg-notebook"
  }
  nsg2 = {
    name                = "backend-nsg"
    location            = "centralindia"
    resource_group_name = "rg-notebook"
  }
}

nsg_associations = {
  assoc1 = {
    subnet_name         = "frontend-subnet"
    vnet_name           = "Notevnet"
    resource_group_name = "rg-notebook"
    nsg_name            = "frontend-nsg"
  }
  assoc2 = {
    subnet_name         = "backend-subnet"
    vnet_name           = "Notevnet"
    resource_group_name = "rg-notebook"
    nsg_name            = "backend-nsg"
  }
}

bastions = {
  bastion1 = {
    name                = "my-bastion"
    location            = "centralindia"
    resource_group_name = "rg-notebook"
    vnet_name           = "Notevnet"
    pip_name            = "bastion-pip"
  }
}

app_gateways = {
  appgw1 = {
    name                = "my-appgw"
    location            = "centralindia"
    resource_group_name = "rg-notebook"
    vnet_name           = "Notevnet"
    subnet_name         = "AppGwSubnet"
    pip_name            = "appgw-pip"
  }
}
