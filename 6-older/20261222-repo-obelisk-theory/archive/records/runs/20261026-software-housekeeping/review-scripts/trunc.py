import sys, math, types, os
root = sys.argv[1]; src = os.path.join(root, "package", "src")
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(src, "obelisk")]; sys.modules["obelisk"] = pkg
sys.path.insert(0, src); sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from obelisk import polar
import bench
dense = [r for r in bench.dense_r() if r < polar.OMEGA_STABLE_BELOW]
C = polar._E_HORNER
for thresh in (2.0**-60, 2.0**-70, 2.0**-80):
    diff = 0; saved = 0
    for r in dense:
        u = (r - 1.0) * (r + 1.0)
        n = 40
        while n > 1 and u ** (n - 1) >= thresh: pass; break
        # smallest n with u**n < thresh
        n = 1
        while n < 40 and u ** n >= thresh: n += 1
        acc = 0.0
        for c in C[40 - n:]:
            acc = acc * u + c
        v = math.sqrt(u) * u * acc
        saved += 40 - n
        diff += v != polar.tan_minus_angle(r)
    print(f"truncate where u^n < {thresh:.1e}: differing {diff}/{len(dense)}, mean terms dropped {saved/len(dense):.1f}")
