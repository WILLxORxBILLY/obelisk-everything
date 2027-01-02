# tracker #169. Agent-written. The coordinating session's lattice appears to omit the diagonal places
# (place cells (i, j) with j < i only, weight 1). This reproduces its numbers at n = 60.
from fractions import Fraction as F
def gram(n, p):
    G = [[0.0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i):
            K = [0.0]*n; K[i] += p; K[j] += 1-p
            for k in range(n):
                if K[k]:
                    for l in range(n):
                        if K[l]: G[k][l] += K[k]*K[l]
    return [[x/n for x in r] for r in G]
def power(A, iters=3000):
    x = [1.0]*len(A)
    for _ in range(iters):
        y = [sum(a*b for a, b in zip(r, x)) for r in A]; m = max(y); x = [v/m for v in y]
    y = [sum(a*b for a, b in zip(r, x)) for r in A]
    return sum(a*b for a, b in zip(x, y))/sum(a*a for a in x), x
for p in [0.5, 0.7, 0.9]:
    lam, x = power(gram(60, p))
    print(f"no-diagonal lattice, n=60, p={p}: top {lam:.4f}, rim/A {x[-1]/x[0]:.2f}")
