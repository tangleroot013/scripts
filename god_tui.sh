#!/usr/bin/env bash
# ==============================================================================
# G.O.D. STACK REAL-TIME TUI
# Architecture: ANSI-Escaped Auto-Refreshing Telemetry Dashboard
# ==============================================================================

set -euo pipefail

WORKSPACE="${HOME}/god_stack"

# Hide cursor during execution and trap exit to restore it safely
tput civis
trap "tput cnorm; clear; exit 0" SIGINT SIGTERM

while true; do
    # Move cursor to top-left instead of clearing entirely to prevent screen tearing/flicker
    tput cup 0 0
    clear

    echo -e "\033[1;35m==========================================================================\033[0m"
    echo -e "\033[1;36m                  G.O.D. STACK REAL-TIME TELEMETRY MATRIX                 \033[0m"
    echo -e "\033[1;35m==========================================================================\033[0m"
    echo ""

    # [ MODULE A: Daemon State ]
    STATUS=$(systemctl --user is-active god-matrix.service 2>/dev/null || echo "inactive")
    if [ "$STATUS" = "active" ]; then
        echo -e "\033[1;37m  DAEMON STATE:\033[0m \033[1;32m[ 🟢 ONLINE & EXTRACTING ]\033[0m"
    else
        echo -e "\033[1;37m  DAEMON STATE:\033[0m \033[1;31m[ 🔴 OFFLINE ]\033[0m"
    fi

    # [ MODULE B: System Overhead ]
    echo -e "\n\033[1;34m [ HOST RESOURCE OVERHEAD ]\033[0m"
    echo -e "\033[1;30m -------------------------------------------------------------------------\033[0m"
    free -h | awk 'NR==1 || NR==2' | sed 's/^/  /'
    
    # [ MODULE C: Payload Analytics ]
    echo -e "\n\033[1;33m [ BATCH ANALYTICS & PIPELINE STATE ]\033[0m"
    echo -e "\033[1;30m -------------------------------------------------------------------------\033[0m"
    if [ -f "${WORKSPACE}/outputs/dashboard_summary.json" ]; then
        grep -E "total_files_parsed|aggregated_volume_kb|last_updated" "${WORKSPACE}/outputs/dashboard_summary.json" | sed 's/^/  /' || echo "  Awaiting metrics compilation..."
    else
        echo -e "  \033[1;31mMetrics cache empty. Run 'god metrics' to compile.\033[0m"
    fi

    # [ MODULE D: Live Orchestration Stream ]
    echo -e "\n\033[1;36m [ LIVE SYSTEMD LOG STREAM (LAST 10 EVENTS) ]\033[0m"
    echo -e "\033[1;30m -------------------------------------------------------------------------\033[0m"
    journalctl --user -u god-matrix.service -n 10 --no-pager --quiet 2>/dev/null | sed 's/^/  /' || echo "  No logs available in journal."

    echo -e "\n\033[1;30m  [ Ctrl+C ] to detach TUI and return to shell.\033[0m"
    
    # Refresh rate
    sleep 2
done
