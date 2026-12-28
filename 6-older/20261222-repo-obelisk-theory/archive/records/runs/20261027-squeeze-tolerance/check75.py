# SPDX-License-Identifier: MIT
"""tracker #75. Post-hoc, disclosed: written by the owner AFTER predictions.md was committed (33c82f9) and while
the run was in progress, before any tally existed. It computes nothing about the world: it reads results75.json,
prints the tables RESULTS.md uses, and applies predictions.md section 5's scoring rules (P0-P8) mechanically.

Usage: /usr/bin/python3 check75.py   (from any directory; reads results75.json beside this file)
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "records", "runs", "20261027-shared-bias"))
sys.dont_write_bytecode = True
import shared73 as S  # noqa: E402  (counts, cp_upper only)

R = json.load(open(os.path.join(HERE, "results75.json")))
TAL = R["tally"]
NS = (10, 20, 40, 80)
D = ("tent", "sector", "sweep")
FS = {"squeeze": (0.97, 0.95, 0.93), "stretch": (1.03, 1.05, 1.07)}


def name(coord, f, centred):
    return f"{'dc' if centred else 'd'}_{coord}x{f}"


def row(n, N, tr):
    return TAL[n][f"N{N}|{tr}"]


def err(n, N, tr, k="wrong_t"):
    r = row(n, N, tr)
    return 100.0 * r[k] / r["named"] if r["named"] else float("nan")


def counts(n, N):
    return S.counts({tr: row(n, N, tr) for tr in D})


def tcount(r):
    if r["named"] < 0.8 * r["batches"]:
        return False
    return not (r["wrong_t"] > 0.05 * r["named"] or S.cp_upper(r["wrong_t"], r["named"]) > 0.15)


def tol(coord, centred, side, N, tent_only=False):
    """Largest |1-f| (as %) such that base and every run factor on that side up to it count; None if 3% fails;
    returns (value, all_counted, missing)."""
    ok0 = tcount(row("base", N, "tent")) if tent_only else counts("base", N)
    if not ok0:
        return 0, False, False
    best = 0
    for f in FS[side]:
        n = name(coord, f, centred)
        if n not in TAL:
            return best, False, True
        ok = tcount(row(n, N, "tent")) if tent_only else counts(n, N)
        if not ok:
            return best, False, False
        best = round(abs(1 - f) * 100)
    return best, True, False


def fmt_tol(t):
    v, allc, miss = t
    s = "none" if v == 0 else f"{v}%"
    if allc:
        s = f">= {v}%"
    if miss:
        s += " (cut beyond)"
    return s


def first_fail_tent(coord, centred, side, N):
    v, allc, miss = tol(coord, centred, side, N, tent_only=True)
    if allc:
        return "not within 7%"
    if miss:
        return "cut"
    nxt = {0: 3, 3: 5, 5: 7}[v]
    return f"{nxt}%"


LABELS = [("d", False, "squeeze"), ("d", True, "squeeze"), ("d", False, "stretch"), ("d", True, "stretch"),
          ("h", False, "stretch"), ("h", True, "stretch"), ("h", False, "squeeze"), ("h", True, "squeeze")]


def lab(coord, centred, side):
    return f"{'departure' if coord == 'd' else 'height'}, {'centred' if centred else 'anchored'}, {side}"


# predictions.md section 2 and 3 (strings as written there, normalised)
P_TENT = {
    ("d", False, "squeeze"): ["3%", "5%", "7%", "not within 7%"],
    ("d", True, "squeeze"): ["3%", "5%", "7%", "7%"],
    ("d", False, "stretch"): ["not within 7%"] * 4,
    ("d", True, "stretch"): ["not within 7%"] * 4,
    ("h", False, "stretch"): ["3%", "7%", "not within 7%", "not within 7%"],
    ("h", True, "stretch"): ["3%", "7%", "not within 7%", "not within 7%"],
    ("h", False, "squeeze"): ["5%", "not within 7%", "not within 7%", "not within 7%"],
    ("h", True, "squeeze"): ["5%", "not within 7%", "not within 7%", "not within 7%"],
}
P_TENT_LEAN = {("d", False, "squeeze", 80), ("d", True, "squeeze", 40), ("d", True, "squeeze", 80),
               ("h", False, "stretch", 10), ("h", True, "stretch", 10), ("h", False, "stretch", 20),
               ("h", True, "stretch", 20), ("h", False, "squeeze", 10), ("h", True, "squeeze", 10)}
P_TOL = {
    ("d", False, "squeeze"): ["none", "3%", "5%", "7%"],
    ("d", True, "squeeze"): ["none", "3%", "5%", "5%"],
    ("d", False, "stretch"): [">= 7%"] * 4,
    ("d", True, "stretch"): [">= 7%"] * 4,
    ("h", False, "stretch"): ["none", "5%", ">= 7%", ">= 7%"],
    ("h", True, "stretch"): ["none", "5%", ">= 7%", ">= 7%"],
    ("h", False, "squeeze"): ["3%", ">= 7%", ">= 7%", ">= 7%"],
    ("h", True, "squeeze"): ["3%", ">= 7%", ">= 7%", ">= 7%"],
}
P_TOL_LEAN = {("d", False, "squeeze", 80), ("d", True, "squeeze", 40), ("d", False, "stretch", 10),
              ("d", True, "stretch", 10), ("h", False, "stretch", 10), ("h", True, "stretch", 10),
              ("h", False, "stretch", 20), ("h", True, "stretch", 20), ("h", False, "squeeze", 10),
              ("h", True, "squeeze", 10)}

# section 4: (conditions, victim truth, dated N10/20/40/80, path-alone, wrong-named-as); None = known / not scored
P4 = [
    (["d_dx0.97"], "tent", (7, 2, 0, 0), (25, 17, 9, 3), "sweep"),
    (["d_dx0.95"], "tent", (None, None, None, 0), (None, None, None, 24), "sweep"),
    (["d_dx0.93"], "tent", (24, 15, 8, 2), (64, 69, 75, 84), "sweep"),
    (["dc_dx0.97"], "tent", (9, 3, 0, 0), (21, 12, 5, 1), "sweep"),
    (["dc_dx0.95"], "tent", (18, 10, 4, 0), (34, 27, 20, 11), "sweep"),
    (["dc_dx0.93"], "tent", (34, 28, 21, 12), (49, 48, 47, 46), "sweep"),
    (["d_hx1.03", "dc_hx1.03"], "tent", (6, 1, 0, 0), (21, 12, 5, 1), "sweep"),
    (["d_hx1.05", "dc_hx1.05"], "tent", (9, 3, 0, 0), (34, 27, 20, 11), "sweep"),
    (["d_hx1.07", "dc_hx1.07"], "tent", (14, 6, 2, 0), (49, 48, 47, 46), "sweep"),
    (["d_dx1.03", "dc_dx1.03"], "sweep", (0, 0, 0, 0), (3, 0, 0, 0), "tent"),
    (["dc_dx1.05"], "sweep", (0, 0, 0, 0), (31, 5, 0, 0), "tent"),
    (["d_dx1.05"], "sweep", (None, None, None, 0), (None, None, None, 0), "tent"),
    (["d_dx1.07", "dc_dx1.07"], "sweep", (3, 0, 0, 0), (61, 66, 71, 79), "tent"),
    (["d_hx0.97", "dc_hx0.97"], "tent", (4, 1, 0, 0), (None,) * 4, None),
    (["d_hx0.97", "dc_hx0.97"], "sweep", (0, 0, 0, 0), (3, 0, 0, 0), "tent"),
    (["d_hx0.95", "dc_hx0.95"], "tent", (5, 2, 0, 0), (None,) * 4, "sector"),
    (["d_hx0.95", "dc_hx0.95"], "sweep", (1, 0, 0, 0), (30, 5, 0, 0), "tent"),
    (["d_hx0.93", "dc_hx0.93"], "tent", (6, 2, 0, 0), (None,) * 4, "sector"),
    (["d_hx0.93", "dc_hx0.93"], "sweep", (3, 0, 0, 0), (60, 65, 70, 80), "tent"),
]
TOL_T = {10: 5, 20: 5, 40: 4, 80: 8}
TOL_R = {10: 10, 20: 10, 40: 10, 80: 16}


def main():
    print(f"tracker #75 check75; run cut: {R['cut']}; gates {R['gates']}; interpretable {R['interpretable']}; "
          f"wall {R['wall_s']:.0f} s")
    print("\n== Table A: per setting, dated error % (tent / sector / sweep), path-alone error %, two answers "
          "differ % (of named), counts; N = 10 / 20 / 40 / 80")
    order = ["base"] + [name(c, f, cen) for c, cen, side in LABELS for f in FS[side]] + ["dc_dx0.9"]
    seen = []
    for n in order:
        if n in seen or n not in TAL:
            continue
        seen.append(n)
        for N in NS:
            if f"N{N}|tent" not in TAL[n]:
                continue
            parts = []
            for tr in D:
                r = row(n, N, tr)
                parts.append(f"{tr} {r['named']}/{r['batches']} [{'/'.join(map(str, r['conf_t']))}] "
                             f"t{err(n, N, tr):.1f} r{err(n, N, tr, 'wrong_r'):.1f} "
                             f"x{100.0 * r['dis_groups'] / r['named'] if r['named'] else float('nan'):.1f}")
            print(f"  {n:10s} N{N:<3d} {'Y' if counts(n, N) else 'n'} | " + " | ".join(parts))

    print("\n== Table B: tolerance (all truths), measured vs predicted")
    p2 = [0, 0, 0, 0]
    for key in LABELS:
        cells = []
        for j, N in enumerate(NS):
            m = fmt_tol(tol(*key, N))
            p = P_TOL[key][j]
            ok = m.replace(" (cut beyond)", "") == p
            lean = (*key, N) in P_TOL_LEAN
            p2[0 if ok else 1] += 1
            if lean:
                p2[2 if ok else 3] += 1
            cells.append(f"N{N} {m} (pred {p}{', lean' if lean else ''}: {'held' if ok else 'MISSED'})")
        print(f"  {lab(*key):30s} " + "; ".join(cells))
    print(f"  P2: held {p2[0]}, missed {p2[1]} of 32; among lean cells held {p2[2]}, missed {p2[3]}")

    print("\n== Table C: smallest factor at which the tent's own part fails, measured vs predicted")
    p1 = [0, 0, 0, 0]
    for key in LABELS:
        cells = []
        for j, N in enumerate(NS):
            m = first_fail_tent(*key, N)
            p = P_TENT[key][j]
            ok = m == p
            lean = (*key, N) in P_TENT_LEAN
            p1[0 if ok else 1] += 1
            if lean:
                p1[2 if ok else 3] += 1
            cells.append(f"N{N} {m} (pred {p}{', lean' if lean else ''}: {'held' if ok else 'MISSED'})")
        print(f"  {lab(*key):30s} " + "; ".join(cells))
    print(f"  P1: held {p1[0]}, missed {p1[1]} of 32; among lean cells held {p1[2]}, missed {p1[3]}")

    print("\n== P3: does 80 rescue 5%? (every truth counts at N80 in the eight 5% cells)")
    fives = [name(c, f, cen) for c in ("d", "h") for cen in (False, True) for f in (0.95, 1.05)]
    res = {n: (counts(n, 80) if n in TAL else None) for n in fives}
    print("  " + json.dumps(res) + f"  -> {'held' if all(res.values()) else 'MISSED'}")

    print("\n== P4 / P5 / P6 / P7: point predictions")
    c4 = [0, 0]
    c5 = [0, 0]
    c6 = [0, 0]
    c7 = [0, 0]
    for conds, tr, pt, pr, to in P4:
        for n in conds:
            if n not in TAL:
                print(f"  {n}: not run")
                continue
            ti = D.index(tr)
            for j, N in enumerate(NS):
                r = row(n, N, tr)
                mt, mr = err(n, N, tr), err(n, N, tr, "wrong_r")
                notes = []
                if pt[j] is not None:
                    ok = abs(mt - pt[j]) <= TOL_T[N]
                    c4[0 if ok else 1] += 1
                    notes.append(f"dated {mt:.1f} vs {pt[j]} {'held' if ok else 'MISSED'}")
                else:
                    notes.append(f"dated {mt:.1f} (known/not scored)")
                if pr[j] is not None:
                    ok = abs(mr - pr[j]) <= TOL_R[N]
                    c5[0 if ok else 1] += 1
                    notes.append(f"path-alone {mr:.1f} vs {pr[j]} {'held' if ok else 'MISSED'}")
                else:
                    notes.append(f"path-alone {mr:.1f}")
                if to is not None and r["wrong_t"] >= 5:
                    share = r["conf_t"][D.index(to)] / r["wrong_t"]
                    ok = share >= 0.8
                    c6[0 if ok else 1] += 1
                    notes.append(f"wrong to {to} {100 * share:.0f}% {'held' if ok else 'MISSED'}")
                # P7: disagreement within 5 points of (path-alone - dated) where path-alone >= dated
                dis = 100.0 * r["dis_groups"] / r["named"] if r["named"] else float("nan")
                if mr >= mt:
                    ok = abs(dis - (mr - mt)) <= 5
                    c7[0 if ok else 1] += 1
                    notes.append(f"differ {dis:.1f} vs {mr - mt:.1f} {'held' if ok else 'MISSED'}")
                j_ = r["joint"]
                notes.append(f"joint(dated rows, path cols) {j_}")
                print(f"  {n:10s} {tr:6s} N{N:<3d} " + "; ".join(notes))
    sec = max(row(n, N, "sector")["wrong_t"] for n in TAL for N in NS if f"N{N}|sector" in TAL[n]
              and n != "dc_dx0.9")
    print(f"  P4 dated: held {c4[0]}, missed {c4[1]}; P5 path-alone: held {c5[0]}, missed {c5[1]}; "
          f"P6 wrong-named-as: held {c6[0]}, missed {c6[1]}; sector wrong max {sec} groups "
          f"({'held' if sec <= 2 else 'MISSED'}); P7 within-5: held {c7[0]}, missed {c7[1]}")
    print("  P7 headline (5%, binding direction; tent's differ % at N10/20/40/80; pred >=20/20/20/10):")
    for n in ("d_dx0.95", "dc_dx0.95", "d_hx1.05", "dc_hx1.05"):
        if n in TAL:
            v = [100.0 * row(n, N, "tent")["dis_groups"] / row(n, N, "tent")["named"] for N in NS]
            ok = all(x >= 20 for x in v[:3]) and v[3] >= 10
            print(f"    {n:10s} " + " / ".join(f"{x:.1f}" for x in v) + f"  {'held' if ok else 'MISSED'}")

    print("\n== P8: centred height within +-3 points of anchored height (dated error, every truth and N)")
    worst = 0.0
    for f in FS["squeeze"] + FS["stretch"]:
        a, c = name("h", f, False), name("h", f, True)
        if a in TAL and c in TAL:
            for N in NS:
                for tr in D:
                    worst = max(worst, abs(err(a, N, tr) - err(c, N, tr)))
    print(f"  largest difference {worst:.1f} points -> {'held' if worst <= 3 else 'MISSED'}")
    if "dc_dx0.9" in TAL:
        print(f"\n== beside: dc_dx0.9 N80 tent dated {err('dc_dx0.9', 80, 'tent'):.1f}% (pred 80-95)")


if __name__ == "__main__":
    main()
