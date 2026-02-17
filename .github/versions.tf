terraform {
	required providers {
		azurerm	=
			source	= "hashicorp/azurerm"
			version	= ">= 3.69.0"
	}
	backend "azurerm" {
	}
}

provider "azurerm" {
	features {
		key_vault {
			purge_soft_delete_on_destroy	= true
			recover_solf_deleted_key_vaults	= true
		}
	}
}
