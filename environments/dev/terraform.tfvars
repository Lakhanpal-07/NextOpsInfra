resource_groups = {
    dev = {
        name     = "rg-nextops-dev"
        location = "centralindia"
    }
}

azurerm_virtual_network = {
    dev = {
        name                = "vnet-nextops-dev"
        address_space       = ["10.143.0.0/16"]
        location            = "centralindia"
        resource_group_name = "rg-nextops-dev"
    }
}

azurerm_subnet = {
    dev = {
        name                 = "snet-nextops-dev"
        resource_group_name  = "rg-nextops-dev"
        virtual_network_name = "vnet-nextops-dev"
        address_prefixes     = ["10.143.1.0/24"]
    }
}

azurerm_linux_virtual_machine = {
    dev = {
        name                         = "vm-nextops-dev"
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

# Terraform will prompt for subscription_id, ssh_source_address_prefix, and
# the sensitive admin_passwords map. The password map key must be "dev".