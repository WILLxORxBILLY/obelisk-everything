"""Exact four-name enumeration plus general size and trace checks.
Uses no generated data and needs only Python 3.9+."""
from itertools import product, combinations, permutations
from math import comb, factorial
from collections import deque,Counter
import sys
assert __debug__
sys.path.insert(0,__file__.rsplit('/',1)[0]+'/../execution')
from verify import A,B,C,D,d,e,j,turn,test,run,name,close,apply,axes,I,T,target,wt

V=range(16)
Z=range(64)
prim=(A,B,C,D)
record=(A,B,C,D^d)
past=j^e
menu=record+(e,d,past)
def bit(x):return test(j,x)
def follow(x,w):return run(tuple(q^d if q==D else q for q in w),x)
def minimal(n,k):
    N=n+1
    return sum(comb(N,w)*sum(comb(k,i) for i in range(max(0,w-N+k),min(w,k)+1))
               for w in range(0,N,2))

G=close(prim)
assert len(G)==120
print("The four named turns give 120 permutations.")
assert all(test(x,y)==test(apply(g,x),apply(g,y)) for g in G for x in V for y in V)
for k in range(5):
    def report(x):return x>>(4-k)
    states={(apply(g,x),report(x)) for g in G for x in V}
    clocks={tuple(report(apply(g,x)) for x in V) for g in G}
    assert len(states)==minimal(4,k)
    assert len(clocks)==factorial(5)//factorial(5-k)
    print(k,"historical bits,",len(states),"reachable records,",len(clocks),"history-only labels")
def reach(sources):
    seen={(x,x):() for x in sources}
    queue=deque(seen)
    while queue:
        x,z=queue.popleft()
        for a,b in zip(prim,record):
            t=turn(b,z)
            assert t&15==turn(a,z&15) and test(t,past)==bit(x)
            if (x,t) not in seen:
                seen[x,t]=seen[x,z]+(a,)
                queue.append((x,t))
    return seen
W=reach(V)
reachable={z for x,z in W}
assert len(W)==126 and reachable==set(range(32))-{16}
assert len({z for x,z in reach([x for x in V if wt(x)<=2])})==21
assert all(test(x,y)==test(x&15,y&15) for x in reachable for y in reachable)
assert all(follow(x,w)==z for (x,z),w in W.items())
assert all(z==(z&15)^((bit(z)^bit(x))*d) for x,z in W)
print("All histories represented by",len(W),"source and joint-output pairs.")
print("31 states with all starts, 21 with original weight at most two.")
print("Current charge, two starting charges with opposite answers, shortest named routes")
for y in V:
    print(name(y),*[min(((len(w),name(x),''.join(map(name,w)) or 'idle') for (x,z),w in W.items()
                        if z&15==y and bit(x)==r),default='absent') for r in (0,1)])
readers=[q for q in Z if all(test(q,z)==bit(x) for x,z in W)]
assert set(readers)=={past,past^d}
assert not reachable.intersection(readers)
print("Exact historical probes:",*map(name,readers))
# All extensions compatible with the actions on the blank subspace and the
# trace direction, by enumerating the image of the complementary axis.
for v in (d,e,d^e):
    f=next(w for w in (d,e,d^e) if test(w,v))
    src=prim+(v,f)
    for q in prim:
        q1=q^v if q==D else q
        low=tuple(turn(q1,x) for x in src[:-1])
        possible={z for z in Z if all(test(x,f)==test(y,z) for x,y in zip(src,low))}
        assert possible=={turn(q1,f),turn(q1,f)^v}
        if q==D:assert all(z&15==D for z in possible)
print("All three trace lines give exactly two choices per generator and 48 total lift menus.")

def edge(x):
    # Tree 01 02 03 04 45 56 67, seventh edge identified by complement.
    a,b,c,t,g,h=[int(bool(i&x)) for i in I]
    k=g^t
    return (a^b^c^t,a,b,c,t^h,h^k,k,0)
def mask(x):return sum(1<<i for i,b in enumerate(edge(x)) if b)
def norm(t):return t^255 if t&128 else t
assert len(set(map(mask,Z)))==64
assert all(wt(mask(x))%2==0 and (wt(mask(x)&mask(y))%2)==test(x,y) for x in Z for y in Z)
for i,q in enumerate(menu):
    a,b=[(0,1),(0,2),(0,3),(0,4),(4,5),(5,6),(6,7)][i]
    assert mask(q)==norm(1<<a|1<<b)
edges=axes(menu)
assert edges=={q for q in Z if wt(mask(q)) in (2,6)}
assert len(edges)==28
assert all({run((q,),x) for x in edges}==edges for q in edges)
assert turn(j,D^d) not in edges and D not in edges
for extension in (record,record+(d,e),menu):
    maps=close(extension)
    assert target not in maps
    print("Controls",*map(name,extension),":",len(maps),"maps, no hidden exchange")
assert len(maps)==40320
assert all(len(axes(menu+(q,)))==63 for q in Z if q and q not in edges)
assert all(run((D^d,e,d,past,D,past,d,e,D^d),x)==turn(j,x) for x in Z)
print("All 35 missing nonzero axes individually suffice. Nine-turn word checked on 64 inputs.")

# In the minimal isometric case, a probe tracking the past is conserved.
# From all 48 variants, test the 31 visible outputs by enumerating the
# union of branches as labelled by their initial answer.
for v in (d,e,d^e):
    for twists in product((0,1),repeat=4):
        def move(i,x):
            q=prim[i]^(v if i==3 else 0)
            return T[q][T[v][x] if twists[i] else x]
        assert all(move(i,x)==T[prim[i]^(v if i==3 else 0)][x]
                   for i in range(4) for x in Z if not test(x,v))
        assert all(move(i,move(i,x))==x for i in range(4) for x in Z)

for n in (4,6,8,10):
    full=(1<<n)-1
    coords=tuple(1<<k for k in range(n))
    def b(x,y):return (wt(x&y&full)+wt(x&full)*wt(y&full))%2
    def cycle(x):
        for i in coords:
            if b(x,i):x^=i
        return x
    assert {x^cycle(x) for x in range(full+1)}==set(range(full+1))
    for k in range(1,n+1):
        m=(1<<k)-1
        counts=Counter(wt(x)+(wt(x)%2) for x in range(full+1))
        seen={(wt(x)+(wt(x)%2),x&m) for x in range(full+1)}
        assert sum(counts[a] for a,_ in seen)==minimal(n,k)
        assert {(x^cycle(x))&m for x in range(full+1)}==set(range(m+1))
        for x in range(full+1):
            y=x
            r=0
            for i in coords:
                if b(y,i):y^=i;r^=i&m
                assert r==(x^y)&m
    print("n =",n,"one-bit state count",minimal(n,1),"all historical coordinates",minimal(n,n),
          "full cycle, every k checked")
