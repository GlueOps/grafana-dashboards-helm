# Changelog

## [0.9.0](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.8.0...v0.9.0) (2027-01-02)


### Features

* show broken log alert rules in the Loki dashboard ([#37](https://github.com/GlueOps/grafana-dashboards-helm/issues/37)) ([07661fb](https://github.com/GlueOps/grafana-dashboards-helm/commit/07661fbd1e9ea2fbc27bbb12ffdb9e14f97a575c))

## [0.8.0](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.7.0...v0.8.0) (2026-12-31)


### Features

* show ready pods and error rate by route ([#35](https://github.com/GlueOps/grafana-dashboards-helm/issues/35)) ([fd588d5](https://github.com/GlueOps/grafana-dashboards-helm/commit/fd588d5e5afe241ad01cbfed336347d991fe91d9))

## [0.7.0](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.6.0...v0.7.0) (2026-12-30)


### Features

* show restarts and new versions, and link pods, logs and requests ([#32](https://github.com/GlueOps/grafana-dashboards-helm/issues/32)) ([a0dd393](https://github.com/GlueOps/grafana-dashboards-helm/commit/a0dd393ad92286508fabe43c2e4b9c3006c848da))

## [0.6.0](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.5.2...v0.6.0) (2026-12-29)


### Features

* give the customer dashboards and the Loki and Tempo data sources readable ids ([#30](https://github.com/GlueOps/grafana-dashboards-helm/issues/30)) ([0a0bbf2](https://github.com/GlueOps/grafana-dashboards-helm/commit/0a0bbf22cfa2d4413e07cc3baa79c89a0407dae8))

## [0.5.2](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.5.1...v0.5.2) (2026-12-29)


### Bug Fixes

* drop the nginx note from the Top IPs tables ([#28](https://github.com/GlueOps/grafana-dashboards-helm/issues/28)) ([53f0039](https://github.com/GlueOps/grafana-dashboards-helm/commit/53f00394247cd9d92b5131dd4c24ca7e75b88fca))

## [0.5.1](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.5.0...v0.5.1) (2026-12-29)


### Bug Fixes

* explain the limits of the Top IPs tables ([#26](https://github.com/GlueOps/grafana-dashboards-helm/issues/26)) ([488ea0d](https://github.com/GlueOps/grafana-dashboards-helm/commit/488ea0d588343031d613ba7c908d0ac22b1b3aea))

## [0.5.0](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.4.0...v0.5.0) (2026-12-29)


### Features

* list pods with a problem and the reason on Kubernetes Overview ([#24](https://github.com/GlueOps/grafana-dashboards-helm/issues/24)) ([e3bf2b8](https://github.com/GlueOps/grafana-dashboards-helm/commit/e3bf2b84505f6e02028561380cd10b0ecc04db0e))

## [0.4.0](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.3.2...v0.4.0) (2026-12-29)


### Features

* faster request graphs, and links from a slow route to its traces ([#22](https://github.com/GlueOps/grafana-dashboards-helm/issues/22)) ([3f255df](https://github.com/GlueOps/grafana-dashboards-helm/commit/3f255dfcf0cacc8106150e4cbcdeb03c6ee58015))

## [0.3.2](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.3.1...v0.3.2) (2026-12-29)


### Bug Fixes

* show every restart, errors per app, and keep the selected time in log links ([#20](https://github.com/GlueOps/grafana-dashboards-helm/issues/20)) ([4073b80](https://github.com/GlueOps/grafana-dashboards-helm/commit/4073b80cc7590c85b0080418ab2086a79237e277))

## [0.3.1](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.3.0...v0.3.1) (2026-12-28)


### Bug Fixes

* **otel:** read the collector version without target_info ([#18](https://github.com/GlueOps/grafana-dashboards-helm/issues/18)) ([fbd6a92](https://github.com/GlueOps/grafana-dashboards-helm/commit/fbd6a92b14d06c3ad82284deceb98c052422c7e6))

## [0.3.0](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.2.0...v0.3.0) (2026-12-28)


### Features

* show customers correct numbers and working links on their dashboards ([#16](https://github.com/GlueOps/grafana-dashboards-helm/issues/16)) ([598ea44](https://github.com/GlueOps/grafana-dashboards-helm/commit/598ea44de2dd877d955bbf52cfc3d0ce47a111e1))

## [0.2.0](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.1.4...v0.2.0) (2026-12-28)


### Features

* **overview:** show the top 10 IPs as a table and keep the full dashboard for admins ([#14](https://github.com/GlueOps/grafana-dashboards-helm/issues/14)) ([4145014](https://github.com/GlueOps/grafana-dashboards-helm/commit/41450148b312b94660cb71202ecc48d82c1248ea))

## [0.1.4](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.1.3...v0.1.4) (2026-12-28)


### Bug Fixes

* **tempo:** rebuild the Tempo operational dashboard for Tempo 3 ([#12](https://github.com/GlueOps/grafana-dashboards-helm/issues/12)) ([9b54954](https://github.com/GlueOps/grafana-dashboards-helm/commit/9b54954b65772422c49346832f2df29f321fa277))

## [0.1.3](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.1.2...v0.1.3) (2026-12-28)


### Bug Fixes

* **apm:** use routes instead of raw URLs and repair the details table ([#10](https://github.com/GlueOps/grafana-dashboards-helm/issues/10)) ([03cad19](https://github.com/GlueOps/grafana-dashboards-helm/commit/03cad19475ea6c57570ff5ee68f0312065d9bf81))

## [0.1.2](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.1.1...v0.1.2) (2026-12-27)


### Bug Fixes

* follow Loki's distributed mode in the Loki operational dashboard ([#8](https://github.com/GlueOps/grafana-dashboards-helm/issues/8)) ([afb6082](https://github.com/GlueOps/grafana-dashboards-helm/commit/afb60827b17e9c906f5fd491e647bdc73e5b122e))

## [0.1.1](https://github.com/GlueOps/grafana-dashboards-helm/compare/v0.1.0...v0.1.1) (2026-12-27)


### Bug Fixes

* drop the Ingress by Host dashboard ([#6](https://github.com/GlueOps/grafana-dashboards-helm/issues/6)) ([cfd4963](https://github.com/GlueOps/grafana-dashboards-helm/commit/cfd4963ed69832353d76c256eaad30e3367e4851))

## 0.1.0 (2026-12-27)


### Features

* import the Grafana dashboards chart ([5633a8d](https://github.com/GlueOps/grafana-dashboards-helm/commit/5633a8d322b769a487893dbd1fc0bacfecaea1cb))
