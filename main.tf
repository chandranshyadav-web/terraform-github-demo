
# 1. Azure Resource Group

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


# 2. Azure Storage Account


# checkov:skip=CKV2_AZURE_1:Microsoft-managed encryption is accepted for this demo environment.
resource "azurerm_storage_account" "storage" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


# 3. Azure Blob Container

resource "azurerm_storage_container" "container" {
  name                  = "demo-container"
  storage_account_id    = azurerm_storage_account.storage.id
  container_access_type = "private"
}






