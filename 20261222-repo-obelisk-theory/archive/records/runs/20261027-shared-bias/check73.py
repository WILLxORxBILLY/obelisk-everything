# SPDX-License-Identifier: MIT
"""Predictions held / missed, read mechanically from results73.json (tracker #73).

Written AFTER the run, by the owner (quintus-prime), to apply predictions.md's own criteria (committed at b52e7be
before the run) to the run's tallies. It computes nothing new about the world: only ratios and comparisons of the
tallies in results73.json. Disclosed in RESULTS.md as post-hoc.

Usage: /usr/bin/python3 check73.py [results73.json] > check-output.txt
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
D = ("tent", "sector", "sweep")
NS = (10, 20, 40)
res = json.load(open(sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "results73.json")))
TAL = res["tally"]
CONDS = {c["name"]: c for c in res["conds"]}


def r(name, N, tr):
    return TAL[name][f"N{N}|{tr}"]


def err(x):
    return 100.0 * x["wrong_t"] / x["named"] if x["named"] else float("nan")


def none_pct(x):
    return 100.0 * (x["batches"] - x["named"]) / x["batches"]


def wrong(x, ti):
    return x["named"] - x["conf_t"][ti]


def det(name, N, opt, key="any"):
    tot = sum(r(name, N, tr)["det"][opt][key] for tr in D)
    return tot, 3 * r(name, N, "tent")["batches"]


def pct(a, b):
    return 100.0 * a / b


print("tracker #73 check73: predictions.md criteria applied to results73.json")
print(f"gates {res['gates']} interpretable {res['interpretable']} cut {res['cut']}")

offs = [n for n, c in CONDS.items() if c["fam"] in ("a", "b", "c")]

print("\nP1-P3. Offsets: timed error and no-answer change against base, per (truth, N); wrong-wins; leans")
for n in offs:
    s = CONDS[n]["size"]
    worst_e, worst_n, wins, leans = 0.0, 0.0, [], {}
    for N in NS:
        for ti, tr in enumerate(D):
            x, b = r(n, N, tr), r("base", N, tr)
            de = err(x) - err(b)
            dn = none_pct(x) - none_pct(b)
            if abs(de) > abs(worst_e):
                worst_e = de
            if abs(dn) > abs(worst_n):
                worst_n = dn
            if wrong(x, ti) > x["conf_t"][ti]:
                wins.append((N, tr))
            for k in range(3):
                if k != ti and x["conf_t"][k]:
                    leans[f"{tr}->{D[k]}"] = leans.get(f"{tr}->{D[k]}", 0) + x["conf_t"][k]
    print(f"  {n:8s} size {s:<5} max |timed err change| {worst_e:+.1f} pts; max |no-answer change| {worst_n:+.1f} pts; "
          f"wrong wins {wins or 'never'}; wrong named {leans}")

print("\nP4. Extra wrong batches over base in offset rows, by (truth -> named)")
extra = {}
for n in offs:
    for N in NS:
        for ti, tr in enumerate(D):
            for k in range(3):
                if k == ti:
                    continue
                e = r(n, N, tr)["conf_t"][k] - r("base", N, tr)["conf_t"][k]
                if e > 0:
                    extra[f"{tr}->{D[k]}"] = extra.get(f"{tr}->{D[k]}", 0) + e
tot = sum(extra.values())
pair = extra.get("tent->sweep", 0) + extra.get("sweep->tent", 0)
print(f"  {extra}; inside the tent-sweep pair {pair}/{tot} = {pct(pair, tot) if tot else float('nan'):.0f}% (held if >= 80%)")

print("\nP5. Factors: per truth, wrong/right per N and the drawing wrong answers lean to")
for n in [k for k, c in CONDS.items() if c["fam"] == "d"]:
    parts = []
    for ti, tr in enumerate(D):
        cells = []
        lean = [0, 0, 0]
        for N in NS:
            x = r(n, N, tr)
            w = wrong(x, ti)
            cells.append(f"{w}/{x['conf_t'][ti]}{'W' if w > x['conf_t'][ti] else ''}")
            for k in range(3):
                if k != ti:
                    lean[k] += x["conf_t"][k]
        ln = max((k for k in range(3) if k != ti), key=lambda k: lean[k])
        parts.append(f"{tr}: {' '.join(cells)} lean {D[ln] if lean[ln] else '-'}")
    nans = [f"{none_pct(r(n, N, tr)) - none_pct(r('base', N, tr)):+.1f}" for N in NS for tr in D]
    print(f"  {n:9s} " + " | ".join(parts) + f" | no-answer change (N10 t/se/sw, N20, N40) {' '.join(nans)}")

print("\nP7. Reader B = same: maximum 'any' rate over every distortion and N (held if <= 6%)")
mx = max((pct(*det(n, N, "same")), n, N) for n in TAL if n != "base" for N in NS)
print(f"  {mx[0]:.1f}% at {mx[1]} N{mx[2]}")

print("\nP8. Offsets: 'any' rate per option (clean / mirror / indep, and the mean of same and mirror)")
rng8 = {0.005: ((15, 50), (50, 85), (90, 100)), 0.01: ((90, 100), (95, 100), (99, 100)),
        0.02: ((99, 100),) * 3, 0.05: ((99, 100),) * 3}
miss8 = []
for n in offs:
    s = CONDS[n]["size"]
    row = []
    for j, N in enumerate(NS):
        c = pct(*det(n, N, "clean"))
        m = pct(*det(n, N, "mirror"))
        sm = pct(*det(n, N, "same"))
        ind = pct(*det(n, N, "indep"))
        lo, hi = rng8[s][j]
        ok_c = lo <= c <= hi
        ok_m = m >= 90.0
        ok_i = abs(ind - 0.5 * (sm + m)) <= 10.0
        if not ok_c:
            miss8.append(f"{n} N{N} clean {c:.1f}% outside {lo}-{hi}")
        if not ok_m:
            miss8.append(f"{n} N{N} mirror {m:.1f}% < 90")
        if not ok_i:
            miss8.append(f"{n} N{N} indep {ind:.1f}% vs mean(same, mirror) {0.5 * (sm + m):.1f}%")
        row.append(f"N{N} {c:.1f}/{m:.1f}/{ind:.1f} (avg {0.5 * (sm + m):.1f})")
    print(f"  {n:8s} " + "; ".join(row))
print("  misses: " + ("; ".join(miss8) if miss8 else "none"))

print("\nP9. Factors: 'any' rate clean / mirror (held if >= 99%) and indep (held if 35-65%)")
miss9 = []
for n in [k for k, c in CONDS.items() if c["fam"] == "d"]:
    row = []
    for N in NS:
        c, m, ind = (pct(*det(n, N, o)) for o in ("clean", "mirror", "indep"))
        if c < 99 or m < 99:
            miss9.append(f"{n} N{N} clean {c:.1f} mirror {m:.1f}")
        if not 35 <= ind <= 65:
            miss9.append(f"{n} N{N} indep {ind:.1f}")
        row.append(f"N{N} {c:.0f}/{m:.0f}/{ind:.1f}")
    print(f"  {n:9s} " + "; ".join(row))
print("  misses: " + ("; ".join(miss9) if miss9 else "none"))

print("\nP10. Rounding: 'any' rate per option (held if <= 8%), and per truth for the largest")
for n in ("e1", "e2"):
    for N in NS:
        parts = []
        for o in ("clean", "same", "mirror", "indep"):
            a, b = det(n, N, o)
            per = [r(n, N, tr)["det"][o]["any"] for tr in D]
            t1 = [sum(r(n, N, tr)["det"][o][k] for tr in D) for k in ("T1h", "T1d")]
            parts.append(f"{o} {pct(a, b):.1f}% (per truth {per}; T1h,T1d {t1})")
        print(f"  {n} N{N}: " + "; ".join(parts))

print("\nP11. The scope's trend tests T2h, T2d: maximum single-test rate per family (offsets held if <= 6%; "
      "factors and rounding held if <= 15%)")
for fam in ("a", "b", "c", "d", "e"):
    best = (0.0, None)
    for n, c in CONDS.items():
        if c["fam"] != fam or n not in TAL:
            continue
        for N in NS:
            for o in r(n, N, "tent")["det"]:
                for k in ("T2h", "T2d"):
                    v = pct(*det(n, N, o, k))
                    if v > best[0]:
                        best = (v, (n, N, o, k))
    over = []
    for n, c in CONDS.items():
        if c["fam"] != fam or n not in TAL:
            continue
        for N in NS:
            for o in r(n, N, "tent")["det"]:
                for k in ("T2h", "T2d"):
                    v = pct(*det(n, N, o, k))
                    if v > (6.0 if fam in "abc" else 15.0):
                        over.append(f"{n} N{N} {o} {k} {v:.1f}%")
    print(f"  family {fam}: max {best[0]:.1f}% at {best[1]}; over the line: {over or 'none'}")

print("\nP12. Control (pooled over truths; the three truths are identical because the noise keys are truth-free)")
for N in NS:
    for b in ("clean", "same_drift"):
        v = res["control"][f"N{N}|tent|B {b}"]
        print(f"  N{N} B {b:10s} " + " ".join(f"{k} {pct(v[k], v['batches']):.1f}%" for k in
                                             ("T1h", "T1d", "T2h", "T2d", "any", "T3h", "T3d")))

print("\nP13. Factors: wrong-and-undetected / wrong, per option")
for n in [k for k, c in CONDS.items() if c["fam"] == "d"]:
    row = []
    for N in NS:
        w = sum(wrong(r(n, N, tr), ti) for ti, tr in enumerate(D))
        wu = {o: sum(r(n, N, tr)["wrong_undet"][o] for tr in D) for o in ("clean", "mirror", "same", "indep")}
        row.append(f"N{N} wrong {w}: clean {wu['clean']} mirror {wu['mirror']} same {wu['same']} indep {wu['indep']}"
                   f" ({pct(wu['indep'], w) if w else float('nan'):.0f}%)")
    print(f"  {n:9s} " + "; ".join(row))

print("\nNoise sharing across truths (design fact): offset rows whose per-truth detection counts are equal")
eq = tot = 0
for n in offs:
    for N in NS:
        for o in r(n, N, "tent")["det"]:
            v = [r(n, N, tr)["det"][o]["any"] for tr in D]
            tot += 1
            eq += v[0] == v[1] == v[2]
print(f"  {eq}/{tot} (reader A's and B's blur keys do not depend on the truth, so A - B is the same under each "
      f"truth except where a clip differs)")
