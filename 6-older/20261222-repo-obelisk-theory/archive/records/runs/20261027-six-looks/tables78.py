# SPDX-License-Identifier: MIT
"""tracker #78: tables for RESULTS.md, read from results78.json only (no computation on stands). Written while the
run was in progress, before results78.json existed; it changes nothing in the run.
Usage: /usr/bin/python3 -I tables78.py [results78.json]"""
import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
R = json.load(open(sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "results78.json")))
D = ("tent", "sector", "sweep")
K9 = ["chord_to_tent", "chord_to_sector", "chord_to_sweep", "route_to_tent", "route_to_sector", "route_to_sweep",
      "chord_random", "route_random", "decel"]
KG = ["gentle_to_tent", "gentle_to_sector", "gentle_to_sweep"]
K = K9 + KG
F = ["0.25", "0.5", "0.75", "1.0"]
ARMS = ("A4", "R4", "A6")
main, st, pa = R["main"], R["stand"], R["paired"]


def pc(a, b):
    return 100.0 * a / b if b else float("nan")


print("STATUS", R.get("status"), "blocks", R.get("blocks_done"), "cut", R.get("cut"), "wall", round(R.get("wall_s", 0)))
print("GATE", json.dumps({k: v for k, v in R["gate"].items() if k != "lines"}))
for line in R["gate"]["lines"]:
    print(line)

print("\nA4 against #76's ranges (reported, not gating):")
RANGES76 = {"mover|tent": (0.5, 3.0), "mover|sector": (3.5, 7.5), "mover|sweep": (1.5, 4.0),
            "chord|tent": (78, 90), "chord|sector": (40, 56), "chord|sweep": (50, 65),
            "route|tent": (80, 93), "route|sector": (38, 54), "route|sweep": (68, 80),
            "chord_random": (68, 82), "decel": (78, 95)}
for k, (lo, hi) in RANGES76.items():
    r = st["A4"][k]
    v = pc(r["sl"], r["pass"])
    print(f"  {k:14s} {v:.1f}% ({r['sl']}/{r['pass']}) range {lo}-{hi}: {'in' if lo <= v <= hi else 'OUT'}")
for y in D:
    h = st["A4"][f"route|{y}"]["held13"]
    print(f"  route|{y} held13 {pc(h[1], h[0]):.1f}% ({h[1]}/{h[0]})")

print("\nPer world: pass / stands; settler-like among passing, by b, by c (A4 | R4 | A6)")
for w in st["A4"]:
    parts = []
    for a in ARMS:
        r = st[a][w]
        parts.append(f"{a} pass {r['pass']} ({pc(r['pass'], r['stands']):.1f}%) sl {r['sl']} ({pc(r['sl'], r['pass']):.1f}%) "
                     f"b {r['slb']} ({pc(r['slb'], r['pass']):.0f}) c {r['slc']} ({pc(r['slc'], r['pass']):.0f})")
    print(f"  {w:14s} " + " | ".join(parts))
    if w.startswith("route|"):
        for a in ARMS:
            r = st[a][w]
            print(f"      {a} held13 {r['held13'][1]}/{r['held13'][0]} ({pc(r['held13'][1], r['held13'][0]):.1f}) held45 "
                  f"{r['held45'][1]}/{r['held45'][0]} ({pc(r['held45'][1], r['held45'][0]):.1f}) held_in {r['held_in'][1]}/"
                  f"{r['held_in'][0]} ({pc(r['held_in'][1], r['held_in'][0]):.1f}) none {r['held_none'][1]}/{r['held_none'][0]}")
print("\nDelta quantiles 10/50/90 (A4 | A6)")
for w in st["A4"]:
    print(f"  {w:14s} db {[round(v, 1) for v in st['A4'][w]['db']]} dc {[round(v, 1) for v in st['A4'][w]['dc']]} | "
          f"db {[round(v, 1) for v in st['A6'][w]['db']]} dc {[round(v, 1) for v in st['A6'][w]['dc']]}")

print("\nPaired (passing at both): A4 / R4 / A6 and gain A6-A4")
for w, r in pa.items():
    b = r["both"]
    print(f"  {w:14s} both {b}: {pc(r['A4'], b):.1f} / {pc(r['R4'], b):.1f} / {pc(r['A6'], b):.1f}  gain {pc(r['A6'], b) - pc(r['A4'], b):+.1f}")


def low(a, N, k, f):
    v = [(pc(main[f"{a}|N{N}|{k}|{f}|{x}"]["flag_set"], main[f"{a}|N{N}|{k}|{f}|{x}"]["named"]), x) for x in D]
    return min(v)


print("\nR_set flagged % of named, lowest truth (which), 25/50/75/100; kind verdict")
for a in ARMS:
    v = R["verdicts"][a]
    print(f" arm {a}: overall9 {v['overall9']} overall12 {v['overall12']}")
    for N in (20, 40):
        pure = [main[f"{a}|N{N}|pure|0.0|{x}"] for x in D]
        print(f"  N{N} pure flagged " + " ".join(f"{x} {p['flag_set']}/{p['named']}" for x, p in zip(D, pure)))
        for k in K:
            cells = [low(a, N, k, f) for f in F]
            sep = [v["separation"][f"N{N}|{k}|{f}"] for f in F]
            print(f"   {k:17s} " + " / ".join(f"{c[0]:.1f} ({c[1][:2]}) {s}" for c, s in zip(cells, sep)) +
                  f"  -> {v['kind_separated'][f'{k}|N{N}']}")
print("CLOSING", R["verdicts"]["closing"])

print("\nCoverage, tent true, N20, 25%: named, wrong, flagged by R_set / R_p / either")
for k in K:
    parts = []
    for a in ("A4", "A6"):
        r = main[f"{a}|N20|{k}|0.25|tent"]
        parts.append(f"{a} {r['named']} wrong {r['wrong_t']}: {r['flag_set_wrong']}/{r['flag_rp_wrong']}/{r['flag_either_wrong']}"
                     f" ({pc(r['flag_either_wrong'], r['wrong_t']):.0f}%)")
    print(f"  {k:17s} " + " | ".join(parts))
print("\nTimed error %, tent true, N20, at 25/50/75/100 (A4 | A6)")
for k in K:
    print(f"  {k:17s} " + " ".join(f"{pc(main[f'A4|N20|{k}|{f}|tent']['wrong_t'], main[f'A4|N20|{k}|{f}|tent']['named']):.1f}" for f in F)
          + " | " + " ".join(f"{pc(main[f'A6|N20|{k}|{f}|tent']['wrong_t'], main[f'A6|N20|{k}|{f}|tent']['named']):.1f}" for f in F))

print("\nCounting rule on pure movers; per truth named/batches, wrong timed, wrong route, decided per named, R_p")
for k, v in R["counting"].items():
    print(f"  {k:7s} counts={v['counts']} " + " | ".join(
        f"{x} {d['named']}/{d['batches']} wt {d['wrong_t']} wr {d['wrong_r']} dec {d['decided_per_named']:.2f} rp {d['rp']}"
        for x, d in v["per_truth"].items()))

print("\nIn groups: settler-like share of decided movers at fraction 0 (per truth), and of each kind pooled 25-100")
for a in ("A4", "A6"):
    for N in (20, 40):
        print(f"  {a} N{N} movers " + " ".join(
            f"{x} {pc(main[f'{a}|N{N}|pure|0.0|{x}']['sl_mover'], main[f'{a}|N{N}|pure|0.0|{x}']['used_mover']):.2f}" for x in D))
        for k in K:
            parts = []
            for x in D:
                s = sum(main[f"{a}|N{N}|{k}|{f}|{x}"]["sl_kind"] for f in F)
                u = sum(main[f"{a}|N{N}|{k}|{f}|{x}"]["used_kind"] for f in F)
                parts.append(f"{x} {pc(s, u):.1f}")
            print(f"     {k:17s} " + " ".join(parts))
print("\nheld", json.dumps(R["held"], sort_keys=True))
