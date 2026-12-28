import sys, os, types, time, math
SRC = sys.argv[1]
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(SRC, "obelisk")]; sys.modules["obelisk"] = pkg; sys.path.insert(0, SRC)
import obelisk.regions as R
from obelisk.geometry import Place
a = math.radians(float(sys.argv[2]))
cells = [Place(0.95, 0.0, 0.45), Place(1.1 * math.cos(a), 1.1 * math.sin(a), 1.14e-4)]
print("groups", R.components(cells), "essential", len(R.essential(cells, "tent")))
t = time.time(); g = R.section_gap_estimate(cells, "tent", with_error=False)[0]; print("tent sections %.17g %.2f s" % (g, time.time() - t))
