#!/bin/bash
set -euxo pipefail
export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y nginx unzip curl wget gnupg ca-certificates prometheus prometheus-node-exporter prometheus-blackbox-exporter

# Azure CLI (Microsoft's official installer)
curl -sL https://aka.ms/InstallAzureCLIDeb | bash

# Grafana (official repository)
mkdir -p /etc/apt/keyrings
wget -O /etc/apt/keyrings/grafana.asc https://apt.grafana.com/gpg-full.key
chmod 644 /etc/apt/keyrings/grafana.asc
echo "deb [signed-by=/etc/apt/keyrings/grafana.asc] https://apt.grafana.com stable main" > /etc/apt/sources.list.d/grafana.list
apt-get update
apt-get install -y grafana

# Website folder with a placeholder page
mkdir -p /var/www/parcelpoint/releases/initial
echo "waiting for first release" > /var/www/parcelpoint/releases/initial/index.html
ln -sfn /var/www/parcelpoint/releases/initial /var/www/parcelpoint/current

cat > /etc/nginx/sites-available/default << 'NGINX'
server {
    listen 127.0.0.1:80;
    root /var/www/parcelpoint/current;
    index index.html;
}
NGINX

# Keep monitoring tools private (this VM only)
echo 'ARGS="--web.listen-address=127.0.0.1:9090"' > /etc/default/prometheus
echo 'ARGS="--web.listen-address=127.0.0.1:9100"' > /etc/default/prometheus-node-exporter
echo 'ARGS="--config.file=/etc/prometheus/blackbox.yml --web.listen-address=127.0.0.1:9115"' > /etc/default/prometheus-blackbox-exporter
echo 'GF_SERVER_HTTP_ADDR=127.0.0.1' >> /etc/default/grafana-server

systemctl daemon-reload
systemctl enable nginx prometheus prometheus-node-exporter prometheus-blackbox-exporter grafana-server
systemctl restart nginx prometheus prometheus-node-exporter prometheus-blackbox-exporter grafana-server
