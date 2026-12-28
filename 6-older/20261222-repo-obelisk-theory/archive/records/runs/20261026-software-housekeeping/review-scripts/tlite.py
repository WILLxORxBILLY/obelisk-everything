import sys, os, time, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bench
root = sys.argv[1]
polar, regions, flow, flow_world, lik = bench.load(root)
below = [(1.0 + 0.1 * (k + 0.5) / 20000,) for k in range(20000)]
above = [(1.1 + 1.9 * (k + 0.5) / 20000,) for k in range(20000)]
r = {}
r["tma <1.1"] = bench.per_call(polar.tan_minus_angle, below); r["tma >=1.1"] = bench.per_call(polar.tan_minus_angle, above)
r["omega <1.1"] = bench.per_call(polar.tent_solid_angle, below)
for d in ("tent", "sweep"):
    r[f"gap {d} <1.1"] = bench.per_call(regions.gap_one_cell, [(a[0] * 0.5, 0.5, d) for a in below])
    r[f"gap {d} >=1.1"] = bench.per_call(regions.gap_one_cell, [(a[0] * 0.5, 0.5, d) for a in above])
m = lik.Model(None)
starts = []
for k in range(50):
    c = flow_world._start(k, 1, (0.4, 0.85), (0.6, 1.6), (0.5, 1.0))[0]
    starts.append((c.x, c.y, c.height))
for d in ("tent", "sweep"):
    best = 1e9
    for _ in range(3):
        t = time.process_time(); [lik.predict_landing(m, s, d) for s in starts]; best = min(best, time.process_time() - t)
    r[f"decision {d} cpu_s"] = best
    best = 1e9
    for _ in range(3):
        t = time.process_time(); [bench._gen_and_land(flow, flow_world, k, d) for k in range(50)]; best = min(best, time.process_time() - t)
    r[f"generating {d} cpu_s"] = best
print(json.dumps({k: round(v, 4) for k, v in r.items()}))
