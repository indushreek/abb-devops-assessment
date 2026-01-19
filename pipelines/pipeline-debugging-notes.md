# Task 14: Pipeline Debugging Notes

## Problem statement
Pipeline was failing due to environment variable/config errors.

## Broken pipeline file
- `pipelines/debugging-broken-example.yml`

### Observed failures (expected)
1) `cd $(workingDir)` fails because `workingDir` was set incorrectly:
   - broken value: `apps`
   - actual folder: `app`

2) Deployment step fails because `ENV_NAME` was referenced but never set:
   - `echo "Deploying to environment: $ENV_NAME"`

## Fix implemented
Fixed pipeline file:
- `pipelines/debugging-fixed-pipeline.yml`

### Fix details
- Corrected `workingDir` to `app`
- Added pipeline variable: `ENV_NAME: dev` (can be overridden in UI)
- Added validation steps:
  - fail fast if folder missing
  - fail fast if ENV_NAME empty
- Added safer bash mode: `set -euo pipefail`

## Why this fix is correct
- Prevents silent misconfiguration
- Ensures predictable pipeline execution
- Provides clear failure messages for faster troubleshooting

## Evidence to attach when access is available
- Screenshot: failing run logs from broken pipeline
- Screenshot: successful run logs from fixed pipeline
- Logs showing:
  - "Working directory exists: app"
  - "Pipeline running for environment: dev"
