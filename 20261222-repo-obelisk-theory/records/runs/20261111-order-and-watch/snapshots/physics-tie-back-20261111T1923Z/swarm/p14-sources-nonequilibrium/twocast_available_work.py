"""How much 'available work' survives smearing in the two-cast walk (inventory S6(b)).

Walk (as stated in the brief, S6b): an amount starts heading 'down' (half) or 'across' (half);
each step moves one cell in the current heading and switches heading with chance a; after
exactly d steps it lands on the strip. Landing index k = number of 'down' steps, k = 0..d
(k = 0 and k = d are the two cast points of the right-angle rule).
Exact distribution P_d(k) by dynamic programming over (steps, k, heading).

Reading borrowed from Esposito & Van den Broeck 2011 (EPL; arXiv 1104.5165, eq. 11):
the free energy of a non-equilibrium distribution exceeds that of the reference distribution
by T * D(P || P_ref). Taking the reference to be 'spread evenly over the strip' (uniform on
d+1 landing cells) is an assumption of this script (INFERENCE), not a source statement.
Reported: share landing on the two cast points (to check the brief's 73% / 21% / 0.1%),
share in the middle half, D(P || uniform) in nats, and D / ln(d+1) (its share of the maximum,
which is reached when everything lands on one cell).
"""
import numpy as np

def landing(d, a):
    # f[h][k]: amount with heading h (0=down, 1=across) and k down-steps so far, after s steps
    f = np.zeros((2, d + 2))
    f[0, 1] = 0.5      # first step taken down
    f[1, 0] = 0.5      # first step taken across
    for _ in range(d - 1):
        g = np.zeros_like(f)
        for h in (0, 1):
            for k in range(d + 1):
                m = f[h, k]
                if m == 0: continue
                # stay with prob 1-a, switch with prob a; then take the step
                for h2, pr in ((h, 1 - a), (1 - h, a)):
                    k2 = k + (1 if h2 == 0 else 0)
                    g[h2, k2] += m * pr
        f = g
    P = f.sum(axis=0)[: d + 1]
    return P / P.sum()

a = 0.1
print(f"switch chance a = {a}")
for d in [4, 8, 16, 32, 64, 128, 256, 512]:
    P = landing(d, a)
    k = np.arange(d + 1)
    ends = P[0] + P[d]
    mid = P[(k >= d / 4) & (k <= 3 * d / 4)].sum()
    nz = P[P > 0]
    D = np.log(d + 1) + (nz * np.log(nz)).sum()
    print(f"  d={d:4d}: on the two cast points {ends:6.3f}   middle half {mid:6.3f}   "
          f"D(P||uniform) = {D:6.3f} nats   share of max {D/np.log(d+1):5.3f}   "
          f"entropy H = {-(nz*np.log(nz)).sum():5.3f} nats   std of landing cell = {np.sqrt((P*(k-(P*k).sum())**2).sum()):6.2f} cells")
print("check: (1-a)^(d-1) =", {d: round((1 - a) ** (d - 1), 4) for d in [4, 16, 64]})
