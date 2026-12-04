import os
import subprocess
import sys
from pathlib import Path


def test_home_and_configured_cache_roots(tmp_path: Path) -> None:
    home = tmp_path / "home"
    override = tmp_path / "separate cache"
    base = dict(os.environ, HOME=str(home))
    base.pop("CONTEXTWEAVE_CACHE_DIR", None)
    for root, env in (
        (home / ".cache/contextweave-mcp", base),
        (override, dict(base, CONTEXTWEAVE_CACHE_DIR=str(override))),
    ):
        snapshot = root / "hf/hub/models--BAAI--bge-m3/snapshots/pinned"
        snapshot.mkdir(parents=True)
        process = subprocess.run(
            [
                sys.executable,
                "-c",
                (
                    "from contextweave.paths import require_snapshot, snapshot_path; "
                    "print(require_snapshot(snapshot_path('BAAI/bge-m3', 'pinned')))"
                ),
            ],
            env=env,
            capture_output=True,
            text=True,
            check=True,
        )
        assert Path(process.stdout.strip()) == snapshot


def test_missing_pinned_snapshot_reports_its_path(tmp_path: Path) -> None:
    import pytest

    from contextweave.paths import require_snapshot

    missing = tmp_path / "snapshots" / "pinned"
    with pytest.raises(FileNotFoundError) as error:
        require_snapshot(missing)
    assert str(error.value) == str(missing)
