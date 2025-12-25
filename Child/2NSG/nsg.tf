resource "azurerm_network_security_group" "nsg" {
    for_each = var.nsg_child
  name                = each.value.nsg_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

    dynamic "security_rule" {

    for_each = each.value.sec_rule
    content {
    name                       = security_rule.value.sec_rule_name
    priority                   = security_rule.value.priority
    direction                  = security_rule.value.direction
    access                     = security_rule.value.access
    protocol                   = security_rule.value.protocol
    source_port_range          = security_rule.value.spr
    destination_port_range     = security_rule.value.dpr
    source_address_prefix      = security_rule.value.sap
    destination_address_prefix = security_rule.value.sap
  }
  }
  tags = each.value.tags
}