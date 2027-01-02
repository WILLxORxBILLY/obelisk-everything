import sys, math, types, os
root = sys.argv[1]
src = os.path.join(root, "package", "src")
pkg = types.ModuleType("obelisk"); pkg.__path__ = [os.path.join(src, "obelisk")]; sys.modules["obelisk"] = pkg
sys.path.insert(0, src)
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from obelisk import polar
import bench
assert polar.__file__.startswith(root)
dense = bench.dense_r()
below = [r for r in dense if r < polar.OMEGA_STABLE_BELOW]
# the unit test's points (test_polar.NearSurfaceSeriesSpeedupTests)
utest = [1.0 + 0.1 * k / 4000 for k in range(1, 4000)] + [1.0 + 10.0 ** (-16.0 + 15.0 * k / 300) for k in range(300)] + [polar.OMEGA_STABLE_BELOW * (1.0 - 1e-15)]
E0 = polar._E_HORNER
ref_d = [polar.tan_minus_angle(r) for r in dense]
ref_u = [polar.tan_minus_angle(r) for r in utest]
def e28(big_r):
    u = (big_r - 1.0) * (big_r + 1.0); acc = 0.0
    for k in range(40, 0, -1):
        acc = acc * u + (1.0 if k % 2 else -1.0) / (2 * k + 1)
    return math.sqrt(u) * u * acc
assert all(polar.tan_minus_angle(r) == e28(r) for r in utest)
def run(name, coeffs):
    polar._E_HORNER = tuple(coeffs)
    nd = sum(polar.tan_minus_angle(r) != a for r, a in zip(dense, ref_d))
    nu = sum(polar.tan_minus_angle(r) != e28(r) for r in utest)
    polar._E_HORNER = E0
    print(f"{name:55s} dense-grid differing {nd:7d}/{len(dense)}   unit-test points differing {nu:5d}/{len(utest)}   -> bench {'CAUGHT' if nd else 'missed'}, unit test {'CAUGHT' if nu else 'missed'}")
L = list(E0)   # index i holds k = 40 - i
idx = lambda k: 40 - k
def swap(k1, k2):
    c = L[:]; c[idx(k1)], c[idx(k2)] = c[idx(k2)], c[idx(k1)]; return c
def ulp(k):
    c = L[:]; c[idx(k)] = math.nextafter(c[idx(k)], math.inf) if hasattr(math, "nextafter") else c[idx(k)] * (1 + 2.3e-16); return c
for k in (1, 2, 3, 5, 8, 12, 16, 20, 24, 30, 40):
    run(f"one-ulp nudge of coefficient k={k}", ulp(k))
for k in (1, 5, 10, 15, 18, 20, 22, 25, 30, 39):
    run(f"swap coefficients k={k},{k+1}", swap(k, k + 1))
run("drop the last term (k=40)", L[1:])
run("drop the last five terms (k=36..40)", L[5:])
# reassociation: same coefficients, evaluate as even/odd split (Estrin-like), changes rounding
def estrin(big_r):
    u = (big_r - 1.0) * (big_r + 1.0); u2 = u * u
    ev = 0.0; od = 0.0
    for k in range(40, 0, -1):
        c = (1.0 if k % 2 else -1.0) / (2 * k + 1)
        if k % 2: od = od * u2 + c if k != 39 else c
        else: ev = ev * u2 + c if k != 40 else c
    return math.sqrt(u) * u * (od + u * ev)
orig = polar.tan_minus_angle
polar_tma = lambda r: estrin(r) if ((r - 1) * (r + 1)) < 0.21 and r < polar.OMEGA_STABLE_BELOW else orig(r)
nd = sum(polar_tma(r) != a for r, a in zip(dense, ref_d)); nu = sum(polar_tma(r) != e28(r) for r in utest)
print(f"{'even/odd split evaluation (same coefficients)':55s} dense-grid differing {nd:7d}/{len(dense)}   unit-test points differing {nu:5d}/{len(utest)}")
