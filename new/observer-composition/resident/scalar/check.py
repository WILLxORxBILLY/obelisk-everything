"""An independent direct-matrix audit. The order of the ten input bits is
lexicographic triples among the first five standard axes, least bit first."""
from collections import Counter
from itertools import combinations, permutations, product
from functools import reduce
from operator import xor
from pathlib import Path
import json
if not __debug__:
    raise RuntimeError('Run with assertions enabled')
def total(xs):
    return reduce(xor,xs,0)
def dot(a,b):
    return (a&b).bit_count()%2
E = [1<<i for i in range(6)]
U = 63
triples = list(combinations(range(5),3))
pairs = [i^j for i,j in combinations(E,2)]
bits = [[i for i in range(6) if x>>i&1] for x in range(64)]

# One basis element of the alternating defect flips all triples in a
# four-set containing the last coordinate. Unit contractions then vanish.
def tensor(d):
    m = [[i if i==j else 0 for i in E] for j in E]
    for bit,vertices in enumerate(triples):
        if (d>>bit)&1:
            for i,j,k in permutations((*vertices,5),3):
                m[i][j] ^= E[k]
    assert [total(row) for row in m]==E
    return m
mat = [tensor(d) for d in range(1024)]
def mul(d,x,y):
    return total(mat[d][i][j] for i in bits[x] for j in bits[y])
def error(d,x,y):
    w = mul(d,x,y)
    return mul(d,x,w)^w
def ok(d,x):
    return all(error(d,x,y)==0 for y in E)
basis = [d for d in range(1024) if all(ok(d,x) for x in E)]
G = [d for d in basis if all(ok(d,x) for x in pairs)]
F = [d for d in basis if d not in G]
assert len(G)==32 and len(F)==20
# Rebuild the frame orbit directly. For an unordered orthonormal list,
# sharing a common coordinate in a triple contributes exactly its cubic term.
def frames(n,last=0,fr=()):
    if len(fr)==n:
        yield fr
        return
    for v in range(last+1,1<<n):
        if dot(v,v) and not any(dot(v,w) for w in fr):
            yield from frames(n,v,fr+(v,))
A = {}
for f in frames(6):
    d = sum(total(int(v&k==k) for v in f)<<i for i,t in enumerate(triples)
            for k in [sum(E[j] for j in t)])
    assert d not in A
    assert all(mul(d,x,y)==total(v for v in f if dot(v,x) and dot(v,y))
               for x in E for y in E)
    A[d] = f
assert sorted(A)==G

# Verify the odd-split normal form, including all selectors and all columns.
def proj(a,x):
    return (a&x) ^ dot(a,x)*a
def side(a):
    return sum((sum((a>>j)&1 for j in t)>=2)<<i for i,t in enumerate(triples))
split = {side(a):a for a in range(64) if a.bit_count()==3}
assert sorted(split)==F
for d,a in split.items():
    for x,y in product(range(64),E):
        p,q = proj(a,x),proj(a^U,x)
        assert mul(d,x,y)==((x&y)^dot(x,U)*proj(a,y)^dot(y,U)*p^dot(p,y)*U)
        assert error(d,x,y)==(dot(p,y)*q^dot(q,y)*p)
    for x in range(64):
        assert ok(d,x)==(not proj(a,x) or not proj(a^U,x))

# Scalar first reads are normalized by subtracting the known coordinate
# product. Repeat discrepancies use no subtraction from a reference.
def first(d,q):
    x,y,z = q
    return dot(mul(d,x,y)^(x&y),z)
def repeat(d,q):
    x,y,z = q
    return dot(error(d,x,y),z)
def word(d,p):
    return sum(first(d,q)<<i for i,q in enumerate(p))
def truth(S,f):
    return sum(f(d)<<i for i,d in enumerate(S))
def rows():
    # x,y,z mod the unit suffice. Scalar triple order matters for x only.
    # Include 0, coincident y and z, and all linearly dependent triples.
    coeff = [1<<k for k in range(10)]
    for x in range(32):
        cols = {d:[mul(d,x,y)^(x&y) for y in range(32)] for d in coeff}
        err = {d:[error(d,x,y) for y in range(32)] for d in F}
        for y,z in product(range(32),repeat=2):
            c = total(k*dot(cols[k][y],z) for k in coeff)
            d = truth(F,lambda a:dot(err[a][y],z))
            yield c,d
couplings = set(rows())
C = {c for c,d in couplings if c}
D = {d for c,d in couplings}
cg = {c:truth(G,lambda x:dot(c,x)) for c in C|{0}}
cf = {c:truth(F,lambda x:dot(c,x)) for c in C|{0}}
assert len(C)==155
assert Counter(d.bit_count() for d in D)=={0:1,8:15,12:15}
assert Counter((cg[c].bit_count(),cf[c].bit_count(),dot(c,1023)) for c in C)=={
    (16,10,1):80,(8,8,0):45,(16,0,0):15,(24,8,0):15}
assert len(set(cg.values()))==156
paired = Counter((cg[c].bit_count(),d.bit_count()) for c,d in couplings)
assert max(k for n,k in paired if n==16)==8
print('Coupled (first weight on frames, repeat weight on splits) row counts',sorted(paired.items()))

# Whole-map pair tests are the hitting problem on proper odd cuts.
badrows = {d:sum((not ok(d,x))<<j for j,x in enumerate(pairs)) for d in F}
prices = [sum(all(row&s for row in badrows.values()) for s in range(1<<15) if s.bit_count()==n)
          for n in range(4)]
assert prices==[0,0,0,255]

# C-only verdict prices.
verdict = [(3,5,9),(3,12,17),(3,8,17),(2,12,21)]
assert {word(d,verdict) for d in F}.isdisjoint({word(d,verdict) for d in G})
def classify(d):
    p = [(3,12,21)]
    if first(d,p[0]):
        p += [(1,2,12),(3,12,16)]
    else:
        p += [(1,10,16),(2,5,24)]
    return word(d,p)
assert {classify(d) for d in F}.isdisjoint({classify(d) for d in G})
diff = {x^y for x in G for y in F}
blind = [truth(sorted(diff),lambda a:1-dot(c,a)) for c in C]
assert len(diff)==320 and all(a&b&c for a,b,c in combinations(blind,3))
# Additional independent lower bound on adaptive 2, checking all first rows
# and every second query in the zero branch. Zero itself is a frame.
assert all(not any((cg[b]&~cg[a])==0 and (cf[a]|cf[b])==(1<<20)-1 for b in C) for a in C)
witness = [(3,4,8),(21,3,12)]
assert all(sum(repeat(d,t) for t in witness)==(d in F) for d in basis)
print('Verdict verified, C only fixed 4 / adaptive 3. Repeat discrepancy fixed 2 / adaptive 2.')

# Joint certificate with actual discrepancies on every refused candidate.
# The final adaptive launch and reader share the first three equalities.
starters = [(1,2,4),(3,5,8),(3,9,16),(5,9,17)]
def route(i):
    return (21,3,12) if i&7 in (0,7) else (3,12,17)
def alternate(i):
    if i in (0,7):
        return (21,3,12)
    if i in (3,4,8,11,12,15):
        return (3,12,16)
    return (3,4,8)
def adapt(d,router=route):
    i = word(d,starters)
    q = router(i)
    return i+16*first(d,q),repeat(d,q)
routes = []
for i in range(16):
    g = [d for d in G if word(d,starters)==i]
    f = [d for d in F if word(d,starters)==i]
    assert len(g)==2
    routes.append(dict(index=i,frames=g,invalid=f,last=route(i)))
for router in [route,alternate]:
    assert {adapt(d,router) for d in G}=={(i,0) for i in range(32)}
    assert all(adapt(d,router)[1]==1 for d in F)
chain = [(3,4,9),(5,3,16),(10,6,18),(1,2,8),(3,12,17)]
assert {word(d,chain) for d in G}==set(range(32))
assert all(any(repeat(d,q) for q in chain[:3]) for d in F)
print('Joint evidence, 5 first calls with 3 fixed or 1 adaptive repeated call, all 52 candidates checked.')

# Output-only prices. Complete diagnosis retains even the hidden split orientation.
six = [(3,5,17),(5,8,19),(6,9,17),(3,12,17),(4,10,18),(5,9,18)]
seven = [(5,11,16),(4,10,18),(2,9,17),(1,2,16),(2,13,16),(3,12,20),(5,10,19)]
assert len({word(d,six) for d in G})==32
assert {word(d,six) for d in G}.isdisjoint({word(d,six) for d in F})
assert len({word(d,seven) for d in basis})==52
# Count row-reduced bases with increasing leading (=highest) bit.
blocked = {x^y for x in basis for y in basis}
count = [0]*4
def kernels(allowed,space,depth):
    for i,x in enumerate(allowed):
        count[depth] += 1
        assert depth<3
        pivot = 1<<(x.bit_length()-1)
        coset = [x^a for a in space]
        updated = [y for y in allowed[i+1:] if not y&pivot and
                   all((y^z) not in blocked for z in coset)]
        kernels(updated,space+coset,depth+1)
kernels([x for x in range(1024) if x not in blocked],[0],0)
assert count==[552,25920,54720,0]
def tree(ds,k):
    if len(ds)==1:
        return ds[0]
    for _,q in sorted((abs(len(ds)-2*sum(first(d,t) for d in ds)),t) for t in canonical):
        children = [[d for d in ds if first(d,q)==i] for i in range(2)]
        if min(map(len,children))>0 and max(map(len,children))<=1<<(k-1):
            return [q]+[tree(ch,k-1) for ch in children]
    raise AssertionError('greedy diagnostic failed')
canonical = {}
for q in combinations(range(1,32),3):
    m = total((1<<i)*first(1<<i,q) for i in range(10))
    if m:
        canonical.setdefault(m,q)
canonical = list(canonical.values())
decision = tree(basis,6)
for d in basis:
    node = decision
    for _ in range(6):
        if isinstance(node,list):
            node = node[1+first(d,node[0])]
    assert node==d
print('Full diagnosis fixed 7 versus adaptive 6. Difference-free kernel counts',count)
cases = [dict(d=d,frame=A.get(d),side=split.get(d),code=adapt(d)[0],mismatch=adapt(d)[1],
              first=word(d,chain),repeat=[repeat(d,q) for q in chain[:3]]) for d in basis]
out = dict(cases=cases,starters=starters,routes=routes,fixed=chain,diagnostic=decision,
           six=six,seven=seven,pairCounts=prices,subspaces=count,
           weights=[[n,k,c] for (n,k),c in sorted(paired.items())])
data = json.dumps(out,sort_keys=True,separators=(',',':'))+'\n'
file = Path('prices.json')
import sys
if '--record' in sys.argv:
    file.write_text(data)
assert file.read_text()==data

# Adversary may swap spurious products between completed chains.
probe = (21,3,12)
hostile = [(3,5,9),(3,5,17),(3,9,17),(5,9,17),(1,2,4)]
assert {word(d,hostile) for d in G}==set(range(32))
assert all(not word(d,hostile[:4]) for d in F)
assert {d for d in G if not word(d,hostile[:4])}=={0,1023}
assert all(first(d,probe)^repeat(d,probe)==1 for d in F)
assert all(first(d,probe)^repeat(d,probe)==0 for d in [0,1023])
assert all(not (cf[c]==(1<<20)-1) for c in C)
print('Switching spurious product between chains, seven calls sharp. The last second bit is always one on spurious chains.')
x,y,z = probe
assert word(7,hostile)==word(1023,hostile)==16
m = mul(7,x,y)
assert m==61 and mul(25,x,m)==16
assert first(7,probe)==first(1023,probe)==0
assert dot(mul(7,x,m),z)==1 and dot(mul(25,x,m),z)==0
assert 7 in F and 25 in F
