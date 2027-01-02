"""Same 10 cases as the moving atlas. Check the braid interface independently."""
from itertools import product,permutations,combinations
from collections import Counter
import numpy as np
import replay as w

# The ten columns, now placed in the two ordered sets of fusion labels.
cases=[205,242,132,96,219,24,144,72,88,152]
dual=[37,38,33,6,36,231,9,18,115,143]
rows=[22,41,73,134,97,146,148,104]
def read(a,x):return (x&a).bit_count()%2
def B(a):return sum(read(a,r)<<i for i,r in enumerate(rows))
assert list(map(B,dual))==cases
def code(a):return tuple(read(a,x) for x in cases)
def turn(a,x):return x^(a if read(x,B(a)) else 0)
C=list(map(code,range(256)))
assert len(set(C))==256 and all(sum(t[:5])%2==sum(t[5:])%2==0 for t in C)
for a,b in product(range(256),repeat=2):
    assert sum(x*y for x,y in zip(C[a],C[b]))%2==read(a,B(b))
charged=[a for a in range(256) if sum(C[a])%4==2]
assert Counter(sum(C[a]) for a in charged)=={2:20,6:100}
simul=[x^y for x,y in product(cases[:5],cases[5:])]
assert len(set(simul))==25
keep=[]
for a in charged:
    moved=[B(turn(a,x)) for x in dual]
    assert all(read(turn(a,b),x)==C[b][i] for i,x in enumerate(moved) for b in range(256))
    assert len(set(moved)&set(cases))==(10 if sum(C[a])==2 else 4)
    if {x^(B(a) if read(a,x) else 0) for x in simul}==set(simul):keep.append(a)
assert len(keep)==20
print('Ten-case bank: all 65536 polar entries, 120 dual transports, 20 fixed-table turns.')
# One six-strand residue action in the five resolved pair lines.
# (chi,v) columns after the integral gauge are proportional to (1,1),(1,-a).
T=np.eye(5,dtype=int)[:,[1,2,3,0,4]]
T[4,3]=1;T[0,4]=1;T[4,4]=3
V=np.array([[0,1,0,0,0],[0,0,1,0,0],[0,0,0,1,0],[4,0,0,0,2],[2,0,0,0,3]])
assert np.array_equal(V@T%5,np.eye(5))
G=[V@np.array([[sum(z) for z in y] for y in w.G[i]]).T@T%5 for i in range(1,6)]
todo=[np.eye(5,dtype=int)];gr={}
while todo:
    x=todo.pop()
    if x.tobytes() in gr:continue
    gr[x.tobytes()]=x
    todo.extend(x@g%5 for g in G)
mono=[x for x in gr.values() if np.count_nonzero(x)==5]
perms={tuple(np.argmax(x,axis=0)) for x in mono}
assert (len(gr),len(mono))==(720,48)
assert perms=={(0,*h,4) for h in permutations((1,2,3))}
# In characteristic zero, the six code-preserving adjacent pair exchanges
# (including swaps of blocks below via naturality) need no approximate gates.
for i,j in [(1,1),(3,3),(5,2)]:
    assert np.array_equal(G[i-1],np.diag([4 if t in (0,j) else 1 for t in range(5)]))
print('Six-strand reduction, image and monomial subgroup:',len(gr),len(mono))
# All perfect matchings reached by the twelfth-strand vacuum cup test.
def matchings(points):
    if not points:
        yield ()
        return
    for j in range(1,len(points)):
        for m in matchings(points[1:j]+points[j+1:]):
            yield ((points[0],points[j]),)+m
def loops(m):
    comp=list(range(6))
    for i,j in m:
        x,y=comp[i//2],comp[j//2]
        comp=[x if a==y else a for a in comp]
    return len(set(comp))
hist=Counter(loops(m) for m in matchings(tuple(range(12))))
assert sum(hist.values())==10395 and hist[6]==1
assert all(pow(3,2*(h-6),5)!=0 for h in hist)
print('Cup contractions by loop count:',sorted(hist.items()))
labels=[(0,0,0),(0,1,1),(1,1,0),(1,0,1),(1,1,1)]
L=[x+y for x,y in product(labels,repeat=2)]
allowed=set()
for h in permutations(range(6)):
    q=[tuple(x[i] for i in h) for x in L]
    if set(q)==set(L):allowed.add(tuple(L.index(t) for t in q))
assert len(allowed)==72
realized=[a for a in keep if tuple(simul.index(x^(B(a) if read(a,x) else 0)) for x in simul) in allowed]
assert len(realized)==6
def signs(c):return tuple(x^y for x,y in product(c[:5],c[5:]))
D={tuple(sum(b*(1-x) for b,x in zip(h,t))%2 for t in L) for h in product(range(2),repeat=6)}
assert len(D)==64
assert {c for c in C if signs(c) in D or tuple(1-v for v in signs(c)) in D}=={c for c in C if c[4]==c[9]==0}
print('12 strands: 72 label permutations, 64 sign patterns, executable turn masks:',realized)
