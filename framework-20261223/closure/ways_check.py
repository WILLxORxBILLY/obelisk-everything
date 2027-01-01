#!/usr/bin/env python3
"""Independent check of Ellis run 81 (closure/ways), framework session. A gap is a sum of n pieces of +1 or -1, all ways once.
Condition on one identity g1 + 2 g2 = t (a told value). Compare the exact mean of all ways that fit with the least-squares way (t/5, 2t/5)."""
from math import comb
for n in (4, 20, 200, 2000):
    vals = [(2*k - n, comb(n, k)) for k in range(n + 1)]
    for t in (2, 6):
        W = S1 = S2 = 0
        for a, wa in vals:
            b2 = t - a
            if b2 % 2: continue
            b = b2 // 2
            if abs(b) > n or (b + n) % 2: continue
            wb = comb(n, (b + n) // 2); W += wa * wb; S1 += a * wa * wb; S2 += b * wa * wb
        m1, m2 = S1 / W, S2 / W
        print(f'n {n:5d} t {t}: mean ({m1:.5f}, {m2:.5f}) against least squares ({t/5:.5f}, {2*t/5:.5f}); off by {max(abs(m1-t/5), abs(m2-2*t/5))/t*100:.3f} % of t')
