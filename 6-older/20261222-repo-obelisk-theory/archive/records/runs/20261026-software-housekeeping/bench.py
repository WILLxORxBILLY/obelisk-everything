# SPDX-License-Identifier: MIT
"""tracker #34: values and timings of the near-surface series (polar.tan_minus_angle,
polar.tent_solid_angle, below R = 1.1) before and after the change, on the frozen grids.

Usage (the protocols' interpreter, /usr/bin/python3 3.9.6, standard library only):
  python3 bench.py values ROOT OUT.json   # every value, as float.hex, for one checkout
  python3 bench.py time   ROOT OUT.json   # micro timings and end-to-end CPU, one checkout
  python3 bench.py profile ROOT           # cProfile, ident generating and decision sides (tent, D seeds 0-49)
  python3 bench.py compare BEFORE.json AFTER.json
ROOT is a tree holding package/src, records/runs/20261023-flow-tent-default/_load.py and
records/runs/20261024-ident-protocol/lik.py (the worktree, or a `git archive HEAD` copy of it).
The package is loaded without its __init__, as _load.py does; `obelisk.polar.__file__` is printed.

Frozen grids used (nothing here is a protocol run; no criterion or decision is computed):
  flow protocol v4 C7: heights 0.15, 0.25, ..., 0.95 x departures 0.1, 0.3, 0.6, 1.0, 1.5, 2.5,
    one_cell_landing at the default setting (max_step 0.005), tent, sweep, sector;
  ident protocol v4 D stratum: seeds 0-199, generate_flow_world(seed, n_cells=1, n_records=6,
    interval=0.25, setting=FlowSetting(drawing=X)), plus the landing record run(max_time=50,
    max_steps=200000) from record 0; tent and sweep (sector: seeds 0-19, its quadrature dominates);
  ident protocol v4 G stratum: heights 0.1, 0.3, 0.5, 0.7, 0.9 x departures 0.05, 0.2, 0.5, 1.0,
    2.0, the same world and landing record, all three drawings;
  ident decision side: lik.predict_landing and lik.predict_end(dt = 0.25) with exact gradients
    (lik.Model(None)) on the D starts, tent and sweep.
"""
import hashlib
import json
import math
import os
import sys
import time
import types


def load(root):
    src = os.path.join(root, "package", "src")
    if "obelisk" not in sys.modules:
        pkg = types.ModuleType("obelisk")
        pkg.__path__ = [os.path.join(src, "obelisk")]
        sys.modules["obelisk"] = pkg
        sys.path.insert(0, src)
    sys.path.insert(0, os.path.join(root, "records", "runs", "20261024-ident-protocol"))
    from obelisk import polar, regions, flow
    from obelisk.worlds import flow_world
    import lik
    for mod in (polar, regions, flow, flow_world, lik):
        assert os.path.abspath(mod.__file__).startswith(os.path.abspath(root)), mod.__file__
    print("obelisk.polar from", polar.__file__, "| python", sys.version.split()[0], flush=True)
    return polar, regions, flow, flow_world, lik


HEIGHTS_C7 = [round(0.15 + 0.1 * k, 2) for k in range(9)]
DEPS_C7 = [0.1, 0.3, 0.6, 1.0, 1.5, 2.5]
G_GRID = [(1.0 - h + d, h) for h in (0.1, 0.3, 0.5, 0.7, 0.9) for d in (0.05, 0.2, 0.5, 1.0, 2.0)]
DRAWINGS = ("tent", "sector", "sweep")


def dense_r():
    """(1.0, 1.2]: 200 000 even steps, 2 001 log-spaced points 1 + 10^x (x in [-16, log10 0.2]),
    and the 64 doubles on either side of OMEGA_STABLE_BELOW = 1.1."""
    out = [1.0 + 0.2 * k / 200000 for k in range(1, 200001)]
    lo, hi = -16.0, math.log10(0.2)
    out += [1.0 + 10.0 ** (lo + (hi - lo) * k / 2000) for k in range(2001)]
    x = 1.1
    for _ in range(64):
        x = math.nextafter(x, 0.0) if hasattr(math, "nextafter") else x - 2.220446049250313e-16
        out.append(x)
    x = 1.1
    out.append(x)
    for _ in range(64):
        x = math.nextafter(x, 2.0) if hasattr(math, "nextafter") else x + 2.220446049250313e-16
        out.append(x)
    return [r for r in out if 1.0 < r <= 1.2]


CHECK_R = [1.0 + e for e in (4.4e-16, 1e-14, 1e-12, 1e-10, 1e-8, 1e-6)] + [1.1 * (1.0 - 1e-12), 1.1, 1.5, 2.0, 5.0, 40.0]


def H(v):
    return float(v).hex()


def digest(obj):
    return hashlib.sha256(json.dumps(obj).encode()).hexdigest()


def world_numbers(world):
    """Every number of a world's records and trajectory (the law_status string is left out on purpose:
    it is the other change of tracker #34)."""
    confs = [[(c.label, H(c.height), H(c.azimuth), H(c.departure)) for c in conf.cells()] for conf in world.configurations]
    traj = {k: [[H(v) for v in row] for row in rows] for k, rows in world.trajectory.items()}
    return {"configurations": confs, "trajectory": traj}


def values(root, out_path):
    polar, regions, flow, flow_world, lik = load(root)
    t0 = time.process_time()
    rs = dense_r()
    res = {"n_dense": len(rs)}
    res["tan_minus_angle"] = [H(polar.tan_minus_angle(r)) for r in rs]
    res["tent_solid_angle"] = [H(polar.tent_solid_angle(r)) for r in rs]
    gaps = {}
    for h in (0.0, 0.3, 0.5, 0.9):
        t = 1.0 - h
        for d in DRAWINGS:
            pts = rs if d != "sector" or t * math.sqrt(1.2 ** 2 + 1.0) <= math.sqrt(2.0) else rs[::200]
            gaps[f"{d}@h={h}"] = [H(regions.gap_one_cell(r * t, h, d)) for r in pts]
    res["gap_one_cell"] = gaps
    chk = {}
    for r in CHECK_R:
        chk[repr(r)] = {"E": H(polar.tan_minus_angle(r)), "Omega": H(polar.tent_solid_angle(r))}
    chk["self_check"] = [{k: (H(v) if isinstance(v, float) else v) for k, v in row.items()} for row in polar.self_check()]
    res["check_points"] = chk
    # flow protocol v4 C7 grid, one_cell_landing, all three drawings
    c7 = {}
    for d in DRAWINGS:
        for h in HEIGHTS_C7:
            for dep in DEPS_C7:
                out = flow.one_cell_landing(1.0 - h + dep, h, flow.FlowSetting(drawing=d))
                c7[f"{d}|{h}|{dep}"] = {k: (H(v) if isinstance(v, float) else v) for k, v in out.items()}
    res["C7"] = c7
    # ident D and G strata: generating side (world + landing record), and decision side
    ident = {}
    for d in DRAWINGS:
        seeds = range(200) if d != "sector" else range(20)
        for label, starts in (("D", [("seed", k) for k in seeds]), ("G", [("grid", g) for g in range(25)])):
            for kind, k in starts:
                if kind == "seed":
                    w = flow_world.generate_flow_world(seed=k, n_cells=1, n_records=6, interval=0.25,
                                                       setting=flow.FlowSetting(drawing=d))
                else:
                    r, h = G_GRID[k]
                    w = flow_world.generate_flow_world(
                        seed=k, n_cells=1, n_records=6, interval=0.25, setting=flow.FlowSetting(drawing=d),
                        start=flow_world.Configuration([flow.FlowCell("c1", r, 0.0, h).to_cell()]))
                c = w.configurations[0].cells()[0]
                x0, y0 = (1.0 - c.height + c.departure) * math.cos(c.azimuth), (1.0 - c.height + c.departure) * math.sin(c.azimuth)
                land = flow.run([flow.FlowCell("x", x0, y0, c.height)], flow.FlowSetting(drawing=d),
                                max_time=50.0, max_steps=200000)
                item = world_numbers(w)
                item["landing"] = [[H(v) for v in land.trajectory["x"][-1]], land.status]
                if d != "sector" and label == "D":
                    m = lik.Model(None)
                    start = (x0, y0, c.height)
                    pl, st = lik.predict_landing(m, start, d)
                    item["lik_landing"] = [[H(v) for v in pl], st]
                    item["lik_end"] = [H(v) for v in lik.predict_end(m, start, d, 0.25)]
                ident[f"{label}|{d}|{k}"] = digest(item), item["landing"]
    res["ident"] = ident
    res["cpu_s"] = time.process_time() - t0
    with open(out_path, "w") as f:
        json.dump(res, f)
    print(f"values written to {out_path} in {res['cpu_s']:.1f} s CPU", flush=True)


def per_call(fn, args, reps=5):
    best = math.inf
    for _ in range(reps):
        t = time.perf_counter()
        for a in args:
            fn(*a)
        best = min(best, time.perf_counter() - t)
    return best / len(args) * 1e6


def timings(root, out_path):
    polar, regions, flow, flow_world, lik = load(root)
    below = [(1.0 + 0.1 * (k + 0.5) / 20000,) for k in range(20000)]
    above = [(1.1 + 1.9 * (k + 0.5) / 20000,) for k in range(20000)]
    res = {"micro_us": {}}
    for name, fn in (("tan_minus_angle", polar.tan_minus_angle), ("tent_solid_angle", polar.tent_solid_angle)):
        res["micro_us"][name] = {"R<1.1": per_call(fn, below), "R>=1.1": per_call(fn, above)}
    h = 0.5
    for d in DRAWINGS:   # h = 0.5: s <= sqrt(2) for R <= 2.65; the R >= 1.1 band runs to R = 3.0, so its sector
        # figure includes quadrature points (R > 2.65) and is not a closed-form timing (comment corrected after the run)
        res["micro_us"][f"gap_one_cell {d}"] = {
            "R<1.1": per_call(regions.gap_one_cell, [(a[0] * 0.5, h, d) for a in below]),
            "R>=1.1": per_call(regions.gap_one_cell, [(a[0] * 0.5, h, d) for a in above])}
    e2e = {}

    def cpu(fn):
        t = time.process_time()
        fn()
        return time.process_time() - t

    for d in ("tent", "sweep"):
        e2e[f"C7 one_cell_landing, 54 starts, {d}"] = cpu(lambda: [
            flow.one_cell_landing(1.0 - hh + dep, hh, flow.FlowSetting(drawing=d)) for hh in HEIGHTS_C7 for dep in DEPS_C7])
        e2e[f"ident D generating side, seeds 0-49 (world + landing record), {d}"] = cpu(lambda: [
            _gen_and_land(flow, flow_world, k, d) for k in range(50)])
        m = lik.Model(None)
        starts = []
        for k in range(50):
            c = flow_world._start(k, 1, (0.4, 0.85), (0.6, 1.6), (0.5, 1.0))[0]
            starts.append((c.x, c.y, c.height))
        e2e[f"ident decision side, lik.predict_landing, D seeds 0-49, {d}"] = cpu(lambda: [
            lik.predict_landing(m, s, d) for s in starts])
    e2e["C7 one_cell_landing, 54 starts, sector"] = cpu(lambda: [
        flow.one_cell_landing(1.0 - hh + dep, hh, flow.FlowSetting(drawing="sector")) for hh in HEIGHTS_C7 for dep in DEPS_C7])
    res["end_to_end_cpu_s"] = e2e
    with open(out_path, "w") as f:
        json.dump(res, f, indent=1)
    print(json.dumps(res, indent=1), flush=True)


def _gen_and_land(flow, flow_world, k, d):
    w = flow_world.generate_flow_world(seed=k, n_cells=1, n_records=6, interval=0.25, setting=flow.FlowSetting(drawing=d))
    c = w.configurations[0].cells()[0]
    r0 = 1.0 - c.height + c.departure
    flow.run([flow.FlowCell("x", r0 * math.cos(c.azimuth), r0 * math.sin(c.azimuth), c.height)],
             flow.FlowSetting(drawing=d), max_time=50.0, max_steps=200000)


def profile(root):
    import cProfile
    import pstats
    polar, regions, flow, flow_world, lik = load(root)
    pr = cProfile.Profile()
    pr.enable()
    for k in range(50):
        _gen_and_land(flow, flow_world, k, "tent")
    pr.disable()
    print("== generating side: generate_flow_world + landing record, D seeds 0-49, tent")
    pstats.Stats(pr).strip_dirs().sort_stats("tottime").print_stats(8)
    m = lik.Model(None)
    starts = []
    for k in range(50):
        c = flow_world._start(k, 1, (0.4, 0.85), (0.6, 1.6), (0.5, 1.0))[0]
        starts.append((c.x, c.y, c.height))
    pr = cProfile.Profile()
    pr.enable()
    for s in starts:
        lik.predict_landing(m, s, "tent")
    pr.disable()
    print("== decision side: lik.predict_landing (exact gradients), D seeds 0-49, tent")
    pstats.Stats(pr).strip_dirs().sort_stats("tottime").print_stats(8)


def compare(before_path, after_path):
    with open(before_path) as f:
        a = json.load(f)
    with open(after_path) as f:
        b = json.load(f)

    def walk(x, y, path, out):
        if isinstance(x, dict):
            assert set(x) == set(y), path
            for k in x:
                walk(x[k], y[k], f"{path}/{k}", out)
        elif isinstance(x, list):
            assert len(x) == len(y), path
            for i, (u, v) in enumerate(zip(x, y)):
                walk(u, v, f"{path}[{i}]", out)
        else:
            out["n"] += 1
            if x != y:
                out["diff"].append(path)
                try:
                    out["max_abs"] = max(out["max_abs"], abs(float.fromhex(x) - float.fromhex(y)))
                except (TypeError, ValueError):
                    pass

    print("section                      values compared   differing   max |difference|")
    total = {"n": 0, "diff": [], "max_abs": 0.0}
    for key in ("tan_minus_angle", "tent_solid_angle", "gap_one_cell", "check_points", "C7", "ident"):
        out = {"n": 0, "diff": [], "max_abs": 0.0}
        walk(a[key], b[key], key, out)
        print(f"{key:28s} {out['n']:15d} {len(out['diff']):11d}   {out['max_abs']:.3g}")
        total["n"] += out["n"]
        total["diff"] += out["diff"]
        total["max_abs"] = max(total["max_abs"], out["max_abs"])
    print(f"{'all':28s} {total['n']:15d} {len(total['diff']):11d}   {total['max_abs']:.3g}")
    print(f"dense R points in (1.0, 1.2]: {a['n_dense']}")
    for p in total["diff"][:20]:
        print("  differs:", p)
    print("bit-identical" if not total["diff"] else "NOT bit-identical")


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "values":
        values(sys.argv[2], sys.argv[3])
    elif mode == "time":
        timings(sys.argv[2], sys.argv[3])
    elif mode == "profile":
        profile(sys.argv[2])
    elif mode == "compare":
        compare(sys.argv[2], sys.argv[3])
    else:
        raise SystemExit(__doc__)
