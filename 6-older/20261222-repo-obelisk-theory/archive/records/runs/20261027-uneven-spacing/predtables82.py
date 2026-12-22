# SPDX-License-Identifier: MIT
"""Prediction ranges for tracker #82, applied mechanically to the planning run (plan82.json) and to #78's measured
results (records/runs/20261027-six-looks/results78.json). Written BEFORE the run; it reads no run output.
The rules are those of predictions.md §3; nothing here is tuned by hand.

Usage: /usr/bin/python3 -I predtables82.py PLAN82_JSON > predtables-output.txt
"""
import json
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
R78 = os.path.join(HERE, "..", "20261027-six-looks", "results78.json")
D = ("tent", "sector", "sweep")
FRACS = ("0.25", "0.5", "0.75", "1.0")
KINDS9 = tuple(f"chord_to_{y}" for y in D) + tuple(f"route_to_{y}" for y in D) + ("chord_random", "route_random", "decel")
KINDS = KINDS9 + tuple(f"gentle_to_{y}" for y in D)
SETTLER_WORLDS = tuple(f"chord|{y}" for y in D) + tuple(f"gentle|{y}" for y in D) + \
    tuple(f"route|{y}" for y in D) + ("chord_random", "decel")
RUN_STANDS = 1200
RUN_BATCHES = {5: 240, 10: 120, 20: 60, 40: 30}
PLAN_BATCHES = 200


def rng_pp(p, n_plan, n_run, floor=3.0):
    """p (percent) +- 2.5 standard errors combining the planning sample and the run's expected sample; floor."""
    if n_plan == 0:
        return None
    q = p / 100.0
    se = 100.0 * math.sqrt(max(q * (1 - q), 0.0025) * (1.0 / n_plan + 1.0 / max(n_run, 1)))
    h = max(2.5 * se, floor)
    return max(0.0, math.floor(p - h)), min(100.0, math.ceil(p + h))


def main():
    plan = json.load(open(sys.argv[1]))
    r78 = json.load(open(R78))
    st = plan["stand"]
    print("tracker #82: prediction ranges, mechanical (predtables82.py)\n")
    # ---- per stand: pass share and catch, spacing arms (planning-based)
    for arm in ("E6", "H6", "M6"):
        print(f"[{arm}] per world: pass share range | settler-like among passing range (planning value, n)")
        for w, r in st[arm].items():
            n = r["stands"]
            p = 100.0 * r["pass"] / n
            pr = rng_pp(p, n, RUN_STANDS)
            c = 100.0 * r["sl"] / r["pass"] if r["pass"] else None
            exp_run = RUN_STANDS * r["pass"] / n
            cr = rng_pp(c, r["pass"], exp_run) if c is not None else None
            if w.startswith("mover|"):
                cr = None   # false rates: ranged on the calibration (predictions.md §3 P2)
            print(f"  {w:14s} pass {pr} ({p:.1f}, {r['pass']}/{n})  catch {cr} ({'-' if c is None else f'{c:.1f}'})")
            if w.startswith("route|"):
                for g in ("held13", "held45", "held_none"):
                    k, s = r[g]
                    if k:
                        print(f"      {g}: {rng_pp(100.0 * s / k, k, RUN_STANDS * k / n)} ({100.0 * s / k:.1f}, {s}/{k})")
    # ---- per stand: E arm with #78's thresholds (A6, A4, R4): ranges on #78's measured 3,000 stands
    print("\n[A6 / A4 / R4 on fresh keys] per world: settler-like among passing, range from #78's measured value")
    for arm in ("A6", "A4", "R4"):
        for w, r in r78["stand"][arm].items():
            if not r["pass"]:
                continue
            c = 100.0 * r["sl"] / r["pass"]
            print(f"  {arm} {w:14s} {rng_pp(c, r['pass'], RUN_STANDS * r['pass'] / r['stands'])} ({c:.1f}, "
                  f"{r['sl']}/{r['pass']}); pass {rng_pp(100.0 * r['pass'] / r['stands'], r['stands'], RUN_STANDS)} "
                  f"({100.0 * r['pass'] / r['stands']:.1f})")
    # ---- groups: per (arm, N, kind, fraction), the lowest flagged share over the truths; predicted yes iff >= 80
    pop = plan["pop"]
    ver = plan["verdicts"]
    print("\n[groups] entry = predicted separation at 25/50/75/100% -> kind verdict; (cf) = coin flip: planning's lowest"
          " flagged share within 10 points of 80, or the lowest named count under 15, or pure movers flagged above 3%")
    for arm, Ns in (("E6", (20, 40)), ("H6", (20, 40)), ("M6", (20, 40)), ("A6", (20, 40)),
                    ("A4|small", (5, 10)), ("R4|small", (5, 10)), ("A6|small", (5, 10))):
        a = arm.split("|")[0]
        print(f"  arm {arm}:")
        for N in Ns:
            pure_cf = any(pop[f"{a}|N{N}|pure|0.0|{x}"]["flag_set"] > 0.03 * max(1, pop[f"{a}|N{N}|pure|0.0|{x}"]["named"])
                          for x in D)
            for kind in KINDS:
                ent, cfs = [], []
                for f in FRACS:
                    cells = [pop[f"{a}|N{N}|{kind}|{f}|{x}"] for x in D]
                    named = [c["named"] for c in cells]
                    share = min((100.0 * c["flag_set"] / c["named"]) if c["named"] else 0.0 for c in cells)
                    sep = ver[arm]["separation"][f"N{N}|{kind}|{f}"]
                    named_run = [round(n * RUN_BATCHES[N] / PLAN_BATCHES) for n in named]
                    cf = abs(share - 80.0) < 10.0 or min(named_run) < 15 or pure_cf
                    ent.append(f"{sep}{' (cf)' if cf else ''} [{share:.0f}]")
                    cfs.append((f, sep, cf))
                kv = ver[arm]["kind_separated"][f"{kind}|N{N}"]
                kcf = any(cf for f, sep, cf in cfs if f in ("0.5", "0.75", "1.0") and (sep == "yes" or not kv))
                if not kv:
                    # a "no" verdict is a coin flip only if every failing 50-100% entry is itself a coin flip
                    fails = [cf for f, sep, cf in cfs if f in ("0.5", "0.75", "1.0") and sep != "yes"]
                    kcf = all(fails)
                print(f"    N{N} {kind:18s} " + " / ".join(ent) + f" -> {kv}{' (cf)' if kcf else ''}")
    # ---- counting rule and named shares
    cnt = plan["counting"]
    print("\n[counting rule on pure movers] counts; per truth named share range (planning), wrong, decided per named")
    for k, v in cnt.items():
        arm, Nk = k.split("|")
        N = int(Nk[1:])
        parts = []
        for x in D:
            d = v["per_truth"][x]
            ns = 100.0 * d["named"] / d["batches"]
            parts.append(f"{x}: named {rng_pp(ns, d['batches'], RUN_BATCHES[N])} ({ns:.1f}) wrong {d['wrong_t']}/"
                         f"{d['named']} dec {d['decided_per_named']:.2f}" if d["named"] else f"{x}: none named")
        print(f"  {k:10s} counts={v['counts']}  " + " | ".join(parts))
    # ---- unflagged wrong, pooled over the truths
    unf = plan["unflagged"]
    print("\n[unflagged wrong groups, pooled over the truths] gentle kinds at 75 and 100%, settlers at 50%")
    for arm in ("E6", "H6", "M6", "A6", "A4", "R4"):
        Ns = (20, 40) if arm in ("E6", "H6", "M6") else ((5, 10) if arm in ("A4", "R4") else (5, 10, 20, 40))
        for N in Ns:
            for kind, f in [(f"gentle_to_{y}", g) for y in ("sector", "sweep") for g in ("0.75", "1.0")] + \
                           [("chord_to_sector", "0.5"), ("route_to_sector", "0.5")]:
                o = unf.get(f"{arm}|N{N}|{kind}|{f}")
                if o is None:
                    continue
                s = 100.0 * o["unflagged_wrong"] / o["batches"]
                print(f"  {arm}|N{N}|{kind}|{f}: {rng_pp(s, o['batches'], 3 * RUN_BATCHES[N], floor=5.0)} ({s:.1f}, "
                      f"{o['unflagged_wrong']}/{o['batches']})")
    print("\n[spacing claim] " + json.dumps(ver["spacing_claim"]))


if __name__ == "__main__":
    main()
