resource_groups = {
    prod = {
        name     = "rg-nextops-prod"
        location = "centralindia"
    }
}

azurerm_virtual_network = {
    prod = {
        name                = "vnet-nextops-prod"
        address_space       = ["10.145.0.0/16"]
        location            = "centralindia"
        resource_group_name = "rg-nextops-prod"
    }
}

azurerm_subnet = {
    prod = {
        name                 = "snet-nextops-prod"
        resource_group_name  = "rg-nextops-prod"
        virtual_network_name = "vnet-nextops-prod"
        address_prefixes     = ["10.145.1.0/24"]
    }
}

azurerm_linux_virtual_machine = {
    prod = {
        name                         = "vm-nextops-prod"
        size                         = "Standard_B2s"
        admin_username               = "azureuser"
        os_disk_caching              = "ReadWrite"
        os_disk_storage_account_type = "StandardSSD_LRS"
        image_publisher              = "Canonical"
        image_offer                  = "0001-com-ubuntu-server-jammy"
        image_sku                    = "22_04-lts-gen2"
        image_version                = "latest"
    }
}
