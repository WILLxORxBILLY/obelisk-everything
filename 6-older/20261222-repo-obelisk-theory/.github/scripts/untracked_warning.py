#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""tracker #214 (review note 13): the last step of `make pins`. The generators read only what git tracks (staged files
count), so a new record or run folder that was not `git add`-ed is left out without a word. This prints the untracked
files under theory/ and records/runs/ that `make pins` ignored, as a warning. It never fails and never writes.

Standard library only. Agent-written by ratchet for the head session b7231f99, 2026-11-13.
"""
from __future__ import annotations

import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
WATCHED = ("theory", "records/runs")


def untracked(root: Path = ROOT) -> list[str] | None:
    """Untracked, not ignored files under the watched folders; None when git cannot say."""
    try:
        result = subprocess.run(["git", "-C", str(root), "ls-files", "--others", "--exclude-standard", "-z", "--",
                                 *WATCHED], capture_output=True, timeout=60, check=False)
    except (OSError, ValueError, subprocess.SubprocessError):
        return None
    if result.returncode != 0:
        return None
    return sorted(name for name in result.stdout.decode("utf-8", "replace").split("\0") if name)


def main(root: Path = ROOT, stream=None) -> int:
    stream = stream or sys.stdout
    found = untracked(root)
    if found is None:
        print("make pins: git cannot list untracked files; nothing to warn about", file=stream)
    elif found:
        print(f"WARNING: make pins read only what git tracks and ignored {len(found)} untracked files under "
              f"{' and '.join(WATCHED)}. If they belong in this change, `git add` them and run `make pins` again:",
              file=stream)
        for name in found:
            print(f"  {name}", file=stream)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
