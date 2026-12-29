# NILO Beverage AI Automation Platform

Phase 1 starter scaffold for an Azure-hosted, cost-conscious development environment.

## Current scope
- Terraform for a new, isolated Azure resource group in `East US`.
- One Linux VM running Docker Compose workloads.
- System-assigned Managed Identity.
- Azure Storage for documents.
- Azure Key Vault using RBAC authorization.
- VNet, subnet, and NSG with restricted SSH/HTTPS ingress.
- Docker Compose starter for n8n, PostgreSQL, Metabase, and OCR service.

No Azure resources are created by generating this scaffold. Review the Terraform plan before applying it.

## Prerequisites
- Azure CLI authenticated to the intended subscription.
- Terraform >= 1.5.
- Docker Engine + Docker Compose on the VM.
- An SSH public key.
- A public IPv4 CIDR for temporary SSH access (for example `x.x.x.x/32`).
- Globally unique names for the Storage Account and Key Vault.

## Local setup (Windows / WSL Ubuntu)
```bash
az login
az account show
cd infrastructure/terraform/environments/dev
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and set:
- `subscription_id`
- `admin_username`
- `ssh_public_key`
- `allowed_admin_cidrs` (list of CIDR ranges)
- `storage_account_name` (3-24 lowercase letters/numbers)
- `key_vault_name` (globally unique, 3-24 alphanumeric/hyphens)

Then:
```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
```

Review the plan carefully. Only after explicit approval:
```bash
terraform apply tfplan
```

Do not commit `terraform.tfvars`, `tfplan`, state files, private keys, or secrets.

## Access
The VM NSG allows SSH and HTTPS only from the CIDR ranges in `allowed_admin_cidrs`. The application containers bind to localhost on the VM; use an SSH tunnel for initial access:
```bash
ssh -L 5678:127.0.0.1:5678 -L 3000:127.0.0.1:3000 <admin_username>@<vm_public_ip>
```
Then open n8n at `http://localhost:5678` and Metabase at `http://localhost:3000`. The first PostgreSQL initialization creates both the NILO application database and the separate Metabase metadata database.

Before exposing the services publicly, configure a DNS name and HTTPS reverse proxy, then change the NSG rules deliberately.

## Terraform state
This starter uses local state for the first bootstrap. After the initial environment is reviewed, migrate state to an Azure Storage backend with a dedicated state container. Keep state access restricted and enable blob versioning/soft delete. Never store state in Git.

## Important
- VM size defaults to `Standard_B2ms` (2 vCPU / 8 GiB class); validate regional availability and pricing before deployment.
- VM, disk, public IP, Storage Account, Key Vault, and monitoring can incur charges.
- Stopping the VM from inside Linux does not necessarily stop compute billing. Deallocate it from Azure when not in use.
- Azure OpenAI is intentionally not provisioned in Phase 1. Add it only after checking model availability, quota, and pricing in the chosen region.
