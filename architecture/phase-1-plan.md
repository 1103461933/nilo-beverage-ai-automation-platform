# Phase 1 - Foundation and Azure deployment plan

## Scope
1. Confirm Azure subscription and region.
2. Confirm a dedicated resource group name.
3. Set secure SSH ingress CIDR and SSH public key.
4. Validate VM SKU availability and current pricing.
5. Review Terraform configuration.
6. Run `terraform plan`.
7. Obtain explicit approval before `terraform apply`.
8. Verify VM, Managed Identity, Storage, Key Vault, and NSG.
9. Connect using SSH and verify Docker Engine.
10. Deploy application containers using Docker Compose.
11. Access n8n and Metabase through an SSH tunnel.
12. Configure remote Terraform state after bootstrap.

## Decisions
- Region default: East US (previously used in the user's Azure work).
- New isolated resource group: rg-nilo-automation-dev.
- VM default: Standard_B2ms; must be validated for availability and pricing.
- OS: Ubuntu 24.04 LTS.
- Storage redundancy: LRS for development.
- No AKS, managed database, NAT Gateway, Application Gateway, or Azure OpenAI deployment in initial foundation.
- n8n and Metabase bind to localhost; public access is not enabled.
- Managed Identity receives Storage Blob Data Contributor and Key Vault Secrets User at resource scope.

## Pending user inputs
- Confirm East US.
- Confirm dedicated resource group name.
- Confirm intended subscription in `az account show`.
- Provide SSH public key content (not private key).
- Provide public IPv4 CIDR for SSH access.
- Choose globally unique Storage Account and Key Vault names.
- Confirm monthly budget ceiling.

## Cost controls
- Use one VM and local Docker services.
- Use LRS storage.
- Keep OCR local.
- Deallocate VM when not in use.
- Add Azure OpenAI only after model, quota, region, and pricing checks.
- Do not add Log Analytics ingestion until retention and budget are selected.
