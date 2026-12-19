#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/paths.sh"
cd "$CONTEXTWEAVE_REPO"
mkdir -p "$CONTEXTWEAVE_SCRATCH"
nohup setsid "$CONTEXTWEAVE_SCRATCH/venv/bin/python" -u scripts/supervise_e06_c1.py \
  > "$CONTEXTWEAVE_SCRATCH/e06_c1_supervisor_detached.log" 2>&1 \
  < /dev/null &
sleep 2
ps -ef | grep '[p]ython -u scripts/supervise_e06_c1.py'
