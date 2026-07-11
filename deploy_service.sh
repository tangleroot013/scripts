#!/usr/bin/env bash
set -euo pipefail

SERVICE_PATH="/etc/systemd/system/god-stack.service"
BASE_DIR="/home/scraper/god_stack"

if [[ "${EUID}" -ne 0 ]]; then
    echo "❌ Error: Root access required to map Systemd profiles." >&2
    exit 1
fi

echo "🚀 Mapping systemd unit infrastructure to ${SERVICE_PATH}..."

cat << SYSTEMD_EOF > "${SERVICE_PATH}"
[Unit]
Description=G.O.D. Stack v1.5.0 - Production Orchestration Engine
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=scraper
Group=scraper
WorkingDirectory=${BASE_DIR}
EnvironmentFile=${BASE_DIR}/.env
Environment="PYTHONUNBUFFERED=1"
ExecStart=/usr/bin/python3 ${BASE_DIR}/god_master.py
Restart=on-failure
RestartSec=10
StartLimitInterval=600
StartLimitBurst=3
MemoryMax=2G
CPUQuota=80%
TasksMax=256
StandardOutput=journal
StandardError=journal
SyslogIdentifier=god-stack

[Install]
WantedBy=multi-user.target
SYSTEMD_EOF

if [[ -f "${BASE_DIR}/.env.production" ]]; then
    cp "${BASE_DIR}/.env.production" "${BASE_DIR}/.env"
    chown scraper:scraper "${BASE_DIR}/.env"
fi

echo "🔄 Reloading Systemd monitoring tree..."
systemctl daemon-reload
systemctl enable god-stack.service
echo "✅ Systemd configuration locked."
