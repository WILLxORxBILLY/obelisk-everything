import os, sys, types, time, math, dataclasses
SRC = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/blissful-wing-0015ba/package/src"
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(SRC, "obelisk")]; sys.modules["obelisk"] = pkg; sys.path.insert(0, SRC)
import obelisk.flow as F, obelisk.regions as R
from obelisk.worlds import flow_world as W, reading as RD
from obelisk import normalize as N
print("FlowSetting fields:", [f.name for f in dataclasses.fields(F.FlowSetting)])
print("defaults:", F.FlowSetting())
print("SPEED_LAWS", F.SPEED_LAWS, "ACTIVATION_MODES", F.ACTIVATION_MODES, "H_MAX", F.H_MAX, "LAND_TOL", F.LAND_TOL)
print("regions Z_SUB/Z_ORDER/PROBES", R.Z_SUB, R.Z_ORDER, R.PROBES, "DRAWINGS", R.DRAWINGS, "DEFAULT", R.DEFAULT_DRAWING)
print("ADMISSIBLE", list(N.ADMISSIBLE))
import inspect
print("generate_flow_world", inspect.signature(W.generate_flow_world))
print("window_split", inspect.signature(R.window_split))
print("run", inspect.signature(F.run))
for seed in range(101, 111):
    cells = W._start(seed, 3, (0.4, 0.85), (0.6, 1.6), (0.5, 1.0))
    places = [c.place() for c in cells]
    comp = R.components(places)
    desc = "; ".join(f"{c.label} h {c.height:.3f} r {c.r:.3f} d {c.departure:.3f} az {math.degrees(math.atan2(c.y,c.x)):.0f} hw {math.degrees(R.wedge_half_width(c.place())):.0f}" for c in cells)
    print(seed, "groups", comp, "|", desc)
cells = W._start(101, 3, (0.4, 0.85), (0.6, 1.6), (0.5, 1.0))
pl = [c.place() for c in cells]
for d in R.DRAWINGS:
    s = F.FlowSetting(drawing=d, max_step=0.01)
    t = time.time(); g = F.drawn_gap(pl, s); t1 = time.time() - t
    t = time.time(); gr = F.gradient(cells, s); t2 = time.time() - t
    print(f"{d}: gap {g:.5f} ({t1:.2f} s); gradient ({t2:.2f} s) {[tuple(round(v,4) for v in x) for x in gr]}")
# activation not in the law
s = F.FlowSetting(max_step=0.01)
ones = [dataclasses.replace(c, activation=1.0) for c in cells]
print("velocity equal with activations ignored:", F.velocity(cells, s) == F.velocity(ones, s))
t = time.time(); ws = R.window_split(pl, pl, "tent", n_tilt=10, n_az=10); print(f"window_split 10x10 tent 3 cells identical configs: gained {ws.gained} lost {ws.lost} ({time.time()-t:.1f} s)")
t = time.time(); print("interior share", RD.interior_share_estimate(pl), f"({time.time()-t:.1f} s)")
