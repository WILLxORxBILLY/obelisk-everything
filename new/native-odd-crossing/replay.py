#!/usr/bin/env python3
"""Native sector check: even CXVI generators preserve C, and W flips it."""
from __future__ import annotations

import json
import subprocess
import tempfile
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
BIN = Path(subprocess.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=ROOT, text=True).strip()) / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"


def build():
    I2 = np.eye(2, dtype=int)
    X2 = np.array([[0, 1], [1, 0]])
    Z2 = np.diag([1, -1])
    J2 = np.array([[0, -1], [1, 0]])
    zero = np.zeros((2, 2), dtype=int)

    def block(a, b):
        return np.block([[a, zero], [zero, b]])

    I8 = np.eye(8, dtype=int)
    H = np.kron(I2, block(J2, J2))
    C = np.kron(I2, block(I2, -I2))
    R = np.kron(I2, block(I2, J2))
    A = np.kron(X2, block(I2, J2))
    B = np.kron(Z2, np.eye(4, dtype=int))
    X = A @ R.T
    G = H @ X
    V = H @ B
    W = np.kron(I2, np.block([[zero, I2], [I2, zero]]))
    if not np.array_equal(W @ W, I8) or not np.array_equal(W @ C, -C @ W):
        raise SystemExit("W is not the odd sector exchange")
    even = {"H": H, "C": C, "X": X, "Z": B, "G": G, "V": V, "A": A, "B": B}
    for name, M in even.items():
        if not np.array_equal(M @ C, C @ M):
            raise SystemExit(name + " does not commute with C")
    sector = [0 if int(C[i, i]) > 0 else 1 for i in range(8)]

    def out_sector(M):
        out = []
        for i in range(8):
            nz = np.where(M[:, i] != 0)[0]
            if len(nz) != 1:
                raise SystemExit("not a signed basis action")
            dst = int(nz[0])
            out.append(0 if int(C[dst, dst]) > 0 else 1)
        return out

    cols = {"sector": sector}
    for name, M in even.items():
        cols["s" + name] = out_sector(M)
        if cols["s" + name] != sector:
            raise SystemExit(name + " changes the sector")
    cols["sW"] = out_sector(W)
    if cols["sW"] != [1 - s for s in sector]:
        raise SystemExit("W does not flip every sector")
    return cols


def program(cols) -> str:
    lines = ["model OddCrossing { port [a,b] compare = [[0, 1],[1, 0]] }"]
    for name, col in cols.items():
        lines.append("read %s = [%s]" % (name, ",".join(str(v) for v in col)))
    for name in ["H", "C", "X", "Z", "G", "V", "A", "B"]:
        lines.append("prove covers(sector, s%s)" % name)
        lines.append("prove force(sector, 0, s%s, 0)" % name)
    lines += [
        "prove covers(sector, sW)",
        "prove force(sector, 0, sW, 1)",
        "prove force(sector, 1, sW, 0)",
    ]
    return "\n".join(lines) + "\n"


def run(path: Path):
    proc = subprocess.run([str(BIN), "run", str(path)], capture_output=True, text=True, timeout=90)
    if proc.returncode != 0:
        raise SystemExit(proc.stderr)
    data = json.loads(proc.stdout)["payload"]["result"]
    if not data["all_satisfied"] or not all(j["satisfied"] for j in data["judgments"]):
        raise SystemExit("native judgment failed")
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
                raise SystemExit((i, proc.stderr))
            count += 1
    if count != len(data["judgments"]):
        raise SystemExit("inversion count")
    return count


def main():
    if not BIN.exists():
        raise SystemExit(f"missing interpreter {BIN}")
    cols = build()
    native = HERE / "native"
    native.mkdir(exist_ok=True)
    path = native / "odd-crossing.obl"
    path.write_text(program(cols))
    data = run(path)
    result = {
        "arrows": 8,
        "even_generators_preserve_sector": True,
        "W_flips_every_sector": True,
        "judgments": len(data["judgments"]),
        "inversions": invert(path, data),
        "W_force_from_plus": data["judgments"][-2]["evidence"].get("status"),
    }
    (HERE / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
