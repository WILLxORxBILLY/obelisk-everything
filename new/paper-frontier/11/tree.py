"""Adaptive full-frame acquisition on the public calibrated scalar bus."""
import numpy as np, itertools as it, json
from collections import Counter

def dot(x,y):return (x&y).bit_count()%2
def banks(r):
    def visit(prefix,avail):
        if len(prefix)==r:
            yield prefix
            return
        for i,x in enumerate(avail):
            yield from visit(prefix+[x],[y for y in avail[i+1:] if not dot(x,y)])
    return list(visit([], [x for x in range(1<<r) if dot(x,x)]))
def tests(r):
    # every 3-plane modulo the unit, reduced by a deterministic even pivot
    for i,j,k in it.combinations(range(r-1),3):
        for xx in range(1<<i):
            for yy in range(1<<j):
                if yy>>i&1:continue
                for zz in range(1<<k):
                    if zz>>j&1 or zz>>i&1:continue
                    x,y,z=xx+(1<<i),yy+(1<<j),zz+(1<<k)
                    if dot(x,x):x,y=(x^y if dot(y,y) else y),x
                    assert x and not dot(x,x)
                    yield x,y,z
def code(F,v):return sum(dot(a,v)<<j for j,a in enumerate(F))
def matrix(r,B,T):
    M=np.array([[code(f,v)for f in B]for v in range(1<<r)],dtype=np.uint8)
    v=np.array([dot(i,i)for i in range(1<<r)],dtype=np.uint8)
    A=np.empty((len(T),len(B)),np.uint8)
    for i in range(0,len(T),128):
        a,b,c=np.array(T[i:i+128]).T
        A[i:i+128]=v[M[a]&M[b]&M[c]]
    return A.T.copy()
def tree(r):
    B,T=banks(r),list(tests(r))
    M=matrix(r,B,T)
    hist=Counter()
    paths=[]
    def go(S,d):
        if len(S)==1:
            paths.append(d)
            return -1-S[0]
        n=len(S)
        # greedily split, shortest worst path and optimal external path length
        h=(n-1).bit_length()
        k=1<<(h-2) if h>=2 else 1
        lo=max(k,n-2*k)
        if n<96:
            C=M[S,:512].sum(axis=0)
            if abs((C*2).astype(int)-n).min()>n-2*lo:C=M[S].sum(axis=0)
        else:C=M[S].sum(axis=0)
        j=int(abs((C*2).astype(int)-n).argmin())
        I=[s for s in S if M[s,j]]
        O=[s for s in S if not M[s,j]]
        assert min(len(I),len(O))>=lo,(r,n,len(I),lo)
        hist[n,len(I)]+=1
        return [j,go(O,d+1),go(I,d+1)]
    root=go(list(range(len(B))),0)
    print(r,len(B),len(T),Counter(paths),list(hist.items())[:10])
    return dict(r=r,n=len(B),queries=len(T),depths=dict(Counter(paths)),root=root)
if __name__=='__main__':
    for r in (6,8):
        z=tree(r)
        open('tree%d.json'%r,'w').write(json.dumps(z,separators=(',',':'))+'\n')
