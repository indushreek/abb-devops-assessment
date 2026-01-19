# Task 13: Container Image Security Mitigations

## Goal
Reduce vulnerabilities and improve container hardening for:
- base image risks
- OS/library CVEs
- dependency vulnerabilities
- runtime attack surface

---

## Recommended mitigations implemented/outlined

### 1) Use minimal and maintained base images
Current Dockerfile uses:
- `node:20-alpine`

Why:
- Alpine is smaller than Debian-based images
- Node 20 is actively maintained (security updates)

Mitigation actions:
- Pin base image to a digest for reproducibility (enterprise best practice)
- Regularly rebuild images to pick up base image security patches

Example (digest pinning):
```dockerfile
FROM node:20-alpine@sha256:<digest>
