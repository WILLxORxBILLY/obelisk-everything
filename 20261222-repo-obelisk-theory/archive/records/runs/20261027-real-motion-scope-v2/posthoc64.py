# SPDX-License-Identifier: MIT
"""tracker #64, post-hoc (written after the run; nothing here was predicted beyond predictions.md): tables read
from results.json for RESULTS.md, and the share of stands condition (b) excludes, recomputed from the frozen start
and noise keys (no flow call; the run did not print it). Usage: /usr/bin/python3 -I posthoc64.py"""
import json, math, os, random
HERE = os.path.dirname(os.path.abspath(__file__))
res = json.load(open(os.path.join(HERE, "results.json")))
D = ("tent", "sector", "sweep")


def row(k):
    v = res["main"][k]; t = v["tally"]; s = []
    for tr in D:
        r = t[tr]; n = r["named"]
        s.append(f"{n}/{r['batches']} t{100 * r['wrong_t'] / n:.1f} r{100 * r['wrong_r'] / n:.1f} {r['conf_t']}" if n
                 else f"0/{r['batches']}")
    used = sum(t[tr]["used"] for tr in D); dis = sum(t[tr]["disagree"] for tr in D)
    pd = sum(t[tr]["pooled_disagree"] for tr in D); nm = sum(t[tr]["named"] for tr in D)
    reasons = {}
    for tr in D:
        for o, c in t[tr]["reasons"].items():
            reasons[o] = reasons.get(o, 0) + c
    return (" | ".join(s) + f"  {'COUNTS' if v['counts'] else '-'}  symptom {dis}/{used} = {100 * dis / max(used, 1):.1f}%"
            f"; pooled {pd}/{nm}; reasons {json.dumps(reasons, sort_keys=True)}")


print("1. Every setting, gauss, x1.25, all checks (named/batches, timed and route error %, timed confusion; per truth)")
for p in ("D", "SURF", "FLOOR"):
    for sg in ("0.01", "0.03"):
        for n in ("n3", "n1"):
            for fam in ("PB", "PS"):
                for N in (5, 10, 20, 40):
                    print(f"{p} {sg} {n} {fam} N{N}: " + row(f"{p}|gauss|{sg}|{n}|x1.25|{fam}|all|N{N}"))
print("\n2. Ablations no_b and none against all (PB; none is PS-only), and rounding no_a / none")
for p in ("D", "SURF", "FLOOR"):
    for sg in ("0.01", "0.03"):
        for n in ("n3", "n1"):
            for N in (20, 40):
                for abl, fam in (("all", "PB"), ("no_b", "PB"), ("none", "PS")):
                    print(f"{p} gauss {sg} {n} N{N} {abl}: " + row(f"{p}|gauss|{sg}|{n}|x1.25|{fam}|{abl}|N{N}"))
                for abl, fam in (("no_a", "PB"), ("none", "PS")):
                    print(f"{p} round {sg} {n} N{N} {abl}: " + row(f"{p}|round|{sg}|{n}|x1.25|{fam}|{abl}|N{N}"))
print("\n3. Adversaries, x1.25 and x1.0 (named/batches, timed names tent/sector/sweep)")
for k, a in res["adv"].items():
    print(f"{k}: {a['named']}/{a['batches']} {a['conf_t']}")
print("\n4. Share of stands excluded by (b) (placed first-look height < 0.35), recomputed from the frozen keys")
for pool in ("D", "SURF", "FLOOR"):
    for sg in (0.01, 0.03):
        ex = 0
        for i in range(2000):
            rng = random.Random(f"rm64|start|{pool}|{i}"); rng.uniform(0, 2 * math.pi)
            sp = pool != "D" and rng.random() < 0.6
            h = rng.uniform(0.1, 0.9) if (pool == "SURF" and sp) else rng.uniform(0.02, 0.15) if (pool == "FLOOR" and sp) \
                else rng.uniform(0.4, 0.85)
            ex += h + random.Random(f"rm64|noise|{pool}|{i}|{sg!r}").gauss(0, sg) < 0.35
        print(f"{pool} {sg}: {ex}/2000 = {100 * ex / 2000:.1f}%")
