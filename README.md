# NextOpsInfra

The `environments/dev`, `environments/qa`, and `environments/prod`
configurations wire the resource group, virtual network, subnet, and Linux VM
modules together. Each creates one Ubuntu 22.04 VM with a NIC and static public
IP. SSH is allowed only from the required `ssh_source_address_prefix` CIDR.
The VM's public IP is allocated by Azure and returned from the
`public_ip_addresses` output; it is not an input in `terraform.tfvars`.

Run Terraform from the environment directory you intend to manage. For example,
from `environments/qa`, authenticate to Azure, then run `terraform init`,
`terraform plan`, and `terraform apply`. Terraform requests the subscription
ID, SSH source CIDR, and sensitive `admin_passwords` map if they are not
provided through a secure input method. The password-map key must match the
VM-map key (`dev`, `qa`, or `prod`).

QA and prod use separate state keys in the shared dev state storage account.
The state backend resources must already exist before `terraform init`. Protect
the Terraform state because it can contain sensitive infrastructure data.