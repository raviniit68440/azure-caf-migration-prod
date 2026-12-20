resource "azurerm_resource_group" "migrate" {
  name     = "rg-mig-wave1-prod-eus2-001"
  location = var.location
  tags     = var.tags
}

resource "azurerm_storage_account" "staging" {
  name                            = "stmigstagingprod001"
  resource_group_name             = azurerm_resource_group.migrate.name
  location                        = azurerm_resource_group.migrate.location
  account_tier                    = "Standard"
  account_replication_type        = "GRS"
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  tags                            = var.tags
}

resource "azurerm_service_plan" "modernized_app" {
  name                = "asp-mig-modernized-prod-001"
  resource_group_name = azurerm_resource_group.migrate.name
  location            = azurerm_resource_group.migrate.location
  os_type             = "Linux"
  sku_name            = "P1v3"
  tags                = var.tags
}
