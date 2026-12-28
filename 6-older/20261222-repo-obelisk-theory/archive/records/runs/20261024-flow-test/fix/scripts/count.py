import sys, os, types, math
SRC = sys.argv[1]
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(SRC, "obelisk")]; sys.modules["obelisk"] = pkg; sys.path.insert(0, SRC)
import obelisk.regions as R
from obelisk.geometry import Place
a = math.radians(60)
cells = [Place(0.95, 0.0, 0.45), Place(1.1 * math.cos(a), 1.1 * math.sin(a), 1.14e-4)]
n = [0]; o = R._piece
def c(*x): n[0] += 1; return o(*x)
R._piece = c
R.section_gap_estimate(cells, "tent", with_error=False); print("pieces", n[0])
