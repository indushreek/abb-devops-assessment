# Secrets Management with Azure Key Vault (Task 6)

## Goal
Fetch secrets securely from **Azure Key Vault** during CI/CD and use them at deployment time without hardcoding them in code or YAML.

## Why Key Vault
- Centralized secret management
- Access controlled via Azure RBAC / policies
- Rotation-friendly
- Auditable access

## What secrets are stored (examples)
- `APP_API_KEY`
- `DB_CONNECTION_STRING`
- `JWT_SECRET`

> These values are NOT stored in Git.

## Pipeline approach (Azure DevOps)
We use the **AzureKeyVault@2** task to pull secrets into pipeline variables at runtime.

### Prerequisites
1. Create a Key Vault: `kv-devops-assessment`
2. Add secrets:
   - `APP_API_KEY`
3. Azure DevOps service connection must have access to Key Vault:
   - Either via **Key Vault access policies** (classic)
   - Or via **Azure RBAC** (recommended)

## How secrets are used in deployment
- Secrets fetched become pipeline variables.
- Deployment step passes them as environment variables to Kubernetes:
  - either as `kubectl create secret ...`
  - or as Helm `--set` values (if using Helm)

## Evidence to capture (when access is available)
- Screenshot of Key Vault secrets list (names only, not values)
- Screenshot/log of pipeline step "Fetch secrets from Key Vault" succeeding
- Output showing Kubernetes secret created (without printing secret values)
