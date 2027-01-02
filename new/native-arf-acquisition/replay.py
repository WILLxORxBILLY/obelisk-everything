#!/usr/bin/env python3
"""Replay the J8 Arf-acquisition law and the LXXXVII cut checks.

Native verdicts come only from the Fundamental interpreter. Python recomputes
the chart algebra, the cut ranks, and the adaptive query depth.
"""
from __future__ import annotations

import json
import os
import subprocess
import sys
import tempfile
from collections import Counter
from math import gcd
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
J8 = [22, 41, 73, 134, 97, 146, 148, 104]
PAIRS = [(0, 1), (0, 2), (1, 3), (2, 3), (0, 4), (1, 5), (4, 5), (2, 6), (4, 6), (3, 7), (5, 7), (6, 7)]
BIN = Path(subprocess.check_output(["git", "rev-parse", "--absolute-git-dir"], cwd=ROOT, text=True).strip()) / "obelisk-build/w/fundamental/rust/target/debug/obelisk-lang"


def parity(x: int) -> int:
    return x.bit_count() & 1


def B(x: int, y: int) -> int:
    v = 0
    xx = x
    i = 0
    while xx:
        if xx & 1:
            v ^= J8[i]
        xx >>= 1
        i += 1
    return parity(v & y)


def q0(x: int) -> int:
    t = 0
    for i in range(8):
        if (x >> i) & 1:
            for j in range(i + 1, 8):
                if (x >> j) & 1:
                    t ^= B(1 << i, 1 << j)
    return t


def q(x: int, c: int) -> int:
    return q0(x) ^ parity(c & x)


def gauss(c: int) -> int:
    return sum(1 if q(x, c) == 0 else -1 for x in range(256))


def arf(c: int) -> int:
    g = gauss(c)
    if abs(g) != 16:
        raise SystemExit(f"Gauss sum {g} at refinement {c}")
    return 0 if g > 0 else 1


def basis(xs):
    h = [0] * 8
    out = []
    for v in xs:
        x = v
        for i in range(7, -1, -1):
            if (x >> i) & 1:
                if h[i]:
                    x ^= h[i]
                else:
                    h[i] = x
                    out.append(x)
                    break
    return out


def span(xs):
    s = [0]
    for b in basis(xs):
        s += [y ^ b for y in s]
    return s


def rank_cross(A, C) -> int:
    rows = [[B(a, c) for c in basis(C)] for a in basis(A)]
    if not rows or not rows[0]:
        return 0
    m = [r[:] for r in rows]
    R, C, r = len(m), len(m[0]), 0
    for col in range(C):
        piv = next((i for i in range(r, R) if m[i][col]), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(R):
            if i != r and m[i][col]:
                m[i] = [x ^ y for x, y in zip(m[i], m[r])]
        r += 1
    return r


def mat_rank(F) -> int:
    F = [row[:] for row in F]
    if not F:
        return 0
    R, C, r = len(F), len(F[0]), 0
    for col in range(C):
        piv = next((i for i in range(r, R) if F[i][col] != 0), None)
        if piv is None:
            continue
        F[r], F[piv] = F[piv], F[r]
        for i in range(r + 1, R):
            if F[i][col]:
                a, b = F[r][col], F[i][col]
                for j in range(col, C):
                    F[i][j] = a * F[i][j] - b * F[r][j]
                g = 0
                for j in range(C):
                    g = gcd(g, abs(F[i][j]))
                if g > 1:
                    F[i] = [x // g for x in F[i]]
        r += 1
    return r


def obs(panel, x: int) -> int:
    z = 0
    for i, a in enumerate(basis(panel)):
        z |= B(a, x) << i
    return z


def flatten_rank(A, C, phase: int) -> int:
    A, C = basis(A), basis(C)
    F = [[0] * (1 << len(C)) for _ in range(1 << len(A))]
    for x in range(256):
        F[obs(A, x)][obs(C, x)] = -1 if q(x, phase) else 1
    return mat_rank(F)


def cut(A, C):
    A, C = basis(A), basis(C)
    lam = len(A) + len(C) - len(basis(A + C))
    rho = rank_cross(A, C)
    return {"lam": lam, "s": rho - lam, "rho": rho}


def algebra():
    if any(q0(1 << i) != 0 for i in range(8)):
        raise SystemExit("base refinement is not zero on the chart basis")
    if any(q(1 << i, c) != ((c >> i) & 1) for c in range(256) for i in range(8)):
        raise SystemExit("basis square signs do not recover the refinement")
    if any(arf(c) != q0(c) for c in range(256)):
        raise SystemExit("Arf(c) differs from the base square sign q0(c)")
    if any(q0(x ^ y) != q0(x) ^ q0(y) ^ B(x, y) for x in range(256) for y in range(256)):
        raise SystemExit("q0 is not a refinement of B")
    hist = Counter(arf(c) for c in range(256))
    if hist != Counter({0: 136, 1: 120}):
        raise SystemExit(hist)
    sens = [sum(arf(c) != arf(c ^ k) for c in range(256)) for k in range(1, 256)]
    if min(sens) != 128 or max(sens) != 128:
        raise SystemExit(sens[:8])
    # Every rank-7 linear panel leaves a one-dimensional kernel, and every
    # nonzero translation changes Arf on half the refinements.
    for drop in range(8):
        pts = [1 << i for i in range(8) if i != drop]
        buckets = {}
        for c in range(256):
            key = tuple(q(p, c) for p in pts)
            buckets.setdefault(key, set()).add(arf(c))
        if all(len(v) == 1 for v in buckets.values()):
            raise SystemExit(f"seven square signs omitting {drop} covered Arf")
    buckets = {}
    for c in range(256):
        key = tuple(q(1 << i, c) for i in range(8))
        buckets.setdefault(key, set()).add(arf(c))
    if len(buckets) != 256 or any(len(v) != 1 for v in buckets.values()):
        raise SystemExit("eight square signs failed to recover Arf")
    return {
        "arf_hist": {"0": hist[0], "1": hist[1]},
        "declared_gauss": gauss(255),
        "declared_arf": arf(255),
        "translation_changes": 128,
        "arf_equals_q0": True,
    }


def lxxxvii():
    rho_hist = Counter()
    lam_hist = Counter()
    mismatches = 0
    for mask in range(256):
        A = [1 << j for j in range(8) if (mask >> j) & 1]
        C = [1 << j for j in range(8) if not ((mask >> j) & 1)]
        if len(A) != 4:
            continue
        info = cut(A, C)
        rho_hist[info["rho"]] += 1
        lam_hist[info["lam"]] += 1
        if info["lam"] + info["s"] != info["rho"] or flatten_rank(A, C, 255) != 1 << info["rho"]:
            mismatches += 1
    if dict(lam_hist) != {0: 70} or dict(rho_hist) != {2: 14, 4: 56} or mismatches:
        raise SystemExit((dict(lam_hist), dict(rho_hist), mismatches))
    m20 = cut([1, 2, 6, 33], [9, 18, 97, 134])
    overlap = cut([1, 2, 4, 8, 16], [8, 16, 32, 64, 128])
    if m20 != {"lam": 0, "s": 0, "rho": 0} or overlap != {"lam": 2, "s": 2, "rho": 4}:
        raise SystemExit((m20, overlap))
    gA = sum(1 if q(x, 255) == 0 else -1 for x in span([1, 2, 6, 33]))
    gC = sum(1 if q(x, 255) == 0 else -1 for x in span([9, 18, 97, 134]))
    if (gA, gC) != (-4, -4):
        raise SystemExit((gA, gC))
    c1 = next(c for c in range(256) if arf(c) == 1)
    ranks = {
        "m20_arf0": flatten_rank([1, 2, 6, 33], [9, 18, 97, 134], 0),
        "m20_arf1": flatten_rank([1, 2, 6, 33], [9, 18, 97, 134], c1),
        "overlap_arf0": flatten_rank([1, 2, 4, 8, 16], [8, 16, 32, 64, 128], 0),
        "overlap_arf1": flatten_rank([1, 2, 4, 8, 16], [8, 16, 32, 64, 128], c1),
    }
    if ranks != {"m20_arf0": 1, "m20_arf1": 1, "overlap_arf0": 16, "overlap_arf1": 16}:
        raise SystemExit(ranks)
    return {
        "partitions": 70,
        "lambda": dict(lam_hist),
        "rho": {str(k): v for k, v in rho_hist.items()},
        "m20": m20,
        "m20_cell_gauss": [gA, gC],
        "overlap": overlap,
        "arf_blind_ranks": ranks,
        "arf1_example": c1,
    }


def term(x: int) -> str:
    expr = "other(p0,p0)"
    for i in range(8):
        if (x >> i) & 1:
            expr = f"other({expr},p{i})"
    return expr


def xor_chain(names):
    expr = names[0]
    for name in names[1:]:
        expr = f"other({expr},{name})"
    return expr


def chart_matrix() -> str:
    rows = []
    for i in range(8):
        rows.append("[" + ", ".join(str(B(1 << i, 1 << j)) for j in range(8)) + "]")
    return "[" + ", ".join(rows) + "]"


def emit_chart(labels) -> list[str]:
    lines = [
        f"model ArfChart {{ port [p0,p1,p2,p3,p4,p5,p6,p7] compare = {chart_matrix()} }}",
    ]
    for i, c in enumerate(labels):
        lines.append(f"x{i} = {term(c)}")
    lines.append("case labels = [" + ",".join(f"x{i}" for i in range(len(labels))) + "]")
    for i in range(8):
        lines.append(f"read b{i} = compare(p{i},labels)")
    for j in range(8):
        parts = [f"b{i}" for i in range(8) if (J8[j] >> i) & 1]
        lines.append(f"read s{j} = {xor_chain(parts)}")
    for a, b in PAIRS:
        lines.append(f"read m{a}{b} = change(s{a},s{b})")
    lines.append("read arf = " + xor_chain([f"m{a}{b}" for a, b in PAIRS]))
    return lines


def block_program(start: int) -> str:
    labels = list(range(start, start + 64))
    lines = emit_chart(labels)
    lines.append("prove covers([" + ",".join(f"s{i}" for i in range(8)) + "],arf)")
    lines.append("prove derive([" + ",".join(f"s{i}" for i in range(8)) + "],arf)")
    return "\n".join(lines) + "\n"


def collision_labels(drop: int):
    """A 64-case bank containing one Arf collision for the panel that omits bit drop."""
    bit = 1 << drop
    witness = next(c for c in range(256) if arf(c) != arf(c ^ bit))
    labels = [witness, witness ^ bit]
    for c in range(256):
        if c not in labels:
            labels.append(c)
        if len(labels) == 64:
            break
    # The omitted coordinate must actually differ on the witness pair, and the
    # retained coordinates must agree, otherwise the bank is not a collision bank.
    if ((witness >> drop) & 1) == (((witness ^ bit) >> drop) & 1):
        raise SystemExit("witness bit")
    if any(((witness >> j) & 1) != (((witness ^ bit) >> j) & 1) for j in range(8) if j != drop):
        raise SystemExit("witness panel")
    return labels, witness


def collision_program(drop: int) -> str:
    labels, _witness = collision_labels(drop)
    lines = emit_chart(labels)
    panel = ",".join(f"s{i}" for i in range(8) if i != drop)
    lines.append(f"refute covers([{panel}],arf)")
    lines.append(f"refute derive([{panel}],arf)")
    lines.append("prove covers([" + ",".join(f"s{i}" for i in range(8)) + "],arf)")
    return "\n".join(lines) + "\n"


def grade_program(start: int) -> str:
    """Native cut control: jointly spanning M20 panels separate the grade block."""
    lines = [
        f"model CutChart {{ port [p0,p1,p2,p3,p4,p5,p6,p7] compare = {chart_matrix()} }}",
    ]
    for i in range(64):
        lines.append(f"x{i} = {term(start + i)}")
    lines.append("case grades = [" + ",".join(f"x{i}" for i in range(64)) + "]")
    # Panel generators written as explicit grade masks.
    panels = {
        "a": [1, 2, 6, 33],
        "c": [9, 18, 97, 134],
        "l": [1, 2, 4, 8, 16],
        "r": [8, 16, 32, 64, 128],
    }
    for name, gens in panels.items():
        for k, g in enumerate(gens):
            lines.append(f"{name}{k} = {term(g)}")
            lines.append(f"read {name}r{k} = compare({name}{k},{ 'grades' })")
    # Reconstruct the eight chart comparisons from the grade, then the coordinates.
    for i in range(8):
        lines.append(f"read g{i} = compare(p{i},grades)")
    lines.append("prove covers([ar0,ar1,ar2,ar3,cr0,cr1,cr2,cr3],[g0,g1,g2,g3,g4,g5,g6,g7])")
    lines.append("refute covers([ar0,ar1,ar2,ar3],[g0,g1,g2,g3,g4,g5,g6,g7])")
    lines.append("prove covers([lr0,lr1,lr2,lr3,lr4,rr0,rr1,rr2,rr3,rr4],[g0,g1,g2,g3,g4,g5,g6,g7])")
    lines.append("refute covers([lr0,lr1,lr2,lr3,lr4],[g0,g1,g2,g3,g4,g5,g6,g7])")
    return "\n".join(lines) + "\n"


def run_obl(path: Path):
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


def native():
    if not BIN.exists():
        raise SystemExit(f"missing native interpreter {BIN}")
    out = HERE / "native"
    out.mkdir(exist_ok=True)
    report = {"blocks": [], "collisions": [], "inversions": 0, "grade_blocks": []}
    for start in range(0, 256, 64):
        path = out / f"arf-block-{start}.obl"
        labels = list(range(start, start + 64))
        path.write_text(block_program(start))
        data = run_obl(path)
        values = data["values"]
        for i, c in enumerate(labels):
            for j in range(8):
                if values[f"s{j}"][i] != ((c >> j) & 1):
                    raise SystemExit(f"square sign s{j} at {c}")
            if values["arf"][i] != arf(c):
                raise SystemExit(f"native Arf at {c}")
        inv = invert(path, data)
        report["inversions"] += inv
        report["blocks"].append({
            "start": start,
            "judgments": len(data["judgments"]),
            "inversions": inv,
        })
    for drop in range(8):
        path = out / f"arf-collision-{drop}.obl"
        labels, witness = collision_labels(drop)
        path.write_text(collision_program(drop))
        data = run_obl(path)
        values = data["values"]
        for i, c in enumerate(labels):
            if values["arf"][i] != arf(c):
                raise SystemExit(f"collision bank Arf at {c}")
        collisions = []
        for judgment in data["judgments"]:
            ev = judgment.get("evidence") or {}
            if ev.get("status") == "collision":
                collisions.append(ev.get("collision") or ev.get("least_twin"))
        if len(collisions) != 2:
            raise SystemExit(f"omit {drop}: expected 2 collisions, got {collisions}")
        inv = invert(path, data)
        report["inversions"] += inv
        report["collisions"].append({
            "omit": drop,
            "witness": [witness, witness ^ (1 << drop)],
            "collisions": collisions,
            "judgments": len(data["judgments"]),
            "inversions": inv,
        })
    for start in range(0, 256, 64):
        path = out / f"cut-block-{start}.obl"
        path.write_text(grade_program(start))
        data = run_obl(path)
        inv = invert(path, data)
        report["inversions"] += inv
        report["grade_blocks"].append({"start": start, "judgments": len(data["judgments"]), "inversions": inv})
    return report


def adaptive():
    """Worst-case depth of adaptive linear queries of the refinement label."""
    Q = [q0(x) for x in range(256)]
    seen = {frozenset([0])}
    stack = [frozenset([0])]
    subs = [frozenset([0])]
    while stack:
        S = stack.pop()
        if len(S) == 256:
            continue
        for v in range(1, 256):
            if v in S:
                continue
            NS = frozenset(S | {x ^ v for x in S})
            if NS not in seen:
                seen.add(NS)
                stack.append(NS)
                subs.append(NS)
    depth = {frozenset([c]): 0 for c in range(256)}
    bydim = [[] for _ in range(9)]
    for S in subs:
        bydim[len(S).bit_length() - 1].append(S)

    def basis_of(S):
        basis_rows = []
        hh = [0] * 8
        for v in S:
            x = v
            for i in range(7, -1, -1):
                if (x >> i) & 1:
                    if hh[i]:
                        x ^= hh[i]
                    else:
                        hh[i] = x
                        basis_rows.append(v)
                        break
        return basis_rows

    def coord_fn(basis_rows):
        hb = [0] * 8
        src = [0] * 8
        for bi, b in enumerate(basis_rows):
            x = b
            mask = 1 << bi
            for i in range(8):
                if hb[i] and ((x >> i) & 1):
                    x ^= hb[i]
                    mask ^= src[i]
            piv = max(i for i in range(8) if (x >> i) & 1)
            hb[piv] = x
            src[piv] = mask

        def coord(x):
            mask = 0
            xx = x
            for i in range(8):
                if hb[i] and ((xx >> i) & 1):
                    xx ^= hb[i]
                    mask ^= src[i]
            return mask

        return coord

    summary = {}
    for d in range(1, 9):
        md = 0
        live = 0
        hist = Counter()
        n = 0
        for S in bydim[d]:
            coord = coord_fn(basis_of(S))
            used = set()
            for c0 in range(256):
                if c0 in used:
                    continue
                pts = frozenset(c0 ^ w for w in S)
                used |= set(pts)
                n += 1
                if len({Q[p] for p in pts}) == 1:
                    depth[pts] = 0
                    hist[0] += 1
                    continue
                live += 1
                off = min(pts)
                coords = {p: coord(p ^ off) for p in pts}
                best = 99
                for f in range(1, 1 << d):
                    left = frozenset(p for p in pts if parity(coords[p] & f) == 0)
                    right = pts - left
                    w = 1 + max(depth[left], depth[right])
                    if w < best:
                        best = w
                        if best == 1:
                            break
                depth[pts] = best
                hist[best] += 1
                if best > md:
                    md = best
        summary[str(d)] = {"affine": n, "live": live, "maxdepth": md, "hist": {str(k): v for k, v in sorted(hist.items())}}
        print(f"adaptive dim {d} maxdepth {md} live {live}", flush=True)
    full = depth[frozenset(range(256))]
    summary["full"] = full
    return summary


def plates(result):
    plates_dir = HERE / "plates"
    plates_dir.mkdir(exist_ok=True)
    # Fixed-panel price.
    bars = []
    for r in range(9):
        covered = r == 8
        h = 28 if covered else 8
        y = 150 - h
        color = "#1f6f4a" if covered else "#8a3b2a"
        bars.append(f'<rect x="{40 + r * 36}" y="{y}" width="24" height="{h}" fill="{color}"/>')
        bars.append(f'<text x="{52 + r * 36}" y="168" text-anchor="middle" font-size="11">{r}</text>')
    svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="400" height="200" viewBox="0 0 400 200">
<rect width="400" height="200" fill="#f7f4ee"/>
<text x="20" y="24" font-size="14" font-family="Georgia, serif">Fixed square-sign rank and Arf</text>
<text x="20" y="44" font-size="11" font-family="sans-serif">On J8, Arf is forced only when the panel recovers the refinement.</text>
{''.join(bars)}
<text x="20" y="190" font-size="11" font-family="sans-serif">rank of retained square signs</text>
</svg>
'''
    (plates_dir / "fixed-rank.svg").write_text(svg)
    rho = result["lxxxvii"]["rho"]
    svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="420" height="220" viewBox="0 0 420 220">
<rect width="420" height="220" fill="#f7f4ee"/>
<text x="20" y="24" font-size="14" font-family="Georgia, serif">Oriented 4+4 cuts of J8</text>
<text x="20" y="44" font-size="11" font-family="sans-serif">All 70 have lambda 0. Signed rank is 2^rho.</text>
<rect x="60" y="{160 - rho['2'] * 2}" width="80" height="{rho['2'] * 2}" fill="#355c7d"/>
<rect x="200" y="{160 - rho['4'] * 2}" width="80" height="{rho['4'] * 2}" fill="#c06c4d"/>
<text x="100" y="180" text-anchor="middle" font-size="12">rho 2 · {rho['2']}</text>
<text x="240" y="180" text-anchor="middle" font-size="12">rho 4 · {rho['4']}</text>
<text x="20" y="206" font-size="11" font-family="sans-serif">M20 split rho 0. Overlap rho 4, lambda 2, s 2.</text>
</svg>
'''
    (plates_dir / "cut-ranks.svg").write_text(svg)
    adaptive_summary = result.get("adaptive")
    rows = []
    if adaptive_summary:
        for d in range(1, 9):
            md = adaptive_summary[str(d)]["maxdepth"]
            rows.append(f'<text x="24" y="{40 + d * 16}" font-size="12" font-family="sans-serif">fibre dimension {d}: worst-case depth {md}</text>')
        rows.append(f'<text x="24" y="196" font-size="12" font-family="sans-serif">full refinement space: {adaptive_summary["full"]}</text>')
    svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="420" height="220" viewBox="0 0 420 220">
<rect width="420" height="220" fill="#f7f4ee"/>
<text x="20" y="24" font-size="14" font-family="Georgia, serif">Adaptive Arf depth</text>
{''.join(rows)}
</svg>
'''
    (plates_dir / "adaptive-depth.svg").write_text(svg)
    html = '''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><title>J8 Arf acquisition</title>
<style>body{font-family:Georgia,serif;background:#f7f4ee;color:#1c1a16;margin:32px;max-width:860px} img{width:100%;background:#fff;margin:12px 0 28px} p{line-height:1.45}</style>
</head><body>
<h1>J8 Arf acquisition</h1>
<p>Fixed square-sign panels force the Arf invariant only at full rank. Adaptive linear queries can finish earlier. Rank profiles of the LXXXVII cuts stay blind to Arf.</p>
<img src="fixed-rank.svg" alt="Fixed square-sign rank">
<img src="adaptive-depth.svg" alt="Adaptive Arf depth">
<img src="cut-ranks.svg" alt="4+4 cut ranks">
</body></html>
'''
    (plates_dir / "index.html").write_text(html)


def main():
    os.environ.setdefault("RUSTUP_TOOLCHAIN", "1.88.0")
    result = {"algebra": algebra(), "lxxxvii": lxxxvii()}
    if "--algebra-only" not in sys.argv:
        result["native"] = native()
    if "--adaptive" in sys.argv:
        result["adaptive"] = adaptive()
    plates(result)
    (HERE / "results.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in result if k != "native"}, indent=2))
    if "native" in result:
        print("native blocks", len(result["native"]["blocks"]), "inversions", result["native"]["inversions"])


if __name__ == "__main__":
    main()
