resource "azurerm_network_interface" "nic" {
    for_each = var.nic_child
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  dynamic "ip_configuration" {
    for_each = each.value.ip_configuration
    content {
    name                          = ip_configuration.value.ip_name
    subnet_id                     = data.azurerm_subnet.subnetdata[each.key].id
    private_ip_address_allocation = ip_configuration.value.pip_allocation
    public_ip_address_id = data.azurerm_public_ip.pipdata[each.key].id
    }
  }
}

data "azurerm_subnet" "subnetdata" {
  for_each = var.nic_child
  name                 = each.value.subnetdatname
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.rg_name
}


data "azurerm_public_ip" "pipdata" {
  for_each = var.nic_child
  name                = each.value.pipdataname
  resource_group_name = each.value.rg_name
}
