#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

if [[ "${EUID}" -ne 0 ]]; then
    echo "❌ Error: This provision script must be executed as root (sudo)." >&2
    exit 1
fi

echo "🚀 Initializing production file systems..."
BASE_DIR="/home/scraper/god_stack"
LOG_DIR="/var/log/god_stack"
DB_DIR="/var/lib/god_stack"

mkdir -p "${BASE_DIR}"/{core,engines,parsers,daemons,ui,utils,monitoring,deployment,tests}
mkdir -p "${LOG_DIR}"
mkdir -p "${DB_DIR}"

touch "${LOG_DIR}/god_stack.log"
touch "${DB_DIR}/cache.db"

if id "scraper" &>/dev/null; then
    echo "👤 User 'scraper' already exists. Synchronizing permissions..."
else
    echo "👤 Creating non-root runtime environment user..."
    useradd -m -s /bin/bash scraper
fi

chown -R scraper:scraper "${BASE_DIR}"
chown -R scraper:scraper "${LOG_DIR}"
chown -R scraper:scraper "${DB_DIR}"
chmod 755 "${BASE_DIR}" "${LOG_DIR}" "${DB_DIR}"
chmod 644 "${LOG_DIR}/god_stack.log"

echo "✅ Directory matrix successfully initialized and hardened."
