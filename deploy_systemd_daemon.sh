#!/usr/bin/env bash
# ==============================================================================
# SYSTEMD DAEMON GENERATION HOOK
# Architecture: User-space Systemd Service Provisioning for Long-Running Tasks
# ==============================================================================

set -euo pipefail

SERVICE_DIR="${HOME}/.config/systemd/user"
SERVICE_FILE="${SERVICE_DIR}/god-matrix.service"

echo -e "\033[1;35m--- PROVISIONING SYSTEMD DAEMON COMPONENT ---\033[0m"
mkdir -p "$SERVICE_DIR"

cat << UNIT_EOF > "$SERVICE_FILE"
[Unit]
Description=G.O.D. Stack Production Matrix Core Daemon
After=network.target

[Service]
Type=simple
WorkingDirectory=${HOME}/god_stack
Environment=PYTHONPATH=${HOME}/god_stack
ExecStart=/usr/bin/python3 ${HOME}/god_stack/core/run_production_matrix.py
Restart=always
RestartSec=15
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=default.target
UNIT_EOF

echo -e "\033[1;34m[SYSTEMD]\033[0m Service unit file written to: ${SERVICE_FILE}"
echo -e "\033[1;34m[SYSTEMD]\033[0m Reloading user systemd daemon profiles..."
systemctl --user daemon-reload

echo -e "\033[1;32m[SUCCESS]\033[0m Systemd service initialized. Control endpoints ready:"
echo -e "  -> Start Service:   systemctl --user start god-matrix.service"
echo -e "  -> Service Status:  systemctl --user status god-matrix.service"
echo -e "  -> Stream Logs:     journalctl --user -u god-matrix.service -f"
