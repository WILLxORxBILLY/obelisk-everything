#!/usr/bin/env python3
"""Native price of the raw CXIV spin label beyond its projective matrix."""
from __future__ import annotations

import json
import subprocess
import tempfile
from itertools import product
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
BIN = Path(subprocess.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=ROOT, text=True).strip()) / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"


def matrices():
    I2 = np.eye(2, dtype=int)
    X = np.array([[0, 1], [1, 0]])
    Z = np.diag([1, -1])
    J2 = np.array([[0, -1], [1, 0]])
    zero = np.zeros((2, 2), dtype=int)

    def block(a, b):
        return np.block([[a, zero], [zero, b]])

    J = np.kron(I2, block(J2, J2))
    A = np.kron(X, block(I2, J2))
    B = np.kron(Z, np.eye(4, dtype=int))
    h, x, z = (1, 3, 1, 3), (0, 0, 1, 1), (0, 2, 0, 2)

    def lab(i, j, k):
        return tuple((i * h[r] + j * x[r] + k * z[r]) % 4 for r in range(4))

    def q(a):
        return (a[0] * a[2] + a[1] * a[3]) % 4

    rows = []
    seen = {}
    for i, j, k in product(range(4), range(4), range(2)):
        W = np.linalg.matrix_power(J, i) @ np.linalg.matrix_power(A, j) @ np.linalg.matrix_power(B, k)
        key = W.tobytes()
        if key in seen:
            raise SystemExit("duplicate matrix")
        seen[key] = (i, j, k)
        rows.append({"i": i, "j": j, "k": k, "label": lab(i, j, k), "q2": q(lab(i, j, k)) // 2, "W": W})
    if len(rows) != 32:
        raise SystemExit("label count")
    index = {row["W"].tobytes(): n for n, row in enumerate(rows)}
    for n, row in enumerate(rows):
        partner = index.get((-row["W"]).tobytes())
        if partner is None:
            raise SystemExit("projective partner missing")
        other = rows[partner]
        if (other["i"], other["j"], other["k"]) != ((row["i"] + 2) % 4, row["j"], row["k"]):
            raise SystemExit("partner is not the high half of the common coordinate")
        if other["q2"] != row["q2"]:
            raise SystemExit("square sign separates a projective pair")
    return rows


def columns(rows):
    return {
        "i0": [row["i"] & 1 for row in rows],
        "i1": [(row["i"] >> 1) & 1 for row in rows],
        "j0": [row["j"] & 1 for row in rows],
        "j1": [(row["j"] >> 1) & 1 for row in rows],
        "k": [row["k"] for row in rows],
        "qs": [row["q2"] for row in rows],
    }


def program(cols) -> str:
    lines = ["model SpinProjective { port [a,b] compare = [[0, 1],[1, 0]] }"]
    for name in ["i0", "i1", "j0", "j1", "k", "qs"]:
        lines.append("read %s = [%s]" % (name, ",".join(str(v) for v in cols[name])))
    lines += [
        "refute covers([i0,j0,j1,k], i1)",
        "prove force(i0, 0, i1, \"free\")",
        "refute covers([i0,j0,j1,k,qs], i1)",
        "prove covers([i0,i1,j0,j1,k], i1)",
        "prove covers([i0,j0,j1,k], i0)",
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
    rows = matrices()
    cols = columns(rows)
    native = HERE / "native"
    native.mkdir(exist_ok=True)
    path = native / "spin-projective.obl"
    path.write_text(program(cols))
    data = run(path)
    collision = data["judgments"][0]["evidence"]["collision"]
    if collision != [0, 16]:
        raise SystemExit(collision)
    if rows[0]["i"] != 0 or rows[16]["i"] != 2 or rows[0]["j"] != rows[16]["j"] or rows[0]["k"] != rows[16]["k"]:
        raise SystemExit("collision is not the projective pair")
    result = {
        "labels": 32,
        "projective_classes": 16,
        "partner_shift": [2, 0, 0],
        "square_separates_pair": False,
        "collision": collision,
        "force": data["judgments"][1]["evidence"]["status"],
        "judgments": len(data["judgments"]),
        "inversions": invert(path, data),
    }
    (HERE / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
