#!/usr/bin/env python3
"""Odd-quarter interferometer: sector forces the twist only with the prepared X sign."""
from __future__ import annotations

import json
import subprocess
import tempfile
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
BIN = Path(subprocess.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=ROOT, text=True).strip()) / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"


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
    z = b
    g = h @ x
    v = h @ z
    k = g @ v
    w = np.kron(i2, np.block([[zero, i2], [i2, zero]]))
    e4 = k @ w
    e3 = -g @ e4
    e2 = -v @ e4
    e1 = c @ w
    return {"I": i8, "H": h, "C": c, "A": a, "B": b, "X": x, "Z": z, "G": g, "V": v, "W": w, "e": [e1, e2, e3, e4]}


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


def sector_bit(c, vec):
    if np.array_equal(c @ vec, vec):
        return 0
    if np.array_equal(c @ vec, -vec):
        return 1
    return None


def preparations():
    out = []
    for left, right, sign in ((0, 4, 1), (0, 4, -1), (1, 5, 1), (1, 5, -1)):
        vec = np.zeros(8, dtype=int)
        vec[left] = 1
        vec[right] = sign
        out.append((sign, vec))
    return out


def build():
    m = matrices()
    i8, c, x, h, a, b = m["I"], m["C"], m["X"], m["H"], m["A"], m["B"]
    labels = close([h, a, b], i8)
    if len(labels) != 32:
        raise SystemExit("compatible label group is not order 32")
    if any(not np.array_equal(p @ c, c @ p) for p in labels):
        raise SystemExit("a compatible label fails to commute with C")
    if m["W"].tobytes() in {p.tobytes() for p in labels}:
        raise SystemExit("W lies in the compatible label group")

    plus = (i8 + c) // 2
    minus = (i8 - c) // 2

    def twist_return(bit):
        return plus @ x + ((-1) ** bit) * minus

    preps = preparations()
    for sign, vec in preps:
        if not np.array_equal(c @ vec, vec) or not np.array_equal(x @ vec, sign * vec):
            raise SystemExit("preparation is not a C-plus X eigenstate")

    # Case order: twist 0 X+, twist 1 X+, twist 0 X-, twist 1 X-.
    cases = [(0, 1), (1, 1), (0, -1), (1, -1)]
    odd_sector = []
    even_sector = []
    raw_sector = []
    one_quarter_eigen = []
    for twist, sign in cases:
        sample = next(vec for prep_sign, vec in preps if prep_sign == sign)
        odd_bits = set()
        for generator in m["e"]:
            quarter = i8 + generator
            inverse = i8 - generator
            out = inverse @ twist_return(twist) @ quarter @ sample
            bit = sector_bit(c, out)
            if bit is None:
                raise SystemExit("odd sandwich did not return a C eigenstate")
            expected = twist ^ (0 if sign == 1 else 1)
            if bit != expected:
                raise SystemExit("odd sandwich sector is not twist XOR prepared X sign")
            odd_bits.add(bit)
            once = twist_return(twist) @ quarter @ sample
            if sector_bit(c, once) is not None:
                raise SystemExit("one odd quarter already returned a C eigenstate")
        if len(odd_bits) != 1:
            raise SystemExit("odd generators disagree on the sector bit")
        odd_sector.append(odd_bits.pop())

        raw = twist_return(twist) @ sample
        if sector_bit(c, raw) != 0 or not np.array_equal(raw, sign * sample):
            raise SystemExit("raw return moved a prepared plus state")
        raw_sector.append(0)

        even_bits = set()
        for label in labels:
            out = label.T @ twist_return(twist) @ label @ sample
            bit = sector_bit(c, out)
            if bit != 0:
                raise SystemExit("an even label sandwich left the plus sector")
            even_bits.add(bit)
        even_sector.append(even_bits.pop())
        one_quarter_eigen.append(0)

        # Every listed preparation, not only the sample, must give the same sector bit.
        for prep_sign, vec in preps:
            if prep_sign != sign:
                continue
            for generator in m["e"]:
                out = (i8 - generator) @ twist_return(twist) @ (i8 + generator) @ vec
                if sector_bit(c, out) != odd_sector[-1]:
                    raise SystemExit("a second preparation changed the sector bit")

    cols = {
        "twist": [twist for twist, _sign in cases],
        "xminus": [0 if sign == 1 else 1 for _twist, sign in cases],
        "odd_sector": odd_sector,
        "even_sector": even_sector,
        "raw_sector": raw_sector,
        "one_quarter_eigen": one_quarter_eigen,
    }
    if cols["odd_sector"] != [twist ^ xbit for twist, xbit in zip(cols["twist"], cols["xminus"])]:
        raise SystemExit("odd sector column is not twist XOR xminus")
    return cols, {"label_group": 32, "odd_generators": 4, "preparations": 4, "even_sandwiches_checked": 32 * 4 * 2}


def program(cols) -> str:
    lines = ["model CliffordInterferometer { port [a,b] compare = [[0, 1],[1, 0]] }"]
    for name, col in cols.items():
        lines.append("read %s = [%s]" % (name, ",".join(str(v) for v in col)))
    lines += [
        "refute covers(odd_sector, twist)",
        'prove force(odd_sector, 0, twist, "free")',
        'prove force(odd_sector, 1, twist, "free")',
        "prove covers([odd_sector, xminus], twist)",
        "prove force([odd_sector, xminus], 0, twist, 0)",
        "prove force([odd_sector, xminus], 1, twist, 1)",
        "prove force([odd_sector, xminus], 2, twist, 0)",
        "prove force([odd_sector, xminus], 3, twist, 1)",
        "refute covers(even_sector, twist)",
        'prove force(even_sector, 0, twist, "free")',
        "refute covers(raw_sector, twist)",
        'prove force(raw_sector, 0, twist, "free")',
        "refute covers(one_quarter_eigen, twist)",
        'prove force(one_quarter_eigen, 0, twist, "free")',
    ]
    return "\n".join(lines) + "\n"


def run(path: Path):
    proc = subprocess.run([str(BIN), "run", str(path)], capture_output=True, text=True, timeout=90)
    if proc.returncode != 0:
        raise SystemExit(proc.stderr)
    data = json.loads(proc.stdout)["payload"]["result"]
    if not data["all_satisfied"] or not all(item["satisfied"] for item in data["judgments"]):
        raise SystemExit("native judgment failed")
    collision = data["judgments"][0]["evidence"].get("collision")
    if collision != [0, 3]:
        raise SystemExit("unexpected odd-sector collision %r" % (collision,))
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
    cols, counts = build()
    native = HERE / "native"
    native.mkdir(exist_ok=True)
    path = native / "interferometer.obl"
    path.write_text(program(cols))
    data = run(path)
    result = {
        "cases": ["twist0_Xplus", "twist1_Xplus", "twist0_Xminus", "twist1_Xminus"],
        "columns": cols,
        "counts": counts,
        "odd_sector_collision": [0, 3],
        "judgments": len(data["judgments"]),
        "inversions": invert(path, data),
        "scope": "Sector record after the assumed odd sandwich. The odd quarter is not shown to be a native turn.",
    }
    (HERE / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
