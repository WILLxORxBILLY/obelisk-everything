"""starscream probe, tracker #80: Lean's reach-in-sweep against the package's in_sweep_of.
Random cells and points; every reach point (0 <= h_q, |q-p|_xy <= h_p - h_q) must be in the
package sweep; count how many sweep points are not reach points (strictness)."""
import math, random
from obelisk.geometry import Place
from obelisk.regions import in_sweep_of
random.seed(80)
viol = 0; reach_n = 0; extra = 0; sweep_n = 0
for _ in range(20000):
    r = random.uniform(0, 3); a = random.uniform(0, 2*math.pi); h = random.uniform(0, 0.999)
    p = Place(r*math.cos(a), r*math.sin(a), h)
    qx = p.x + random.uniform(-1.5, 1.5); qy = p.y + random.uniform(-1.5, 1.5); qh = random.uniform(0, 1)
    q = Place(qx, qy, qh)
    in_reach = math.hypot(qx-p.x, qy-p.y) <= p.height - qh
    in_cone = math.hypot(qx, qy) <= 1 - qh
    s = in_sweep_of(q, p)
    if in_reach:
        reach_n += 1
        if not s: viol += 1
    if s:
        sweep_n += 1
        if not (in_reach or in_cone): extra += 1
print(f"reach points {reach_n}, reach-not-in-sweep {viol}; sweep points {sweep_n}, sweep-not-in-reach-or-cone {extra}")
# the record's worked example
p = Place(2, 0, 0.5)
for q in [Place(1, 0, 0.75), Place(1, 0, 0.7)]:
    print(q.x, q.height, "sweep", in_sweep_of(q, p), "reach", math.hypot(q.x-2, 0) <= 0.5 - q.height, "cone", abs(q.x) <= 1-q.height)
