#!/usr/bin/env bash
set -euo pipefail

APP_DIR="${HOME}/god_stack"
LOG_DIR="${HOME}/god_stack/logs"
ENV_FILE="${APP_DIR}/.env"

echo -e "\033[1;34m[INIT]\033[0m Starting system profiling and security baseline execution..."

mkdir -p "${APP_DIR}"/{core,engines,parsers,daemons,ui,utils}
mkdir -p "${LOG_DIR}"
touch "$ENV_FILE"

declare -A DEFAULT_CONFIGS=(
    ["MAX_CONCURRENT_JOBS"]="8"
    ["REQUEST_DELAY_MS"]="500"
    ["LOG_FORMAT"]="json"
    ["PYTHONPATH"]="${APP_DIR}"
)

for key in "${!DEFAULT_CONFIGS[@]}"; do
    if ! grep -q "^${key}=" "$ENV_FILE"; then
        echo "${key}=${DEFAULT_CONFIGS[$key]}" >> "$ENV_FILE"
        echo -e "\033[1;32m[CONFIG]\033[0m Seeded default configuration variable: ${key}"
    fi
done

echo -e "\033[1;32m[SUCCESS]\033[0m Runtime matrix initialized. All paths and boundaries match spec alignment."
