"""Section 53, window 0 for every m: the analytic part, evaluated.  The written proof (NEW-RESULTS section 53) shows,
for m >= 60, that every coefficient of the top pair R dominates the rest of A:
  lower bound  LB(n) = (1 - 4 P lam) * B(n),  B(2k) = th 2^-(k(k+1)),  B(2k+1) = th 2^-(k(k+1)) 2^-(m+1),
               th = 0.08, lam = P^3 2^(3-m), P = floor(m/2);
  upper bound  UB(n) = sum_{g=2..n} 2^(-g(2m-g+3)/2) * 26 * 2^(-(n-g)^2/4 - (n-g)/2).
This script evaluates both sides (in log2, no simplification) for every m in [60, 400] and m = 500, 700, 1000 and every n in [0, m], and
checks the two numerical constants th and 26 from their definitions.  Usage: f18_window0_bounds.py"""
import math
# constants
euler = 1.0
for i in range(1, 200): euler *= (1 - 2.0**-i)
th_true = euler**2 * (1 - 2.0**(1 - 60))**30            # worst case m = 60
s_int = sum(2.0**-(t * t) for t in range(-40, 41)); s_half = sum(2.0**-((t + 0.5)**2) for t in range(-40, 40))
c26 = (1 / euler)**2 * max(s_int, s_half)
print(f"prod(1-2^-i) = {euler:.6f}; theta at m=60 = {th_true:.5f} (>= 0.08: {th_true >= 0.08}); "
      f"series constant = {c26:.3f} (<= 26: {c26 <= 26})")
def lse(xs):
    if not xs: return -math.inf
    mx = max(xs); return mx + math.log2(sum(2.0**(x - mx) for x in xs))
worst = -math.inf; where = None
for m in list(range(60, 401)) + [500, 700, 1000]:
    P = m // 2; lam = P**3 * 2.0**(3 - m)
    for n in range(0, m + 1):
        k = n // 2
        lb = math.log2(1 - 4 * P * lam) + math.log2(0.08) - k * (k + 1) - (m + 1 if n % 2 else 0)
        ub = lse([-(g * (2 * m - g + 3)) / 2 + math.log2(26) - (n - g)**2 / 4 - (n - g) / 2 for g in range(2, n + 1)])
        if ub - lb > worst: worst, where = ub - lb, (m, n)
print(f"max over the m tested and 0 <= n <= m of log2(UB/LB) = {worst:.2f} at (m, n) = {where}; "
      f"domination holds: {worst < 0}")
