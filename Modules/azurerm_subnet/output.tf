output "subnet_ids" {
    value = {
        for key, subnet in azurerm_subnet.subnet-nextops :
        key => subnet.id
    }
}
