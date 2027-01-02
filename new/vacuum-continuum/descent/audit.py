"""Independent finite checks. All arithmetic here is exact."""
from itertools import combinations,product
from pathlib import Path
from collections import Counter
from functools import reduce
import json,sys
assert __debug__
dest=Path(sys.argv[1])
def xor(a):return reduce(int.__xor__,a,0)
def q(x):return int(x.bit_count()%4 in (1,2))
def B(x,y):return q(x)^q(y)^q(x^y)
def C(x,y):return sum((x>>i).bit_count() for i in range(8) if y>>i&1)%2
def mul(a,b):return (a^b)^(C(a&255,b&255)<<8)
V=range(256)
G=range(512)
assert all(C(x,x)==q(x) for x in V)
assert all(C(x,y)^C(y,x)==B(x,y) for x in V for y in V)
# All singular subspaces, extending by one independent vector.
sing=[x for x in V if not q(x)]
spaces=[{frozenset([0])}]
while len(spaces[-1])>0:
    nxt=set()
    for U in spaces[-1]:
        for x in sing:
            if x not in U and all(not q(x^u) for u in U):
                nxt.add(U.union(x^u for u in U))
    spaces.append(nxt)
counts=list(map(len,spaces[:-1]))
assert counts==[1,135,1575,2025,270]
print('singular spaces by dimension',counts)
# Sparse unmatched test, one grade family removed at a time.
tested=[x for x in V if x.bit_count() in (1,2)]
for d in tested:
    def alt(x):
        return q(x)^int((x&d)==d and (d.bit_count()==2 or ((x^d).bit_count()%2==0)))
    assert [x for x in [0]+tested if alt(x)!=q(x)]==[d]
    swapped=[(i,j) for i,j in combinations(range(8),2) if not (alt(1<<i)^alt(1<<j)^alt((1<<i)+(1<<j)))]
    assert len(swapped)==(7 if d.bit_count()==1 else 1)
    assert all((d&((1<<i)|(1<<j)))==d for i,j in swapped)
assert all(len({min(x^u for u in U) for x in [0]+[1<<i for i in range(8)]})==9 for U in spaces[4])
print('sparse promise, removals tested',len(tested),'packing on every maximal singular space passed')
# Enumerate the one-sided machines with a nested choice of stabilizer.
H={0}; models=[]
for r in range(5):
    if r:H|={mul(h,[15,51,85,255][r-1]) for h in H}
    assert len(H)==1<<r and H&{256}==set()
    reps=[min(mul(h,g) for h in H) for g in G]
    assert len(set(reps))==512>>r
    assert all(reps[mul(reps[g],1<<i)]==reps[mul(g,1<<i)] for g in G for i in range(8))
    # Compare transformations of every word class on every coset.
    roots=sorted(set(reps))
    maps={tuple(reps[mul(y,g)] for y in roots) for g in G}
    assert len(maps)==512 and all(len(set(z))==len(roots) for z in maps)
    assert all(reps[mul(g,g)]==reps[q(g&255)*256] for g in G)
    left=[g for g in V if all(reps[mul(g,h)]==reps[g] for h in H)]
    assert left==[g for g in V if not any(B(g,h&255) for h in H)]
    assert len(left)==256>>r
    models.append(dict(r=r,states=len(roots),left=len(left),lifts=sorted(H),reps=reps))
    print('r, states, distinct actions, left grades',r,len(roots),len(maps),len(left))
# Recheck every directed increment equation directly from its word.
basis=Path('basis.tsv').read_text().splitlines()[1:]
def rank(a):
    piv={}
    for x in a:
        while x:
            i=x.bit_length()
            if i not in piv:piv[i]=x;break
            x^=piv[i]
    return len(piv)
rows=[]; depths=[]
for s in basis:
    w,x,b=s.split()
    a=0;g=0
    for i in w+w:
        j=int(i)-1
        a^=1<<((g&255)*8+j)
        g=mul(g,1<<j)
    assert g==int(b)*256==q(int(x))*256
    rows.append(a);depths.append(len(w))
assert rank(rows)==1793
ranks=[sum(k<=d for k in depths) for d in range(1,9)]
print('basis half-length letters',sum(depths),'replayed letters',2*sum(depths))
# Full native path bank
graph=json.loads(Path('data/graph.json').read_text())
for x in V:assert graph[x]==[x^(3<<i) for i in range(7) if (x>>i)&3 in (1,2)]
menu=json.loads(Path('data/menu.json').read_text())
A=[tuple(w) for w in menu['paths']]
seq=[(85,)];prices=[]
f=[int(x==85) for x in V]
for i in range(1,19):
    f=[sum(f[y] for y in graph[x]) for x in V]
    if i%2==0:prices.append(f[85])
    if i<=4:seq=[u+(y,) for u in seq for y in graph[u[-1]]]
assert A==[w[1:-1] for w in seq if w[-1]==85] and len(A)==109
assert prices[-1]==207251920759
def mix(x,a):return xor(v for j,v in enumerate(x) if a>>j&1)
# All 512 square time wirings on the actual four-hit fibre.
cols=[[sum(q(mix(x,a)^mix(y,a))<<i for i,y in enumerate(A)) for x in A] for a in range(8)]
cube=[A.index(tuple(85^(3 if t%2 else 0)^(15 if s>>(t-1)&1 else 0) for t in range(1,4))) for s in range(8)]
hist=Counter()
for W in product(range(8),repeat=3):
    g=rank([xor(w for w in W if w>>i&1) for i in range(3)])
    answers=[u^v^w for u,v,w in zip(*(cols[a] for a in W))]
    assert (len(set(answers))==109)==(g==3)
    assert len({answers[i] for i in cube})==2**g
    hist[(g,len(set(answers)))]+=1
print('all 3x3 wirings by Gram rank', [sum(v for (g,k),v in hist.items() if g==i) for i in range(4)])
# Adaptive selection of legal probe returns.
R=[a^b^c for a,b,c in zip(cols[1],cols[2],cols[4])]
indices=[A.index(tuple(w)) for w in menu['menu']]
assert len({tuple((x>>i)&1 for i in indices) for x in R})==109
U=(1<<109)-1
def tree(u,d):
    if u.bit_count()==1:return u.bit_length()-1
    if u.bit_count()>1<<d:return None
    for _,i in sorted((abs(2*(x&u).bit_count()-u.bit_count()),i) for i,x in enumerate(R)):
        b=u&R[i]
        if b and b!=u:
            l=tree(u^b,d-1)
            if l is not None:
                r=tree(b,d-1)
                if r is not None:return [i,l,r]
    return None
T=tree(U,7)
depth=[]
for j,x in enumerate(R):
    t=T;k=0
    while isinstance(t,list):k+=1;t=t[1+((x>>t[0])&1)]
    assert t==j
    depth.append(k)
assert max(depth)==7
# If seven fixed probes suffice every restriction to d probes has cells <= 2^(7-d).
choices=[x for x in R if 45<=x.bit_count()<=64]
assert len(choices)==30
nodes=[0]*8
def ruleout(cells,start,d):
    nodes[d]+=1
    assert d<7
    for i in range(start,len(choices)-(6-d)):
        x=choices[i]
        parts=[b for a in cells for b in [a&x,a&~x] if b]
        if max(map(int.bit_count,parts))<=1<<(6-d):
            ruleout(parts,i+1,d+1)
ruleout([U],0,0)
print('fixed 7 rejected, viable prefixes with enough remaining indices',nodes)
print('fixed optimum 8 probes',indices,'adaptive optimum 7 depth counts',dict(sorted(Counter(depth).items())))
# Price and upper/lower controls in the original time-aligned experiment
print('even return prices',prices)
dest.write_text(json.dumps(dict(models=models,ranks=ranks,counts=counts,paths=A,indices=indices,tree=T,
    distribution=sorted([g,k,v] for (g,k),v in hist.items()),prices=prices),sort_keys=True,separators=(',',':'))+'\n')
print('PASS')
