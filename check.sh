#!/usr/bin/env bash
# Regenerates README.md, lints the chart, and checks that every dashboard is valid JSON with a title and a unique uid.
# Needs only Docker. CI also fails if README.md changed.
set -euo pipefail
cd "$(dirname "$0")"

docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/w" -w /w \
  jnorwood/helm-docs:v1.14.2@sha256:7e562b49ab6b1dbc50c3da8f2dd6ffa8a5c6bba327b1c6335cc15ce29267979c -t README.md.gotmpl

docker run --rm -i -v "$PWD:/w:ro" -w /w \
  alpine/k8s:1.34.13@sha256:4011c68d73de6803987509ad1ab9520124a27e31484e3f0e45f95a74ecac7a45 bash -euo pipefail <<'SCRIPT'
helm lint .
helm template dashboards . | yq -N -o=json -I=0 'select(.kind == "ConfigMap") | .data | to_entries | .[]' > /tmp/entries
while IFS= read -r entry; do
  name=$(jq -r .key <<<"$entry")
  jq -r .value <<<"$entry" | jq -er '.title and true' >/dev/null || { echo "$name: not valid JSON, or no title"; exit 1; }
  jq -r .value <<<"$entry" | jq -r '.uid // empty' >> /tmp/uids
done < /tmp/entries
dup=$(sort /tmp/uids | uniq -d)
[ -z "$dup" ] || { echo "duplicate dashboard uid: $dup"; exit 1; }
echo "$(wc -l < /tmp/entries) dashboards OK"
SCRIPT
