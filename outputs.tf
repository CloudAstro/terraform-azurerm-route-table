output "route_table" {
  value       = azurerm_route_table.route_table
  description = <<DESCRIPTION
  * `name` - The name of the Route Table.
  * `resource_group_name` - The name of the Resource Group in which the Route Table exists.The following attributes are exported:
  * `bgp_route_propagation_enabled` - Boolean flag which controls propagation of routes learned by BGP on that route table.
  * `id` - The Route Table ID.
  * `location` - The Azure Region in which the Route Table exists.
  * `subnets` - The collection of Subnets associated with this route table.
  * `tags` - A mapping of tags assigned to the Route Table.
  * `route` - One or more `route` blocks as documented below.

The `route` block exports the following:
  * `name` - The name of the Route.
  * `address_prefix` - The destination CIDR to which the route applies.
  * `next_hop_type` - The type of Azure hop the packet should be sent to.
  * `next_hop_in_ip_address` - Contains the IP address packets should be forwarded to.

Example output:
```
output "name" {
  value = module.module_name.route_table.name
}
```
DESCRIPTION
}
