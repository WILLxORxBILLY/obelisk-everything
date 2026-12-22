# Agent-written (session e13cf057), 2026-11-13 UTC, tracker #183 and #195. A check prompted by the second exploratory
# session's hand-off: C-068's limits said its lopsided resting states appear "where the factor s of item 7 is above two".
# The level map of the cone with stores at an even split (C-058, C-068): a = (gain/2) B/(1+B), back = a^2/(a + loss), uptake 1.
gam = 480 / 11; lam = 120 / 7                      # the record's own constants (C-068 item 3)
def phi(B):
    a = (gam / 2) * B / (1 + B); return a * a / (a + lam)
def slope(B, h=1e-7): return (phi(B + h) - phi(B - h)) / (2 * h)
roots = []; xs = [i / 100000 for i in range(1, 2000000)]; prev = phi(xs[0]) - xs[0]
for x0, x1 in zip(xs, xs[1:]):
    f1 = phi(x1) - x1
    if prev * f1 < 0:
        lo, hi = x0, x1
        for _ in range(80):
            mid = (lo + hi) / 2
            if (phi(lo) - lo) * (phi(mid) - mid) <= 0: hi = mid
            else: lo = mid
        roots.append((lo + hi) / 2)
    prev = f1
for r in roots:
    print("level resting state B = %.6f: slope s of the level map = %.4f, s/2 = %.4f" % (r, slope(r), slope(r) / 2))
print("so at the record's constants s is below two at the middle level state (floats; bisection and a central difference)")
