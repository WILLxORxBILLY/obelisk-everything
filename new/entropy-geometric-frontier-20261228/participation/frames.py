"""Independent checks of the two local incidence proofs and the F19 propagation."""
from itertools import combinations
from collections import deque
import sys

if not __debug__:
    raise RuntimeError("Enable assertions.")
print('Python',sys.version.split()[0])
def xy(x,i):
    return (x >> (2*i))%4
def b(x,y):
    return sum(xy(x,i)!=xy(y,i) and xy(x,i)*xy(y,i)>0 for i in range(5))%2
def g(x):
    return sum((0,2,3,1)[xy(x,i)]*4**i for i in range(5))
def unit(x):
    return int(sum(xy(x,i)>0 for i in range(5))%2)
def graph(v):
    return [{j for j,q in enumerate(v) if all(not b(x,y) for x in p[:2] for y in q[:2])}
            for p in v]
def cliques(n,s,a):
    if not n:
        yield ()
        return
    for x in sorted(s):
        for f in cliques(n-1,{y for y in a[x]&s if y>x},a):
            yield (x,)+f

for k,d,ct in [(2,1,10),(3,20,1120)]:
    v=[(x,y,x^y) for x,y in combinations(range(1,4**k),2) if y<x^y and b(x,y)]
    a=graph(v)
    assert set(map(len,a))=={d}
    assert sum(1 for _ in cliques(k,set(range(len(v))),a))==ct
    print('Unrestricted',k,'planes',len(v),'degree',d,'frames',ct)
R=[{i for i,p in enumerate(v) if x in p} for x in range(1,64)]
C=[[1-2*b(x,y) for y in range(1,64)] for x in range(1,64)]
for i,row in enumerate(R):
    for j,col in enumerate(R):
        assert sum(x*y for x,y in zip(C[i],C[j]))==64*(i==j)-1
    for j,q in enumerate(v):
        assert len(row & a[j])==1+sum(C[i][x-1] for x in q)
for i,p in enumerate(v):
    for j,q in enumerate(v):
        s=len(set(p)&set(q))
        r=sum(all(b(x,y)==0 for y in q) for x in p)
        assert len(a[i]&a[j])==r+4*s+8*(i==j)-2*(j in a[i])
print('All entries of the three rank-six incidence identities verified')

for k,d,ct in [(3,2,4),(4,12,40),(5,40,1408)]:
    v=[(x,g(x),x^g(x)) for x in range(1,4**k)
       if unit(x) and x<min(g(x),x^g(x))]
    a=graph(v)
    assert set(map(len,a))=={d}
    frames=list(cliques(k,set(range(len(v))),a))
    assert len(frames)==ct
    print('Fixed G',k,'unit lines',len(v),'degree',d,'frames',len(frames))
    if k==3:continue
    for i,p in enumerate(v):
        for j,q in enumerate(v):
            assert len(a[i]&a[j])==(d if i==j else (2 if k==4 else 12)
                                      if j in a[i] else (4 if k==4 else 8))
    if k==4:
        # A marked line gets 9, its orthogonal neighbors -3, others 1.
        h=[9 if not i else -3 if i in a[0] else 1 for i in range(40)]
        assert all(sum(h[i] for i in f)==0 for f in frames)
        assert all(9+3*x>=0 and 9-x>=0 for x in h)
        print('Every fixed-G four-frame admits the stated common perturbation')

def turn(x,y):
    return y^(x*b(x,y))
def act(w,t):
    for x in reversed(w):
        t=turn(x,t)
    return t
def move(w,i,way):
    x,y=w[i:i+2]
    p=(turn(x,y),x) if way else (y,turn(y,x))
    return w[:i]+p+w[i+2:]
for k,w,depth in [(3,(5,17,20,21,2,8,32),7),(3,(1,2,4,8,16,32,21,21),6),(4,(1,4,16,64,168,162,138,42),7)]:
    V=range(4**k)
    assert all(act(w,t)==g(t) for t in V)
    # Verify global rotation by carrying the rightmost actor to the left.
    same=w
    for _ in w:
        for i in reversed(range(len(w)-1)):
            same=move(same,i,True)
    assert same==tuple(map(g,w))
    words={w}
    queue=deque([(0,w)])
    hits=set(w)
    while queue:
        n,u=queue.popleft()
        if n==depth:break
        for i in range(len(w)-1):
            for way in [False,True]:
                t=move(u,i,way)
                if t in words:continue
                hits.update(t)
                words.add(t)
                queue.append((n+1,t))
    # The starting comparison graph is connected. Repeated crossings
    # force each new name to share the value of one parent.
    conn={w[0]}
    for _ in w:
        conn.update({x for x in w if any(b(x,y) for y in conn)})
    assert conn==set(w)
    allhits=hits|{g(x) for x in hits}|{g(g(x)) for x in hits}
    assert allhits=={x for x in V if x and (len(w)==7 or unit(x))}
    print('F19',k,'pairs, length',len(w),'through depth',depth,
          'words',len(words),'seen',len(hits),'after cyclic conjugation',len(allhits))
