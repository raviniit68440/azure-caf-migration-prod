resource "azurerm_resource_group" "govern" {
  name     = "rg-mig-govern-prod-eus2-001"
  location = var.location
  tags     = var.tags
}

resource "azurerm_log_analytics_workspace" "mig_audit" {
  name                = "law-mig-govern-prod-001"
  location            = azurerm_resource_group.govern.location
  resource_group_name = azurerm_resource_group.govern.name
  sku                 = "PerGB2018"
  retention_in_days   = 90
  tags                = var.tags
}
