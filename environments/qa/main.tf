module "resource_group" {
    source          = "../../Modules/azurerm_resource_group"
    resource_groups = var.resource_groups
}

module "virtual_network" {
    source                  = "../../Modules/azurerm_virtual_networks"
    azurerm_virtual_network = var.azurerm_virtual_network

    depends_on = [module.resource_group]
}

module "subnet" {
    source         = "../../Modules/azurerm_subnet"
    azurerm_subnet = var.azurerm_subnet

    depends_on = [module.virtual_network]
}

module "linux_virtual_machine" {
    source = "../../Modules/azurerm_linux_virtual_machine"

    azurerm_linux_virtual_machine = {
        for key, vm in var.azurerm_linux_virtual_machine :
        key => merge(vm, {
            resource_group_name       = var.resource_groups[key].name
            location                  = var.resource_groups[key].location
            subnet_id                 = module.subnet.subnet_ids[key]
            ssh_source_address_prefix = var.ssh_source_address_prefix
        })
    }

    admin_passwords = var.admin_passwords
}
