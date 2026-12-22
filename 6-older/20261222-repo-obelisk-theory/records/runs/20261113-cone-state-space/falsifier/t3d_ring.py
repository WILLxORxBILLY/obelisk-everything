"""Round-the-axis check for tracker #203 (agent-written; ADDED analysis, adopts nothing).

Question: on the adding surface's measure (the unfolding's shared information), does a medium that is the
same in every direction in three dimensions create hidden information from folded products at 45 degrees,
for patterns that are the same all round the axis?

Encoding (hand derivation of the review's finding 2(a), tested here): a place is a ring. Radius cell i has
centre r_i = (2i+1)/(2n) and its link to cell i+1 sits at r_{i+1/2} = (i+1)/n. With amounts on rings, a
radial (down) link's conductance grows with the ring radius at the link and each ring's volume with its own
radius, so per unit amount the forward rate is r_{i+1/2}/r_i and the back rate r_{i+1/2}/r_{i+1}. Depth
(across) links do not change the ring radius: forward and back rates 1. At 45 degrees with equal cells the two
kinds of link have the same length, so no other factor enters. Surface places are half cells (C-072 item 5's
other condition). FoldCondition.tangent_all_iff says creation happens at some folded product exactly when
the two profiles differ link by link; this script measures it.

Usage: python -I t3d_ring.py <absolute path of this falsifier folder>"""
import sys
import random
from fractions import Fraction as F
import numpy as np
from scipy.linalg import expm

sys.path.insert(0, sys.argv[1])
from cone_lib import halfRate4, netFlow, fold, rowTot, places, generator, to_np, fold_matrix, H_from_U

random.seed(23)


def folded_product(m, n):
    return [m[d] * m[a] * (1 if d == a else 2) for (d, a) in places(n)]


def kappa_H(v, nf, n):
    T = sum(v, F(0)); U = [x / T for x in fold(v, n)]; Ud = [x / T for x in fold(nf, n)]
    m = rowTot(U, n); md = rowTot(Ud, n); s = F(0)
    for i in range(n):
        for j in range(n):
            e = Ud[i * n + j] - md[i] * m[j] - m[i] * md[j]
            s += e * e / (m[i] * m[j])
    return s / 2


print("n   ring profile on down links vs flat on across links: kappa (exact, 3 random folded products), and H along exp(tM) from the first")
for n in (3, 4, 5, 6, 8):
    pR = [F(2 * (i + 1), 2 * i + 1) for i in range(n - 1)]      # r_{i+1/2} / r_i
    qR = [F(2 * (i + 1), 2 * i + 3) for i in range(n - 1)]      # r_{i+1/2} / r_{i+1}
    one = [F(1)] * (n - 1)
    R_ring = halfRate4(pR, qR, one, one, n)
    R_flat = halfRate4(one, one, one, one, n)                   # control: one profile on both kinds of link
    ks, kc = [], []
    for trial in range(3):
        m = [F(random.randint(1, 6), random.randint(1, 6)) for _ in range(n)]
        v = folded_product(m, n)
        ks.append(float(kappa_H(v, netFlow(R_ring, v), n)))
        kc.append(float(kappa_H(v, netFlow(R_flat, v), n)))
        if trial == 0:
            M = to_np(generator(R_ring)); A = fold_matrix(n); v0 = np.array([float(x) for x in v])
            Hs = [H_from_U(A @ (expm(t * M) @ v0), n) for t in (0.0, 1e-2, 0.1, 1.0, 10.0)]
    print(f"{n:<3} ring kappa = {', '.join(f'{x:.4g}' for x in ks)}   control kappa = {', '.join(f'{x:.1g}' for x in kc)}   "
          f"H(t=0,.01,.1,1,10) = {', '.join(f'{x:.2e}' for x in Hs)}")
