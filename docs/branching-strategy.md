# Branching Strategy & Workflow (Task 1)

## Branching model
We use a lightweight GitFlow-inspired strategy.

### Long-lived branches
- **main**: production-ready code (release-ready)
- **develop**: integration branch for ongoing development

### Short-lived branches
- **feature/<name>**: new features (branched from develop)
- **bugfix/<name>**: fixes (branched from develop or main depending on urgency)
- **hotfix/<name>**: urgent fixes for production (branched from main)

## Pull Request (PR) workflow
1. Create a branch from `develop`:
   - `feature/add-ci-pipeline`
2. Commit changes with clear messages.
3. Push branch and open a PR into `develop`.
4. CI runs automatically on PR:
   - install dependencies
   - run tests
   - publish artifacts
5. Review + approval
6. Merge PR using **Squash merge** (preferred for clean history).
7. Periodically create a PR from `develop` → `main` for release.

## Naming conventions
- Branches: `feature/<short-description>`, `bugfix/<short-description>`
- Commits:
  - `feat: add azure devops ci pipeline`
  - `fix: update dockerignore`
  - `docs: add branching strategy`

## Required evidence (for submission)
- Screenshot(s) of:
  - Branch list showing `main`, `develop`, and one `feature/*` branch
  - A PR from `feature/*` → `develop`
  - A successful CI run on the PR
- Link to the GitHub repository

## Notes on limited execution access
If environment access is limited, the repository still contains:
- Full branching strategy documentation
- CI YAML pipeline definition (Task 2)
- All deliverable files mapped to tasks
