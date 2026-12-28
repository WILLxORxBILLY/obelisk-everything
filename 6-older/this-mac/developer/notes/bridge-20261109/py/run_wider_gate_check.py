"""The wider gate check declared in PLAN-3-wider-gate-check.md. Agent-written 2026-11-09. Standard library only.
Run once: python3 -E -s -B /Users/wrm/Developer/billy/notes/bridge-20261109/py/run_wider_gate_check.py"""
import json
import multiprocessing
import os
import random
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import canon                                   # noqa: E402

sys.path.insert(0, canon.THEORY)
OUT = os.path.join(HERE, "..", "runs", "wider-gate-check.json")
ARMS = [("A", None, None), ("additive-slow", "law", "slow"), ("additive-fast", "law", "fast"),
        ("product-slow", "product", "slow"), ("product-fast", "product", "fast")]
BETAS, LOADS, SEEDS, CAP = (20.0, 10.0, 6.0, 4.0), (0.0, 0.3), range(7000, 7100), 300


def one_setting(job):
    import for_theory as ft
    from check_pi_persistence import lineage
    from integrated_law import IntegratedField
    arm, variant, rate, beta, load = job
    rows = []
    for k in SEEDS:
        if variant is None:
            f = IntegratedField(chi=0.5, load=load, trigger=(0, 0, 2.0), beta=beta, seed=k, pi_law=None, symmetric_poles=False)   # pinned 2026-11-09 ~19:13 CST: the law before Billy's rulings of 18:08 (RECONCILIATION.md §7)
        else:
            f = ft.make(variant, canon.PI_LAWS[rate], load=load, beta=beta, seed=k, trigger=(0, 0, 2.0))
        life = 0
        while life < CAP:
            f.step()
            life += 1
            if life >= 1 and sum(f.a["M"]) + sum(f.a["K"]) == 0:
                break                                           # dark: no uptake, so no further moment ticks
        M = f.history["M"]
        cells, d = lineage(M, t=0, first=1)
        D = d + 10 if cells else 0                              # lineage() subtracts 10 for a trigger at moment 10
        total = sum(sum(row) for row in M[1:])
        rows.append({"seed": k, "D": D, "off": total - len(cells), "life": life})
    return (arm, beta, load, rows)


if __name__ == "__main__":
    jobs = [(a, v, r, b, g) for (a, v, r) in ARMS for b in BETAS for g in LOADS]
    with multiprocessing.Pool(6) as pool:
        results = pool.map(one_setting, jobs, chunksize=1)
    runs = {"%s|%s|%s" % (a, b, g): rows for a, b, g, rows in results}
    rng = random.Random(20261113)
    mean = lambda rs, key: sum(x[key] for x in rs) / len(rs)

    def interval(key, a, b):
        v = sorted(mean([rng.choice(b) for _ in b], key) - mean([rng.choice(a) for _ in a], key) for _ in range(2000))
        return [v[50], v[1949]]
    res = {}
    for b in BETAS:
        for g in LOADS:
            cell = {}
            for a, _, _ in ARMS:
                rows = runs["%s|%s|%s" % (a, b, g)]
                cell[a] = {"off": mean(rows, "off"), "D": mean(rows, "D"), "life": mean(rows, "life"),
                           "reached_cap": sum(x["D"] >= CAP - 1 for x in rows) / len(rows)}
            for r in ("slow", "fast"):
                add, pro = runs["additive-%s|%s|%s" % (r, b, g)], runs["product-%s|%s|%s" % (r, b, g)]
                cell["product-" + r]["off_diff_vs_additive"] = interval("off", add, pro)
                cell["product-" + r]["D_diff_vs_additive"] = interval("D", add, pro)
                cell["product-" + r]["D_diff_vs_A"] = interval("D", runs["A|%s|%s" % (b, g)], pro)
            res["beta %s load %s" % (b, g)] = cell
    json.dump({"results": res, "runs": runs}, open(OUT, "w"), indent=1)
    print(json.dumps(res, indent=1))
