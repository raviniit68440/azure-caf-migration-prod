locals {
  location = "eastus2"
  tags = {
    ManagedBy = "Terraform"
    Framework = "CAF-Migration"
  }
}

module "phase1_assess" {
  source   = "./phases/01-assess-discover"
  location = local.location
  tags     = local.tags
}

module "phase2_migrate" {
  source   = "./phases/02-migrate-modernize"
  location = local.location
  tags     = local.tags
}

module "phase3_cutover" {
  source   = "./phases/03-cutover-optimize"
  location = local.location
  tags     = local.tags
}

module "phase4_govern" {
  source   = "./phases/04-govern-secure"
  location = local.location
  tags     = local.tags
}
