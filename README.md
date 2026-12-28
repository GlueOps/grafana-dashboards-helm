# grafana-dashboards

Grafana dashboards for the GlueOps monitoring stack. Each dashboard is a ConfigMap in `templates/`
that Grafana's sidecar loads. `podmonitor.yaml` and `servicemonitor.yaml` make Prometheus scrape Kafka, Vault and the network
exporter for some of them.
[k8s-monitoring-helm](https://github.com/GlueOps/k8s-monitoring-helm) deploys the chart.

The chart is published to `oci://ghcr.io/glueops/grafana-dashboards-helm/grafana-dashboards`. Every push to a branch also
publishes a test chart, version `0.0.0-sha-<full commit>`. It is deleted after 5 days, so use it only to test.

## Adding or changing a dashboard

Export the dashboard's JSON from Grafana and put it in a file in `templates/`, like the ones already there. The labels choose
which Grafana shows it: `grafana_developer_dashboard` or `grafana_cluster_administrator_dashboard`.

Grafana also uses double curly braces, so escape them for Helm. Write a legend such as `{{pod}}` as
``{{`{{pod}}`}}``.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| captain_domain | string | `"placeholder_captain_domain"` | The cluster's domain. Its first part is the namespace that the customers' dashboards show |

The first version was copied from `v0.13.2-rc112` of
[platform-helm-chart-grafana-dashboards](https://github.com/GlueOps/platform-helm-chart-grafana-dashboards), which keeps the
earlier history.
