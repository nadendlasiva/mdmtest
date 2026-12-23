data "azurerm_resource_group" "rg" {
  name = "rg-t-weu-mdm-001"
}

resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-t-weu-mdm-001"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name

  address_space = ["10.0.0.0/16"]

  tags = {
    Environment = "Test"
    CreatedBy   = "Terraform"
  }
}

resource "azurerm_subnet" "subnet" {
  name                 = "snet-t-weu-mdm-001"
  resource_group_name  = data.azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}