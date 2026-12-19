#!/usr/bin/env bash
set -euo pipefail
source "$(dirname -- "${BASH_SOURCE[0]}")/paths.sh"
export PATH="$HOME/.local/bin:$PATH"
scratch_dir="$CONTEXTWEAVE_SCRATCH"
mkdir -p "$scratch_dir"
export UV_PROJECT_ENVIRONMENT="$scratch_dir/venv"
cd "$CONTEXTWEAVE_REPO"
uv python install 3.12
uv sync --frozen --all-extras --all-groups --python 3.12 --link-mode copy
uv run --frozen python scripts/verify_release_environment.py
