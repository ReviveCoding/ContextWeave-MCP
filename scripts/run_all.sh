#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/paths.sh"
cd "$CONTEXTWEAVE_REPO"
export UV_PROJECT_ENVIRONMENT="$CONTEXTWEAVE_SCRATCH/venv"
uv run --frozen contextweave run-all
