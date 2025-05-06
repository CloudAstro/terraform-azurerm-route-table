resource "azurerm_route_table" "route_table" {
  name                          = var.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  bgp_route_propagation_enabled = var.bgp_route_propagation_enabled
  tags                          = var.tags

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []
    content {
      create = timeouts.value.create
      update = timeouts.value.update
      read   = timeouts.value.read
      delete = timeouts.value.delete
    }
  }
}

resource "azurerm_route" "route" {
  for_each = var.routes != null ? { for key, value in var.routes : key => value } : {}

  name                   = each.key
  address_prefix         = each.value.address_prefix
  next_hop_type          = each.value.next_hop_type
  resource_group_name    = var.resource_group_name
  route_table_name       = azurerm_route_table.route_table.name
  next_hop_in_ip_address = each.value.next_hop_in_ip_address

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      update = timeouts.value.update
      read   = timeouts.value.read
      delete = timeouts.value.delete
    }
  }
}

# subnet_route_table_association
resource "azurerm_subnet_route_table_association" "route_table_association" {
  route_table_id = azurerm_route_table.route_table.id
  subnet_id      = var.subnet_id

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []
    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      delete = timeouts.value.delete
    }
  }
}

# management_lock
resource "azurerm_management_lock" "route_table_lock" {
  for_each = var.management_lock != null ? { for key, value in var.management_lock : key => value } : {}

  name       = each.value.name
  scope      = azurerm_route_table.route_table.id
  lock_level = each.value.lock_level
  notes      = each.value.notes

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      delete = timeouts.value.delete
    }
  }
}
