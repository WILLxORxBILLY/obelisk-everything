#!/usr/bin/env python3
"""Cryptographic sealer for canon/LOCK.sha256 or a lab/<slug> benchmark experiment.

Usage:
    python3 tools/seal.py --canon          # Refresh canon/LOCK.sha256 after a ruling from Will
    python3 tools/seal.py lab/<slug>       # Seal protocol.md, forecast.md, run.py before held-out test
"""
from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CANON_FILES = ("geometry.md", "fields_and_state.md", "measurement.md", "rulings.jsonl")
SEALED_FILES = ("protocol.md", "forecast.md", "run.py")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def seal_canon() -> None:
    canon_dir = ROOT / "canon"
    lines = [f"{sha256_file(canon_dir / name)}  {name}" for name in CANON_FILES]
    (canon_dir / "LOCK.sha256").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("UPDATED canon/LOCK.sha256")


def seal_experiment(exp_dir: Path) -> str:
    if not exp_dir.is_dir():
        raise SystemExit(f"ERROR: Not a directory: {exp_dir}")
    present = [name for name in SEALED_FILES if (exp_dir / name).is_file()]
    if not present:
        raise SystemExit(f"ERROR: Need at least one of {', '.join(SEALED_FILES)} in {exp_dir}")

    lines = [f"{sha256_file(exp_dir / name)}  {name}" for name in present]
    seal_text = "\n".join(lines) + "\n"
    seal_path = exp_dir / "seal.sha256"
    seal_path.write_text(seal_text, encoding="utf-8")
    seal_digest = hashlib.sha256(seal_text.encode("utf-8")).hexdigest()

    manifest_path = exp_dir / "manifest.json"
    if manifest_path.is_file():
        manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
        manifest["seal_sha256"] = seal_digest
        if manifest.get("status") in ("draft", "explore"):
            manifest["status"] = "sealed"
        manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    return seal_digest


def main(argv: list[str]) -> int:
    if len(argv) != 2:
        print("Usage: python3 tools/seal.py (--canon | lab/<slug>)", file=sys.stderr)
        return 2
    if argv[1] == "--canon":
        seal_canon()
        return 0
    exp_dir = Path(argv[1]).resolve()
    digest = seal_experiment(exp_dir)
    print(f"SEALED {exp_dir.name}: {digest}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
