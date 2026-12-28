"""Independent enumeration by rectangle types for every weight and alphabet size."""
from functools import lru_cache
from math import comb, factorial
from transition import profile, letter

@lru_cache(None)
def ways(n,e,o,iso):
    # Named boxes with positive even, odd and (at most one) arbitrary positive sizes.
    if n<2*e+o+iso or (not iso and (n-o)%2): return 0
    if iso:
        return sum(comb(n,j)*ways(n-j,e,o,0) for j in range(1,n+1))
    if o:
        return sum(comb(n,j)*ways(n-j,e,o-1,0) for j in range(1,n+1,2))
    if e:
        return sum(comb(n,j)*ways(n-j,e-1,0,0) for j in range(2,n+1,2))
    return int(n==0)

def census(n):
    def margin(a,b,c,d,i):
        out=[]
        for r in range(2*b+d,n-2*a-c-i+1,2):
            odd=ways(r,b,d,0)
            if not odd: continue
            even=ways(n-r,a,c,i)
            if even: out.append((r,odd*even))
        return out
    bins=[{} for _ in range(n+2)]
    fact=list(map(factorial,range(n+2)))
    # Type counts a,b,c,d in order 00,01,10,11 by row/column size parities.
    for a in range(n//2+1):
        for b in range((n-2*a)//2+1):
            for c in range(min(n-2*a-2*b,(n-2*a-b)//2)+1):
                top=n-2*a-b-c-max(b,c)
                for d in range(top+1):
                    k=a+b+c+d
                    div=fact[a]*fact[b]*fact[c]*fact[d]
                    cols=[margin(a,c,b,d,j) for j in (0,1)]
                    for i in (0,1):
                        rows=margin(a,b,c,d,i)
                        if not rows: continue
                        for j,cc in enumerate(cols):
                            if not cc: continue
                            h=bins[k+i+j]
                            for r,u in rows:
                                for s,v in cc:
                                    # Transposition allows the upper triangle only.
                                    if s<r: continue
                                    z,rem=divmod(u*v,div)
                                    assert rem==0
                                    h[r,s]=h.get((r,s),0)+z
    ref=profile(n)
    counts={}
    winners=[]
    competing=[]
    for q in range(1,n+2):
        for t,val in bins[q].items(): counts[t]=counts.get(t,0)+val
        if q<3: continue
        diag=[counts.get(w,0) for w in [(0,0),(0,n),(n,n)]]
        assert diag==ref[q],(n,q,diag,ref[q])
        split=max((z for (r,s),z in counts.items() if 0<r<n or 0<s<n),default=0)
        high=max(diag)
        assert split<high, (n,q,high,split)
        winners.append(letter(diag))
        competing.append(split/high)
    last=max(i+3 for i,w in enumerate(winners) if w!='O')
    jumps=[i+3 for i in range(len(winners)-1) if winners[i]!=winners[i+1]]
    assert jumps==list(range(3,last+1)) and winners[-1]=='O'
    return dict(side=n,winners=winners,Q=last,J=len(jumps),
                largest_split_ratio=round(max(competing),9),
                weights_per_alphabet=(n+1)*(n+2)//2)

if __name__=='__main__':
    import sys,time
    for arg in sys.argv[1:]:
        st=time.perf_counter()
        print(census(int(arg)),round(time.perf_counter()-st,3),flush=True)
