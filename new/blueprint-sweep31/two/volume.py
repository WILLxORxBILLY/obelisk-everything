"""Number of reachable parity functions. No enumeration of the functions is required."""
from functools import lru_cache
from collections import Counter
from itertools import product,combinations

def span(rows):
    s={0}
    for v in rows:s|={v^x for x in s}
    return frozenset(s)
def orth(x,y):
    return not (((x & (y>>1))^(y & (x>>1)))&21).bit_count()%2
@lru_cache(None)
def steps(P,K,left,right):
    # P = old projection onto window, K = old intersection with window.
    # Binary coordinate order aL,bL,aM,bM,aR,bR.
    pins=[8+4*j+i+16*k for i,j,k in product(range(1+left),range(2),range(1+right))]
    out=Counter()
    for mask in range(1<<len(pins)):
        row=[p for j,p in enumerate(pins) if (mask>>j)&1]
        if any(not orth(x,y) for x in row for y in P):continue
        if any(not orth(x,y) for x,y in combinations(row,2)):continue
        L=span([*K,*row])
        gain=len(L).bit_length()-len(K).bit_length()
        proj=frozenset(x>>2 for x in span([*P,*row]))
        ker=frozenset(x>>2 for x in L if x&3==0)
        out[proj,ker,gain]+=(-1)**mask.bit_count()
    return [(p,k,g,c) for (p,k,g),c in out.items() if c]

def count(n):
    if n==1:return 2
    assert n>=2
    nodes={(span([]),span([]),0):1}
    for i in range(n):
        dest=Counter()
        for (P,K,r),w in nodes.items():
            for p,k,g,c in steps(P,K,i>0,i<n-1):
                dest[p,k,r+g]+=c*w
        nodes={s:w for s,w in dest.items() if w}
    Z=[1]
    for j in range(1,n+1):Z.append(Z[-1]*(1+(1<<j)))
    avoid=sum(w*Z[n-r] for (p,k,r),w in nodes.items())
    return 1+Z[-1]-avoid

if __name__=='__main__':
    for n in [1,2,3,4,5,6,7,8,9,10,12,16,32,64,128,256]:
        a=count(n)
        print(n,'sites',a if n<=16 else '...', 'records',(a-1).bit_length(),'bits')
        if n<=4:assert a==[0,2,13,115,1637][n]

