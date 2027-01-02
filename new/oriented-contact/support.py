"""Adversarial sign game. Each clause forbids all its signed literals being true."""
import sys
from functools import lru_cache
from itertools import combinations, permutations

# A variable is a signed incidence column. Its polarity is arbitrary.
# Sorting the columns and minimizing over clause permutations preserves both moves.
def canon(F):
    if "--plain" in sys.argv:return F
    best=None
    for rows in permutations(F):
        cols={}
        for i,row in enumerate(rows):
            for v in row:
                x=abs(v)
                if x not in cols:cols[x]=[0,0]
                cols[x][int(v<0)] |= 1<<i
        key=tuple(sorted(tuple(sorted(c)) for c in cols.values()))
        if best is None or key<best:best=key
    return tuple(tuple(j if a>>i&1 else -j for j,(a,b) in enumerate(best,1) if (a|b)>>i&1) for i in range(len(F)))

def update(F,x,y=None,b=0):
    out=[]
    for clause in F:
        if y is None:
            if (x if b else -x) in clause:
                continue
            S={i for i in clause if abs(i)!=x}
        else:
            S={i if abs(i)!=y else (1 if (i>0)^bool(b) else -1)*x for i in clause}
        if all(-i not in S for i in S):
            out.append(tuple(sorted(S)))
    return canon(tuple(sorted(set(out))))
def add(F,n):
    j=max((abs(k) for f in F for k in f),default=0)+1
    return canon(F+(tuple(range(j,j+n)),))
@lru_cache(None)
def win(F,cash):
    if any(len(c)<=1 for c in F):return True
    # Absence of unit clauses does not rule out a logically
    # forced bit. Test both values by the SAT recursion below.
    V=sorted({abs(i) for c in F for i in c})
    if any(not sat(update(F,x,b=b)) for x in V for b in (0,1)):return True
    if cash>=14 and win(add(F,2),cash-14):return True
    if cash>=10 and win(add(F,3),cash-10):return True
    for x,y in combinations(V,2):
        if all(win(update(F,x,y,b),cash) for b in (0,1)):return True
    for x in V:
        if all(win(update(F,x,b=b),cash) for b in (0,1)):return True
    return False
@lru_cache(None)
def sat(F):
    if not F:return True
    if not all(F):return False
    x=abs(F[0][0])
    return any(sat(update(F,x,b=b)) for b in (0,1))
if __name__=='__main__':
    assert __debug__
    assert not win((),41)
    print('41 loses',win.cache_info(),sat.cache_info(),flush=True)
    assert win((),42)
    print('42 wins',win.cache_info(),sat.cache_info(),flush=True)
