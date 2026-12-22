# Agent-written (session e13cf057), 2026-11-13 UTC, tracker #200. The cheapest exact check before the brief:
# rest of ds/dt = k(1 - r(s)) I - lam s, for r = 0 up to s0, rising in a straight line to 1 at s0 + w, and 1 after.
from fractions import Fraction as F
def rest(I, k, lam, s0, w):
    if k * I <= lam * s0:
        return k * I / lam
    return k * I * (1 + s0 / w) / (lam + k * I / w)      # inside the climb
k = F(1); lam = F(1); s0 = F(35)
for w in (F(35), F(10), F(1), F(1, 10), F(1, 100)):
    T = [lam * rest(F(I), k, lam, s0, w) / k for I in (65, 100, 180)]
    for I, t in zip((65, 100, 180), T):                  # each really is a rest, strictly inside the climb
        s = k * t / lam; r = (s - s0) / w
        assert s0 < s < s0 + w and k * (1 - r) * I - lam * s == 0
    m = 65 * T[0] / (65 - T[0]); plain = 180 / (1 + 180 / m) - T[0]
    assert 0 < T[2] - T[0] < lam * w / k
    print("width", w, "| taken in at rest at 65, 100, 180:", [round(float(x), 4) for x in T],
          "| rise 65 to 180: %.4f" % float(T[2] - T[0]), "| bound lam*w/k: %s" % float(lam * w / k),
          "| as a share of the plain law's rise: %.4f" % float((T[2] - T[0]) / plain))
