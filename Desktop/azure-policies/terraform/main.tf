terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=3.50.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_policy_definition" "audit_public_access_storage" {
  name         = "audit-public-access-storage"
  display_name = "Audit Public Access on Storage Accounts"
  policy_type  = "Custom"
  mode         = "All"
  description  = "Audits any Storage Accounts that allow public access."
  policy_rule  = jsondecode(file("${path.module}/../policies/audit-public-access-storage.json"))
  metadata     = jsonencode({
    category = "Storage"
  })
}

resource "azurerm_policy_assignment" "audit_public_access_storage_assignment" {
  name                 = "audit-public-access-storage-assignment"
  policy_definition_id = azurerm_policy_definition.audit_public_access_storage.id
  scope                = "/subscriptions/9db8db90-bc07-4d07-8e06-1579dc2afbad"
}
