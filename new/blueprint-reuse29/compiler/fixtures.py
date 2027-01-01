from receiver import *
from orbits import Orbit
from pathlib import Path
import json,random
here=Path(__file__).resolve().parents[1]
g=json.loads((here/'wiring/graph.json').read_text())
links={(a,b):e for e in g['edges'] for a,b in [(e['x'],e['y']),(e['y'],e['x'])]}
def two(t,i,j,site,z):
    for f in (i,j):f()
    t.tap(site,z)
    for f in (j,i):f()
def hard(n,m,edges,wiring=False):
    # For both contracts retain the two pin equations by persistent taps.
    t=Tape()
    for i in range(n+m+len(edges)):t.add(3)
    def equation(terms,val):
        if wiring:
            assert len({s for _,s in terms})==1
            xy=terms[0][1];site=6+xy
            route=[1,7,8,0,1]
            # The two unused sectors take the first endpoint (fixed submenu).
            moves=[];offset=0
            for i,s in terms:
                for a,b in zip(route,route[1:]):
                    r=links[a,b]['raw']
                    masks=[r[0]*0x010100+x for x in (r if len(r)==3 else r*3)]
                    assert len(masks)==3
                    moves.append((i,masks));offset^=(masks[0]>>site)&1
            for i,x in moves:t.use(i,x)
            t.tap(site,val^offset)
            for i,x in reversed(moves):t.use(i,x)
        else:
            for i,s in terms:t.interval(i,1-s)
            t.tap(1,val)
            for i,s in reversed(terms):t.interval(i,1-s)
    for i in range(n):equation([(i,1)],0)
    for i in range(n,n+m):equation([(i,0)],1)
    for k,(i,j) in enumerate(edges,n+m):
        equation([(i,0),(k,0)],1)
        equation([(n+j,1),(k,1)],0)
    return t

def brute(t):
    words={}
    for w in product(*[range(len(z)) for z in t.layers]):
        m=t.play(w)
        if m and m[0]==t.target:words[w]=m[1]
    return words

def verify(t):
    d=brute(t);u=Orbit(t);v=Orbit(t,True)
    assert len(u.space)==len(v.space) and all(not v.space.reduce(g)[0] for g in u.space.gens())
    for p in (u,v,Plan(t),Plan(t,False)):
        n=len(d)
        assert p.result==(n,sum(d.values()),n%2,n>0)
        assert {p.choose(k)[0] for k in range(n)}==set(d)
        for a in (-1,n):
            try:p.choose(a)
            except ValueError:pass
            else:raise AssertionError('rank')
    return u

def bridge(n):
    # Two congruent blocks across a cut. Chronological interval/read count O(n).
    t=Tape()
    for _ in range(2*n):t.add(2)
    for i in range(n):
        two(t,lambda:t.interval(i,0),lambda:t.interval(n+i,0),0,0)
    return t

def family(n):
    # Every midpoint before the last binary cover has full rank. The three-way
    # choices become projected duplicates only after the binary directions go.
    t=Tape()
    for j in [3]*n+[2]*(2*n):t.add(j)
    for i in range(n):
        for k in [0,1]:
            two(t,lambda:t.interval(i,1-k),lambda:t.interval(n+2*i+k,1),1,k)
    return t
def cascades(n):
    t=Tape();t.add(2)
    for i in range(n-1):t.add(4)
    # Histograms of later blocks before projection are (2,0,1,1)
    # with indices 00,01,10,11. No global period until the preceding pivot dies.
    for i in range(n):
        t.use(i,[0,1] if i==0 else [0,0,1,1])
        if i+1<n:t.use(i+1,[0,0,0,1])
        t.tap(0,0)
        if i+1<n:t.use(i+1,[0,0,0,1])
        t.use(i,[0,1] if i==0 else [0,0,1,1])
    return t
def scale(n):
    t=Tape()
    # Independent labels on two-state controls with state parity, reused across two neighbouring taps
    for i in range(n):
        t.add([Edge(a,(a^(j==1)) if i<n-1 else 0,1+(j==2)+a) for a in range(2) for j in range(3)])
    for i in range(1,n):
        two(t,lambda:t.use(i-1,[0,1,3]*2),lambda:t.use(i,[0,1,3]*2),i%2,i%3==1)
    return t

def main():
    rng=random.Random(301207)
    for z in range(200):
        t=Tape()
        for i in range(4):
            if z%3==0:t.add(2)
            elif z%3==1:t.add([Edge(0,0,rng.randrange(4)) for _ in range(3)])
            else:t.add([Edge(rng.randrange(2),rng.randrange(2),rng.randrange(3)) for _ in range(4)])
        for _ in range(7):
            i=rng.randrange(4);t.use(i,[rng.randrange(4) for e in t.layers[i]])
            if rng.randrange(3):t.tap(rng.randrange(2),rng.randrange(2))
        verify(t)
    print('200 mixed tapes checked both pivot orders, unranking, inverse and every accepted history')
    t=Tape();t.add([Edge(0,0,0),Edge(0,0,8)]);t.interval(0,0);t.tap(0,0)
    assert verify(t).result==(1,0,1,True)
    t.tap(0,1);assert verify(t).count==0
    t=Tape();t.add(3);t.interval(0,0);t.tap(0,0);t.tap(1,1)
    u=verify(t);assert u.plan.hwidth[0]==1 and not u.plan.count
    print('Zero mass reachable, contradictory taps empty, affine phantom 01 removed')
    for w in [False,True]:
        for i in range(16):
            es=[(j//2,j%2) for j in range(4) if i>>j&1]
            t=hard(2,2,es,w)
            want=sum(not any(x[a]&x[2+b] for a,b in es) for x in product(range(2),repeat=4))
            assert verify(t).count==want
        print('Wiring' if w else 'Interval','K22',len(t.events),'events',t.d,'pins',Plan(t).summary())
    for f in [bridge,family,cascades,scale]:
        verify(f(2));verify(f(3))
        for n in (4,8,64):
            t=f(n);p=Orbit(t)
            if f!=scale:assert p.count=={bridge:2**n,family:3**n,cascades:2**(n-1)}[f]
            try:old=Plan(t,False,4000).summary()['peak']
            except OverflowError:old='cutoff'
            for x in (0,p.count-1):p.choose(x)
            print(f.__name__,n,'raw peak',old,'rank',len(p.rep),'copies',p.scale,'count',p.count,'mass',p.mass,'reduced',p.plan.summary())
if __name__=='__main__':main()
