#!/usr/bin/env bash
set -euo pipefail

ACTION="${1:-help}"

case "$ACTION" in
    start)
        echo -e "\033[1;32m[SYSTEMD]\033[0m Igniting production matrix daemon..."
        systemctl --user start god-matrix.service
        echo -e "\033[1;36m-> Matrix online and scraping.\033[0m"
        ;;
    stop)
        echo -e "\033[1;31m[SYSTEMD]\033[0m Halting production matrix daemon..."
        systemctl --user stop god-matrix.service
        echo -e "\033[1;33m-> Matrix safely spun down.\033[0m"
        ;;
    status)
        systemctl --user status god-matrix.service --no-pager
        ;;
    logs)
        journalctl --user -u god-matrix.service -f -n 50
        ;;
    metrics)
        bash "${HOME}/scripts/run_metrics_pipeline.sh"
        ;;
    audit)
        bash "${HOME}/scripts/run_workspace_diagnostics.sh"
        ;;
    dashboard|dash)
        bash "${HOME}/scripts/god_tui.sh"
        ;;
    help|*)
        echo -e "\033[1;36mG.O.D. Stack Master Control Interface\033[0m"
        echo -e "Usage: \033[1;32mgod [command]\033[0m\n"
        echo -e "Commands:"
        echo -e "  \033[1;32mstart\033[0m     - Spin up the background scraping daemon"
        echo -e "  \033[1;31mstop\033[0m      - Safely halt all background operations"
        echo -e "  \033[1;33mstatus\033[0m    - Check if the daemon is currently running"
        echo -e "  \033[1;34mlogs\033[0m      - Stream live real-time terminal logs"
        echo -e "  \033[1;35mmetrics\033[0m   - Flush the pipeline and print the latest analytics"
        echo -e "  \033[1;36maudit\033[0m     - Run the network/port diagnostic harness"
        echo -e "  \033[1;35mdash\033[0m      - Launch the Real-Time TUI Telemetry Dashboard"
        ;;
esac
