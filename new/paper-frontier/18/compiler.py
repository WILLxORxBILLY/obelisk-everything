"""Two reductions, one stabilized. Coordinates are actor indices, least bit first."""
from functools import reduce, lru_cache
from operator import xor
import itertools, json
def bits(v):
    while v:
        i=v&-v
        yield i.bit_length()-1
        v-=i
def p(x):return x.bit_count()%2
def gm(L):
    G=[16,28,98,2,3,68,36]+[0]*L
    for j in range(7,len(G)):
        i=3 if j==7 else j-1
        G[i]|=1<<j;G[j]|=1<<i
    return G
H=gm(1)
def dot(a,b):return p(b&reduce(xor,[H[i] for i in bits(a)],0))
def Q(x):return p(x)^reduce(xor,[p((H[i]&x)>>i) for i in bits(x)],0)
def trans(x,i):return x^(p(H[i]&x)<<i)
def walk(x,fixed=0):
    P={x:()};todo=[x]
    for a in todo:
        for i in range(8):
            if fixed and trans(fixed,i)!=fixed:continue
            b=trans(a,i)
            if b not in P:todo.append(b);P[b]=P[a]+(i,)
    return P
@lru_cache(None)
def root(a):
    assert Q(a)
    path=min((w+(b.bit_length()-1,)+w[::-1] for b,w in walk(a).items() if b.bit_count()==1),key=len)
    return path
def projection(v):
    return next(t for t in range(256) if all(p(g&t)==p((g^(256 if i==7 else 0))&v) for i,g in enumerate(H)))
def setup(x,y):
    t=projection(256)
    assert x and y and x!=y and not(Q(x) or Q(y) or dot(x,y) or dot(x,t))
    tables={}
    for fixed in (0,x):
        usable=[a for a in range(1,256) if Q(a) and not dot(fixed,a)]
        # Bounded shortest path in the stabilizer, each edge paid by its entire root lift.
        import heapq
        paths={}
        for a in range(1,256):
            if a==fixed or dot(a,fixed):continue
            d={a:()};todo=[(0,a)]
            while todo:
                z,b=heapq.heappop(todo)
                if len(d[b])!=z:continue
                for u in usable:
                    if not dot(b,u):continue
                    c=b^u;sz=z+len(root(u))
                    if c not in d or len(d[c])>sz:
                        d[c]=d[b]+root(u);heapq.heappush(todo,(sz,c))
            for bit in (0,1):
                k=min([b for b in d if dot(b,t)==bit and (b^t) not in (0,fixed)],key=lambda b:len(d[b]))
                paths[a,bit]=d[k]
        tables[fixed]=paths
    return tables
def cancel(seq):
    W=[]
    for i in seq:
        if W and W[-1]==i:W.pop()
        else:W.append(i)
    return W
@lru_cache(None)
def control():
    # The first usable pair in binary order, independent of the tail length.
    x,y=next((x,y)for x in range(1,128)for y in range(1,256)
              if x!=y and not(Q(x) or Q(y) or dot(x,y)))
    return x,y,setup(x,y)
def build(L):
    assert L>=4 and not L%4
    G=gm(L);n=len(G)
    r=108+sum(1<<i for i in range(8,n,2))
    x,y,tables=control()
    def route(a,fixed):
        W=[];v=r^a
        def fire(w):
            nonlocal v
            for i in w:
                v^=p(v&G[i])<<i
                W.append(i)
        for i in range(n-1,7,-1):
            if v>>i&1:
                j=i
                while j>8 and not p(v&G[j]):j-=1
                if j==8:
                    z=projection(v)
                    fire(tables[fixed][z,1^((v>>9)&1)])
                assert p(v&G[j])
                fire(range(j,i+1))
                assert not v>>i
        assert v<256 and Q(v)
        mid=root(v)
        if fixed:
            assert not dot(x,v)
            mid+=root(x^v)
        return list(W)+list(mid)+W[::-1]
    # K(x,y) via two paired products, Q(y)=0 and x orthogonal to y.
    w=next(i for i in range(256)if Q(i) and not(dot(x,i)or dot(y,i)))
    last=root(w)+root(w^x)+root(w^y)+root(w^x^y)
    A=route(x,0);B=route(y,x)
    return G,r,[A,B,list(last)]
def check(G,r,W):
    X=[0]*len(G)
    for i in W:
        X[i]^=(1<<i)^reduce(xor,(X[j]for j in bits(G[i])),0)
    assert all(z==r*((r>>i)&1) for i,z in enumerate(X))
if __name__=='__main__':
    print(control()[:2])
    for L in [4,8,12,16,20,32,64,128,256,512]:
        G,r,parts=build(L);W=cancel(sum(parts,[]));check(G,r,W)
        print(L,list(map(len,parts)),len(W))

