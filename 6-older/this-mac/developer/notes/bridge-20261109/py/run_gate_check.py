"""The gate check declared in PLAN-2-gate-check.md. Agent-written 2026-11-09. Standard library only.
Run once: python3 -E -s -B /Users/wrm/Developer/billy/notes/bridge-20261109/py/run_gate_check.py"""
import json
import os
import random
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import canon                                   # noqa: E402
import for_theory as ft                        # noqa: E402

sys.path.insert(0, canon.THEORY)
from check_pi_persistence import lineage, quiet   # noqa: E402
from integrated_law import IntegratedField        # noqa: E402

OUT = os.path.join(HERE, "..", "runs", "gate-check.json")
ARMS = [("A", None, None)] + [("%s-%s" % (v, r), v, r) for v in ("law", "product", "noself") for r in ("slow", "fast")]
VAR = {"law": "law", "product": "product", "noself": "no_self_read"}

if __name__ == "__main__":
    out = {}
    for arm, v, r in ARMS:
        rows = []
        for k in range(3000, 3200):
            if v is None:
                f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=20.0, seed=k, pi_law=None, symmetric_poles=False)   # pinned 2026-11-09 ~19:13 CST: the law before Billy's rulings of 18:08 (RECONCILIATION.md §7)
            else:
                f = ft.make(VAR[v], canon.PI_LAWS[r], load=0.3, beta=20.0, seed=k, trigger=(10, 0, 2.0))
            for _ in range(300):
                f.step()
            M = f.history["M"]
            cells, D = lineage(M)
            total = sum(M[s][j] for s in range(11, 301) for j in range(24))
            rows.append(dict(seed=k, D=D, off=total - len(cells), Q=quiet(M)))
        out[arm] = rows
        print(arm, "done", flush=True)
    rng = random.Random(20261112)
    mean = lambda rs, key: sum(x[key] for x in rs) / len(rs)

    def interval(key, a, b):
        v = sorted(mean([rng.choice(b) for _ in b], key) - mean([rng.choice(a) for _ in a], key) for _ in range(2000))
        return [v[50], v[1949]]
    res = {}
    for arm, rows in out.items():
        d = sorted(x["D"] for x in rows)
        res[arm] = dict(off_mean=mean(rows, "off"), RMST=mean(rows, "D"), median_D=(d[99] + d[100]) / 2,
                        multiplied=sum(x["off"] >= 24 for x in rows) / len(rows),
                        alive_at_300=sum(x["D"] >= 290 for x in rows) / len(rows), Q=mean(rows, "Q"))
        if arm != "A":
            res[arm]["off_diff_vs_A"] = interval("off", out["A"], rows)
            res[arm]["RMST_diff_vs_A"] = interval("D", out["A"], rows)
    for r in ("slow", "fast"):
        res["product-" + r]["off_diff_vs_law"] = interval("off", out["law-" + r], out["product-" + r])
        res["product-" + r]["RMST_diff_vs_law"] = interval("D", out["law-" + r], out["product-" + r])
    json.dump(dict(results=res, runs=out), open(OUT, "w"), indent=1)
    print(json.dumps(res, indent=1))
