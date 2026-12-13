resource "azurerm_public_ip" "linux-vm-nextops" {
    for_each = var.azurerm_linux_virtual_machine

    name                = "${each.value.name}-pip"
    resource_group_name = each.value.resource_group_name
    location            = each.value.location
    allocation_method   = "Static"
    sku                 = "Standard"
}

resource "azurerm_network_security_group" "linux-vm-nextops" {
    for_each = var.azurerm_linux_virtual_machine

    name                = "${each.value.name}-nsg"
    resource_group_name = each.value.resource_group_name
    location            = each.value.location

    security_rule {
        name                       = "allow-ssh-from-admin"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = each.value.ssh_source_address_prefix
        destination_address_prefix = "*"
    }
}

resource "azurerm_network_interface" "linux-vm-nextops" {
    for_each = var.azurerm_linux_virtual_machine

    name                = "${each.value.name}-nic"
    resource_group_name = each.value.resource_group_name
    location            = each.value.location

    ip_configuration {
        name                          = "internal"
        subnet_id                     = each.value.subnet_id
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id          = azurerm_public_ip.linux-vm-nextops[each.key].id
    }
}

resource "azurerm_network_interface_security_group_association" "linux-vm-nextops" {
    for_each = var.azurerm_linux_virtual_machine

    network_interface_id      = azurerm_network_interface.linux-vm-nextops[each.key].id
    network_security_group_id = azurerm_network_security_group.linux-vm-nextops[each.key].id
}

resource "azurerm_linux_virtual_machine" "linux-vm-nextops" {
    for_each = var.azurerm_linux_virtual_machine

    name                            = each.value.name
    resource_group_name             = each.value.resource_group_name
    location                        = each.value.location
    size                            = each.value.size
    admin_username                  = each.value.admin_username
    admin_password                  = var.admin_passwords[each.key]
    network_interface_ids           = [azurerm_network_interface.linux-vm-nextops[each.key].id]
    disable_password_authentication = false

    os_disk {
        caching              = each.value.os_disk_caching
        storage_account_type = each.value.os_disk_storage_account_type
    }

    source_image_reference {
        publisher = each.value.image_publisher
        offer     = each.value.image_offer
        sku       = each.value.image_sku
        version   = each.value.image_version
    }
}
