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
If the backend configuration changes in an already initialized working
directory, reconfigure it with `terraform init -reconfigure`; this selects the
configured backend without migrating the previous state.

## Azure DevOps deployment pipeline............

`azure-pipelines.yml` is manually triggered; select `dev`, `qa`, or `prod` when
starting a run. It runs Checkov, KICS, Trivy (including secret scanning),.....
Terraform validation and planning, a Conftest policy check, then applies the
same plan. The deployment job targets an Azure DevOps Environment with the
selected name. Configure approval checks on the `prod` environment before
using it. may use other way.

Create and authorize an Azure DevOps variable group named `nextops-terraform`
with `azureServiceConnection` and `subscription_id`. Add `admin_passwords` as
a secret JSON map keyed by environment (for example,
`{"dev":"…","qa":"…","prod":"…"}`). When manually running the pipeline, enter
the admin client's SSH source CIDR in the `ssh_source_address_prefix` field.
For local Terraform runs, set `ssh_source_address_prefix` in that environment's
`terraform.tfvars` or provide `TF_VAR_ssh_source_address_prefix`. Do not put
real passwords in Terraform files or pipeline YAML. The `admin_passwords`
secret must be protected in Azure DevOps; the temporary Terraform plan is
deleted after apply.

Create Azure DevOps Environments named `dev`, `qa`, and `prod`. Configure a
production approval check on `prod`. The Azure service connection must be
authorized for the pipeline and have permission to provision the resources and
`Storage Blob Data Contributor` access to the shared Terraform state account.

The pipeline uses Trivy instead of tfsec because tfsec has been incorporated
into Trivy, and it omits Terrascan because it is retired. Kubescape is not
included because this repository currently has no Kubernetes manifests.

IaC scanning guidance: [OWASP DevSecOps Guideline — Infrastructure as Code
Scanning](https://github.com/OWASP/DevSecOpsGuideline/blob/master/current-version/2-Process/2-3-Build/2-3-4-Infrastructure-as-Code-Security/2-3-4-1-Infrastructure-as-Code-Scanning.md).
