"""Finite stress test of signed-support proof. Bit columns are Majoranas."""
from random import Random
from collections import Counter
from itertools import product
def basis(rows):
    p={}
    for x in rows:
        while x:
            j=x.bit_length()
            if j not in p:p[j]=x;break
            x^=p[j]
    return list(p.values())
def span(rows):
    a=[0]
    for v in rows:a+=[x^v for x in a]
    return a
def cat(k):
    return [(3|(3<<(2*j)))for j in range(1,k)]+[sum(1<<(2*j)for j in range(k))]
def orth(rows,z):
    branch=None;V=[]
    for x in rows:
        if (x&z).bit_count()%2:
            if branch is None:branch=x;continue
            x^=branch
        V.append(x)
    return V
def shorten(rows,leave):
    v=rows
    delete=union(rows)&~leave
    while delete:
        v=orth(v,delete&-delete)
        delete&=delete-1
    return v
def union(v):
    z=0
    for x in v:z|=x
    return z
def contract(v,i,j):
    z=1<<i|1<<j
    return basis(x&~z for x in orth(v,z))
def arrive(rng,N,m):
    n=max(m*4,N)
    v=[w<<(8*i)for i in range(m)for w in cat(4)]+[3<<(2*j)for j in range(4*m,n)]
    labels=rng.sample(range(2*n),2*n)
    while len(labels)>2*N:v=contract(v,labels.pop(),labels.pop())
    v=[sum(1<<j for j,i in enumerate(labels)if x>>i&1)for x in v]
    assert len(v)==N and all((x&y).bit_count()%2==0 for x in v for y in v)
    return v
def check(rng,K,m):
    N=sum(K);A=arrive(rng,N,m)
    L=[];R=[];Z=[];n=0
    for k in K:
        l=[x<<2*n for x in cat(k)]
        t=l[-1]
        for j in range(1,k):
            if rng.getrandbits(1):t^=l[j-1]
        L+=l;R.append(t);Z.append((((1<<(2*k))-1)<<2*n)^t)
        n+=k
    c=len(basis(A+L))-N
    d=N+len(K)-len(basis(A+R));alt=N+len(K)-len(basis(A+Z))
    if d<alt:R,Z=Z,R;alt,d=d,alt
    I=[x for x in span(R)if len(basis(A+[x]))==N]
    assert len(I)==1<<d
    T=union(I);sub=shorten(A,T);e=len(sub)-d
    assert e<=c-len(K)+alt
    for u in [T,union(R),rng.getrandbits(2*N),rng.getrandbits(2*N)]:
        V=shorten(A,u)
        assert union(V).bit_count()-2*len(V)<=2*m
    assert sum(k//2-1 for k in sorted(K)[:max(0,len(K)-c)])<=m
    return e
def main():
    v=cat(4)
    assert sorted(Counter(x.bit_count() for x in span(v)).items())==[(0,1),(4,14),(8,1)]
    for i in range(256):
        a=shorten(v,i)
        assert union(a).bit_count()-2*len(a)<=2
    print('all 256 local shortenings')
    rng=Random(2401)
    count=0;extra=0
    for K in [[4],[6],[8],[10],[4,4],[6,6],[6,10],[4,4,6]]:
        for m in range(7):
            for i in range(70):
                e=check(rng,K,m);count+=1;extra+=int(e>0)
    print(count,'contracted networks,',extra,'with extra words inside chosen support')
    # More directly check that over the full selected union a matched transversal can occur.
    assert len(shorten([5,10,80,160],85))==2 and len(shorten(cat(4),85))==1
    for k in range(4,26,2):
        T=cat(k)[-1];V=shorten(cat(k),T)
        assert len(V)==1 and union(V).bit_count()-2==k-2
    print('transversal lower bound k = 4..24 even, extra-word control')
if __name__=='__main__':main()
