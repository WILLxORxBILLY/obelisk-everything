"""The part 1 run, as declared in PLAN-1-clock-run.md. Agent-written 2026-11-09. Standard library only.
Run once: cd notes/bridge-20261109/py && python3 -E -s -B run_part1.py"""
import json
import os
import time

import clock_alias as ca

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "runs", "part1.json")
T, P_EVENT, AMP, S_MAX = 469, 0.03, 2.0, 6


def tick_stats(all_ticks):
    n = sxy = sx = sy = sxx = 0
    for tk in all_ticks:
        for a, b in zip(tk, tk[1:]):
            n += 1
            sx += a
            sy += b
            sxy += a * b
            sxx += a * a
    mean = sx / n
    return {"mean_ticks": mean, "var_ticks": sxx / n - mean * mean, "lag1_cov_ticks": sxy / n - mean * (sy / n)}


def one(kind, beta, kappa, seeds):
    arc, true, ticks = [], [], []
    for k in range(seeds):
        field = ca.make_wave(beta, 1000 + k) if kind == "wave" else ca.BranchingRing(seed=1000 + k)
        rec = ca.run_record(field, T, ca.draw_events(T, P_EVENT, AMP, 5000 + k), kappa, S_MAX, 9000 + k)
        arc.append(ca.signatures(rec, clock="arc"))
        true.append(ca.signatures(rec, clock="true"))
        ticks.append(rec["ticks"])
    res = {"kind": kind, "beta": beta, "kappa": kappa, "seeds": seeds}
    res["arc"] = ca.summarise(ca.pool(arc))
    res["true"] = ca.summarise(ca.pool(true))
    res["ticks"] = tick_stats(ticks)
    return res


if __name__ == "__main__":
    t0 = time.time()
    results = []
    for kappa in (0.25, 1.0):
        for beta in (20.0, 10.0, 6.0, 4.0):
            results.append(one("wave", beta, kappa, 40))
            print("wave beta", beta, "kappa", kappa, "done at", round(time.time() - t0), "s", flush=True)
        results.append(one("chain", None, kappa, 200))
        print("chain kappa", kappa, "done at", round(time.time() - t0), "s", flush=True)
    with open(OUT, "w") as f:
        json.dump(results, f, indent=1, default=str)
    print("wrote", OUT)
