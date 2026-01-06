
terraform {
  required_version = ">= 1.10"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.55"
    }
  }
  backend "azurerm" {
    resource_group_name  = "${rg_name}"
    storage_account_name = "${storage_account_name}"
    container_name       = "${container_name}"
    key                  = "tofu.tfstate"

    use_azuread_auth     = true
    use_msi              = true
  }
}

resource "random_string" "blob_suffix" {
  length  = 8
  special = false
  upper   = false
  keepers = {
    regen = timestamp()
  }
}