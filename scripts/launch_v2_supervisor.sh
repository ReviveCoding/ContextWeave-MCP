#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/paths.sh"

repo="$CONTEXTWEAVE_REPO"
scratch="$CONTEXTWEAVE_SCRATCH"
cd "$repo"
mkdir -p "$scratch"
export PYTHONPATH="$repo/src"
exec "$scratch/venv/bin/python" -u scripts/supervise_v2_pilot.py \
  >>"$scratch/v2_supervisor.log" 2>&1
