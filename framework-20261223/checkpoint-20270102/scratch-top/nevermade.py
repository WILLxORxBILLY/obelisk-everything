# From one x and one y, one act at a time, every ready ordered pair equally likely (steps 132, 146).
# Meanings in GF(2)^2: x=(1,0), y=(0,1), x+y; two things are other iff their meanings differ.
# A made thing of class m comes from an ordered pair of the two other classes; each such pair is done once.
# P([y,x] never made) = E[ prod_t (1 - 1/R_t) ] along runs that do not pick it (others uniform among the rest).
import random, sys
def run(N, rng):
    n = [1, 1, 0]          # counts of classes x, y, x+y
    s = [1, 1, 0]          # start items per class
    w = 1.0; yx_open = True
    while sum(n) < N:
        made = [n[m] - s[m] for m in range(3)]
        prod = [2*n[1]*n[2] - made[0], 2*n[0]*n[2] - made[1], 2*n[0]*n[1] - made[2]]   # ready pairs making each class
        R = sum(prod)
        w *= 1 - 1/R      # (y,x) is among the ready pairs of class 2
        prod[2] -= 1      # the others, excluding (y,x)
        r = rng.random() * (R - 1)
        m = 0 if r < prod[0] else (1 if r < prod[0] + prod[1] else 2)
        n[m] += 1
    return w
rng = random.Random(int(sys.argv[3])); N = int(sys.argv[1]); K = int(sys.argv[2])
v = [run(N, rng) for _ in range(K)]
m = sum(v)/K; sd = (sum((a-m)**2 for a in v)/(K-1))**0.5/K**0.5
print(f"N={N} runs={K}: P([y,x] never made, up to N things) = {m:.4f} +- {sd:.4f}")
