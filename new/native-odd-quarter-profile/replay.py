#!/usr/bin/env python3
"""Odd quarters leave the eight-arrow basis; admitted native profile operations do not."""
from __future__ import annotations

import json
import subprocess
import tempfile
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
BIN = Path(subprocess.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=ROOT, text=True).strip()) / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"
J8 = [22, 41, 73, 134, 97, 146, 148, 104]


def matrices():
    i2 = np.eye(2, dtype=int)
    x2 = np.array([[0, 1], [1, 0]])
    z2 = np.diag([1, -1])
    j2 = np.array([[0, -1], [1, 0]])
    zero = np.zeros((2, 2), dtype=int)

    def block(a, b):
        return np.block([[a, zero], [zero, b]])

    i8 = np.eye(8, dtype=int)
    h = np.kron(i2, block(j2, j2))
    c = np.kron(i2, block(i2, -i2))
    r = np.kron(i2, block(i2, j2))
    a = np.kron(x2, block(i2, j2))
    b = np.kron(z2, np.eye(4, dtype=int))
    x = a @ r.T
    g = h @ x
    v = h @ b
    k = g @ v
    w = np.kron(i2, np.block([[zero, i2], [i2, zero]]))
    e4 = k @ w
    e3 = -g @ e4
    e2 = -v @ e4
    e1 = c @ w
    return i8, h, a, b, [e1, e2, e3, e4]


def close(gens, ident):
    group = {ident.tobytes(): ident.copy()}
    frontier = [ident.copy()]
    while frontier:
        current = frontier.pop()
        for gen in gens:
            nxt = gen @ current
            key = nxt.tobytes()
            if key not in group:
                group[key] = nxt
                frontier.append(nxt)
    return list(group.values())


def support(vec) -> int:
    return int(np.count_nonzero(vec))


def build():
    i8, h, a, b, generators = matrices()
    labels = close([h, a, b], i8)
    if len(labels) != 32:
        raise SystemExit("compatible label group is not order 32")
    for label in labels:
        for arrow in range(8):
            if support(label[:, arrow]) != 1:
                raise SystemExit("a compatible label is not monomial")
    quarter_supports = []
    for generator in generators:
        quarter = i8 + generator
        row = []
        for arrow in range(8):
            size = support(quarter[:, arrow])
            if size != 2:
                raise SystemExit("an odd quarter stayed monomial")
            row.append(size)
        quarter_supports.append(row)
    # 16 cases: eight arrows under a label, then the same arrows under an odd quarter.
    monomial = [1] * 8 + [0] * 8
    quarter = [0] * 8 + [1] * 8
    return {"monomial": monomial, "quarter": quarter}, quarter_supports


def j8_program() -> str:
    rows = []
    for i in range(8):
        rows.append("[" + ",".join(str((J8[i] >> j) & 1) for j in range(8)) + "]")
    ports = ",".join("p%d" % i for i in range(8))
    lines = ["model J8 { port [%s] compare = [%s] }" % (ports, ",".join(rows))]
    for i in range(8):
        for j in range(8):
            lines.append("t_%d_%d = turn(p%d, p%d)" % (i, j, i, j))
            lines.append("u_%d_%d = produce(p%d, p%d)" % (i, j, i, j))
    return "\n".join(lines) + "\n"


def program(cols) -> str:
    lines = ["model OddQuarterProfile { port [a,b] compare = [[0, 1],[1, 0]] }"]
    for name, col in cols.items():
        lines.append("read %s = [%s]" % (name, ",".join(str(v) for v in col)))
    lines += [
        "prove covers(quarter, monomial)",
        "prove force(quarter, 0, monomial, 1)",
        "prove force(quarter, 1, monomial, 0)",
    ]
    return "\n".join(lines) + "\n"


def run(path: Path):
    proc = subprocess.run([str(BIN), "run", str(path)], capture_output=True, text=True, timeout=90)
    if proc.returncode != 0:
        raise SystemExit(proc.stderr)
    data = json.loads(proc.stdout)["payload"]["result"]
    if data["judgments"] and (not data["all_satisfied"] or not all(item["satisfied"] for item in data["judgments"])):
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
            flipped = ("refute" if line.startswith("prove") else "prove") + line[line.index(" ") :]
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
        raise SystemExit("missing interpreter %s" % BIN)
    cols, quarter_supports = build()
    native = HERE / "native"
    native.mkdir(exist_ok=True)
    ops = native / "j8-profile-ops.obl"
    ops.write_text(j8_program())
    op_data = run(ops)
    values = op_data["values"]
    if len(values) != 128:
        raise SystemExit("expected 128 native profile operations")
    for name, value in values.items():
        if not isinstance(value, dict) or value.get("kind") != "profile" or not isinstance(value.get("coord"), int):
            raise SystemExit(name + " did not return one profile")
    path = native / "odd-quarter-profile.obl"
    path.write_text(program(cols))
    data = run(path)
    result = {
        "label_group": 32,
        "label_arrow_actions": 32 * 8,
        "odd_quarter_supports": quarter_supports,
        "native_profile_operations": len(values),
        "native_outputs_are_single_profiles": True,
        "judgments": len(data["judgments"]),
        "inversions": invert(path, data),
        "scope": "Odd quarters are not monomial arrow actions. Native turn and produce return one profile. This does not add a coherent operation to the dictionary.",
    }
    (HERE / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
