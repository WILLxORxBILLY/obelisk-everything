# SPDX-License-Identifier: MIT
"""Round 6 check: Perplexity's floor counterexample to the reach-monotonicity claim as posed.

(1) Verify its numbers.  (2) Show the floor is the only obstruction: for cells nearer than the rim
(s_p < sqrt 2) no direction with tilt > 45° reaches the floor inside H(p), and for cells farther
than the rim V(p) = Sec(p), whose heredity is Lean-proved; so heredity of V is untouched.
(3) At the counterexample's p, confirm directly that q in V(p) => Sec(q) ⊆ V(p) by sampling.
Run: python3 records/runs/20261022-pplx-triage/check_round_6.py
"""
import math
import os
import random
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.abspath(os.path.join(HERE, "..", "..", "..", "package", "src"))
pkg = types.ModuleType("obelisk")
pkg.__path__ = [os.path.join(SRC, "obelisk")]
sys.modules["obelisk"] = pkg
sys.path.insert(0, SRC)
from obelisk.geometry import Place  # noqa: E402
from obelisk.polar import _ray, in_fan_of, in_sector_of  # noqa: E402

SQRT2 = math.sqrt(2)

# (1) numbers
p = (2.0, 0.0, 0.5)
R = math.sqrt(17) / 2
d2 = tuple(c / math.sqrt(17) for c in (4, 0, -1))
d = tuple(c / math.sqrt(13) for c in (3, 0, -2))
c = (0, 0, -1)
comb = tuple(3 * math.sqrt(17) / (4 * math.sqrt(13)) * d2[i] + 5 / (4 * math.sqrt(13)) * c[i] for i in range(3))
b = (1.5, 0.0, 0.0)
bA = tuple(b[i] - (0, 0, 1)[i] for i in range(3))
pA = (2.0, 0.0, -0.5)
comb_b = tuple(0.75 * pA[i] + 5 / 8 * c[i] for i in range(3))
print("(1) |p-A| =", round(math.dist(p, (0, 0, 1)), 6), "= sqrt17/2 =", round(R, 6))
print("    d as combination of d2 and c:", tuple(round(x, 9) for x in comb), "vs d", tuple(round(x, 9) for x in d))
print("    b - A =", bA, "= 3/4 (p-A) + 5/8 c =", comb_b, "; |b-A| =", round(math.hypot(*bA), 6), "= sqrt13/2 =", round(math.sqrt(13) / 2, 6))
print("    floor distance along d = 1/|d_z| =", round(1 / abs(d[2]), 6), "; reach(d2) = |p-A| =", round(R, 6),
      "-> reach(d) < reach(d2): counterexample to the claim AS POSED is correct")
print("    note s_p = %.3f > sqrt2: here V(p) = Sec(p) (K ⊆ Sec(p)); heredity is Sec_hereditary (Lean)" % R)

# (2) floor never binds for s_p < sqrt2
print("(2) for s_p < sqrt2: H(p) ⊆ ball(sqrt2) about A; a ray at tilt t > 45° meets the floor at distance 1/cos t > sqrt2.")
print("    so reach(d) <= sqrt2 < floor distance for every direction outside the cone: the floor never clips H(p).")
print("    hence the claim's failure needs s_p >= sqrt2, where V = Sec and heredity is already proved.")

# (3) direct heredity sampling at the counterexample's p: q in Sec(p), y in Sec(q) => y in Sec(p)
rng = random.Random(6)
pl = Place(*p)
sp = _ray(pl).s
viol = 0
tested = 0
while tested < 3000:
    # random q in Sec(p) outside K
    t = rng.uniform(math.pi / 4, math.atan(4))
    psi = rng.uniform(-1.2, 1.2)
    rho = sp * rng.random() ** (1 / 3)
    q = (rho * math.sin(t) * math.cos(psi), rho * math.sin(t) * math.sin(psi), 1 - rho * math.cos(t))
    if not (0 < q[2] < 1) or not in_sector_of(Place(*q), pl):
        continue
    ql = Place(*q)
    sq = _ray(ql).s
    # random y in Sec(q)
    t2 = rng.uniform(math.pi / 4, t)
    psi2 = psi + rng.uniform(-1.2, 1.2)
    rho2 = sq * rng.random() ** (1 / 3)
    y = (rho2 * math.sin(t2) * math.cos(psi2), rho2 * math.sin(t2) * math.sin(psi2), 1 - rho2 * math.cos(t2))
    if not (0 <= y[2] <= 1) or not in_sector_of(Place(*y), ql):
        continue
    tested += 1
    if not in_sector_of(Place(*y), pl):
        viol += 1
print(f"(3) at p = {p}: {viol} of {tested} sampled (q in Sec(p), y in Sec(q)) pairs have y outside Sec(p) = V(p)")
