resource "azurerm_linux_virtual_machine" "vm" {
    for_each = var.vm_child
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password = each.value.admin_password
  network_interface_ids = [ data.azurerm_network_interface.nicdata[each.key].id ]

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

data "azurerm_network_interface" "nicdata" {
    for_each = var.vm_child
  name                = each.value.nicdata_name
  resource_group_name = each.value.rg_name
}