variable "azurerm_linux_virtual_machine" {
    type = map(object({
        name                          = string
        resource_group_name           = string
        location                      = string
        size                          = string
        admin_username                = string
        subnet_id                     = string
        ssh_source_address_prefix     = string
        os_disk_caching               = string
        os_disk_storage_account_type  = string
        image_publisher               = string
        image_offer                   = string
        image_sku                     = string
        image_version                 = string
    }))
}

variable "admin_passwords" {
    type      = map(string)
    sensitive = true
}
