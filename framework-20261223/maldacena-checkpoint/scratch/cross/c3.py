from spin import *
rng=np.random.default_rng(3); ns=eval(sys.argv[1]); N=len(ns); V,JJ=code(ns); cs=cuts(N); L={}; bad=0; w=0; dims=set()
for A in cs:
    r=areaop(V,ns,A,rng,harlow=1)
    if r is None: bad+=1; continue
    L[A]=r[0]; w=max(w,r[2]); dims|={round(2**a,3) for a in r[1]}
from collections import Counter
c=Counter()
for A,B in itertools.combinations(L,2):
    a,b=set(A),set(B); al=set(range(N)); cross=all([a&b,a-b,b-a,al-a-b]); c[("crossing" if cross else "nested or apart","silent" if np.abs(com(L[A],L[B])).max()<1e-7 else "not silent")]+=1
print("levels",ns,"code dimension",V.shape[1],"| cuts",len(cs),"not exact",bad,"| Harlow error %.0e"%w,"| 2^area values",sorted(dims),"| pairs of cuts",dict(c))
