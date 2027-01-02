"""Parallel prefix construction with fanout. Materialize only ancestors of requested roots."""
from stock import *
from functools import lru_cache
H=[16,28,98,130,3,68,36,8]
core,_=closure(H)
assert len(core)==sum(q(H,x)for x in range(256))
U=next(span([a,b,c])for a,b,c in it.combinations([x for x in range(1,256)if not q(H,x)],3)
       if a^b!=c and not (dot(H,a,b)or dot(H,a,c)or dot(H,b,c)))
@lru_cache(None)
def route(a,b):
    assert a and b and q(H,a)==q(H,b)
    if a==b:return []
    if dot(H,a,b):return [a^b]
    x=next(x for x in range(1,256)if dot(H,a,x) and dot(H,b,x) and q(H,a)==q(H,x))
    return [a^x,x^b]
@lru_cache(None)
def tags(alpha,beta):
    return next((u,v) for u in range(1,256) for v in range(1,256)
             if q(H,u)==alpha and q(H,v)==beta and dot(H,u,v))
def prepare(L):
    assert L>=4 and not L%4
    g=H+[0]*(L-1)
    for j in range(8,len(g)):g[j]|=1<<(j-1);g[j-1]|=1<<j
    n=len(g);T={1<<i:() for i in range(n)}
    def add(a,b):
        assert a in T and b in T and dot(g,a,b)
        T.setdefault(a^b,(a,b))
        return a^b
    for x,pair in core.items():
        if pair:assert add(*pair)==x
    def adjust(x,a,b):
        for d in route(a,b):x=add(x,d)
        return x
    # inclusive scan of all path intervals starting at actor 8
    def scan(X):
        if len(X)==1:return X
        pairs=[add(a,b) for a,b in zip(X[::2],X[1::2])]
        B=scan(pairs)
        return [v if i==0 else B[i//2] if i%2 else add(B[i//2-1],v) for i,v in enumerate(X)]
    P=scan([1<<i for i in range(8,n)])
    E=[(P[0],108)]
    for i in range(2,len(P),2):
        a,b=next((a,b) for a,b in it.combinations(core,2)if not dot(H,a,b))
        E.append((add(adjust(P[i-1],108,a),adjust(P[i],108,b)),a^b))
    # balanced XOR of orthogonal exterior directions, with a nonzero head tag
    def reduceTree(X):
        if len(X)==1:return X[0]
        j=len(X)//2
        x,a=reduceTree(X[:j]);y,b=reduceTree(X[j:])
        u,v=tags(q(H,a),q(H,b))
        return add(adjust(x,a,u),adjust(y,b,v)),u^v
    x,a=reduceTree(E)
    R=108+sum(1<<i for i in range(8,n,2))
    assert x^a==R and q(g,R) and all(not p(z&R) for z in g)
    roots=[adjust(x,a,u) for u in U[1:]]
    flip=lift(g,R,roots)
    depth={};D=[]
    def need(z):
        if z not in depth:
            depth[z]=1+max(map(need,T[z])) if T[z] else 0
            if T[z]:D.append([*T[z],z])
        return depth[z]
    h=max(map(need,roots))
    assert h>=((R.bit_count()+6)//7-1).bit_length()
    return dict(d=n+1,g=g,r=R,dag=D,roots=roots,depth=h,reverse=flip)
if __name__=='__main__':
    data=[]
    for i in range(2,13):
        L=1<<i;c=prepare(L)
        data.append([c['d'],len(c['dag']),c['depth'],2*L*L+20*L+45])
        if L==16:Path('path.json').write_text(json.dumps(c,separators=(',',':'))+'\n')
    print(json.dumps(data))
