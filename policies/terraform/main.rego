package main

import rego.v1

deny contains message if {
    some change in input.resource_changes
    change.type == "azurerm_network_security_group"
    after := change.change.after
    after != null
    some rule in after.security_rule
    rule.direction == "Inbound"
    rule.access == "Allow"
    rule.destination_port_range == "22"
    rule.source_address_prefix in {"*", "0.0.0.0/0", "::/0", "Internet"}
    message := sprintf("SSH ingress is open to the internet in %s", [change.address])
}
