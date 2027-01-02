# Places torus L x L: every diagonal line lasts; how much of the kernel the diagonals span. Needs lasts.py (new/what-lasts/).
import sys; sys.path.insert(0,'.')
import numpy as np, lasts
def span_rank(vecs):
    return lasts.rank2([list(v) for v in vecs]) if vecs else 0
for L in range(3,13):
    A=lasts.torus_places(L); n=L*L
    diag=[]
    for k in range(L):
        d1=np.zeros(n,dtype=int); d2=np.zeros(n,dtype=int)
        for r in range(L):
            d1[r*L+(r-k)%L]=1; d2[r*L+(k-r)%L]=1
        diag+= [d1,d2]
    inker=all(not ((A@d)%2).any() for d in diag)
    r=span_rank(diag); kdim=n-lasts.rank2(A)
    print(f"L={L}: every diagonal line lasts: {inker}; the diagonals span {r} of the {kdim} lasting dimensions")
# OUTPUT (as printed): L=3..12: every diagonal line lasts: True; spans 5/5, 6/8, 9/9, 10/12, 13/13, 14/16, 17/17, 18/20, 21/21, 22/24.
# Later (same session): for even L, each colour has L lasting dimensions and its diagonals span L-1; the quarter nets
# ("r,c both even", "r even, c odd") complete it for L = 6, 10 but lie in the diagonals' span for L = 4, 8, 12.
# Ellis then showed lasting things never lie between places (silent to every link), so these are marks of the start, not walls.
