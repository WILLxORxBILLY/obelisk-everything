# Written by the framework session, Dec 30, 2026. Checks a number of the Lincoln session (Now.lean, round 20):
# from one x and one y, one act at a time, every ready ordered pair equally likely (steps 132, 146),
# the chance that [y, x] is never made.
# Meanings in GF(2)^2: x, y, x + y; two things are other iff their meanings differ. A made thing of a class
# comes from an ordered pair of the two other classes, each such pair done once. The chance is
# E[ prod_t (1 - 1/R_t) ] along runs that do not pick [y, x] (the others uniform among the rest of the ready pairs).
import random
def run(N, rng):
    n = [1, 1, 0]; s = [1, 1, 0]; w = 1.0
    while sum(n) < N:
        made = [n[m] - s[m] for m in range(3)]
        prod = [2*n[1]*n[2] - made[0], 2*n[0]*n[2] - made[1], 2*n[0]*n[1] - made[2]]
        R = sum(prod); w *= 1 - 1/R; prod[2] -= 1
        r = rng.random() * (R - 1)
        n[0 if r < prod[0] else (1 if r < prod[0] + prod[1] else 2)] += 1
    return w
rng = random.Random(1); N, K = 2000, 2000
v = [run(N, rng) for _ in range(K)]; m = sum(v)/K
print(f"up to {N} things, {K} runs: P([y,x] never made) = {m:.4f}")
