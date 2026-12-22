# SPDX-License-Identifier: MIT
"""Tables from results73.json (tracker #73). Post-hoc printer: written while the run was in progress, after the
predictions were committed (b52e7be); it computes nothing new, it only arranges the run's tallies.

Usage: /usr/bin/python3 posthoc73.py [results73.json] > posthoc-output.txt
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


def cell(r, ti):
    right = r["conf_t"][ti]
    wrong = r["named"] - right
    none = r["batches"] - r["named"]
    return right, wrong, none


import importlib.util  # noqa: E402
_spec = importlib.util.spec_from_file_location("s73", os.path.join(HERE, "shared73.py"))
_m = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_m)
counts = _m.counts


COUNTS = {}
for name, tal in TAL.items():
    for N in NS:
        COUNTS[(name, N)] = counts({tr: tal[f"N{N}|{tr}"] for tr in D})

print("tracker #73 posthoc tables from results73.json")
print(f"gates {res['gates']} interpretable {res['interpretable']} cut {res['cut']} wall {res['wall_s']:.1f} s")
print("clips (height, axis distance) per condition, summed over stands and truths: "
      + json.dumps({k: v for k, v in res["clips"].items() if any(v)}))
print()
print("A. Decision arm per condition and N. Per truth: right/wrong[named tent,sector,sweep]/none; timed error % among "
      "named (route-only error %). COUNTS = #64's counting rule.")
for name in TAL:
    for N in NS:
        parts = []
        for ti, tr in enumerate(D):
            r = TAL[name][f"N{N}|{tr}"]
            right, wrong, none = cell(r, ti)
            e = f"{100.0 * r['wrong_t'] / r['named']:.1f}" if r["named"] else "-"
            er = f"{100.0 * r['wrong_r'] / r['named']:.1f}" if r["named"] else "-"
            win = " WRONG-WINS" + ("(thin)" if r["named"] < 10 else "") if wrong > right else ""
            parts.append(f"{right}/{wrong}[{','.join(map(str, r['conf_t']))}]/{none} t{e} (r{er}){win}")
        print(f"{name:10s} N{N:<3d}{' COUNTS' if COUNTS[(name, N)] else '       '} " + " | ".join(parts))
print()
print("B. No-answer reasons per condition (N = 10), per truth")
for name in TAL:
    print(f"{name:10s} " + " | ".join(
        json.dumps({k: v for k, v in sorted(TAL[name][f'N10|{tr}']['reasons'].items()) if k != 'named'})
        for tr in D))
print()


def series(fam_filter):
    return [n for n, c in CONDS.items() if fam_filter(c) and n in TAL]


print("C. Size at which the wrong drawing wins (smallest frozen size with wrong > right), per direction, truth, N")
groups = []
for fam in ("a", "b", "c"):
    for sign in (1, -1):
        groups.append((f"{fam}{'+' if sign > 0 else '-'}", series(lambda c, f=fam, s=sign: c["fam"] == f and c["sign"] == s)))
for coord in ("d", "h"):
    groups.append((f"{coord} x<1", sorted(series(lambda c, k=coord: c["fam"] == "d" and c["coord"] == k and c["f"] < 1),
                                         key=lambda n: -CONDS[n]["f"])))
    groups.append((f"{coord} x>1", sorted(series(lambda c, k=coord: c["fam"] == "d" and c["coord"] == k and c["f"] > 1),
                                         key=lambda n: CONDS[n]["f"])))
for g, names in groups:
    for ti, tr in enumerate(D):
        out = []
        for N in NS:
            first = None
            for n in names:
                r = TAL[n][f"N{N}|{tr}"]
                right, wrong, _ = cell(r, ti)
                if wrong > right:
                    lean = max((x for x in range(3) if x != ti), key=lambda x: r["conf_t"][x])
                    first = f"{n} (to {D[lean]}{', thin' if r['named'] < 10 else ''})"
                    break
            out.append(f"N{N}: {first or 'none'}")
        print(f"  {g:7s} {tr:6s} " + "; ".join(out))
print()
print("D. Tolerance: largest frozen size per direction at which the setting still COUNTS (all smaller sizes counting too)")
for g, names in groups:
    out = []
    for N in NS:
        tol = None
        for n in names:
            if COUNTS[(n, N)]:
                tol = n
            else:
                break
        out.append(f"N{N}: {tol or 'none'}")
    print(f"  {g:7s} " + "; ".join(out))
print()
print("E. Detection arm, pooled over truths: per reader-B option, batches flagged by any of the scope's four tests / "
      "batches [T1h T1d T2h T2d | T3h T3d]; wu = named wrong and not flagged; wrong = named wrong")
for name in TAL:
    for N in NS:
        opts = list(TAL[name][f"N{N}|tent"]["det"])
        nb = 3 * TAL[name][f"N{N}|tent"]["batches"]
        wrong = sum(TAL[name][f"N{N}|{tr}"]["named"] - TAL[name][f"N{N}|{tr}"]["conf_t"][ti] for ti, tr in enumerate(D))
        parts = []
        for o in opts:
            t = {k: sum(TAL[name][f"N{N}|{tr}"]["det"][o][k] for tr in D) for k in
                 ("T1h", "T1d", "T2h", "T2d", "any", "T3h", "T3d")}
            wu = sum(TAL[name][f"N{N}|{tr}"]["wrong_undet"][o] for tr in D)
            parts.append(f"{o} {100.0 * t['any'] / nb:.1f}% [{t['T1h']} {t['T1d']} {t['T2h']} {t['T2d']} | {t['T3h']} "
                         f"{t['T3d']}] wu {wu}")
        print(f"{name:10s} N{N:<3d} /{nb} wrong {wrong}: " + " ; ".join(parts))
print()
print("F. Control (detection only), per truth and pooled:")
for N in NS:
    for b in ("clean", "same_drift"):
        tot = {k: sum(res["control"][f"N{N}|{tr}|B {b}"][k] for tr in D) for k in
               ("T1h", "T1d", "T2h", "T2d", "any", "T3h", "T3d", "batches")}
        print(f"  N{N} B {b:10s} " + " ".join(f"{k} {100.0 * tot[k] / tot['batches']:.1f}%" for k in
                                             ("T1h", "T1d", "T2h", "T2d", "any", "T3h", "T3d")))
print()
print("G. T2 (the scope's trend test) maximum flag rate over all conditions, options and N: ", end="")
mx = 0.0
where = None
for name in TAL:
    for N in NS:
        nb = 3 * TAL[name][f"N{N}|tent"]["batches"]
        for o in TAL[name][f"N{N}|tent"]["det"]:
            for k in ("T2h", "T2d"):
                v = sum(TAL[name][f"N{N}|{tr}"]["det"][o][k] for tr in D) / nb
                if v > mx:
                    mx, where = v, (name, N, o, k)
print(f"{100.0 * mx:.2f}% at {where}")
