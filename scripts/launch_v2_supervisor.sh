#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/paths.sh"

cd -P -- "$CONTEXTWEAVE_REPO"
export CONTEXTWEAVE_REPO="$PWD"
if [[ ! -f "$PWD/src/contextweave/evidence.py" || ! -f "$PWD/scripts/supervise_v2_pilot.py" ]]; then
  echo "The selected checkout is missing the V2 supervisor or evidence module." >&2
  exit 1
fi
scratch="$CONTEXTWEAVE_SCRATCH"
mkdir -p "$scratch"
export PYTHONPATH="$PWD/src"
exec "$scratch/venv/bin/python" -u scripts/supervise_v2_pilot.py \
  >>"$scratch/v2_supervisor.log" 2>&1
