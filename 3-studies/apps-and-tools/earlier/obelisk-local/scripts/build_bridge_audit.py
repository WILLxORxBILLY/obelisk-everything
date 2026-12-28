"""Maintainer only. Capture the separate core-only SatBridges.lean audit."""

import gzip
import json
import os
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path

from obelisk_local.snapshot import REVISION, archive

sys.path.insert(0, str(Path(__file__).resolve().parent))
from prepare_lean import CACHE, LEAN, LEAN_SHA, ROOT, current_repo, lock, sha

SOURCE = "obelisk-v6/tools/hypotheses/SatBridges.lean"


def build():
    if not sys.flags.isolated or Path(sys.prefix).resolve() != ROOT / ".runtime":
        raise SystemExit("Use .runtime/bin/python -I -B scripts/build_bridge_audit.py")
    if not current_repo() or sha(LEAN.read_bytes()) != LEAN_SHA or (CACHE / "staged").read_text() != REVISION:
        raise SystemExit("Pinned Lean, build stamp and cache required.")
    with tempfile.TemporaryDirectory() as tmp, archive() as z:
        source = z.read(SOURCE).decode()
        # Log the fourth category too. The original program prints only its count.
        marker = "        openData := openData + 1"
        if source.count(marker) != 1:
            raise RuntimeError("Unexpected SatBridges source.")
        source = source.replace(marker, marker + '\n        IO.println s!"open-data {mod} {n}"')
        target = Path(tmp) / "SatBridges.lean"
        target.write_text(source)
        result = subprocess.run(
            [str(LEAN), "-j1", "--run", target.name],
            env={"PATH": str(LEAN.parent) + ":/usr/bin:/bin", "LANG": "C", "LEAN_PATH": str(CACHE / "live")},
            cwd=tmp,
            stdin=subprocess.DEVNULL,
            text=True,
            capture_output=True,
            timeout=300,
            check=True,
        )
    rows = {}
    counts = Counter()
    lines = result.stdout.splitlines()
    for line in lines:
        if line.startswith(("sat-thm ", "open-prop ", "open-data ", "unsat ")):
            status, module, name = line.split(" ", 2)
            if not module.startswith("ObeliskV6.Bridges.") or name in rows:
                raise RuntimeError("Unexpected theorem or repeated name.")
            status = "sat" if status == "sat-thm" else status
            rows[name] = [module, status]
            counts[status] += 1
    summary = {key: counts[key] for key in ("sat", "unsat", "open-prop", "open-data")}
    expected = (
        f"sat-bridges: met={counts['sat']} impossible={counts['unsat']} "
        f"open-prop={counts['open-prop']} open-data={counts['open-data']} theorems={len(rows)}"
    )
    if not rows or not lines or lines[-1] != expected:
        raise RuntimeError("Incomplete bridge audit. " + result.stderr[:500])
    payload = {"rows": rows, "summary": summary, "source": SOURCE, "commit": REVISION, "audit": expected}
    blob = gzip.compress(
        json.dumps(payload, sort_keys=True, ensure_ascii=False, separators=(",", ":")).encode(), mtime=0
    )
    print(expected, "SHA256", sha(blob))
    (ROOT / "src/obelisk_local/_bridge_audit.json.gz").write_bytes(blob)


if __name__ == "__main__":
    os.umask(0o077)
    with lock():
        build()
