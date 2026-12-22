"""Independent verification by constructing real Pauli labels, without the swap equations."""
from pathlib import Path
from itertools import combinations
from collections import Counter
import json
D=json.loads(Path('boundary.json').read_text())
M=json.loads(Path('lines.json').read_text())
assert __debug__ and M==D['lines']
# Exponents of i for products in the binary order I X Z Y
phase=[[0,0,0,0],[0,0,3,1],[0,1,0,3],[0,3,1,0]]
def p(a,b):return sum(phase[a>>k&3][b>>k&3] for k in (0,2,4))%4
f=D['zero']['perm']; neg=set(D['zero']['negative'])
assert sorted(f)==list(range(64)) and f[0]==0 and 0 not in neg
for a,b,c in M:
    assert a^b==c and p(a,b)%2==0
    assert f[a]^f[b]==f[c] and p(f[a],f[b])==2*(len(neg&{a,b,c})%2)
print('Signed zero permutation checked directly on all 26 products.')
rels=[(1<<a)|(1<<b)|(1<<c) for a,b,c in M]
piv={};dep=[]
for i,row in enumerate(rels):
    q=1<<i
    while row:
        b=row&-row
        if b not in piv:
            piv[b]=row,q;break
        A,h=piv[b]
        row^=A;q^=h
    if row==0:dep.append(q)
assert dep==[D['core']]
# Isometry by symplectic elimination on the six original generators
def basis(k):
    H=[0]*6;t=0
    for a,b in combinations(range(6),2):
        if k>>t&1:H[a]|=1<<b;H[b]|=1<<a
        t+=1
    def pair(a,b):return sum(bin(b&h).count('1') for i,h in enumerate(H) if a>>i&1)%2
    v=[1<<i for i in range(6)]
    coords=[0]*6
    for j in (0,2,4):
        x=v[0]
        y=next((w for w in v[1:] if pair(x,w)),0)
        if not y:return None
        for i in range(6):
            coords[i]|=(bin(H[i]&y).count('1')%2+2*(bin(H[i]&x).count('1')%2))<<j
        v=[u^(x*pair(u,y))^(y*pair(u,x)) for u in v if u!=x and u!=y]
    images=[0]
    for b in coords:images+=[a^b for a in images]
    return images
def masks():
    full=0;kept=[]
    for k in range(1<<15):
        u=basis(k)
        if u is None:continue
        full+=1
        phases=[p(u[a],u[b]) for a,b,c in M]
        use=sum(1<<i for i,x in enumerate(phases) if x%2==0)
        if use&D['core']!=D['core']:continue
        if sum(x for i,x in enumerate(phases) if D['core']>>i&1)%4:continue
        assert len(set(u))==64
        kept.append(use)
    assert full==13888 and len(kept)==16
    print('32768 native forms,',full,'nonsingular,',len(kept),'realizing the eight lines.')
    return kept
kept=masks()
U=(1<<26)-1
facets=set(k for k in kept if all(k==v or k&v!=k for v in kept))
facets.update(U^(1<<j) for j in range(26) if D['core']>>j&1)
assert sorted(facets)==sorted(D['facets']) and len(facets)==20
# Build minimal failures by dualizing the maximal successes as a hypergraph.
mins={0}
for a in sorted(facets):
    cand={s|(1<<i) for s in mins for i in range(26) if (a>>i&1)==0}
    mins=set()
    for s in sorted(cand,key=lambda x:bin(x).count('1')):
        if not any(u&s==u for u in mins):mins.add(s)
assert sorted(mins)==sorted(D['minima'])
# Closure system: all intersections, including the empty intersection U.
closed={U}
for a in facets:closed|={u&a for u in closed}
assert len(closed)==25856
print('Maximal floor menus',len(facets),'minimal failures',len(mins),'intersections',len(closed))
# Verify maximum independent triples imply all 26 have the appropriate masks.
for i,m in enumerate(D['masks']):
    assert m==sum(1<<j for j,F in enumerate(D['facets']) if F>>i&1)
# Five-line deletions of each grid have independent incidence rows.
for inside,outside in D['probes']:
    grid=[M[j-1] for j in inside]+outside
    assert len(grid)==6
    assert all(a^b==c and p(a,b)%2==0 for a,b,c in grid)
    # Recover the three by three layout and check that the corner generators span four bits.
    for ix in combinations(range(6),3):
        R=[grid[i] for i in ix];C=[grid[i] for i in range(6) if i not in ix]
        if len(set(sum(R,[])))!=9:continue
        if any(len(set(r)&set(c))!=1 for r in R for c in C):continue
        V={0}
        for r in R[:2]:
            for c in C[:2]:
                x=next(iter(set(r)&set(c)))
                V|={x^z for z in V}
        if len(V)==16:break
    else: raise AssertionError('No grid')
print('Both outside probes give full four-direction grids.')
