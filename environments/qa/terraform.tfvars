resource_groups = {
    qa = {
        name     = "rg-nextops-qa"
        location = "centralindia"
    }
}

azurerm_virtual_network = {
    qa = {
        name                = "vnet-nextops-qa"
        address_space       = ["10.144.0.0/16"]
        location            = "centralindia"
        resource_group_name = "rg-nextops-qa"
    }
}

azurerm_subnet = {
    qa = {
        name                 = "snet-nextops-qa"
        resource_group_name  = "rg-nextops-qa"
        virtual_network_name = "vnet-nextops-qa"
        address_prefixes     = ["10.144.1.0/24"]
    }
}

azurerm_linux_virtual_machine = {
    qa = {
        name                         = "vm-nextops-qa"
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
