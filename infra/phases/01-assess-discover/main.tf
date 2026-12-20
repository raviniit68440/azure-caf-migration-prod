resource "azurerm_resource_group" "assess" {
  name     = "rg-mig-assess-prod-eus2-001"
  location = var.location
  tags     = var.tags
}

resource "azurerm_recovery_services_vault" "assess_vault" {
  name                = "rsv-mig-assess-prod-001"
  location            = azurerm_resource_group.assess.location
  resource_group_name = azurerm_resource_group.assess.name
  sku                 = "Standard"
  soft_delete_enabled = true
  tags                = var.tags
}
