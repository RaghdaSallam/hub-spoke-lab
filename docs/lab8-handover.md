# Lab 8 Handover

GitHub repository: hub-spoke-lab
Branch: feature/add-spoke3

## Azure
Learner: u11
Resource Group: rg-lab-u11
Location: Sweden Central

## Terraform
Working directory: modules
Backend: Azure Storage
Storage account: sttfstateu1129162
Container: tfstate
State key: hub-spoke-test.terraform.tfstate

## Infrastructure deployed
- Hub: vnet-hub-test-sdc
- Spoke 1: vnet-spoke1-test-sdc
- Spoke 2: vnet-spoke2-test-sdc
- Spoke 3: vnet-spoke3-test-sdc
- NSG: nsg-spoke3-test-sdc

All six hub/spoke peering connections are deployed.

## Last successful Terraform apply
terraform apply -var-file=environments/test.tfvars

Result: 0 added, 5 changed, 0 destroyed.

Owner tag: u11-lab8

## Resume tomorrow
export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)

cd ~/hub-spoke-lab/modules

terraform init -reconfigure

terraform state list

terraform plan -var-file=environments/test.tfvars

IMPORTANT: Preserve the existing Azure infrastructure and remote
Terraform state. Do not destroy resources or change the backend key.
