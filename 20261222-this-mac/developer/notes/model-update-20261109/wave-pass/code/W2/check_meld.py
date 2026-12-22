"""W2 check 8: the 'mind meld' as diffusive (gap-junction) coupling; when a cluster becomes one unit.
Agent-written 2026-11-09. Standard library only. Run: python3 -E -s -B check_meld.py

Cells: chaotic logistic maps f(x) = 4x(1-x) (Lyapunov exponent ln 2 per moment) on a ring of N,
coupled diffusively, one moment per step:
    x_i' = f(x_i) + (eps/2) [ f(x_{i+1}) - 2 f(x_i) + f(x_{i-1}) ].
Master stability (Pecora & Carroll 1998), for maps: a transverse mode k is multiplied each moment
by f'(x)(1 - eps*mu_k), mu_k = 1 - cos(2 pi k / N), while the common mode is multiplied by f'(x).
So the synchronous state is stable iff ln 2 + ln|1 - eps mu_k| < 0 for all k != 0,
i.e. 1/2 < eps mu_k < 3/2 for all k != 0, which needs mu_max/mu_min < 3 (an eigenratio test,
Barahona & Pecora 2002 eq. 1).
"""
import math, random

def mus(N):
    return [1 - math.cos(2 * math.pi * k / N) for k in range(1, N)]

print("1. Largest ring that can meld into one unit (eigenratio mu_max/mu_min < 3):")
for N in range(3, 10):
    m = mus(N); ratio = max(m) / min(m)
    window = (0.5 / min(m), 1.5 / max(m))
    print(f"   N={N}: eigenratio {ratio:.3f}  sync window for eps: {window[0]:.4f} < eps < {window[1]:.4f}"
          f"  -> {'possible' if window[0] < window[1] else 'impossible'}")
beta = 37.85
nmax = max(n for n in range(3, 200) if 4 / (2 * (1 - math.cos(2 * math.pi / n))) < beta)
print(f"   (x-coupled Rossler, beta = 37.85 from Barahona & Pecora 2002: nearest-neighbour ring melds up to n = {nmax})")

f = lambda x: 4 * x * (1 - x)
def step(x, eps):
    fx = [f(v) for v in x]; N = len(x)
    return [fx[i] + (eps / 2) * (fx[(i + 1) % N] - 2 * fx[i] + fx[i - 1]) for i in range(N)]
def spread(x):
    return max(x) - min(x)

rng = random.Random(7)
print("2. Simulation from a 1e-3 scatter round a common state, 400 moments:")
for N, eps in ((5, 0.78), (6, 0.70), (6, 0.80), (4, 0.6)):
    x0 = rng.random()
    x = [x0 + 1e-3 * (rng.random() - 0.5) for _ in range(N)]
    for t in range(400):
        x = step(x, eps)
    print(f"   N={N}, eps={eps}: spread after 400 moments = {spread(x):.2e}")

print("3. Ownership wiped: in a melded ring of 5 (eps=0.78), nudge cell 1 or cell 3 by 1e-12.")
N, eps = 5, 0.78
x = [0.3] * N
for t in range(50):
    x = step(x, eps)
base = list(x)
runs = {}
for who in (None, 1, 3):
    y = list(base)
    if who is not None:
        y[who] += 1e-12
    traj = [y]
    for t in range(30):
        y = step(y, eps); traj.append(y)
    runs[who] = traj
for t in (0, 5, 10, 20, 30):
    d_event = max(abs(a - b) for a, b in zip(runs[1][t], runs[None][t]))
    d_who = max(abs(a - b) for a, b in zip(runs[1][t], runs[3][t]))
    print(f"   moment {t:2}: |nudged - unnudged| = {d_event:.2e}   |nudged at 1 - nudged at 3| = {d_who:.2e}"
          f"   ratio {d_who / d_event if d_event else float('nan'):.2e}")
m = mus(N)
print(f"   predicted ratio per moment: max_k |1 - eps mu_k| = {max(abs(1 - eps * v) for v in m):.3f}")
