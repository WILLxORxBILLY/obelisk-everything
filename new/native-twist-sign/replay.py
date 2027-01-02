#!/usr/bin/env python3
"""Native unsigned record of the CXV twist action, and the minus-sector sign repair."""
from __future__ import annotations

import json
import subprocess
import tempfile
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
BIN = Path(subprocess.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=ROOT, text=True).strip()) / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"


def operators():
    I2 = np.eye(2, dtype=int)
    X2 = np.array([[0, 1], [1, 0]])
    J2 = np.array([[0, -1], [1, 0]])
    zero = np.zeros((2, 2), dtype=int)

    def block(a, b):
        return np.block([[a, zero], [zero, b]])

    I8 = np.eye(8, dtype=int)
    C = np.kron(I2, block(I2, -I2))
    R = np.kron(I2, block(I2, J2))
    A = np.kron(X2, block(I2, J2))
    X = A @ R.T
    Pp = (I8 + C) // 2
    Pm = (I8 - C) // 2
    twists = {}
    for b in (0, 1):
        T = X @ Pp + ((-1) ** b) * Pm
        if not np.array_equal(T @ T, I8):
            raise SystemExit("T is not an involution")
        rank = int(np.linalg.matrix_rank(I8 + T))
        twists[b] = (T, rank)
    if twists[0][1] != 6 or twists[1][1] != 2:
        raise SystemExit("projector ranks")
    return C, twists


def columns(C, twists):
    arrow, unsigned, sign, sector, twist = [], [], [], [], []
    for b in (0, 1):
        T = twists[b][0]
        for a in range(8):
            col = T[:, a]
            nz = np.where(col != 0)[0]
            if len(nz) != 1:
                raise SystemExit("action is not a signed basis arrow")
            dst = int(nz[0])
            arrow.append(a)
            unsigned.append(dst)
            sign.append(0 if int(col[dst]) > 0 else 1)
            sector.append(0 if int(C[a, a]) > 0 else 1)
            twist.append(b)
    # Unsigned outputs must agree across the two twists.
    if unsigned[:8] != unsigned[8:]:
        raise SystemExit("unsigned action depends on the twist")
    return {"arrow": arrow, "unsigned": unsigned, "sign": sign, "sector": sector, "twist": twist}


def program(cols, keep=None) -> str:
    idx = list(range(len(cols["twist"]))) if keep is None else keep
    lines = ["model TwistSign { port [a,b] compare = [[0, 1],[1, 0]] }"]
    for name in ["arrow", "unsigned", "sign", "sector", "twist"]:
        lines.append("read %s = [%s]" % (name, ",".join(str(cols[name][i]) for i in idx)))
    if keep is None:
        lines += [
            "refute covers([arrow,unsigned], twist)",
            "prove force(arrow, 0, twist, \"free\")",
            "refute covers([arrow,sector,sign], twist)",
        ]
    else:
        lines += [
            "refute covers([arrow,unsigned], twist)",
            "prove covers(sign, twist)",
            "prove force(sign, 1, twist, 1)",
        ]
    return "\n".join(lines) + "\n"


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
                raise SystemExit((path.name, i, proc.stderr))
            count += 1
    if count != len(data["judgments"]):
        raise SystemExit("inversion count")
    return count


def main():
    if not BIN.exists():
        raise SystemExit(f"missing interpreter {BIN}")
    C, twists = operators()
    cols = columns(C, twists)
    native = HERE / "native"
    native.mkdir(exist_ok=True)
    full = native / "twist-unsigned.obl"
    full.write_text(program(cols))
    minus_idx = [i for i, s in enumerate(cols["sector"]) if s == 1]
    minus = native / "twist-minus.obl"
    minus.write_text(program(cols, minus_idx))
    full_data = run(full)
    minus_data = run(minus)
    if full_data["judgments"][0]["evidence"]["collision"] != [0, 8]:
        raise SystemExit(full_data["judgments"][0]["evidence"])
    result = {
        "ranks": {"0": twists[0][1], "1": twists[1][1]},
        "unsigned_independent_of_twist": True,
        "full_collision": [0, 8],
        "full_force": full_data["judgments"][1]["evidence"]["status"],
        "sector_and_sign_cover_twist": False,
        "minus_sign_covers_twist": True,
        "inversions": invert(full, full_data) + invert(minus, minus_data),
    }
    (HERE / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
