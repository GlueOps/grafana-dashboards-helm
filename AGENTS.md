# grafana-dashboards-helm

Helm chart with the Grafana dashboards of the GlueOps monitoring stack. k8s-monitoring-helm deploys it.

## Map
- `templates/`: one file per dashboard, a ConfigMap that Grafana's sidecar loads; `podmonitor.yaml` and `servicemonitor.yaml`
  set up scraping for Kafka, Vault and the network exporter
- `README.md`: generated from `README.md.gotmpl`; edit that one

## Test (Docker only)
`./check.sh` regenerates the README, lints the chart, and checks every dashboard's JSON and that uids are unique. Run it
before pushing. CI runs it on pull requests, but not on Renovate's, which skip CI: run it yourself there.

## Releases
Conventional Commits on `main` drive release-please. Merging its release PR tags `vX.Y.Z`, which publishes the chart to GHCR.
Then update the version in k8s-monitoring-helm (`apps/templates/app-grafana-dashboards.yaml`); Renovate opens that PR.

## Rules
- This repo is public: no tenant names, cluster domains or IPs in dashboards, including saved variable values.
- Escape Grafana's `{{ }}` for Helm (see README).
- Keep a dashboard's `uid` when changing it: links and bookmarks use it. Give new ones a readable `uid`, such as `apm-overview`.

## Decisions
- The README has no version in it, so release PRs need no generated commit.
