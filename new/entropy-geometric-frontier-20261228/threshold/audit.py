"""23 responses with all first probes, and feedback over the 48-visit census."""
import runpy
from pathlib import Path
from collections import Counter, defaultdict
from itertools import combinations
from functools import reduce
if not __debug__: raise RuntimeError("Enable assertions")
root=Path(__file__).resolve().parent
U=runpy.run_path(str(root/'unions.py'))
L=U['build']()
V=range(64)
P=range(1,16)
def elements(x):return [k for k in V if x>>k&1]
def dot(a,b):return (a&b).bit_count()%2
def dual(k):return (k>>3)+8*(k%8)
def evalrow(k,p):
    r=0
    for bit,(i,j) in enumerate([(2,3),(1,3),(1,2),(0,1),(0,2),(0,3)]):
        if k>>bit&1:
            r^=((p>>i&1)<<j)^((p>>j&1)<<i)
    return r
reads=[[evalrow(k,p) for p in range(16)] for k in V]
def kernel(k):return [p for p in P if not reads[k][p]]
delta={}
for p in P:
    delta[p]={min(a,a^p):k for k in V if k and not reads[k][p] for a in kernel(k) if a!=p}
    assert len(delta[p])==7
def check(support,G,H):
    G,H=elements(G),elements(H)
    o,=set(G)&set(H)
    G=[g^o for g in G]
    H=[h^o for h in H]
    J=[x for x in V if x and all(not dot(x,h) for h in H)]
    assert len(J)==3
    phi,=[x for x in J if sum(dot(x,g) for g in G)==2]
    omega=dual(phi)
    assert not kernel(omega)
    div=Counter(g^h for g in G for h in H)
    assert set(div)==set(V) and Counter(div.values())=={1:48,5:16}
    S=elements(support)
    bad=defaultdict(set)
    for x,y in combinations(S,2):
        for p in kernel(x^y):bad[p,x^y].add(reads[x][p])
    for p in P:
        assert sorted(Counter(reads[k][p] for k in S).values())==[2]+[3]*7
        n={a:len(bad[p,k]) for a,k in delta[p].items()}
        assert sorted(n.values())==[1]*4+[5,5,8]
        assert all((n[a]==1)==bool(dot(reads[omega][p],a)) for a in n)
        failures=Counter(next(iter(bad[p,delta[p][a]])) for a in n if n[a]==1)
        assert sorted(failures.values())==[2,2]
        x,y=failures
        assert sum(dot(x^y,j) for j in P)==8
    return omega
found=Counter()
for S,items in U['unions'](L).items():
    if S.bit_count()!=23 or len(items)!=2:continue
    g,h=sorted(items,key=int.bit_count)
    if h.bit_count()==16 and sum(x!=y for x,y in zip(L[g],L[h]))==3 and all(L[h]):
        found[check(S,g,h)]+=1
assert sum(found.values())==3072
print("23 responses,",sum(found.values()),"supports,",15*sum(found.values()),"first probe checks")
print("Fixed second probe collisions 1 1 1 1 5 5 8. Enabled directions fail on two distinct rows twice each.")
print("Omega counts (integer 8R+T)",sorted(found.items()))

C=runpy.run_path(str(root/'census.py'))
def menu(t):
    # Second pivot unrestricted. First pivot is the specified one.
    bad=[0]*8
    for s,row in enumerate(t):
        for i,j in combinations([i for i,k in enumerate(row) if k],2):bad[i^j]|=1<<s
    B=bad[1:]
    if 0 in B:return 'fixed'
    for j in range(1,8):
        m=sum(dot(s,j)<<s for s in range(8))
        if any(not b&m for b in B) and any(not b&(255^m) for b in B):return 'affine'
    if any(not a&b for a,b in combinations(B,2)):return 'binary'
    if not reduce(int.__and__,B):return 'more'
    return 'impossible'
profiles=Counter()
for t in C['laws']():
    m=menu(t)
    profiles['all',m]+=1
    if C['support'](t)==24:profiles['sparsest',m]+=1
    if C['score'](t)==66045188505600000:profiles['cheapest',m]+=1
print("48 counts, fixed profile. Additional pivot policies",sorted(profiles.items()))
