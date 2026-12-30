"""Shared latent records, exact postprocessing and obstructions. Standard library only."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product, combinations
from collections import Counter
from math import prod
import json, sys, subprocess, hashlib, os

if not __debug__: raise RuntimeError("Enable assertions")
os.chdir(Path(__file__).resolve().parent)
pins = """bfbe412e398fa48826a77db516bc1d669752fdf8 new/observer-composition/REPORT-03.md 42560acf972104d5eb6c5cc1e2e9a2970c2a1cc57bf49dc725e8a0fcc7cfc3a5
bfbe412e398fa48826a77db516bc1d669752fdf8 new/observer-composition/REPORT-04.md 49857afe2c7b033319d11789cee3848215fac85e3bc74bad300f81f7e6d640af
bfbe412e398fa48826a77db516bc1d669752fdf8 new/observer-composition/REPORT-05.md e3f8383623040b9f35637a87cb72c569cb3712efaccc292e62404ebd0b467b7d
bfbe412e398fa48826a77db516bc1d669752fdf8 new/observer-composition/evidence/triangles.json 2a494449e6d0b357913bb2807de7be64f6e3ff82e83635c031a65811fd2fe37c
5681a51457015f5f4a78823277f66b2e5f3b2736 new/open-exploration-20261228/beal/Experiment.md 82525b10e688d00af22af4c4293eb70e1c075805df09f2b080dcd7cfaeece241
5681a51457015f5f4a78823277f66b2e5f3b2736 new/open-exploration-20261228/finster/support/mark/README.md 022dea44d061080a6bf44d367e74c91ea987a705a1c65d1bb66178dc0e805154
5681a51457015f5f4a78823277f66b2e5f3b2736 new/open-exploration-20261228/finster/joint/mark/README.md 33ac7f50fde944a84dfc5d7baac07429601bdf8d44524078a33cf642fdeb7df0
8870d122d40866769816af8286df8cfd1f970e9f new/integration/report-05/01-reset.md 5c754a190ac6f9873396497f6d0740229ce1872a9189a3f6e7a424c30b9d7c1d
8870d122d40866769816af8286df8cfd1f970e9f new/integration/report-05/02-profiles.md 919c903ce582e45069da85f9026a21bf1e6e2fddd59224f3709efa554dac708a
8870d122d40866769816af8286df8cfd1f970e9f new/integration/report-05/06-rank.md 590b22561084dd4d1e0af2e0ad1db764bb2bd7c799268049839478847d4884f4
d73485ac1d33f158869169a05c4d806cc44bfd5f new/fork-beal/after/witness/FIX.md db14f5ed7d51f178f4d906960617759e5ddd112d81abc833c52292db994e42b7"""
V=range(5)
E=list(combinations(V,2))
D=[x for x in product([0,1],repeat=10) if all(sum(v for e,v in zip(E,x) if j in e)==2 for j in V)]
assert len(D)==12
A=[i for i,d in enumerate(D) if sum(d[E.index(e)] for e in E if e[1]-e[0] in (1,4)) in (2,5)]
B=[i for i in range(12) if i not in A]
assert A==[1,2,5,7,8,11] and len(B)==6
if '--git' in sys.argv:
    for s in pins.splitlines():
        pin,file,digest=s.split()
        buf=subprocess.check_output(["git","show",pin+":"+file])
        assert hashlib.sha256(buf).hexdigest()==digest
        if file.endswith("triangles.json"):
            assert json.loads(buf)['orientations']==list(map(list,D))

def rank(rows):
    piv={}
    for row in rows:
        x=list(map(F,row))
        for j,b in sorted(piv.items()):
            if x[j]:
                x=[v-x[j]*w for v,w in zip(x,b)]
        k=next((j for j,y in enumerate(x) if y),None)
        if k is not None:piv[k]=[v/x[k] for v in x]
        if len(piv)==len(x):break
    return list(piv.values())

def ranks(first):
    d=len(first[0])
    r=[[1]*d]
    values=[1]
    for _ in range(3):
        r=rank([[x*y for x,y in zip(a,b)] for a in r for b in first])
        values.append(len(r))
    return values

def pm(t):return 1 if t else -1
tables=[[tuple(pm(j in e)*pm(x) for j in V) for e,x in zip(E,d)] for d in D]
U=sorted(set().union(*map(set,tables)))
obs=[[F(w in row,10) for w in U] for row in tables]
assert len(U)==20
for a in range(12):
    assert sorted(sum(min(x,y) for x,y in zip(obs[a],b)) for b in obs)==[0]+[F(2,5)]*5+[F(3,5)]*5+[1]
def moment(i,k):return F(sum(prod(w[j] for j in V if j not in E[k]) for w in tables[i]),10)
script=[E.index(e) for e in [(0,1),(1,2),(2,3)]]
score=[prod(moment(i,k) for k in script) for i in range(12)]
assert [sum(score[i] for i in S)/6 for S in [A,B]]==[F(-16,375),F(16,375)]
assert all(sum(score[i] for i in S)==0 for S in [[a,11-a] for a in A])
P=[];L=[];H=[]
r=[F(0),F(0),F(1)]
for j in range(12):
    q=(1+2*F(25,64)**j)/15
    H.append(q)
    L.append(r)
    P.append([x*y for x in r for y in (1-q,q)])
    r=[r[0]*F(5,8)+r[1]*F(1,2),r[0]*F(3,8)+r[1]*F(3,8)+r[2]*F(3,4),r[1]*F(1,8)+r[2]*F(1,4)]
profiles={'observer':ranks(list(zip(*obs))),'Beal_JH':ranks(list(zip(*P))),'Beal_J':ranks(list(zip(*L)))}
assert profiles=={'observer':[1,6,11,12],'Beal_JH':[1,6,12,12],'Beal_J':[1,3,6,10]}
assert len(rank([[row[j]*h**k for row,h in zip(L,H)] for j in range(3) for k in range(4)]))==12
assert len(rank([[row[j]*h**k for row,h in zip(L,H)] for j in range(3) for k in range(3)]))==9
print('Exact ranks',profiles, 'one J and r paired bits 3,6,9,12')

target=[F(3,7),F(3,7),F(1,7)]
def best(S):
    a=[sum(L[i][j] for i in S)/6 for j in range(3)]
    b=[sum(L[i][j] for i in range(12) if i not in S)/6 for j in range(3)]
    alphas=[F(0),F(1)]+[(t-y)/(x-y) for t,x,y in zip(target,a,b) if x!=y]
    return min((sum(abs(t-y-z*(x-y)) for t,x,y in zip(target,a,b))/2,z,S) for z in alphas if 0<=z<=1)
gap=min(best(S) for S in combinations(range(12),6))
assert gap==(F(12791356881157,35803811587031040),F(2554439168,8536293885),(0,2,3,9,10,11))
print("924 orbit splits, minimum Beal target TV",gap[0], "at alpha",gap[1])

# Observer path schedules yielding two actual Beal selectors.
p=[F(x,428701) for x in [16329,9984,56532,335872,9984]]
v=[-75,-133,2832,-6720,4096]
eta=F(1,200000)
def mixed(row,kernel):return [sum(x*y for x,y in zip(row,z)) for z in zip(*kernel)]
def tv(a,b):return sum(abs(x-y) for x,y in zip(a,b))/2
for z in [1,F(3,8),F(-1,8),F(25,64)]:assert sum(x*z**j for j,x in enumerate(v))==0
selectors=[[x+s*eta*y for x,y in zip(p,v)] for s in [-1,1,-F(16,375),F(16,375)]]
for row in selectors:
    assert min(row)>0 and sum(row)==1 and mixed(row,L)==target
    assert sum(x*y for x,y in zip(row,H))==sum(x*y for x,y in zip(p,H))
JH=[mixed(row,P) for row in selectors[2:]]
assert tv(*JH)>0
u=-F(1,100)
d=F(6,7)+F(4,147)*u
def residual(q):
    U=F(4,147)*(1-q)
    return 64*U-3*(U+d*d)**2
ql,qh=F(1318,10**6),F(1319,10**6)
assert residual(ql)>0>residual(qh)
assert u*u<ql and qh-u*u < ((1+u)*F(16,375))**2
print("Nine-call transfers, TV(J,H)",tv(*JH),"sphere q",ql,qh)

# Minimax simulation of one *conditional* Beal column.
assert max((x.denominator&-x.denominator).bit_length()-1 for row in P for x in row)==97
assert max(L[i][2] for i in range(5,12)) < F(3,5)**5
assert min(row[4] for row in P)>F(3,5)**6
bound=5*(F(2,5)**6+F(3,5)**6)
for i in range(12):assert P[i][4 if i==0 else 2 if i==1 else 0]>bound
def allocate(k):
    # Number of common transcripts per exact compatibility profile by inclusion and exclusion.
    n=1<<12
    h=[sum(all(word in row for i,row in enumerate(tables) if s>>i&1) for word in U)**k for s in range(n)]
    for i in range(12):
        for s in range(n):
            if not s>>i&1:h[s]-=h[s|1<<i]
    assert min(h)>=0
    digits=2**max(0,97-k)
    C=10**k*digits
    assert all((x*C).denominator==1 for row in P for x in row)
    available=[[int(x*C) for x in row] for row in P]
    for s,num in enumerate(h):
        if s.bit_count()<2:continue
        outcome=4 if s&1 else 2 if s&2 else 0
        for i in range(12):
            if s>>i&1:available[i][outcome]-=num*digits
    assert all(min(row)>=0 and sum(row)==h[1<<i]*digits for i,row in enumerate(available))
    return h[1],digits
print('Conditional conversion k=6,97, singleton counts and binary seed sizes',allocate(6),allocate(97))
def lower(x,y):return sum((a-b)**2/(4*(a+b)) for a,b in zip(x,y) if a+b)
def upper(x,y):return sum((a-b)**2/(2*min(a,b)) for a,b in zip(x,y))
l,i,j=min((lower(P[i],P[j]),i,j) for i,j in combinations(range(12),2) if i!=10)
r=upper(*P[10:])
assert (i,j)==(9,10) and l>r
print('Reverse exponent isolation. All other pairs above',float(l),'latest pair KL below',float(r))
doc=dict(ranks=profiles,counts_JH=P,edges=E,cycles=D,orbit_A=A,orbit_B=B,score=score,
         minimum_TV=gap,selectors=selectors,visible_JH=JH,nine_call_TV=tv(*JH),
         sphere=dict(u=u,d=d,q_bounds=[ql,qh]),conversion=dict(min_tables=6,min_total=97),
         reverse=dict(other_lower=l,latest_upper=r))
data=json.dumps(doc,indent=2,default=str)+'\n'
target=Path('peers.json')
if '--build' in sys.argv:target.write_text(data)
assert target.read_text()==data
print("PASS")
