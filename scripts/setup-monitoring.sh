#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
VM="azureadmin@${1:?give the VM IP}"
KEY="$HOME/.ssh/parcelpoint"
scp -i "$KEY" monitoring/prometheus.yml monitoring/alerts.yml "$VM:/tmp/"
ssh -i "$KEY" "$VM" '
  sudo cloud-init status --wait &&
  sudo install -m 644 /tmp/prometheus.yml /tmp/alerts.yml /etc/prometheus/ &&
  promtool check config /etc/prometheus/prometheus.yml &&
  sudo systemctl restart prometheus &&
  sleep 45 &&
  curl -s "http://127.0.0.1:9090/api/v1/query?query=up" && echo &&
  curl -s "http://127.0.0.1:9090/api/v1/query?query=probe_success" && echo
'
