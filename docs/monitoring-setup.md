# Task 10: Monitoring Setup (Azure Monitor for AKS)

## Goal
Enable monitoring for AKS workloads using **Azure Monitor** (Container Insights) and create alerts for CPU/memory thresholds.

This setup allows:
- Cluster/node/pod health visibility
- Logs & metrics collection
- Alerting on resource usage thresholds
- Troubleshooting using Log Analytics queries (Task 11)

---

## Architecture (high level)
AKS -> Azure Monitor (Container Insights) -> Log Analytics Workspace -> Alerts/Action Groups

- AKS sends metrics & logs to a Log Analytics Workspace
- Alert rules evaluate metrics/logs and notify via Action Group

---

## Prerequisites
- Azure Subscription
- AKS cluster created (Task 5)
- Log Analytics Workspace available (can be created from Azure Portal or via Terraform extension later)
- Permissions to enable monitoring on AKS

---

## Step-by-step: Enable Container Insights for AKS

### Option A (Portal)
1. Open **Azure Portal**
2. Go to **Kubernetes services** -> select your cluster
3. In the left menu, open **Insights** (or Monitoring)
4. Click **Enable** (Container Insights)
5. Select / create a **Log Analytics workspace**
6. Save/confirm

### Option B (CLI)
> Use this when access is available.

```bash
# Variables
RG="rg-devops-assessment"
AKS="aks-devops-assessment"
LAW="law-devops-assessment"
LOCATION="eastus"

# Create workspace (if not created)
az monitor log-analytics workspace create \
  --resource-group "$RG" \
  --workspace-name "$LAW" \
  --location "$LOCATION"

# Get workspace resource id
LAW_ID=$(az monitor log-analytics workspace show \
  --resource-group "$RG" \
  --workspace-name "$LAW" \
  --query id -o tsv)

# Enable monitoring (Container Insights)
az aks enable-addons \
  --resource-group "$RG" \
  --name "$AKS" \
  --addons monitoring \
  --workspace-resource-id "$LAW_ID"
