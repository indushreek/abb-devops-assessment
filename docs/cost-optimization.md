# Task 16: Cost Optimization (Azure Advisor)

## Goal
Identify and document cost-saving opportunities for the deployed Azure resources using **Azure Advisor** and best practices.

Resources in scope (from this assessment):
- AKS cluster
- Node pool VMs
- Azure Container Registry (ACR)
- Log Analytics workspace / monitoring
- Public IP / Load Balancer (if used)
- Any unused resources (disks, NICs, IPs)

---

## Method: Using Azure Advisor

### Steps (Portal)
1. Open **Azure Portal**
2. Search for **Advisor**
3. Go to **Cost** recommendations
4. Filter by:
   - Subscription
   - Resource Group (e.g., `rg-devops-assessment`)
5. Review recommendations and export/screenshot

### Evidence required
- Screenshot of Azure Advisor recommendations list
- Screenshot of each selected recommendation detail page (showing estimated savings)

> Note: Do not include any secrets. IDs are fine.

---

## Typical Cost Recommendations (what to look for)

### 1) Right-size AKS node pool (most common)
**Recommendation:**
- Reduce VM size or node count if underutilized

**Actions:**
- Lower `node_count` (e.g., 2 → 1 for dev/test)
- Use smaller VM SKU for non-prod (e.g., `Standard_B2s`)
- Use separate node pools per environment (optional)

**Terraform alignment:**
- `var.node_count`
- `var.node_vm_size`

---

### 2) Enable autoscaling where applicable (optional)
For production-like environments:
- Cluster autoscaler (AKS)
- Horizontal Pod Autoscaler (HPA)

Cost benefit:
- Avoid overprovisioning during idle periods

Note:
- For assessment scope, mention it as recommendation unless required to implement.

---

### 3) Use ACR SKU appropriately
**Recommendation:**
- If traffic is low, keep ACR at **Basic**
- Avoid Premium unless needed (geo-replication, advanced features)

Current Terraform default:
- `acr_sku = "Basic"` (already cost-effective)

---

### 4) Log Analytics retention & data ingestion
Monitoring can become costly if:
- High log volume
- Long retention

Recommendations:
- Set retention to minimum needed for the assessment (e.g., 30 days)
- Reduce verbose application logs
- Use sampling / structured logs

Advisor often suggests:
- Reduce ingestion costs
- Optimize retention policies

---

### 5) Remove unused resources
Common waste:
- Unattached managed disks
- Unused public IP addresses
- Unused load balancers
- Old container images

Actions:
- Delete unused resources
- Apply lifecycle policy for ACR (cleanup old tags)

---

### 6) Use reserved instances / savings plans (enterprise)
For long-running production clusters:
- Savings plan / reserved VM instances can reduce cost significantly

Not required for this assessment, but mention as best practice.

---

## Cost optimization summary (sample template)
Fill this when you review Advisor:

| Recommendation | Resource | Estimated Savings | Action |
|---|---|---:|---|
| Right-size node pool | AKS node pool | $X/month | Reduce node count or VM size |
| Reduce log retention | Log Analytics | $Y/month | Set retention to 30 days |
| Remove unused IP | Public IP | $Z/month | Delete unused IP |

---

## Notes on limited access
If Azure Advisor access is not available now:
- Provide the above methodology
- Add evidence placeholders
- Do not fabricate estimated savings figures
- Once access is available, update this document with real Advisor screenshots and savings values
