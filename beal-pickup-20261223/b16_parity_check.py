"""Brute-force check of the parity descent theorem:
   gcd(n, m) = 1, equal power means 1..J, n*m < 2^J  =>  both lists constant.
Every pair of integer lists in a box; exact rational records."""
from fractions import Fraction as Fr
from itertools import combinations_with_replacement as cwr
import time
def recs(n, R, J, skip_const=True):
    out = {}
    for lst in cwr(range(R + 1), n):
        if skip_const and len(set(lst)) == 1: continue
        out.setdefault(tuple(Fr(sum(x**j for x in lst), n) for j in range(1, J + 1)), lst)
    return out
cases = [(3, 2, 3, 30), (2, 3, 3, 30), (3, 4, 4, 14), (4, 3, 4, 14), (5, 2, 4, 12), (5, 3, 4, 12), (7, 2, 4, 9),
         (3, 5, 4, 12), (5, 6, 5, 8), (7, 4, 5, 7), (3, 7, 5, 8), (5, 4, 5, 9), (9, 2, 5, 6), (5, 11, 6, 4)]
for n, m, J, R in cases:
    t0 = time.time()
    A = recs(n, R, J); B = recs(m, R, J, skip_const=False)
    hit = [k for k in A if k in B]
    print(f"lengths {n} and {m}, means 1..{J}, n*m={n*m} < 2^{J}={2**J}: {len(A)} and {len(B)} lists with entries 0..{R}: "
          f"shared records {len(hit)} [{time.time()-t0:.0f}s]", flush=True)
# controls: one mean fewer, where the product is not below the power of two
for n, m, J, R in [(3, 2, 2, 30), (5, 3, 3, 12), (5, 4, 3, 9), (5, 12, 4, 0)]:
    if R == 0:
        print("control: lengths 5 and 12, means 1..4, 60 >= 16: collision (0,0,5,5,10) vs (-1,-1,1,1,3,3,3,4,7,8,10,10) exists (found before)")
        continue
    A = recs(n, R, J); B = recs(m, R, J, skip_const=False)
    hit = [(A[k], B[k]) for k in A if k in B]
    print(f"control: lengths {n} and {m}, means 1..{J}, n*m={n*m} >= 2^{J}={2**J}: shared records {len(hit)}", hit[:2])
