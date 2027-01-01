"""Three word registers in total product -1. Probe phase units are 1/N turns."""
from itertools import product,combinations
from collections import Counter
from random import Random
G=range(16)
def m(a,b):
    x,y=a%4,b%4
    return a^b^(4 if x*y and x%3+1!=y else 0)
inv=[next(x for x in G if m(x,g)==0) for g in G]
def triple(d,x,y):return x,m(inv[x],y),m(inv[y],d)
def axes(j):
    a=1+8*(j>>1);b=2+8*(j&1)
    return a,b,m(a,b)
def encode(t,j):return (t&1)^((t>>1)&j&1)^((t>>2)&(j>>1))
def code(x,y,z):return ((x&1)*(y&1)*(z>>1&1))|((x&1)*(y>>3)*(z>>3)<<1)|((x>>1&1)*(y>>3)*(z>>3)<<2)
def boundary(a,b,c):
    w=Counter()
    for i,j,k in [(b,c,1),(m(a,b),c,-1),(a,m(b,c),1),(a,b,-1)]:
        if i*j:w[i,j]+=k
    return w
def table(t,N,u):
    return {(x,y):(N//2*((code(*q)&t).bit_count()%2)+sum(k*u[i] for i,k in boundary(*q).items()))%N
        for x,y in product(G,repeat=2) for q in [triple(4,x,y)]}
def loop(j):
    a,b,c=axes(j)
    return [(a,a),(a,c),(c,c),(c,b),(b,b),(b,a),(a,a)]
def run(path,w,f,N):
    v=0
    for e,h in zip(path,path[1:]):
        assert (e[0]==h[0])^(e[1]==h[1])
        if w in (e,h):
            nxt=e if w==h else h
            if e[0]==h[0]:v+=f[nxt]-f[w]
            w=nxt
    return w,v%N
def verify():
    assert all(m(m(a,b),c)==m(a,m(b,c)) for a,b,c in product(G,repeat=3))
    rng=Random(765)
    trials=0
    for j in range(4):
        a,b,c=axes(j)
        z=Counter()
        for q in [(a,b,c),(b,c,a),(c,a,b)]:
            z.update(boundary(*q))
            assert m(m(q[0],q[1]),q[2])==4
        assert not any(z.values())
        print('graph',format(j,'02b'),'axes',axes(j),'hexagon',loop(j)[:-1])
        for N,t in product((2,8,14,202),range(8)):
            f=table(t,N,{k:rng.randrange(N) for k in product(G,repeat=2)})
            sign=encode(t,j)
            for fixed in (False,True):
                path=loop(j)
                if fixed:path=[(0,0),(a,0)]+path+[(a,0),(0,0)]
                root=path[0];ghost=(4,0) if fixed else (0,a)
                perm={w:run(path,w,f,N) for w in product(G,repeat=2)}
                assert len({v for v,k in perm.values()})==256
                assert perm[root]==(root,N//2*sign)
                assert perm[ghost]==(ghost,0)
                # Both possible Lüders outcomes. Track the relative exponent and restore.
                for s in [0,1]:
                    relative=(s*N//2+perm[root][1]-perm[ghost][1])%N
                    assert relative==(s^sign)*N//2
                    assert (relative+perm[root][1]-perm[ghost][1])%N==s*N//2
                    trials+=1
    print('PASS reference histories',trials,'including a common preparation and inverse-free second pass')
def rectangles():
    counts=[Counter(),Counter()]
    for d in G:
        grid={(x,y):(boundary(*q),code(*q)) for x,y in product(G,repeat=2) for q in [triple(d,x,y)]}
        for x,r in combinations(G,2):
            delta=[]
            for y in G:
                a,i=grid[x,y];b,j=grid[r,y]
                v=a.copy();v.subtract(b)
                delta.append((frozenset((c,k) for c,k in v.items() if k),frozenset(c for c,k in v.items() if k%2),i^j))
            for a,b in combinations(delta,2):
                for j in (0,1):
                    if a[j]==b[j]:counts[j][a[2]^b[2]]+=1
    print('230400 rectangles, invariant counts by response mask')
    for k,c in zip(('circle','sign'),counts):print(k,sorted(c.items()))
    assert set(counts[0])=={0} and set(counts[1])=={0,2,4,6}
if __name__=='__main__':verify();rectangles()
