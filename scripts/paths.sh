# Shared by the local launchers and the WSL environment.
export CONTEXTWEAVE_REPO="${CONTEXTWEAVE_REPO:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)}"
export CONTEXTWEAVE_SCRATCH="${CONTEXTWEAVE_SCRATCH:-$HOME/.cache/contextweave-mcp}"
