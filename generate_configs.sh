#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="/home/scraper/god_stack"
echo "⚙️ Injecting environment and telemetry configurations..."

cat << 'PROMETHEUS_EOF' > "${BASE_DIR}/monitoring/prometheus.yml"
global:
  scrape_interval: 15s
  evaluation_interval: 15s
  external_labels:
    environment: 'production'
    service: 'god-stack'

scrape_configs:
  - job_name: 'god-stack'
    static_configs:
      - targets: ['localhost:8888']
    scrape_interval: 10s
    metrics_path: '/metrics'
PROMETHEUS_EOF

cat << 'ALERT_EOF' > "${BASE_DIR}/monitoring/alert-rules.yml"
groups:
  - name: god_stack
    interval: 30s
    rules:
      - alert: HighErrorRate
        expr: rate(jobs_failed[5m]) > 0.05
        for: 5m
        annotations:
          summary: "High job failure rate detected"
          description: "Error rate has breached 5% over a 5-minute matrix window."
ALERT_EOF

cat << 'ENV_EOF' > "${BASE_DIR}/.env.production"
ENVIRONMENT=production
MAX_CONCURRENT_JOBS=16
REQUEST_DELAY_MS=1000
DB_PATH=/var/lib/god_stack/cache.db
LOG_LEVEL=WARNING
LOG_DIR=/var/log/god_stack
ENABLE_HEALTH_CHECK=true
HEALTH_CHECK_PORT=8888
HEALTH_CHECK_BIND=0.0.0.0
ENV_EOF

chown -R scraper:scraper "${BASE_DIR}/monitoring"
chown scraper:scraper "${BASE_DIR}/.env.production"
echo "✅ Production telemetry configs generated."
