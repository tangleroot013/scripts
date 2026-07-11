#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "\033[1;35m--- INITIALIZING WORKSPACE AUTOMATION HARNESS ---\033[0m"

if [ -f "${SCRIPT_DIR}/setup_runtime_env.sh" ]; then
    bash "${SCRIPT_DIR}/setup_runtime_env.sh"
else
    echo -e "\033[1;31m[CRITICAL]\033[0m Environment sanitizer script missing." && exit 1
fi

if [ -f "${SCRIPT_DIR}/verify_network_matrix.py" ]; then
    python3 "${SCRIPT_DIR}/verify_network_matrix.py"
else
    echo -e "\033[1;31m[CRITICAL]\033[0m Network matrix engine not found." && exit 1
fi

echo -e "\033[1;34m[METRICS]\033[0m Memory utilization footprint profile:"
free -h | awk 'NR==1 || NR==2'

echo -e "\033[1;32m[SUCCESS]\033[0m Dev workspace fully optimized and running at peak telemetry parameters."
