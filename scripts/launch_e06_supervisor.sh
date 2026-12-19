#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/paths.sh"
cd -P -- "$CONTEXTWEAVE_REPO"
export CONTEXTWEAVE_REPO="$PWD"
if [[ ! -f "$PWD/src/contextweave/evidence.py" || ! -f "$PWD/scripts/supervise_e06_c1.py" ]]; then
  echo "The selected checkout is missing the E06 supervisor or evidence module." >&2
  exit 1
fi
export PYTHONPATH="$PWD/src"
mkdir -p "$CONTEXTWEAVE_SCRATCH"
nohup setsid "$CONTEXTWEAVE_SCRATCH/venv/bin/python" -u scripts/supervise_e06_c1.py \
  > "$CONTEXTWEAVE_SCRATCH/e06_c1_supervisor_detached.log" 2>&1 \
  < /dev/null &
sleep 2
ps -ef | grep '[p]ython -u scripts/supervise_e06_c1.py'
