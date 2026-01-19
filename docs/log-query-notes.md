# Task 11: Log Analytics Query Notes (KQL)

## Goal
Use KQL in Azure Log Analytics to identify application/container errors from AKS over the last 24 hours.

This helps detect:
- Crashes / unhandled exceptions
- Repeated failures
- Application error spikes after deployments

---

## Where to run
Azure Portal:
1. Go to **Log Analytics workspace**
2. Click **Logs**
3. Paste query from `queries/log-analytics-query.kql`
4. Run

---

## Why two query variants?
Depending on Azure workspace configuration:
- Some use **ContainerLog**
- Newer Container Insights uses **ContainerLogV2**

If Variant A returns no rows or table not found:
- Use Variant B (ContainerLogV2)

---

## Expected result
The query outputs recent logs containing:
- error / exception / fail / fatal / panic
Sorted latest-first.

---

## Evidence required
Attach:
- Screenshot of query execution
- Screenshot of results table (rows can be empty; that’s okay)
- Exported results (optional)

If results are empty:
- That itself indicates no matching error patterns in the last 24 hours.
