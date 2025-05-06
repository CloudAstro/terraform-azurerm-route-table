<!-- BEGINNING OF PRE-COMMIT-OPENTOFU DOCS HOOK -->
# Azure Route Table Terraform Module

[![Changelog](https://img.shields.io/badge/changelog-release-green.svg)](CHANGELOG.md)
[![Notice](https://img.shields.io/badge/notice-copyright-blue.svg)](NOTICE)
[![Apache V2 License](https://img.shields.io/badge/license-Apache%20V2-orange.svg)](LICENSE)
[![OpenTofu Registry](https://img.shields.io/badge/opentofu-registry-yellow.svg)](https://search.opentofu.org/module/CloudAstro/route-table/azurerm/)

This module is designed to manage Azure route tables and their associations within a Virtual Network (VNet). It supports configuring route definitions, associating route tables to subnets, and applying management locks for governance and security.

# Features

- **Route Table Management:** Create and configure Azure route tables.
- **Custom Routes:** Define routes with address prefixes, next hop types, and optional next hop IP addresses.
- **Subnet Association:** Attach route tables to subnets for traffic control.
- **Management Locks:** Apply locks to protect route tables from accidental deletion or modification.
- **Configurable Timeouts:** Set custom timeouts for create, update, read, and delete operations.

# Example Usage

This example shows how to provision an Azure route table, define routes, associate it with a subnet, and apply management locks.

```hcl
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
```
<!-- markdownlint-disable MD033 -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 4.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >= 4.0.0 |

## Resources

| Name | Type |
|------|------|
| [azurerm_management_lock.route_table_lock](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/management_lock) | resource |
| [azurerm_route.route](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/route) | resource |
| [azurerm_route_table.route_table](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/route_table) | resource |
| [azurerm_subnet_route_table_association.route_table_association](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet_route_table_association) | resource |

<!-- markdownlint-disable MD013 -->
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_location"></a> [location](#input\_location) | * `location` - (Required) Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.<br/><br/>  Example input:<pre>location = "us-east-1"</pre> | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | * `name` - (Required) The name of the route table. Changing this forces a new resource to be created.<br/><br/>  Example Input:<pre>name = "rt-external-net"</pre> | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | * `resource_group_name` - (Required) The name of the resource group in which to create the route table. Changing this forces a new resource to be created.<br/><br/>  Example Input:<pre>resource_group_name = "rg-external-net"</pre> | `string` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | * `subnet_id` - (Required) The ID of the Subnet. Changing this forces a new resource to be created.<br/><br/>  Example Input:<pre>subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-vnet/providers/Microsoft.Network/virtualNetworks/vnet-name/subnets/snet-name"</pre> | `string` | n/a | yes |
| <a name="input_bgp_route_propagation_enabled"></a> [bgp\_route\_propagation\_enabled](#input\_bgp\_route\_propagation\_enabled) | * `bgp_route_propagation_enabled` - (Optional) Boolean flag which controls propagation of routes learned by BGP on that route table. Defaults to `true`.<br/><br/>  Example Input:<pre>bgp_route_propagation_enabled = true</pre> | `bool` | `true` | no |
| <a name="input_management_lock"></a> [management\_lock](#input\_management\_lock) | * `management_lock` - (Optional) The `management_lock` block resource as defined below.<br/>  * `name` - (Required) Specifies the name of the Management Lock. Changing this forces a new resource to be created.<br/>  * `scope` - (Required) Specifies the scope at which the Management Lock should be created. Changing this forces a new resource to be created.<br/>  * `lock_level` - (Required) Specifies the Level to be used for this Lock. Possible values are `CanNotDelete` and `ReadOnly`. Changing this forces a new resource to be created.<br/><br/>  ~> **Note:** `CanNotDelete` means authorized users are able to read and modify the resources, but not delete. `ReadOnly` means authorized users can only read from a resource, but they can't modify or delete it.<br/>  * `notes` - (Optional) Specifies some notes about the lock. Maximum of 512 characters. Changing this forces a new resource to be created.<br/><br/>The `timeouts` block allows you to specify [timeouts](https://www.terraform.io/language/resources/syntax#operation-timeouts) for certain actions:<br/>  * `create` - (Defaults to 30 minutes) Used when creating the Management Lock.<br/>  * `read` - (Defaults to 5 minutes) Used when retrieving the Management Lock.<br/>  * `delete` - (Defaults to 30 minutes) Used when deleting the Management Lock.<br/><br/>  Example Input:<pre>management_lock = {<br/>    lock1 = {<br/>      name       = "lock1"<br/>      lock_level = "ReadOnly"<br/>      notes      = "This is a test lock"<br/>    }<br/>  }</pre> | <pre>map(object({<br/>    name       = string<br/>    scope      = optional(string)<br/>    lock_level = string<br/>    notes      = optional(string)<br/>    timeouts = optional(object({<br/>      create = optional(string, "30")<br/>      read   = optional(string, "5")<br/>      delete = optional(string, "30")<br/>    }))<br/>  }))</pre> | `null` | no |
| <a name="input_routes"></a> [routes](#input\_routes) | * `route` - (Optional) The `route` block resource as defined below.<br/>  * `name` - (Required) The name of the route. Changing this forces a new resource to be created.<br/>  * `resource_group_name` - (Required) The name of the resource group in which to create the route. Changing this forces a new resource to be created.<br/>  * `route_table_name` - (Required) The name of the route table within which create the route. Changing this forces a new resource to be created.<br/>  * `address_prefix` - (Required) The destination to which the route applies. Can be CIDR (such as `10.1.0.0/16`) or [Azure Service Tag](https://docs.microsoft.com/azure/virtual-network/service-tags-overview) (such as `ApiManagement`, `AzureBackup` or `AzureMonitor`) format.<br/>  * `next_hop_type` - (Required) The type of Azure hop the packet should be sent to. Possible values are `VirtualNetworkGateway`, `VnetLocal`, `Internet`, `VirtualAppliance` and `None`.<br/>  * `next_hop_in_ip_address` - (Optional) Contains the IP address packets should be forwarded to. Next hop values are only allowed in routes where the next hop type is `VirtualAppliance`.<br/><br/>The `timeouts` block allows you to specify [timeouts](https://www.terraform.io/language/resources/syntax#operation-timeouts) for certain actions:<br/>  * `create` - (Defaults to 30 minutes) Used when creating the Route.<br/>  * `update` - (Defaults to 30 minutes) Used when updating the Route.<br/>  * `read` - (Defaults to 5 minutes) Used when retrieving the Route.<br/>  * `delete` - (Defaults to 30 minutes) Used when deleting the Route.<br/><br/>  Example Input:<pre>routes = {<br/>    route-to-onprem = {<br/>      address_prefix          = "10.1.0.0/16"<br/>      next_hop_type           = "VirtualAppliance"<br/>      next_hop_in_ip_address  = "10.150.0.10"<br/>    }<br/>    route-to-xyz = {<br/>      address_prefix          = "10.2.0.0/16"<br/>      next_hop_type           = "VirtualAppliance"<br/>      next_hop_in_ip_address  = "10.120.0.15"<br/>    }<br/>  }</pre> | <pre>map(object({<br/>    name                   = optional(string)<br/>    resource_group_name    = optional(string)<br/>    route_table_name       = optional(string)<br/>    address_prefix         = string<br/>    next_hop_type          = string<br/>    next_hop_in_ip_address = optional(string)<br/>    timeouts = optional(object({<br/>      create = optional(string, "30")<br/>      update = optional(string, "30")<br/>      read   = optional(string, "5")<br/>      delete = optional(string, "30")<br/>    }))<br/>  }))</pre> | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | * `tags` - (Optional) A mapping of tags to assign to the resource.<br/><br/>  Example Input:<pre>tags = {<br/>    foo = bar<br/>  }</pre> | `map(string)` | `null` | no |
| <a name="input_timeouts"></a> [timeouts](#input\_timeouts) | The `timeouts` block allows you to specify [timeouts](https://www.terraform.io/language/resources/syntax#operation-timeouts) for certain actions:<br/>  * `create` - (Defaults to 30 minutes) Used when creating the Route Table.<br/>  * `update` - (Defaults to 30 minutes) Used when updating the Route Table.<br/>  * `read` - (Defaults to 5 minutes) Used when retrieving the Route Table.<br/>  * `delete` - (Defaults to 30 minutes) Used when deleting the Route Table. | <pre>object({<br/>    create = optional(string, "30")<br/>    update = optional(string, "30")<br/>    read   = optional(string, "5")<br/>    delete = optional(string, "30")<br/>  })</pre> | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_route_table"></a> [route\_table](#output\_route\_table) | * `name` - The name of the Route Table.<br/>  * `resource_group_name` - The name of the Resource Group in which the Route Table exists.The following attributes are exported:<br/>  * `bgp_route_propagation_enabled` - Boolean flag which controls propagation of routes learned by BGP on that route table.<br/>  * `id` - The Route Table ID.<br/>  * `location` - The Azure Region in which the Route Table exists.<br/>  * `subnets` - The collection of Subnets associated with this route table.<br/>  * `tags` - A mapping of tags assigned to the Route Table.<br/>  * `route` - One or more `route` blocks as documented below.<br/><br/>The `route` block exports the following:<br/>  * `name` - The name of the Route.<br/>  * `address_prefix` - The destination CIDR to which the route applies.<br/>  * `next_hop_type` - The type of Azure hop the packet should be sent to.<br/>  * `next_hop_in_ip_address` - Contains the IP address packets should be forwarded to.<br/><br/>Example output:<pre>output "name" {<br/>  value = module.module_name.route_table.name<br/>}</pre> |

## Modules

No modules.

## 🌐 Additional Information  

This module provides a flexible way to manage Azure route tables, including custom routes, subnet associations, and management locks. It is suitable for standalone deployments or as part of larger Azure network infrastructures.

## 📚 Resources

- [Terraform AzureRM Route Table Resource](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/route_table)  
- [Terraform AzureRM Route Resource](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/route)  
- [Terraform AzureRM Subnet Route Table Association](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/subnet_route_table_association)  
- [Terraform AzureRM Management Lock](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/management_lock)  
- [Terraform AzureRM Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)  

## ⚠️ Notes  

- Ensure route address prefixes do not conflict with existing subnets or routes.  
- Validate that next hop types (e.g., VirtualAppliance, Internet, VnetPeering) are supported for your use case.  
- Subnet associations should be reviewed carefully to avoid unintentional routing behavior.  
- Management locks can prevent accidental deletion but may require additional permissions to modify or remove.

## 🧾 License  

This module is released under the **Apache 2.0 License**. See the [LICENSE](./LICENSE) file for full details.
<!-- END OF PRE-COMMIT-OPENTOFU DOCS HOOK -->