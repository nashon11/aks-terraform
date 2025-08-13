# AKS Terraform (Week 7)

This deploys:
- Azure Resource Group, VNet/Subnet, NSG
- AKS cluster
- Kubernetes Deployment + Service (LoadBalancer) for the Week 4 Python web app

## Prereqs
- Terraform >= 1.5
- Azure subscription + a Service Principal with contributor on the RG/subscription
- A container image (e.g. Docker Hub: `docker.io/<user>/<image>:tag`)

## Remote State
`backend.tf` is configured for Azure Blob Storage. Replace placeholders or comment out to test locally.

## Quick start (local)
```bash
terraform init
terraform fmt -recursive
terraform validate

terraform plan \
  -var "subscription_id=<SUB_ID>" \
  -var "tenant_id=<TENANT_ID>" \
  -var "location=eastus" \
  -var "resource_group_name=week7-rg" \
  -var "aks_name=week7-aks" \
  -var "dns_prefix=week7dns" \
  -var "node_count=1" \
  -var "node_vm_size=Standard_B2s" \
  -var "app_image=docker.io/<user>/<image>:<tag>" \
  -var "app_name=week4app" \
  -var "app_replicas=1"
