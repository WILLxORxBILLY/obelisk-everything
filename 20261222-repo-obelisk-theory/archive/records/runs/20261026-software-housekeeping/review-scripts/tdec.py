import sys, os, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bench
polar, regions, flow, flow_world, lik = bench.load(sys.argv[1])
m = lik.Model(None)
starts = []
for k in range(50):
    c = flow_world._start(k, 1, (0.4, 0.85), (0.6, 1.6), (0.5, 1.0))[0]
    starts.append((c.x, c.y, c.height))
out = []
for d in ("tent", "sweep"):
    ts = []
    for _ in range(3):
        lik._MEMO.clear()
        t = time.process_time(); [lik.predict_landing(m, s, d) for s in starts]; ts.append(time.process_time() - t)
    out.append(f"{d} {min(ts):.4f}")
print(" | ".join(out))
