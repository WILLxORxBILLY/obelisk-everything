"""B03c full witness, in archived site order. No import from its enumerator."""
import itertools
from collections import Counter
from bank import Basis, bits
def span(rows):
    s={0}
    for r in rows:s.update([x^r for x in s])
    return s
def rank(vs):
    b=Basis()
    for v in vs:b.add(v)
    return len(b.cols)

X=span([16511,8343,4316,2233,1227,754,430])
Z=span([16511,8910,5097,2874,1437])
bx=[14848,4992,3712,2635,8505,9308,26705]
bz=[5748,22700,12583,1437,17890]
assert span(bx)==X and span(bz)==Z
def degree(rows):return max(sum(v>>j&1 for v in rows) for j in range(15))
assert degree(bx+bz)==5 and max(v.bit_count() for v in bx+bz)==7
assert min(v.bit_count() for v in Z if v)==7
assert min(v.bit_count() for v in X if v)==4 and rank(v for v in X if v.bit_count()<6)==3
print("15 sites: ordinary weights",Counter(v.bit_count() for v in bx+bz),"degree",degree(bx+bz))
def cols(rows):return [sum((v>>j&1)<<i for i,v in enumerate(rows)) for j in range(15)]
V=[v for v in Z if v.bit_count()==8]
assert len(V)==15 and rank(V)==4
r=Basis()
for v in sorted(V):r.add(v)
c=cols(r.cols)
assert sorted(c)==list(range(1,16))
def perm(p,v):return sum(1<<p[j] for j in bits(v))
G=[]
for t in itertools.permutations(V,4):
    if rank(t)<4: continue
    p=[c.index(v) for v in cols(t)]
    if all(perm(p,x) in X for x in bx): G.append(p)
assert len(G)==168
def options(S):
    s=S-{0}
    orbits=[]
    while s:
        v=min(s)
        o={perm(p,v) for p in G}
        s-=o
        orbits.append(o)
    print('orbits (weight,count,rank)',[(min(o).bit_count(),len(o),rank(o)) for o in orbits])
    return [set().union(*u) for k in range(1,len(orbits)+1) for u in itertools.combinations(orbits,k)
            if rank(set().union(*u))==rank(S)]
xs,zs=options(X),options(Z)
for w in (7,8,15):
    print('invariant CSS at W',w,'min (degree,rows)',min((degree([*x,*z]),len(x)+len(z)) for x in xs for z in zs if max(v.bit_count() for v in x|z)<=w))
def mixed():
    # orbit choices with multiplicities removed. Each element counts a Y once.
    s={x|z<<15 for x in X for z in Z}-{0}
    candidates=[]
    while s:
        w=min(s)
        o={perm(p,w&32767)|(perm(p,w>>15)<<15) for p in G}
        s-=o
        supports=[(v&32767)|(v>>15) for v in o]
        cost=[sum(v>>j&1 for v in supports) for j in range(15)]
        if max(cost)>28: continue
        b=Basis()
        for v in sorted(o):b.add(v)
        candidates.append((supports[0].bit_count(),cost,b.cols,w,len(o)))
    for W in [7,8,15]:
        items=[a for a in candidates if a[0]<=W]
        best=(29,5000,[])
        def visit(start,deg,rows,reps,size):
            nonlocal best
            if (max(deg),size)>=best[:2]: return
            if len(rows)==12:
                best=max(deg),size,reps
                return
            for i in range(start,len(items)):
                _,inc,gen,w,n=items[i]
                d=[a+b for a,b in zip(deg,inc)]
                if max(d)>best[0]: continue
                b=Basis()
                for v in rows+gen:b.add(v)
                if len(b.cols)>len(rows): visit(i+1,d,b.cols,reps+[w],size+n)
        visit(0,[0]*15,[],[],0)
        print('mixed W',W,'degree, size, reps',best)
mixed()
