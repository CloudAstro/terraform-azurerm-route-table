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
