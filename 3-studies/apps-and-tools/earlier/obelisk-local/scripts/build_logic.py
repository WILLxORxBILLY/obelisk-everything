"""Recheck the source chain offline against the installed, pinned dependencies."""

import hashlib
import os
import subprocess
import tempfile
import zipfile
from pathlib import Path

from obelisk_local.kernel import _BINARY, _CACHE, _DEPS, _LEAN_SHA, _checked
from obelisk_local.snapshot import LOGIC, extensions

ROOT = Path(__file__).resolve().parents[1]

CHAIN = [p[:-5] for p in LOGIC]


def main():
    _checked(Path(_BINARY), _LEAN_SHA)
    with tempfile.TemporaryDirectory() as w, extensions() as z:
        env = {
            "PATH": "/usr/bin:/bin",
            "LANG": "C",
            "LEAN_PATH": os.pathsep.join([w] + [str(_CACHE / k) for k in _DEPS]),
        }
        for name in CHAIN:
            path = Path(w) / (Path(name).name + ".lean")
            raw = z.read(name + ".lean")
            print(name, hashlib.sha256(raw).hexdigest(), flush=True)
            path.write_bytes(raw)
            p = subprocess.run(
                [_BINARY, "-j2", "-DwarningAsError=true", "-o", path.stem + ".olean", path.name],
                cwd=w,
                env=env,
                timeout=180,
                check=False,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
            )
            print(p.stdout.decode(), flush=True)
            if p.returncode or b"sorryAx" in p.stdout:
                raise SystemExit("Failed " + name)
        dest = ROOT / "research/logic-arm64.zip"
        with zipfile.ZipFile(dest, "w") as out:
            for f in sorted(Path(w).glob("*.olean")):
                out.writestr(zipfile.ZipInfo(f.name), f.read_bytes(), compress_type=zipfile.ZIP_DEFLATED)
        print(hashlib.sha256(dest.read_bytes()).hexdigest(), len(CHAIN))


if __name__ == "__main__":
    main()
