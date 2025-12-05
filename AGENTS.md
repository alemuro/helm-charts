# Agents & Automation

This file documents the automated agents and workflows that manage this repository.

## CI/CD Workflows (GitHub Actions)

### 1. Release Agent (`release.yml`)
- **Trigger:** Pushes to the `main` branch.
- **Role:** Automates the release process for Helm charts.
- **Actions:**
  - Uses `helm/chart-releaser-action`.
  - Detects changes in chart versions (in `Chart.yaml`).
  - Packages changed charts.
  - Creates a new GitHub Release with the packaged chart.
  - Updates the Helm repository index on the `gh-pages` branch.
- **Note:** You must manually bump the version in `Chart.yaml` to trigger a release.

### 2. Validation Agent (`validate.yml`)
- **Trigger:** Pull Requests targeting `main`.
- **Role:** Ensures chart quality and correctness.
- **Actions:**
  - Installs Helm and `chart-testing` (ct).
  - Runs `ct lint` to lint charts and check for version changes.
  - Verifies that charts render correctly with test values (`helm template`).

## Local Development Agents

### 3. Pre-commit Hooks
- **Trigger:** `git commit` (local).
- **Role:** Enforces code style and updates documentation before code is committed.
- **Checks:**
  - **Trailing whitespace & End-of-file:** standard formatting.
  - **Check YAML:** Validates YAML syntax (excludes templates).
  - **Helm Docs:** Automatically generates/updates `README.md` from `values.yaml` comments (using `helm-docs`).
