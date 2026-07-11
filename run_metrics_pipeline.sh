#!/usr/bin/env bash
# ==============================================================================
# END-TO-END REFINERY COORDINTOR PIPELINE
# Architecture: Sequenced Execution Matrix with Conditional Logic Hooks
# ==============================================================================

set -euo pipefail

WORKSPACE_DIR="${HOME}/god_stack"

echo -e "\033[1;35m--- RUNNING INTERACTIVE METRICS REFINERY LAYER ---\033[0m"

# 1. Self-Correction Validation Hook
if [ ! -d "$WORKSPACE_DIR" ]; then
    echo -e "\033[1;31m[CRITICAL]\033[0m Target ecosystem stack not found at ${WORKSPACE_DIR}." && exit 1
fi

# 2. Invoke Analytical Transformation Module
python3 "${WORKSPACE_DIR}/parsers/metrics_aggregator.py"

# 3. Dynamic Terminal Representation of Active Pipeline States
if [ -f "${WORKSPACE_DIR}/outputs/dashboard_summary.json" ]; then
    echo -e "\033[1;34m[DASHBOARD TELEMETRY]\033[0m Compiled System Analytics Overview:"
    cat "${WORKSPACE_DIR}/outputs/dashboard_summary.json" | grep -E "total_files_parsed|aggregated_volume_kb|last_updated"
else
    echo -e "\033[1;33m[WARNING]\033[0m Transformation completed but summary file remains locked."
fi

echo -e "\033[1;32m[PIPELINE FLUSHED]\033[0m Matrix pipeline states successfully calculated."
