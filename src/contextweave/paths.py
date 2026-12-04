"""Locations of local benchmark data and pinned model snapshots."""

import os
from pathlib import Path

CACHE_ROOT = (
    Path(os.environ.get("CONTEXTWEAVE_CACHE_DIR", Path.home() / ".cache" / "contextweave-mcp"))
    .expanduser()
    .resolve()
)


def snapshot_path(model: str, revision: str) -> Path:
    return (
        CACHE_ROOT / "hf" / "hub" / ("models--" + model.replace("/", "--")) / "snapshots" / revision
    )


def require_snapshot(path: Path) -> Path:
    if not path.is_dir():
        raise FileNotFoundError(path)
    return path
