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
