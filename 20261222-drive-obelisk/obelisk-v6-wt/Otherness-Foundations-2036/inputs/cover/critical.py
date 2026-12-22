"""Critical binary covers in Obelisk's three-cell comparison space.

Run python3 -B critical.py [path/to/obelisk-v6]. Python 3.10 or later.
All comparisons are linear over F2. A cover hits every target at
least once. Separating every two targets is a stronger condition.
The only data taken from Lean are the 30 boundary word sets.
"""
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import re, sys
if not __debug__: raise RuntimeError("Run with assertions enabled")
V = frozenset(range(64))
def q(x): return ((x & 7) & (x >> 3)).bit_count() % 2
def B(x,y): return q(x)^q(y)^q(x^y)
def extend(K,x): return K|frozenset(i^x for i in K)
Z = frozenset({0})
def span(xs):
    K=Z
    for x in xs: K=extend(K,x)
    return K
def basis(K):
    gen=[]
    S=Z
    for x in sorted(K):
        if x not in S:
            gen.append(x)
            S=extend(S,x)
    return gen
def orth(xs): return frozenset(x for x in V if not any(B(x,y) for y in xs))
def sig(x,probes): return sum(B(x,t)<<i for i,t in enumerate(probes))
def hist(S,probes):return Counter(Counter(sig(x,probes) for x in S).values())
E=frozenset(x for x in V if q(x))
C=V-E-Z
assert (len(E),len(C))==(28,35)
assert span(C)==span(E)==V
assert {x^y for x,y in combinations(C,2)} == V-Z
assert {x^y for x,y in combinations(E,2)} == V-Z
# The coordinate identification used in the previous eight-port check.
def mask(x):
    out=0
    for j,a in enumerate([15,51,89,17,53,102]):
        if (x^B(x,1))>>j & 1: out^=a
    return out if out.bit_count()<=4 else out^255
def sites(x):return frozenset(i+1 for i in range(8) if mask(x)>>i & 1)
D={sites(x):x for x in E}
ports=range(1,9)
def edge(i,j):return D[frozenset((i,j))]
def internal(P):return frozenset(edge(a,b) for a,b in combinations(P,2))
assert len(D)==28 and all(len(sites(x))==2 for x in E)
assert len(set(map(sites,C)))==35 and all(len(sites(x))==4 and 8 not in sites(x) for x in C)
assert all(B(x,y)==(len(sites(x)&sites(y))%2) for x,y in product(V,V))
# Exhaust every possible kernel, grouping comparisons up to change of basis.
subs=[{Z}]
for j in range(6):
    subs.append({extend(K,x) for K in subs[-1] for x in V-K})
assert list(map(len,subs))==[1,63,651,1395,651,63,1]
assert all(orth(orth(K))==K for family in subs for K in family)
print("All 2825 kernels. Entries count missed exchanges and missed splits, then kernels.")
for d in range(7):
    h=Counter((len(K&E),len(K&C)) for K in subs[6-d])
    print(d,"bits",dict(sorted(h.items())))
def optimal(S):
    for d in range(7):
        possible={K for K in subs[6-d] if K.isdisjoint(S)}
        if possible:return d,possible
dE,KE=optimal(E)
dC,KC=optimal(C)
dV,KV=optimal(V-Z)
assert (dE,dC,dV)==(3,4,6) and len(KE)==30 and len(KC)==56
assert all(orth(K)==K and hist(E,basis(K))=={4:7} for K in KE)
assert all(K.isdisjoint(J-{0}) for K,J in product(KE,KC))
path=Path(sys.argv[1]) if len(sys.argv)>1 else Path.home()/'Developer/obelisk-v6'
src=path/'core/ObeliskV6/Bridges/Games/ThreeCellBoundaries.lean'
if src.is_file():
    section=src.read_text().split('def boundaries :')[1].split('def words')[0]
    data=re.findall(r'\(\[([\d, ]+)\],',section)
    actual={frozenset(map(int,x.split(','))) for x in data}
    assert actual==KE
    print("All 30 optimal exchange kernels equal the 30 boundaries in",src)
elif len(sys.argv)>1:raise FileNotFoundError(src)
else:print("No v6 checkout supplied. Only abstract finite checks run.")
# Each 4-bit optimum leaves one triangle, a binary anisotropic plane.
assert KC=={Z|internal(T) for T in combinations(ports,3)}
for K in KC:
    probes=basis(orth(K))
    assert hist(C,probes)=={1:5,3:10}
    assert len(orth(K)&C)==5
    assert all(B(x,y) and x^y in K for x,y in combinations(K-Z,2))
    assert K&orth(K)==Z
    # Signed Pauli products W_x W_y = (-1)^(b_x . a_y) W_(x+y).
    def mult(p,r):
        s,x=p
        t,y=r
        return (s*t*(-1)**(((x>>3)&y).bit_count()),x^y)
    group=set(product((1,-1),K))
    assert {mult(x,y) for x,y in product(group,group)}==group
    assert all(mult(x,x)==(-1,0) for x in group if x[1])
    assert all(mult((1,x),(1,y))[0]==-mult((1,y),(1,x))[0] for x,y in combinations(K-Z,2))
print("56 optimal split kernels. All are triangles with quaternion signed lifts.")
# The probes covering the exchanges commute. No commuting set covers C.
assert not any(K.isdisjoint(C) and orth(K)<=K for sub in subs for K in sub)
# Two compatible rounds of two split probes on a five-port path suffice.
chain=[edge(i,i+1) for i in range(1,7)]
assert B(chain[0],chain[2])==B(chain[1],chain[3])==0
assert orth(chain[:4])==Z|internal((6,7,8))
near={K for K in subs[3] if len(K&C)==1}
assert len(near)==70 and {next(iter(K&C)) for K in near}==C
assert all(len(set().union(*(sites(x) for x in K&E)))==4 for K in near)
assert orth(chain[:3])&C=={1}
# The first three coordinates label all eight ports uniquely.
cube=[1,2,4,8,16,32]
def code(i):return sig(edge(i,8),cube[:3]) if i!=8 else 0
assert set(map(code,ports))==set(range(8))
assert all(sig(x,cube[:3])==code(i)^code(j) for x in E for i,j in [tuple(sites(x))])
print("Exchange coding, port 1 through 8:",[format(code(i),'03b') for i in ports])
for name,ts in [('Exchange first',cube),('Split first',chain)]:
    print(name,ts)
    for k in range(1,7):
        K=orth(ts[:k])
        print(f"  {k} bits  {len(E-K)}/28 exchanges  {len(C-K)}/35 splits  {len(set(sig(x,ts[:k]) for x in C))} different split reports")
assert all(len(orth(t))==1 for t in (chain,cube))
print("Separating all exchanges or all splits requires all six linear bits.")
# Ising loop Gram check. δ is the positive root of δ²=2.
# Pairs (a,b) denote a+bδ. Generate every planar matching on eight endpoints.
from fractions import Fraction as F
def nc(seq):
    if not seq:
        yield ()
        return
    for j in range(1,len(seq),2):
        for left in nc(seq[1:j]):
            for right in nc(seq[j+1:]):
                yield ((seq[0],seq[j]),)+left+right
def loops(M,N):
    parts=[{v} for v in ports]
    for i,j in M+N:
        A=next(g for g in parts if i in g)
        D=next(g for g in parts if j in g)
        if A!=D: A.update(D);parts.remove(D)
    return len(parts)
def entry(n):
    x=F(2**(n//2))
    return (0,x) if n%2 else (x,0)
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def mul(a,b):return (a[0]*b[0]+2*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def inv(a):
    x,y=map(F,a)
    return (x/(x*x-2*y*y),-y/(x*x-2*y*y))
M=list(nc(tuple(ports)))
G=[[entry(loops(x,y)) for x in M] for y in M]
rank=0
for j in range(len(G)):
    i=next((i for i in range(rank,len(G)) if G[i][j]!=(0,0)),None)
    if i is None:continue
    G[rank],G[i]=G[i],G[rank]
    factor=inv(G[rank][j])
    row=[mul(x,factor) for x in G[rank]]
    for m in range(rank+1,len(G)):
        G[m]=[sub(x,mul(G[m][j],y)) for x,y in zip(G[m],row)]
    rank+=1
assert len(M)==14 and rank==2**dE==8
print("Ising loop Gram rank over Q(sqrt(2)) on 14 planar matchings =",rank)

# Full support enumeration in the same convention as inevitability/critical.md.
# A fixed kernel of codimension r gives an injective map of its quotient
# into the k-bit reports. Successive basis images have q-2^j choices.
from math import prod
def covers(T,k):
    return sum(prod(2**k-2**j for j in range(6-i))
               for i,family in enumerate(subs) for K in family if not K&T)
assert [covers(E,k) for k in range(1,4)]==[0,0,5040]
assert [covers(C,k) for k in range(1,5)]==[0,0,0,1128960]
print("Ordered minimum covers, exchanges:",covers(E,3),"splits:",covers(C,4))
