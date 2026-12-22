"""The declared simulation check of SIMULATION-PLAN.md (sha256 in SIMULATION-PLAN.sha256).

Agent-written 2026-11-09. Standard library only. Usage:
    python3 -E -s -B sim_check.py OUTDIR            # the declared runs R0 to R3b
    python3 -E -s -B sim_check.py OUTDIR --smoke    # a tiny, different configuration, to catch bugs only
"""
import json
import math
import os
import sys

from minimal_law import Cell, World

PLAN = dict(sigma=1.0, t0=0.2, m=1.0, pi=0.5, kappa_P=1.0, kappa_E=0.2, Q_A=1.0, beta=0.5, r=4.0,
            tau_a=0.5, eta=0.15, trigger_D=0.6, dD=0.005, D_end=3.0, n_sec=8, bin=0.1)
RUNS = {
    "R0": dict(computed=False, gamma=0.5, a0=0.05, trigger=True),
    "R0b": dict(computed=False, gamma=0.5, a0=0.05, trigger=False),
    "R1": dict(computed=True, gamma=0.5, a0=0.05, trigger=True),
    "R1b": dict(computed=True, gamma=0.5, a0=0.05, trigger=False),
    "R2": dict(computed=True, gamma=0.0, a0=0.05, trigger=True),
    "R2b": dict(computed=True, gamma=0.0, a0=0.05, trigger=False),
    "R3": dict(computed=True, gamma=0.5, a0=0.30, trigger=True),
    "R3b": dict(computed=True, gamma=0.5, a0=0.30, trigger=False),
}
MOVEMENT = ["P%d" % j for j in range(12)]
COUNTER = ["C0", "C3", "C6", "C9"]


def quadrant(theta):
    deg = math.degrees(theta)
    if -45 < deg <= 45:
        return "outer"
    if 45 < deg <= 135:
        return "output"
    if -135 < deg <= -45:
        return "input"
    return "inner"


def build(spec, P, smoke=False):
    cells = []
    if smoke:
        dirs = [("P0", 0, 1), ("P1", 30, 1), ("C0", 0, -1)]
    else:
        dirs = [("P%d" % j, 30 * j, 1) for j in range(12)] + [("C%d" % j, 30 * j, -1) for j in (0, 3, 6, 9)]
    for name, deg, stance in dirs:
        cells.append(Cell(name, P["sigma"], P["t0"], math.radians(deg), activation=spec["a0"], stance=stance,
                          persuadability=P["pi"], rate=P["r"], n_sec=P["n_sec"], maintenance=P["m"]))
    sal = dict(a0=spec["a0"], tau_a=P["tau_a"], eta=P["eta"]) if spec["computed"] else None
    events = [(P["trigger_D"], "P0", 1.0)] if spec["trigger"] else []
    return World(cells, Q_A=P["Q_A"], kappa_E=P["kappa_E"], beta=P["beta"], gamma=spec["gamma"],
                 kappa_P=P["kappa_P"], n_sec=P["n_sec"], salience=sal, events=events)


def run(spec, P, smoke=False):
    w = build(spec, P, smoke)
    while w.D < P["D_end"] - 1e-12:
        w.step(P["dD"])
    deps = [dict(D=d.emit[0], theta=d.theta, who=d.who, w=d.w) for d in w.deposits]
    exits = [c.name for c in w.cells if not c.alive]
    windows = {c.name: math.degrees(math.acos(c.x[0] / math.hypot(c.x[1], c.x[2]))) for c in w.cells if c.alive}
    dirs = {c.name: math.degrees(c.theta()) for c in w.cells if c.alive}
    return dict(deposits=deps, exits=exits, final_window_deg=windows, final_direction_deg=dirs)


def binned(deps, names, P, quad=None):
    nb = int(round(P["D_end"] / P["bin"])) + 1
    out = [0.0] * nb
    for d in deps:
        if d["who"] in names and (quad is None or quadrant(d["theta"]) == quad):
            out[min(nb - 1, int(d["D"] / P["bin"]))] += d["w"]
    return out


def excess(a, b):
    return [x - y for x, y in zip(a, b)]


def peak(series):
    best = max(series)
    if best <= 0:
        return None
    return series.index(best)


def evaluate(results, P):
    out = {}
    for key in ("R0", "R1", "R2", "R3"):
        tr, base = results[key]["deposits"], results[key + "b"]["deposits"]
        q = {}
        for quad in ("outer", "input", "inner", "output"):
            q[quad] = excess(binned(tr, MOVEMENT, P, quad), binned(base, MOVEMENT, P, quad))
        mov = excess(binned(tr, MOVEMENT, P), binned(base, MOVEMENT, P))
        cnt = excess(binned(tr, COUNTER, P), binned(base, COUNTER, P))
        allc = excess(binned(tr, MOVEMENT + COUNTER, P), binned(base, MOVEMENT + COUNTER, P))
        peaks = {k: peak(v) for k, v in q.items()}
        order = [peaks[k] for k in ("outer", "input", "inner", "output")]
        f1 = all(p is not None for p in order) and all(order[i] < order[i + 1] for i in range(3))
        pm, pc = peak(mov), peak(cnt)
        f2 = pm is not None and pc is not None and pc > pm
        trig_bin = int(P["trigger_D"] / P["bin"])
        after = sum(allc[trig_bin:])
        late_from = None if pm is None else int(((pm + 0.5) * P["bin"] + 0.5) / P["bin"] + 1e-9)
        late = None if late_from is None else sum(allc[late_from:])
        p = None if (late is None or after <= 0) else late / after
        out[key] = dict(quadrant_peak_bin=peaks, quadrant_excess_total={k: sum(v) for k, v in q.items()},
                        movement_peak_bin=pm, counter_peak_bin=pc, F1_loop_order=f1, F2_counter_after=f2,
                        persistence=p, excess_after_trigger=after,
                        series=dict(quadrants=q, movement=mov, counter=cnt))
    out["F3_persistence_under_load"] = (out["R3"]["persistence"] is not None and out["R1"]["persistence"] is not None
                                        and out["R3"]["persistence"] > out["R1"]["persistence"])
    return out


def main():
    outdir = sys.argv[1]
    smoke = "--smoke" in sys.argv
    os.makedirs(outdir, exist_ok=True)
    P = dict(PLAN)
    if smoke:
        P.update(D_end=0.9, dD=0.01)
    results = {}
    for key, spec in RUNS.items():
        results[key] = run(spec, P, smoke)
        print(key, "deposits", len(results[key]["deposits"]), "exits", results[key]["exits"], flush=True)
    ev = evaluate(results, P)
    with open(os.path.join(outdir, "results.json"), "w") as f:
        json.dump(dict(plan=P, runs={k: {kk: vv for kk, vv in v.items() if kk != "deposits"} for k, v in results.items()},
                       evaluation=ev), f, indent=1)
    with open(os.path.join(outdir, "deposits.json"), "w") as f:
        json.dump({k: v["deposits"] for k, v in results.items()}, f)
    for key in ("R0", "R1", "R2", "R3"):
        e = ev[key]
        print(key, "peaks", e["quadrant_peak_bin"], "mov", e["movement_peak_bin"], "counter", e["counter_peak_bin"],
              "F1", e["F1_loop_order"], "F2", e["F2_counter_after"], "p", e["persistence"])
    print("F3", ev["F3_persistence_under_load"])


if __name__ == "__main__":
    main()
