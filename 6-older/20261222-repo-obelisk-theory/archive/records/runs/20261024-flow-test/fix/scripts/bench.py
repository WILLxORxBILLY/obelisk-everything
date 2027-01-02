import sys, os, types, time, math
SRC = sys.argv[1]
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(SRC, "obelisk")]; sys.modules["obelisk"] = pkg; sys.path.insert(0, SRC)
import obelisk.flow as F, obelisk.regions as R
a = math.radians(60)
for d in ("tent", "sweep"):
    cells = [F.FlowCell("a", 2.0, 0.0, 0.6), F.FlowCell("b", 2 * math.cos(a), 2 * math.sin(a), 0.6)]
    s = F.FlowSetting(drawing=d, max_step=0.01)
    t = time.process_time()
    for _ in range(3): g = F.gradient(cells, s)
    print(d, "3 gradients %.2f s cpu" % (time.process_time() - t), g[0])
    pl = [R.Place(1.2, 0, 0.5), R.Place(1.0, 0.5, 0.7), R.Place(0.6, 1.0, 0.3)] if hasattr(R, "Place") else None
