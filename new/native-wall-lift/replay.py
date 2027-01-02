#!/usr/bin/env python3
"""Replay the minimal condensation-wall witness and the CXII native character program."""
from __future__ import annotations

import json
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
BIN = Path(subprocess.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=ROOT, text=True).strip()) / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"
CXII = "6d1422c69da5b3612ef67f263d1f76f871b72b1c"
CXII_PATH = "new/joint-acquisition-frontier/core-concordance-v1/core-cxii-native-c76-compiler/C76-E-characters.obl"


def witness():
    N, n, h = 4, 2, 2

    def U(p):
        return {(j * p[0] % N, j * p[1] % N) for j in range(N)}

    def Ann(p):
        return {((-j * p[1]) % N, (j * p[0]) % N) for j in range(N)}

    def coarse_U(p):
        return {(j * (p[0] % n) % n, j * (p[1] % n) % n) for j in range(n)}

    p, q = (1, 0), (1, 2)
    if coarse_U(p) != coarse_U(q):
        raise SystemExit("coarse ports differ")
    lifts = [(1, 0), (1, 2), (3, 0), (3, 2)]
    on_p = [int(x in U(p)) for x in lifts]
    on_q = [int(x in U(q)) for x in lifts]
    if on_p != [1, 0, 1, 0] or on_q != [0, 1, 0, 1]:
        raise SystemExit((on_p, on_q))
    if any(a and b for a, b in zip(on_p, on_q)):
        raise SystemExit("a fine lift is common")
    common_fine = []
    for u in U(p) & U(q):
        for a in Ann(p) & Ann(q):
            if a[0] % h == 0 and a[1] % h == 0:
                common_fine.append((u, a))
    images = {((u[0] % n, u[1] % n), ((a[0] // h) % n, (a[1] // h) % n)) for u, a in common_fine}
    missing = [((1, 0), (0, 0)), ((1, 0), (0, 1))]
    if any(label in images for label in missing):
        raise SystemExit("missing coarse label descended")
    if len(images) != 2 or len(common_fine) != 4:
        raise SystemExit((images, common_fine))
    return {
        "coarse_ports_equal": True,
        "lifts": lifts,
        "on_p": on_p,
        "on_q": on_q,
        "common_fine": len(common_fine),
        "descended_images": len(images),
        "missing": missing,
    }


def run(path: Path):
    proc = subprocess.run([str(BIN), "run", str(path)], capture_output=True, text=True, timeout=90)
    if proc.returncode != 0:
        raise SystemExit(f"{path}: {proc.stderr}")
    data = json.loads(proc.stdout)["payload"]["result"]
    if not data["all_satisfied"] or not all(j["satisfied"] for j in data["judgments"]):
        raise SystemExit(path)
    return data


def invert(path: Path, data) -> int:
    lines = path.read_text().splitlines(keepends=True)
    count = 0
    with tempfile.TemporaryDirectory() as tmp:
        test = Path(tmp) / "negative.obl"
        for i, line in enumerate(lines):
            if not (line.startswith("prove ") or line.startswith("refute ")):
                continue
            flipped = ("refute" if line.startswith("prove") else "prove") + line[line.index(" "):]
            test.write_text("".join(lines[:i] + [flipped] + lines[i + 1 :]))
            proc = subprocess.run([str(BIN), "run", str(test)], capture_output=True, text=True, timeout=90)
            if proc.returncode != 2 or "did not match computed verdict" not in proc.stderr:
                raise SystemExit((path, i, proc.stderr))
            count += 1
    if count != len(data["judgments"]):
        raise SystemExit("inversion count")
    return count


def main():
    if not BIN.exists():
        raise SystemExit(f"missing interpreter {BIN}")
    result = {"witness": witness()}
    wall = HERE / "native/wall-lift.obl"
    data = run(wall)
    result["wall"] = {
        "judgments": len(data["judgments"]),
        "collision": data["judgments"][0]["evidence"]["collision"],
        "owner_force": data["judgments"][1]["evidence"]["status"],
        "common_force": data["judgments"][7]["evidence"]["status"],
        "inversions": invert(wall, data),
    }
    blob = subprocess.check_output(["git", "show", f"{CXII}:{CXII_PATH}"], cwd=ROOT)
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "C76-E-characters.obl"
        path.write_bytes(blob)
        c76 = run(path)
    result["cxii"] = {"judgments": len(c76["judgments"]), "all_satisfied": True, "source": CXII}
    (HERE / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
