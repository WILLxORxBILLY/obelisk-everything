"""Build irreducible excess-two kernels in the six-label coordinates."""
from itertools import combinations,product
from collections import Counter
from functools import reduce
from operator import xor
import sys,json
from pathlib import Path
G=(0,1,2,4,8,15)
def add(a):return reduce(xor,a,0)
def dot(x,y):return (x&y).bit_count()%2
def pol(x,y):return dot(x,y)^((x.bit_count()&y.bit_count())%2)
def D(x):return (x.bit_count()*(x.bit_count()-1)//2)%2
def delta(x):return D(x)^int(x!=0)
def span(a):
    L=[0]
    for x in a:L+=[y^x for y in L]
    return L
def echelon(a):
    p={}
    for x in a:
        for i in sorted(p,reverse=True):
            if x>>i&1:x^=p[i]
        if x:p[x.bit_length()-1]=x
    return p
def pack(a):return sum(q<<(4*i)for i,q in enumerate(a))
def image(n,edges):
    for a in product(range(1,16),repeat=n):
        if all(pol(a[i],a[j])==int((i,j)in edges)for i,j in combinations(range(n),2))and len(set(span(a)))==2**n:
            return span(a)
    assert False
def shapes():
    f=image(3,[(0,1)])
    t=image(3,[(0,1),(0,2)])
    v=image(4,[(0,3),(1,2)])
    r=image(4,[(0,2),(1,3)])
    s=image(4,[(0,2),(1,3),(0,1)])
    h=image(2,[])
    for name,E in [('Trio',f),('Tilt',t)]:
        yield name,3,lambda x,E=E:[E[(x&3)+4*dot(x,j)]for j in (4,8,12)]
    yield 'Four',4,lambda x:[v[(x&7)+8*dot(x,j)]for j in (8,16,32,56)]
    yield 'Link3',3,lambda x:[r[x],s[x],h[x&3]]
    yield 'Link4',4,lambda x:[r[x&15],s[x&15],r[(x&3)+(x>>4)*4],s[(x&3)+(x>>4)*4]]
def build(name,k,f):
    pivot=echelon(pack(f(1<<i))for i in range(2*k-2))
    assert len(pivot)==2*k-2
    K=span(pivot.values())
    u=[i for i in range(4*k)if i not in pivot]
    def correct(x):return add(delta(x>>(4*i)&15)for i in range(k))
    l=0
    for i,z in sorted(pivot.items()):l|=(correct(z)^dot(l,z))<<i
    assert all(correct(z)==dot(l,z)for z in K)
    def reduce0(x):
        for i,z in sorted(pivot.items(),reverse=True):
            if x>>i&1:x^=z
        return sum((x>>b&1)<<i for i,b in enumerate(u))
    def split(t):return [(t>>i*4)&15 for i in range(k)]
    raw={};w=Counter();src={}
    for tup in product(G,repeat=k):
        x=pack(tup)
        t=reduce0(x)
        y=sum(v==0 for v in tup)%2^dot(l,x)
        assert raw.setdefault(t,y)==y
        w[t]+=1;src.setdefault(t,x)
    edge={a^b:(a,b)for a in G for b in G}
    shifts=[]
    for y in range(1,1<<len(u)):
        t=sum(1<<b for i,b in enumerate(u)if y>>i&1)
        seen={}
        for h0 in K:
            z=t^h0; ans=correct(z)^dot(l,z)
            a,b=map(pack,zip(*(edge[p]for p in split(z))))
            assert a^b==z and reduce0(a)^reduce0(b)==y and raw[reduce0(a)]^raw[reduce0(b)]==ans
            seen.setdefault(ans,(a,b))
            if len(seen)==2:break
        assert len(seen)==2,(name,y)
        shifts.append([y,seen[0],seen[1]])
    return dict(name=name,sites=k,kernel=list(pivot.values()),free=l,pins=[reduce0(1<<i)for i in range(4*k)],
                words=sorted([t,x,w[t],src[t]]for t,x in raw.items()),shifts=shifts)
if __name__=='__main__':
    for name,k,g in shapes():
        d=build(name,k,g)
        print(name,len(d['words']),len(d['shifts']),Counter(x[2]for x in d['words']))
