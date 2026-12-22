import sys, json, time, collections, math
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/flow-test-run-f86d00/records/runs/20261024-flow-test")
import run_protocol as P
m = P.load_package(); R = m.R
confs = json.load(open("seed3_configs.json"))
pl = [m.Place(c["x"], c["y"], c["height"]) for c in confs[11]]
cells = R.essential(pl, "tent")
cuts = sorted({0.0, 1.0} | {p.height for p in cells if 0 < p.height < 1})
print("cuts", cuts)
nodes = R._gauss_legendre_cached(8)
worst = []
for lo, hi in zip(cuts, cuts[1:]):
    h = (hi - lo) / 6
    for k in range(6):
        mm, half = lo + (k + .5) * h, .5 * h
        for x, w in nodes:
            z = mm + half * x
            secs = R.sections_at(cells, z, "tent")
            t = time.time(); R.slice_excess(secs); dt = time.time() - t
            if dt > 0.05: worst.append((dt, z))
worst.sort(reverse=True); print(len(worst), worst[:6])
z = worst[0][1]; secs = R.sections_at(cells, z, "tent")
for s in secs: print("sec a b d phi beta", s.a, s.b, s.d, s.phi, s.beta, "cuts", s.cuts)
# where do pieces split?
o = R._piece; log = []
def piece(secs_, lo, hi, probes, depth):
    log.append((40 - depth, lo, hi)); return o(secs_, lo, hi, probes, depth)
R._piece = piece; R.slice_excess(secs); R._piece = o
deep = [x for x in log if x[0] >= 38]
print("pieces", len(log), "deep sample", deep[:3], deep[-3:])
th = deep[0][1]
for dth in (-1e-9, 0, 1e-9, 1e-7):
    print(dth, R._winner(secs, th + dth), [s.rho_branch(math.cos(th + dth), math.sin(th + dth)) for s in secs], [s.in_window(th+dth) for s in secs])
