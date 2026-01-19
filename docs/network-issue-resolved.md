# Task 15: Kubernetes Networking Issue — Pods Cannot Reach External Services

## Problem statement
Pods running in AKS are unable to reach external services (e.g., public websites/APIs).
Symptoms may include:
- DNS lookup failures (`Temporary failure in name resolution`)
- Timeout reaching external IPs (`i/o timeout`, `connection timed out`)
- `curl`/`wget` from inside pod fails

---

## Common root causes in AKS (most likely)
1. **DNS issues**
   - CoreDNS not running or misconfigured
   - Cluster DNS not reachable

2. **Outbound connectivity blocked**
   - NSG rules blocking outbound
   - Route table / UDR misconfiguration
   - Firewall blocking egress (Azure Firewall/NVA)

3. **Incorrect network plugin/config**
   - Azure CNI settings incorrect
   - No outbound type configured properly

4. **Proxy requirements**
   - Corporate environment requires HTTP/HTTPS proxy
   - Pods not configured with proxy env vars

5. **Network Policies**
   - Kubernetes NetworkPolicy denying egress (if enabled)

---

## Step-by-step troubleshooting (commands)

### Step 1 — Confirm pod is running and get a shell
```bash
kubectl get pods -n default -o wide
kubectl exec -it <pod-name> -n default -- sh
