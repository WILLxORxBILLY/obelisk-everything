# SPDX-License-Identifier: MIT
"""Score the run against the frozen predictions (tracker #87). Written while the run was in progress, before
results87.json existed. It reads predtables-output.txt (the mechanical ranges and entries) and the hand-stated ranges
of predictions.md §3 (P2, P5, P6, P7), copied below as constants, and results87.json. Nothing is re-derived.

Usage: /usr/bin/python3 -I score87.py > score-output.txt   (from any directory)
"""
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
D = ("tent", "sector", "sweep")
FRACS = ("0.25", "0.5", "0.75", "1.0")
CALS = ("E4", "T50", "T57", "T66", "E5", "B5", "E6", "S50")
ARMS = CALS + ("A4", "A6")

# predictions.md §3 P2 (false rates, percent; tent / sector / sweep)
P2 = {"E4": ((0, 3.5), (1.5, 7.4), (0.9, 4.9)), "T50": ((0, 3.3), (1.4, 7.7), (1.1, 5.1)),
      "T57": ((0, 3.7), (1.7, 7.5), (1.7, 5.8)), "T66": ((0, 4.1), (1.2, 7.2), (1.1, 5.1)),
      "E5": ((0, 3.6), (1.8, 6.7), (1.3, 5.3)), "B5": ((0, 3.5), (1.6, 6.7), (1.4, 5.4)),
      "E6": ((0, 3.4), (1.8, 6.5), (1.6, 5.7)), "S50": ((0, 3.6), (2.1, 7.0), (1.8, 5.9))}
# P5 kind counts of #76's nine: (planning, lo, hi)
P5 = {("E4", 20): (2, 4), ("E4", 40): (5, 7), ("T50", 20): (1, 3), ("T50", 40): (2, 5), ("T57", 20): (2, 4),
      ("T57", 40): (4, 7), ("T66", 20): (2, 3), ("T66", 40): (4, 7), ("E5", 20): (5, 8), ("E5", 40): (8, 9),
      ("B5", 20): (5, 7), ("B5", 40): (7, 9), ("E6", 20): (9, 9), ("E6", 40): (9, 9), ("E6", 10): (3, 8),
      ("S50", 20): (8, 9), ("S50", 40): (9, 9), ("S50", 10): (2, 8), ("A4", 20): (2, 4), ("A4", 40): (3, 7),
      ("A6", 20): (9, 9), ("A6", 40): (9, 9), ("A6", 10): (3, 8)}
# P6 claims: (predicted verdict, coin flip)
P6 = {"T50": ("costs", False), "T57": ("costs nothing", True), "T66": ("costs", True), "B5": ("costs", True),
      "S50": ("costs nothing", True)}
P6_BAND = ("costs", False)
# P7 counting: every arm counts at every N (firm), except T66 at N 20 (cf)
P7_CF = {("T66", 20)}


def ns_of(arm):
    return (20, 40, 10) if arm in ("E6", "S50", "A6") else (20, 40)


def parse_tables(path):
    t = open(path).read()
    world, held, groups, kinds, named, dec, unf = {}, {}, {}, {}, {}, {}, {}
    cur = None
    head, rest = t.split("[A6 / A4 on fresh keys]")
    last_w = None
    for line in head.splitlines():
        m = re.match(r"\[(\w+)\] per world", line)
        if m:
            cur = m.group(1)
            continue
        m = re.match(r"  (\S+)\s+pass \(([\d.]+), ([\d.]+)\).*catch (None|\(([\d.]+), ([\d.]+)\))", line)
        if m and cur:
            last_w = m.group(1)
            world[(cur, last_w, "pass")] = (float(m.group(2)), float(m.group(3)))
            if m.group(5):
                world[(cur, last_w, "catch")] = (float(m.group(5)), float(m.group(6)))
            continue
        m = re.match(r"      (held13|held45|held_none): \(([\d.]+), ([\d.]+)\)", line)
        if m and cur:
            held[(cur, last_w, m.group(1))] = (float(m.group(2)), float(m.group(3)))
    links, rest2 = rest.split("[groups]")
    for line in links.splitlines():
        m = re.match(r"  (A6|A4) (\S+)\s+\(([\d.]+), ([\d.]+)\) .*; pass \(([\d.]+), ([\d.]+)\)", line)
        if m:
            world[(m.group(1), m.group(2), "catch")] = (float(m.group(3)), float(m.group(4)))
            world[(m.group(1), m.group(2), "pass")] = (float(m.group(5)), float(m.group(6)))
    grp, rest3 = rest2.split("[counting rule on pure movers]")
    cur = None
    for line in grp.splitlines():
        m = re.match(r"  arm (\w+):", line)
        if m:
            cur = m.group(1)
            continue
        m = re.match(r"    N(\d+) (\w+)\s+(.*) -> (True|False)( \(cf\))?$", line)
        if m and cur:
            N, kind = int(m.group(1)), m.group(2)
            ents = [e.strip() for e in m.group(3).split(" / ")]
            for f, e in zip(FRACS, ents):
                mm = re.match(r"(yes|no|too few named)( \(cf\))? \[", e)
                groups[(cur, N, kind, f)] = (mm.group(1), bool(mm.group(2)))
            kinds[(cur, N, kind)] = (m.group(4) == "True", bool(m.group(5)))
    cnt, unfl = rest3.split("[unflagged wrong groups")
    for line in cnt.splitlines():
        m = re.match(r"  (\w+)\|N(\d+)\s+counts=(True|False)\s+(.*)$", line)
        if not m:
            continue
        arm, N = m.group(1), int(m.group(2))
        for part in m.group(4).split(" | "):
            mm = re.match(r"(\w+): named \(([\d.]+), ([\d.]+)\) \(([\d.]+)\) wrong (\d+)/(\d+) dec ([\d.]+)", part)
            if mm:
                named[(arm, N, mm.group(1))] = (float(mm.group(2)), float(mm.group(3)))
                d = float(mm.group(7))
                h = max(0.15 * d, 1.0)
                dec[(arm, N, mm.group(1))] = (d - h, d + h)
    for line in unfl.splitlines():
        m = re.match(r"  (\w+)\|N(\d+)\|(\w+)\|([\d.]+): \(([\d.]+), ([\d.]+)\)", line)
        if m:
            unf[(m.group(1), int(m.group(2)), m.group(3), m.group(4))] = (float(m.group(5)), float(m.group(6)))
    return world, held, groups, kinds, named, dec, unf


def main():
    world, held, groups, kinds, named, dec, unf = parse_tables(os.path.join(HERE, "predtables-output.txt"))
    res = json.load(open(os.path.join(HERE, "results87.json")))
    st, main_, ver, cnt, un = res["stand"], res["main"], res["verdicts"], res["counting"], res["unflagged"]
    tally = {"held": 0, "missed": 0, "cf_missed": 0}
    misses = []

    def score(label, ok, cf=False):
        if ok:
            tally["held"] += 1
        elif cf:
            tally["cf_missed"] += 1
            misses.append("(cf) " + label)
        else:
            tally["missed"] += 1
            misses.append(label)

    def pct(a, b):
        return 100.0 * a / b if b else None

    # P2 false rates
    for c in CALS:
        for x, (lo, hi) in zip(D, P2[c]):
            r = st[c][f"mover|{x}"]
            v = pct(r["sl"], r["pass"])
            score(f"P2 {c} false {x} {v:.2f} in {lo}-{hi}", v is not None and lo <= round(v, 1) <= hi)
    # P3 / P4 per world
    for (arm, w, q), (lo, hi) in sorted(world.items()):
        r = st[arm][w]
        v = pct(r["pass"], r["stands"]) if q == "pass" else pct(r["sl"], r["pass"])
        if v is None:
            score(f"P4 {arm} {w} {q}: none passing (range {lo}-{hi})", False)
            continue
        score(f"P{'3' if q == 'pass' else '4'} {arm} {w} {q} {v:.1f} in {lo:g}-{hi:g}", lo <= round(v, 1) <= hi)
    for (arm, w, g), (lo, hi) in sorted(held.items()):
        k, s = st[arm][w][g]
        v = pct(s, k)
        score(f"P4 {arm} {w} {g} {'-' if v is None else f'{v:.1f}'} ({s}/{k}) in {lo:g}-{hi:g}",
              v is not None and lo <= round(v, 1) <= hi)
    # P5 group entries and verdicts
    for (arm, N, kind, f), (pred, cf) in sorted(groups.items()):
        got = ver[arm]["separation"][f"N{N}|{kind}|{f}"]
        score(f"P5 {arm} N{N} {kind} {f}: predicted {pred}, got {got}", got == pred, cf)
    for (arm, N, kind), (pred, cf) in sorted(kinds.items()):
        got = ver[arm]["kind_separated"][f"{kind}|N{N}"]
        score(f"P5 verdict {arm} N{N} {kind}: predicted {pred}, got {got}", got == pred, cf)
    for (arm, N), (lo, hi) in sorted(P5.items()):
        got = ver[arm]["count9_at"][str(N)]
        score(f"P5 count {arm} N{N}: {got} in {lo}-{hi}", lo <= got <= hi)
    for arm in ARMS:
        for N in ns_of(arm):
            g = sum(ver[arm]["kind_separated"][f"gentle_to_{y}|N{N}"] for y in D)
            score(f"P5 gentle {arm} N{N}: {g} separated (predicted 0)", g == 0)
    # P6 claims
    for p, (pred, cf) in P6.items():
        got = ver["claims"][p]["verdict"]
        score(f"P6 claim {p}: predicted {pred}, got {got} ({', '.join(ver['claims'][p]['failed'])})", got == pred, cf)
    got = ver["band"]["verdict"]
    score(f"P6 band: predicted {P6_BAND[0]}, got {got}", got == P6_BAND[0])
    # P7 counting
    for arm in ARMS:
        for N in ns_of(arm):
            got = cnt[f"{arm}|N{N}"]["counts"]
            score(f"P7 counts {arm} N{N}: {got}", got, (arm, N) in P7_CF)
    for (arm, N, x), (lo, hi) in sorted(named.items()):
        d = cnt[f"{arm}|N{N}"]["per_truth"][x]
        v = pct(d["named"], d["batches"])
        score(f"P7 named {arm} N{N} {x} {v:.1f} in {lo:g}-{hi:g}", lo <= round(v, 1) <= hi)
    for (arm, N, x), (lo, hi) in sorted(dec.items()):
        d = cnt[f"{arm}|N{N}"]["per_truth"][x]["decided_per_named"]
        score(f"P7 decided {arm} N{N} {x} {d:.2f} in {lo:.2f}-{hi:.2f}", d is not None and lo <= d <= hi)
    # P8 unflagged
    for (arm, N, kind, f), (lo, hi) in sorted(unf.items()):
        o = un[f"{arm}|N{N}|{kind}|{f}"]
        v = pct(o["unflagged_wrong"], o["batches"])
        score(f"P8 unflagged {arm} N{N} {kind} {f} {v:.1f} in {lo:g}-{hi:g}", lo <= round(v, 1) <= hi)
    # P1 / P11
    score(f"P1 status {res['status']}", res["status"] == "complete")
    score(f"P11 wall {res['wall_s'] / 60:.1f} min in 24-33", 24 <= res["wall_s"] / 60 <= 33)
    print(f"tracker #87 score: {sum(tally.values())} entries; held {tally['held']}; missed {tally['missed']}; "
          f"coin-flip misses {tally['cf_missed']}")
    for m in misses:
        print("  MISS " + m)


if __name__ == "__main__":
    main()
