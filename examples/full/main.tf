resource "azurerm_resource_group" "vnetrg" {
  name     = "rg-vnet-example"
  location = "germanywestcentral"
}

module "vnet-test" {
  source              = "CloudAstro/virtual-network/azurerm"
  name                = "vnet-test"
  location            = azurerm_resource_group.vnetrg.location
  resource_group_name = azurerm_resource_group.vnetrg.name
  address_space       = ["10.10.0.0/24"]
}

module "snet-test" {
  source               = "CloudAstro/subnet/azurerm"
  name                 = "snet-test"
  resource_group_name  = azurerm_resource_group.vnetrg.name
  virtual_network_name = module.vnet-test.virtual_network.name
  address_prefixes     = ["10.10.0.0/24"]
}

module "route-table" {
  source                        = "../../"
  name                          = "rt-example"
  location                      = azurerm_resource_group.vnetrg.location
  resource_group_name           = azurerm_resource_group.vnetrg.name
  subnet_id                     = module.snet-test.subnet.id
  bgp_route_propagation_enabled = true

  tags = {
    environment = "test"
  }

  routes = {
    "route1" = {
      address_prefix         = "8.8.8.8/32"
      next_hop_type          = "VirtualAppliance"
      next_hop_in_ip_address = "10.10.0.1"
    }
  }
}
