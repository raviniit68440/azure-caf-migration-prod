resource "azurerm_resource_group" "cutover" {
  name     = "rg-mig-cutover-prod-eus2-001"
  location = var.location
  tags     = var.tags
}

resource "azurerm_consumption_budget_resource_group" "post_migration" {
  name              = "budget-mig-postcutover-prod"
  resource_group_id = azurerm_resource_group.cutover.id
  amount            = 5000
  time_grain        = "Monthly"
  time_period {
    start_date = "2026-01-01T00:00:00Z"
  }
  notification {
    enabled        = true
    threshold      = 80
    operator       = "GreaterThan"
    contact_emails = ["cloud-migration@example.com"]
  }
}
