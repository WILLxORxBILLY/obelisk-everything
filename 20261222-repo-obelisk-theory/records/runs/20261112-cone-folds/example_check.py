# tracker #183. Agent-written (alpha-trion, session e13cf057, 2026-11-12).
# Exact check, independent of Lean, of the example in ConeFolds.lean: the flat-slice cone with stores at an even
# split, n = 4 cells, scale sc = 1/4, family patch with uptake 1 and loss 120/7 (store rests at I/(I + loss),
# sends back store * I), answer 480/11 * b/(1 + b). The full place system is built directly (places (i, j), j <= i,
# area 1 off the diagonal and 1/2 on it, half of each sending to each of the two cells), not through the surface equation.
from fractions import Fraction as F
import math
n, sc, lam, gam = 4, F(1, 4), F(120, 7), F(480, 11)
ans = lambda b: gam * b / (1 + b)
for c in range(n):
    B = [F(1, 14) if k == c else F(1, 35) for k in range(n)]
    places = [(i, j) for i in range(n) for j in range(i + 1)]
    e = {z: ans((B[z[0]] + B[z[1]]) / 2) for z in places}
    arr = [F(0)] * n
    for (i, j) in places:
        area = F(1) if j < i else F(1, 2)
        arr[i] += sc * area * F(1, 2) * e[(i, j)]
        arr[j] += sc * area * F(1, 2) * e[(i, j)]
    back = [a / (a + lam) * a for a in arr]
    ret = {(i, j): (F(1, 2) * back[i] + F(1, 2) * back[j]) / (sc * n) for (i, j) in places}
    e2 = {z: ans(ret[z]) for z in places}
    print(f"high patch at cell {c}: arrivals {[str(a) for a in arr]}, patch numbers {[str(b / (sc * n)) for b in back]}, "
          f"fixed point of the send map exactly: {e2 == e}, level: {len(set(e.values())) == 1}, sendings {sorted(set(str(v) for v in e.values()))}")
gp = float(gam) / 2; q = math.sqrt((gp - 1) ** 2 - 4 * float(lam))
em, eu = ((gp - 1) - q) / 2, ((gp - 1) + q) / 2
print(f"fold gain 2 + 4 sqrt(loss) = {2 + 4 * math.sqrt(float(lam)):.4f} < gain {float(gam):.4f}")
print(f"family (1, 120/7, 240/11): e_mid {em:.6f}, e_up {eu:.6f}; level sendings 2 e_mid {2 * em:.6f}, 2 e_up {2 * eu:.6f}")
print(f"patch numbers of the level states: mid {em * em / (em + float(lam)):.6f}, up {eu * eu / (eu + float(lam)):.6f}; example low {1 / 35:.6f}, high {1 / 14:.6f}")
