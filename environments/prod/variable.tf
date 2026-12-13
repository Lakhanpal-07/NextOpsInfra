variable "subscription_id" {
    type        = string
    description = "Azure subscription ID used by the AzureRM provider."
}

variable "ssh_source_address_prefix" {
    type        = string
    description = "Admin public IP CIDR allowed to connect to the VM over SSH."
}

variable "resource_groups" {
    type = map(object({
        name     = string
        location = string
    }))
}

variable "azurerm_virtual_network" {
    type = map(object({
        name                = string
        address_space       = list(string)
        location            = string
        resource_group_name = string
    }))
}

variable "azurerm_subnet" {
    type = map(object({
        name                 = string
        resource_group_name  = string
        virtual_network_name = string
        address_prefixes     = list(string)
    }))
}

variable "azurerm_linux_virtual_machine" {
    type = map(object({
        name                         = string
        size                         = string
        admin_username               = string
        os_disk_caching              = string
        os_disk_storage_account_type = string
        image_publisher              = string
        image_offer                  = string
        image_sku                    = string
        image_version                = string
    }))
}

variable "admin_passwords" {
    type        = map(string)
    sensitive   = true
    description = "Admin passwords keyed to match azurerm_linux_virtual_machine."
}
