variable "name" {
  type        = string
  description = <<DESCRIPTION
  * `name` - (Required) The name of the route table. Changing this forces a new resource to be created.

  Example Input:
  ```
  name = "rt-external-net"
  ```
  DESCRIPTION
}

variable "resource_group_name" {
  type        = string
  description = <<DESCRIPTION
  * `resource_group_name` - (Required) The name of the resource group in which to create the route table. Changing this forces a new resource to be created.

  Example Input:
  ```
  resource_group_name = "rg-external-net"
  ```
  DESCRIPTION
}

variable "location" {
  type        = string
  description = <<DESCRIPTION
  * `location` - (Required) Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.

  Example input:
  ```
  location = "us-east-1"
  ```
  DESCRIPTION
}

variable "bgp_route_propagation_enabled" {
  type        = bool
  default     = true
  description = <<DESCRIPTION
  * `bgp_route_propagation_enabled` - (Optional) Boolean flag which controls propagation of routes learned by BGP on that route table. Defaults to `true`.

  Example Input:
  ```
  bgp_route_propagation_enabled = true
  ```
  DESCRIPTION
}

variable "tags" {
  type        = map(string)
  default     = null
  description = <<DESCRIPTION
  * `tags` - (Optional) A mapping of tags to assign to the resource.

  Example Input:
  ```
  tags = {
    foo = bar
  }
  ```
  DESCRIPTION
}

variable "timeouts" {
  type = object({
    create = optional(string, "30")
    update = optional(string, "30")
    read   = optional(string, "5")
    delete = optional(string, "30")
  })
  default     = null
  description = <<DESCRIPTION
The `timeouts` block allows you to specify [timeouts](https://www.terraform.io/language/resources/syntax#operation-timeouts) for certain actions:
  * `create` - (Defaults to 30 minutes) Used when creating the Route Table.
  * `update` - (Defaults to 30 minutes) Used when updating the Route Table.
  * `read` - (Defaults to 5 minutes) Used when retrieving the Route Table.
  * `delete` - (Defaults to 30 minutes) Used when deleting the Route Table.
DESCRIPTION
}


variable "routes" {
  type = map(object({
    name                   = optional(string)
    resource_group_name    = optional(string)
    route_table_name       = optional(string)
    address_prefix         = string
    next_hop_type          = string
    next_hop_in_ip_address = optional(string)
    timeouts = optional(object({
      create = optional(string, "30")
      update = optional(string, "30")
      read   = optional(string, "5")
      delete = optional(string, "30")
    }))
  }))
  default     = null
  description = <<DESCRIPTION
* `route` - (Optional) The `route` block resource as defined below.
  * `name` - (Required) The name of the route. Changing this forces a new resource to be created.
  * `resource_group_name` - (Required) The name of the resource group in which to create the route. Changing this forces a new resource to be created.
  * `route_table_name` - (Required) The name of the route table within which create the route. Changing this forces a new resource to be created.
  * `address_prefix` - (Required) The destination to which the route applies. Can be CIDR (such as `10.1.0.0/16`) or [Azure Service Tag](https://docs.microsoft.com/azure/virtual-network/service-tags-overview) (such as `ApiManagement`, `AzureBackup` or `AzureMonitor`) format.
  * `next_hop_type` - (Required) The type of Azure hop the packet should be sent to. Possible values are `VirtualNetworkGateway`, `VnetLocal`, `Internet`, `VirtualAppliance` and `None`.
  * `next_hop_in_ip_address` - (Optional) Contains the IP address packets should be forwarded to. Next hop values are only allowed in routes where the next hop type is `VirtualAppliance`.

The `timeouts` block allows you to specify [timeouts](https://www.terraform.io/language/resources/syntax#operation-timeouts) for certain actions:
  * `create` - (Defaults to 30 minutes) Used when creating the Route.
  * `update` - (Defaults to 30 minutes) Used when updating the Route.
  * `read` - (Defaults to 5 minutes) Used when retrieving the Route.
  * `delete` - (Defaults to 30 minutes) Used when deleting the Route.

  Example Input:
  ```
  routes = {
    route-to-onprem = {
      address_prefix          = "10.1.0.0/16"
      next_hop_type           = "VirtualAppliance"
      next_hop_in_ip_address  = "10.150.0.10"
    }
    route-to-xyz = {
      address_prefix          = "10.2.0.0/16"
      next_hop_type           = "VirtualAppliance"
      next_hop_in_ip_address  = "10.120.0.15"
    }
  }
  ```
  DESCRIPTION
}

variable "subnet_id" {
  type        = string
  description = <<DESCRIPTION
  * `subnet_id` - (Required) The ID of the Subnet. Changing this forces a new resource to be created.

  Example Input:
  ```
  subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-vnet/providers/Microsoft.Network/virtualNetworks/vnet-name/subnets/snet-name"
  ```
  DESCRIPTION
}


# management_lock
variable "management_lock" {
  type = map(object({
    name       = string
    scope      = optional(string)
    lock_level = string
    notes      = optional(string)
    timeouts = optional(object({
      create = optional(string, "30")
      read   = optional(string, "5")
      delete = optional(string, "30")
    }))
  }))
  default     = null
  description = <<DESCRIPTION
* `management_lock` - (Optional) The `management_lock` block resource as defined below.
  * `name` - (Required) Specifies the name of the Management Lock. Changing this forces a new resource to be created.
  * `scope` - (Required) Specifies the scope at which the Management Lock should be created. Changing this forces a new resource to be created.
  * `lock_level` - (Required) Specifies the Level to be used for this Lock. Possible values are `CanNotDelete` and `ReadOnly`. Changing this forces a new resource to be created.

  ~> **Note:** `CanNotDelete` means authorized users are able to read and modify the resources, but not delete. `ReadOnly` means authorized users can only read from a resource, but they can't modify or delete it.
  * `notes` - (Optional) Specifies some notes about the lock. Maximum of 512 characters. Changing this forces a new resource to be created.

The `timeouts` block allows you to specify [timeouts](https://www.terraform.io/language/resources/syntax#operation-timeouts) for certain actions:
  * `create` - (Defaults to 30 minutes) Used when creating the Management Lock.
  * `read` - (Defaults to 5 minutes) Used when retrieving the Management Lock.
  * `delete` - (Defaults to 30 minutes) Used when deleting the Management Lock.

  Example Input:
  ```
  management_lock = {
    lock1 = {
      name       = "lock1"
      lock_level = "ReadOnly"
      notes      = "This is a test lock"
    }
  }
  ```
DESCRIPTION
}
