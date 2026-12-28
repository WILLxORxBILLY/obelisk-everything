# tracker #169. Agent-written. Round the axis, sharp casting, places uniform in volume (weight r),
# returns read per unit area of surface (ring area proportional to rho). Lattice of n cells; the
# round trip seen from the surface, symmetrised: B = S^{-1/2} G S^{-1/2}, G_kl = sum_z w_z r_z K_zk K_zl / n,
# S = diag(area of surface cell k) = diag(mid_k / n) (constants sqrt2 and 2*pi dropped).
import math
def top(n, p, iters=3000):
    mid = [(k+0.5)/n for k in range(n)]
    G = [[0.0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1):
            w = 1.0 if j < i else 0.5
            # place weight: area share times radius (down radius = mid_i), per 1/n^2
            wt = w*mid[i]/n**2
            K = {}
            K[i] = K.get(i, 0)+p; K[j] = K.get(j, 0)+(1-p)
            for k, a in K.items():
                for l, b in K.items():
                    G[k][l] += wt*a*b
    s = [mid[k]/n for k in range(n)]
    B = [[G[k][l]/math.sqrt(s[k]*s[l]) for l in range(n)] for k in range(n)]
    x = [1.0]*n
    for _ in range(iters):
        y = [sum(B[k][l]*x[l] for l in range(n)) for k in range(n)]
        m = max(y); x = [v/m for v in y]
    y = [sum(B[k][l]*x[l] for l in range(n)) for k in range(n)]
    lam = sum(a*b for a, b in zip(x, y))/sum(a*a for a in x)
    return lam, x
for p in [0.5, 0.9, 1.0]:
    for n in [10, 20, 40, 80]:
        lam, x = top(n, p, 1500)
        print(f"axis p={p} n={n}: top {lam:.4f}  pattern at A-cell / rim-cell {x[0]/x[-1]:.3f}")
