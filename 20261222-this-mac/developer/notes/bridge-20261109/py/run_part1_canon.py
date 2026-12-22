"""The part 1 run on the theory track's law with endogenous persuadability, as declared in PLAN-1-clock-run.md
("Second run"). Agent-written 2026-11-09. Run once: cd notes/bridge-20261109/py && python3 -E -s -B run_part1_canon.py"""
import json
import os
import time

import canon
import clock_alias as ca
from run_part1 import AMP, P_EVENT, S_MAX, T, tick_stats

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "runs", "part1-canon.json")

if __name__ == "__main__":
    t0 = time.time()
    results = []
    for name, law in canon.RECORD_PI_LAWS.items()   # the 14:13 to 15:56 law these outputs were run on:
        for kappa in (0.25, 1.0):
            for beta in (20.0, 10.0, 6.0, 4.0):
                arc, true, ticks = [], [], []
                for k in range(40):
                    field = ca.make_wave(beta, 1000 + k, pi_law=law)
                    rec = ca.run_record(field, T, ca.draw_events(T, P_EVENT, AMP, 5000 + k), kappa, S_MAX, 9000 + k)
                    arc.append(ca.signatures(rec, clock="arc"))
                    true.append(ca.signatures(rec, clock="true"))
                    ticks.append(rec["ticks"])
                results.append({"kind": "wave", "pi_law": name, "beta": beta, "kappa": kappa, "seeds": 40,
                                "arc": ca.summarise(ca.pool(arc)), "true": ca.summarise(ca.pool(true)),
                                "ticks": tick_stats(ticks)})
                print(name, "beta", beta, "kappa", kappa, "done at", round(time.time() - t0), "s", flush=True)
    with open(OUT, "w") as f:
        json.dump(results, f, indent=1, default=str)
    print("wrote", OUT)
