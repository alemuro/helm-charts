Helm charts monorepo
====================

This repository holds small Helm charts and helpers to validate them.

Quick summary
- Charts live in subfolders (each chart contains a `Chart.yaml`).
- CI lints and templates charts using GitHub Actions (.github/workflows/ci-helm.yml).
- Helper targets are provided at the repo root (Makefile + npm scripts).

Prerequisites
- helm (v3.x)
- make (optional)
- node (optional, for npm scripts)

Make targets
- `make lint` — run `helm lint` for every chart found
- `make template` — run `helm template` for every chart found
- `make test` — run `lint` then `template`

Example
```
# lint all charts
make lint

# render templates (fast check)
make template
```

NPM scripts (alternative)
- `npm run lint` — same as `make lint`
- `npm run template` — same as `make template`
- `npm run test` — runs lint + template

Basic usage for the `basic-service` chart

Install locally (example):
```
helm install my-basic-service ./basic-service
```

CI

The repo includes a GitHub Actions workflow at `.github/workflows/ci-helm.yml` which uses `azure/setup-helm@v1` (pinned) and runs `helm lint` + `helm template` for the chart(s).

Contributing
- Add charts in subfolders with a `Chart.yaml` file.
- Ensure `helm lint` and `helm template` pass locally before opening PRs.

If you want, I can:
- Add a GitHub Actions job that runs the Makefile (`make test`) directly,
- Add matrix testing across multiple Helm versions,
- Or add per-chart README templates.
