"""Download and prepare the Web of Science WOS-5736 hierarchical corpus outside git.

Source referenced by https://github.com/kk7nc/Text_Classification (Kowsari et al. 2017, 2019):
  DOI: 10.17632/9rw3vkcfy4.6 (Mendeley Data official WebOfScience archive)
  Subset: WOS5736 — 5,736 scientific abstracts across 3 parent domains (YL1) and 11 child areas (YL2).

Usage:
  .venv/bin/python lab/wos_quantum_ontology/prepare.py /tmp/obelisk_wos_work
"""
from __future__ import annotations

import hashlib
import json
import sys
import urllib.request
import zipfile
from pathlib import Path

MENDELEY_URL = (
    "https://data.mendeley.com/public-files/datasets/9rw3vkcfy4/files/"
    "c9ea673d-5542-44c0-ab7b-f1311f7d61df/file_downloaded"
)


def main(work_dir: str) -> None:
    out = Path(work_dir)
    out.mkdir(parents=True, exist_ok=True)
    zip_path = out / "WebOfScience.zip"
    if not zip_path.is_file():
        req = urllib.request.Request(MENDELEY_URL, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(req, timeout=120) as resp, zip_path.open("wb") as dst:
            while True:
                chunk = resp.read(1 << 20)
                if not chunk:
                    break
                dst.write(chunk)
    digest = hashlib.sha256(zip_path.read_bytes()).hexdigest()
    wos_dir = out / "WOS5736"
    if not (wos_dir / "X.txt").is_file():
        with zipfile.ZipFile(zip_path) as zf:
            members = [m for m in zf.namelist() if "WOS5736/" in m or "Meta-data/" in m]
            zf.extractall(out, members=members)
            # Handle nested WebOfScience/WOS5736 layout if present
            nested = out / "WebOfScience" / "WOS5736"
            if nested.is_dir() and not wos_dir.is_dir():
                nested.rename(wos_dir)

    texts = [ln.strip() for ln in (wos_dir / "X.txt").read_text(encoding="utf-8").splitlines() if ln.strip()]
    y = [int(ln.strip()) for ln in (wos_dir / "Y.txt").read_text(encoding="utf-8").splitlines() if ln.strip()]
    yl1 = [int(ln.strip()) for ln in (wos_dir / "YL1.txt").read_text(encoding="utf-8").splitlines() if ln.strip()]
    yl2 = [int(ln.strip()) for ln in (wos_dir / "YL2.txt").read_text(encoding="utf-8").splitlines() if ln.strip()]
    assert len(texts) == len(y) == len(yl1) == len(yl2) == 5736, (
        f"Expected 5736 records, got {len(texts)}, {len(y)}, {len(yl1)}, {len(yl2)}"
    )
    summary = {
        "zip_sha256": digest,
        "n_docs": len(texts),
        "n_parents": len(set(yl1)),
        "n_leaves": len(set(y)),
        "parent_to_leaves": {
            str(p): sorted({int(yk) for p_i, yk in zip(yl1, y) if p_i == p})
            for p in sorted(set(yl1))
        },
    }
    (out / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    target = sys.argv[1] if len(sys.argv) > 1 else "/tmp/obelisk_wos_work"
    main(target)
