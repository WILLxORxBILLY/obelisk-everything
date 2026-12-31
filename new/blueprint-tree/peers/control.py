"""Split coordinates. Direct table, independent increment law and all finite tests."""
from collections import defaultdict
from itertools import product
from functools import lru_cache

def B(d,i,j):
    k=d//2
    return (((i>>k)&j).bit_count()+((j>>k)&i).bit_count())&1

def K(d,i,j):
    return 0 if i==j else 2+B(d,i,j)

def act(d,x,w):
    for a in w:
        if not B(d,x,a): return 0
        x ^= a
    return x

def effect(d,w):
    return tuple(act(d,x,w) for x in range(1<<d))

def paths(d,x,n):
    if n==0:
        yield ()
    else:
        for a in range(1,1<<d):
            if B(d,x,a):
                for w in paths(d,x^a,n-1): yield (a,)+w

# A link is (constant, linear, quadratic, independent parity).
def step(u,r,s,sign):
    a,b,c,p=u
    e,f,g,q=r
    h,i,j,l=s
    return (a+sign*e*h,b+sign*(e*i+f*h),c+sign*(e*j+f*i+g*h),p^(q&l))

def table(d,names):
    return tuple(tuple((0,K(d,i,j),0,B(d,i,j)) for j in names) for i in names)

def move(h,a,t,sign=1):
    assert t!=a
    return tuple(tuple(h[i][j] if (i==t)==(j==t) else
                step(h[i][j],h[i][a],h[a][j],sign if j==t else -sign)
                for j in range(len(h))) for i in range(len(h)))

def braid(h,route):
    for a in route:
        h=move(h,a,a+1)
        p=list(range(len(h)))
        p[a],p[a+1]=p[a+1],p[a]
        h=tuple(tuple(h[i][j] for j in p) for i in p)
    return h

def direct(d,x,w,sign=1):
    bank=list(range(1,1<<d))
    t=len(bank)
    h=table(d,bank+[x])
    for a in w:
        assert h[a-1][t][-1]
        g=move(h,a-1,t,sign)
        assert move(g,a-1,t,-sign)==h
        h=g
    y=act(d,x,w)
    for j in bank:
        assert h[j-1][t][-1]==h[t][j-1][-1]==B(d,j,y)
    q=tuple(row[t][2] for row in h[:t])
    assert tuple(-u[2] for u in h[t][:t])==q
    assert q==inc(d,x,w,sign)
    return h

@lru_cache(None)
def diff(d,x,a):
    return tuple(K(d,i,a)*K(d,a,x) for i in range(1,1<<d))

def inc(d,x,w,sign=1):
    return tuple(sign*sum(diff(d,x,a)[i] for a in w) for i in range((1<<d)-1))

def audit():
    for x in range(1,4):
        a,b=[j for j in range(1,4) if x!=j]
        assert act(2,x,(a,a))==x
        assert direct(2,x,(a,))==direct(2,x,(a,x,x))
        assert act(2,x,(a,x,x))==act(2,x,(a,a,a))
        assert act(2,x,(a,a,a))==b
        assert direct(2,x,(a,a))!=direct(2,x,())
        for n in range(7):
            for w in paths(2,x,n):
                for s in [1,-1]:
                    direct(2,x,w,s)
    print('plane: 762 complete directed traces with inverse checks, 3 incompatible coarsenings')
    for names in product(range(1,16),repeat=3):
        h=table(4,names)
        assert braid(h,[0,1,0])==braid(h,[1,0,1])
    print('rank 4: 3375 braid triples')
    for x in range(1,16):
        for w in paths(4,x,2):
            direct(4,x,w)
    print('all 960 effective rank-four two-hit paths, full table')
    w,v=(4,6),(6,4)
    E=effect(4,w)
    assert E==effect(4,v) and E[1]==3
    assert direct(4,1,w)==direct(4,1,v)
    print('46 and 64, split coordinates',[(j,y) for j,y in enumerate(E) if y],inc(4,1,w))
    swap=lambda i:(i&9)|((i&2)<<1)|((i&4)>>1)
    for i,j in product(range(16),repeat=2):
        a,b=swap(i),swap(j)
        assert B(4,i,j)==((((a&5)<<1 | (a&10)>>1)&b).bit_count()&1)
    print('equivalent adjacent-pair words',tuple(map(swap,w)),tuple(map(swap,v)))
    for d,depth in [(2,12),(4,5)]:
        final=set()
        for n in range(depth+1):
            same=set()
            for w in paths(d,1,n):
                y=act(d,1,w)
                q=inc(d,1,w)
                assert bool(n)==bool(max(q)) and min(q)>=0 and max(q)<=9*n
                same.add((y,q))
            final.update(same)
            if n in [3,depth]: print('rank',d,'depth',n,'paths',1<<((d-1)*n),'states',len(same),'cumulative',len(final))
    # Force after observing the trusted initial and final binary target.
    for x in (1,2,3):
        for a in (1,2,3):
            if x==a: continue
            def observation(w): return tuple(B(2,i,act(2,x,w)) for i in (1,2,3))
            assert observation(())==observation((a,a))
            assert observation(())!=observation((a,))
    print('all 6 ordered plane incidences distinguish single hits and miss doubles')
if __name__=='__main__': audit()
