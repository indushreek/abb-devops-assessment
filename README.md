
## Environment Variables

To run this project, you will need to add the following environment variables 

### Azure basics
- `SUBSCRIPTION_ID` = `<your-azure-subscription-id>`
- `LOCATION` = `eastus` (or something of our choice)

### Names (must be unique where required)
- `RG` = `rg-devops-assessment`
- `AKS_NAME` = `aks-devops-assessment`
- `ACR_NAME` = `<globally-unique-acr-name>`  (example: `indushree123`)
- `KV_NAME` = `kv-devops-assessment`
- `LAW_NAME` = `law-devops-assessment`

### App
- `IMAGE_NAME` = `devops-assessment-app`
- `IMAGE_TAG` = `1.0.0` (or use build id)

### Azure DevOps
- `AZDO_SERVICE_CONNECTION_NAME` = `<name of azure service connection>`

### Secret
- `APP_API_KEY_VALUE` = `<any dummy or real secret value>`


### Clone and Run app locaally
- `cd app`
- `npm install`
- `npm start`
- `curl http://localhost:3000`
- `curl http://localhost:3000/health`


### Azure login + set subscription
- `az login`
- `az account set --subscription "<SUBSCRIPTION_ID>"`
- `az account show`

### Update Terraform variables
Edit `terraform/variables.tf`
Set `acr_name` to a globally unique value (lowercase letters/numbers only).

If requireed Optionally change the  `location`.
Run Terraform
- `cd terraform`
- `terraform init`
- `terraform fmt`
- `terraform validate`
- `terraform plan -out tfplan`
- `terraform apply tfplan`

Capture output
`terraform output`

### Create Key Vault
az keyvault create \
  --name "<KV_NAME>" \
  --resource-group "<RG>" \
  --location "<LOCATION>"

### Add secret
az keyvault secret set \
  --vault-name "<KV_NAME>" \
  --name "APP_API_KEY" \
  --value "<APP_API_KEY_VALUE>"

### Build Docker image + push to ACR
- `az acr login --name "<ACR_NAME>"`

from repo root 
- `docker build -t <ACR_NAME>.azurecr.io/<IMAGE_NAME>:<IMAGE_TAG> ./app`
- `docker push <ACR_NAME>.azurecr.io/<IMAGE_NAME>:<IMAGE_TAG>`

### Connect kubectl to AKS
az aks get-credentials \
  --resource-group "<RG>" \
  --name "<AKS_NAME>" \
  --overwrite-existing

kubectl get nodes


### Deploy using Kubernetes manifests
APP_API_KEY_VALUE=$(az keyvault secret show --vault-name "<KV_NAME>" --name "APP_API_KEY" --query value -o tsv)

Create Secret key
`kubectl create secret generic devops-assessment-secrets \
  --from-literal=APP_API_KEY="$APP_API_KEY_VALUE" \
  -n default \
  --dry-run=client -o yaml | kubectl apply -f -`

Deploy Service 
`kubectl apply -f k8s/service.yaml

Deploy deployment (replace IMAGE_PLACEHOLDER)
`sed "s|IMAGE_PLACEHOLDER|<ACR_NAME>.azurecr.io/<IMAGE_NAME>:<IMAGE_TAG>|g" k8s/deployment.yaml | kubectl apply -f -
`

Verify Rollout

`kubectl rollout status deploy/devops-assessment-app --timeout=180s
kubectl get pods -o wide
kubectl get svc -o wide
`

### Deploy using Helm
- `helm install devops-app ./helm \
  --set secrets.enabled=false \
  --set image.repository=<ACR_NAME>.azurecr.io/<IMAGE_NAME> \
  --set image.tag=<IMAGE_TAG>`

  Upgrade
  `helm upgrade devops-app ./helm \
  --set secrets.enabled=false \
  --set image.repository=<ACR_NAME>.azurecr.io/<IMAGE_NAME> \
  --set image.tag=<IMAGE_TAG>`

  Verify
-`helm list
kubectl get pods
kubectl get svc`

### Create Log Analytics workspace
- `az monitor log-analytics workspace create \
  --resource-group "<RG>" \
  --workspace-name "<LAW_NAME>" \
  --location "<LOCATION>"`

  Enable AKS monitoring
 -`LAW_ID=$(az monitor log-analytics workspace show \
  --resource-group "<RG>" \
  --workspace-name "<LAW_NAME>" \
  --query id -o tsv)`

-`az aks enable-addons \
  --resource-group "<RG>" \
  --name "<AKS_NAME>" \
  --addons monitoring \
  --workspace-resource-id "$LAW_ID"`

  Verify

  -`az aks show -g "<RG>" -n "<AKS_NAME>" --query "addonProfiles.omsagent.enabled"`

  ### Run Security Scan
in pipeline run pipelines/security-pipeline.yml 
 - `cd app` 
-  `npm ci`
- `npm audit`

 ### Final verification that needs to be captureed
Kubernetes
- `kubectl get pods -o wide`
- `kubectl get svc -o wide`
- `kubectl describe deploy/devops-assessment-app`

Helm
- `helm list`
- `helm status devops-app`

Azure
- `az aks show -g "<RG>" -n "<AKS_NAME>" --query "provisioningState"`
- `az acr repository list --name "<ACR_NAME>" -o table`















