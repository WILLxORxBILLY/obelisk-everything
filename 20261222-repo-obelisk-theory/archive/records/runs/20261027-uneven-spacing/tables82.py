# SPDX-License-Identifier: MIT
"""tracker #82: compact tables for RESULTS.md, re-read from results82.json only (written after the run)."""
import json, os
HERE = os.path.dirname(os.path.abspath(__file__))
r = json.load(open(os.path.join(HERE, "results82.json")))
D = ("tent", "sector", "sweep")
FR = ("0.25", "0.5", "0.75", "1.0")
K = tuple(f"chord_to_{y}" for y in D) + tuple(f"route_to_{y}" for y in D) + ("chord_random", "route_random", "decel") + tuple(f"gentle_to_{y}" for y in D)
st = r["stand"]
def pc(a, b): return f"{100.0*a/b:.1f}" if b else "-"
print("tracker #82 tables (tables82.py)\n\nper world: pass% and catch% (sl/pass) by arm")
for w in st["E6"]:
    print(f"  {w:14s} " + " | ".join(f"{a} pass {pc(st[a][w]['pass'], st[a][w]['stands'])} catch {pc(st[a][w]['sl'], st[a][w]['pass'])} ({st[a][w]['sl']}/{st[a][w]['pass']})" for a in ("E6", "H6", "M6", "A6", "A4")))
print("\nroute held groups (held13 / held45 / none: caught/passing)")
for a in ("E6", "H6", "M6"):
    for y in D:
        t = st[a][f"route|{y}"]
        print(f"  {a} route|{y}: " + " ".join(f"{g} {t[g][1]}/{t[g][0]}" for g in ("held13", "held45", "held_none")))
print("\npaired (passing under E and P):")
for k, v in r["paired"].items():
    p = k.split("|")[0]
    print(f"  {k:20s} both {v['both']}: E6 {pc(v['E6'], v['both'])}  {p}6 {pc(v[p+'6'], v['both'])}")
print("\nR_set lowest flagged share over truths (%), 25/50/75/100 -> kind verdict")
for arm, Ns in (("E6", (20, 40)), ("H6", (20, 40)), ("M6", (20, 40)), ("A6|small", (5, 10)), ("A4|small", (5, 10))):
    a = arm.split("|")[0]
    print(f" arm {arm}")
    for kind in K:
        cells = []
        for N in Ns:
            sh = []
            for f in FR:
                cs = [r["main"][f"{a}|N{N}|{kind}|{f}|{x}"] for x in D]
                sh.append(min((100.0*c["flag_set"]/c["named"]) if c["named"] else 0.0 for c in cs))
                nm = min(c["named"] for c in cs)
            cells.append(f"N{N}: " + " / ".join(f"{s:.0f}" for s in sh) + f" (min named {nm}) -> {r['verdicts'][arm]['kind_separated'][f'{kind}|N{N}']}")
        print(f"  {kind:18s} " + " | ".join(cells))
print("\npure movers flagged by R_set (named, flagged) per arm, N, truth")
for a, Ns in (("E6", (20, 40)), ("H6", (20, 40)), ("M6", (20, 40)), ("A6", (5, 10, 20, 40)), ("A4", (5, 10))):
    for N in Ns:
        print(f"  {a} N{N}: " + " ".join(f"{x} {r['main'][f'{a}|N{N}|pure|0.0|{x}']['named']}/{r['main'][f'{a}|N{N}|pure|0.0|{x}']['flag_set']}" for x in D))
print("\nunflagged wrong (pooled over truths): selected cells")
for a, Ns in (("E6", (20, 40)), ("H6", (20, 40)), ("M6", (20, 40)), ("A6", (5, 10)), ("A4", (5, 10))):
    for N in Ns:
        for kind, f in (("gentle_to_sector", "0.75"), ("gentle_to_sector", "1.0"), ("gentle_to_sweep", "0.75"), ("chord_to_sector", "0.5"), ("route_to_sector", "0.5"), ("chord_to_tent", "0.5")):
            o = r["unflagged"][f"{a}|N{N}|{kind}|{f}"]
            print(f"  {a} N{N} {kind} {f}: named {o['named']}/{o['batches']} wrong {o['wrong']} unflagged {o['unflagged_wrong']} ({pc(o['unflagged_wrong'], o['batches'])}%)")
print("\nheld counts: " + json.dumps(r["held"], sort_keys=True))
