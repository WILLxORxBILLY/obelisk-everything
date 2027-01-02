"""All possible charged directions inside the small span forced by Sylvester."""
from stock import *
from collections import defaultdict
def trial(k,b,t):
    R=1<<(k-1)
    A=[v|((1^(b&(v&1)&(v>>1)))<<(k-1)) for v in range(1,R)]
    F=[(0,)]*k
    def tables(m):
        d=defaultdict(list)
        for w in it.product(A,repeat=m):
            cols=[0]*k
            for a in w:
                for j,x in enumerate(cols):
                    if ((a>>j)^b&((a&1)&(x>>1)^(x&1)&(a>>1)))&1:cols[j]^=a
            d[tuple(cols)].append(w)
        return d
    l,h=tables(t//2),tables(t-t//2)
    n=0;full=0;types=set()
    for x,ws in l.items():
        for w,z in it.product(ws,h.get(x[:-1]+(x[-1]^R,),[])):
            v=w+z[::-1];n+=1;full+=int(rank(v)==k);types.add(tuple(sorted(set(v))))
    print(k,b,t,n,full,len(types),sorted(types)[:2])
    assert (n,full)==((5040,5040) if (k,b,t)==(4,0,7) else (0,0))
if __name__=='__main__':
    for t in (1,3,5,7):
        for k in range(1,(t+3)//2):
            for b in range(1+int(k>=3)):trial(k,b,t)
