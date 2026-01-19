# Task 12: Pipeline Security

## Goal
Integrate security checks into the CI/CD process to reduce risk from:
- vulnerable dependencies
- insecure build artifacts
- misconfigurations

## What we implemented (in this repo)
### Dependency vulnerability scanning
We added a dedicated pipeline: `pipelines/security-pipeline.yml` that runs:
- `npm audit --json` to generate a vulnerability report
- A gate that fails the pipeline if **High/Critical** vulnerabilities are detected
- Publishes the report as pipeline artifact (`security-scan`)

This is a practical baseline security measure commonly used in CI.

## Why this is effective
- Quickly identifies known vulnerabilities in third-party dependencies
- Enforces minimal security gating (block high/critical)
- Produces an auditable artifact/report

## Optional enhancements (enterprise-grade)
If available in the environment:
- SonarQube / SonarCloud:
  - SAST + code quality rules + quality gates
- Microsoft Defender for Cloud:
  - Container image scanning
  - AKS posture management
- IaC scanning:
  - Checkov / tfsec for Terraform misconfigurations
- Secret scanning:
  - GitHub Advanced Security / gitleaks

## Evidence to capture
- Screenshot of successful pipeline run
- Artifact `security-scan` published
- Contents of `npm-audit-report.json` (do not edit)
