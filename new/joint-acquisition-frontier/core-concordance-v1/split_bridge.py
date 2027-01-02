#!/usr/bin/env python3
"""Exact historical signed occurrence bracket in the case-derived spin algebra."""
from itertools import product
from fractions import Fraction as F
from pathlib import Path
import json,math
R=Path(__file__).resolve().parent
rec=json.loads((R/'receipt.json').read_text());S=rec['case_witness']
par=lambda x:x.bit_count()%2
V=range(256); M=[sum(par(v&x)<<i for i,x in enumerate(S)) for v in V]
B=lambda a,b:par(M[a]&M[b]);q=lambda a:M[a].bit_count()//2%2
mask=rec['dual_case_masks'][1];axes=[v for v in V if not q(v) and M[v].bit_count()==4 and not M[v]&~mask]
gd,gx,gz,gu,gv=axes
def coc(a,b):return sum((M[b]&((1<<i)-1)).bit_count() for i in range(10) if M[a]>>i&1)%2
def wprod(a,b): return (a[0]^b[0],a[1]*b[1]*(-1)**coc(a[0],b[0]))
D=wprod((gx,1),(gz,1))
assert q(D[0])==1 and wprod(D,D)==(0,-1)
assert wprod(D,(gx,1))==(gz,-1) and wprod((gz,1),D)==(gx,-1)
assert wprod((gx,1),(gz,1))==D
# Q(sqrt3) exact coefficients (a+b sqrt3).
z=(F(0),F(0));one=(F(1),F(0));rt=(F(0),F(1));k=(F(0),F(4,3))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sc(a,s):return (a[0]*s,a[1]*s)
def mul(a,b):return (a[0]*b[0]+3*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def algmul(A,B):
    out={}
    for x,y in product(A,B):
        w,s=wprod((x,1),(y,1));out[w]=add(out.get(w,z),sc(mul(A[x],B[y]),s))
    return {k:v for k,v in out.items() if v!=z}
def algadd(A,B):
    out=A.copy()
    for x,y in B.items():out[x]=add(out.get(x,z),y)
    return {k:v for k,v in out.items() if v!=z}
def scale(A,c):return {x:mul(y,c) for x,y in A.items() if mul(y,c)!=z}
def rep(v):
    d,x,Z=v
    return {j:y for j,y in [(D[0],(D[1]*d,F(0))),(gx,(x,F(0))),(gz,(F(0),Z))] if y!=z}
def coords(p):
    a,b,c=p
    return a+b+c,(2*a-b-c)/2,(c-b)/2
def uncoords(v):
    d,x,Z=v
    return (d+2*x)/3,(d-x)/3-Z,(d-x)/3+Z
def K(P,Q):
    d,x,Z=P;e,u,W=Q
    return 4*(Z*u-x*W),4*(Z*e-d*W),F(4,3)*(d*u-x*e)
def sq(v):d,x,Z=v;return x*x+3*Z*Z-d*d
def admit(P):
    d,x,Z=P;t=x*x+3*Z*Z
    return 0<d and d*d<=t<=1
def verify(P,Q):
    A,C=rep(P),rep(Q)
    bracket=algadd(algmul(A,C),scale(algmul(C,A),(F(-1),F(0))))
    assert scale(bracket,sc(k,F(-1,2)))==rep(K(P,Q))
    # Historical squared transverse radius is the exact operator square,
    # even for refused inputs and zero.
    assert algmul(A,A)==({0:(sq(P),F(0))} if sq(P) else {})
    assert algmul(C,C)==({0:(sq(Q),F(0))} if sq(Q) else {})
seed0=(F(1),F(0),F(0));seed1=(F(20,21),F(5,21),F(-4,21))
seeds=sorted({coords(s[i:]+s[:i]) for s in [seed0,seed1] for i in range(3)})
assert len(seeds)==6 and all(admit(x) for x in seeds)
p0=coords(seed0);p1=coords(seed1)
v=K(p0,p1);d,x,Z=v;t=x*x+3*Z*Z;U=sq(v);W=1-t
assert (d,t,U,W)==(F(6,7),F(16,21),F(4,147),F(5,21))
assert uncoords(v)==(F(18,21),F(2,21),F(-2,21))
bank=set(seeds);counts=[];checks=0
for L in range(2):
    nxt=set()
    for a,b in product(bank,repeat=2):
        verify(a,b);checks+=1
        y=K(a,b)
        if admit(y):nxt.add(y)
    counts.append(dict(level=L+1,inputs=len(bank),ordered_pairs=len(bank)**2,admitted_outputs=len(nxt)))
    bank|=nxt
# Derive complementary conjugation actions from charged native words.
fU=wprod((gx,1),(gz,1));fV=wprod((gu,1),(gv,1))
assert B(fU[0],fV[0])==0
actions={}
for f in [fU,fV]:
    inv=(f[0],-f[1]);actions[str(f)]=[]
    for i,a in enumerate(axes):
        out=wprod(wprod(f,(a,1)),inv)
        assert out[0]==a
        actions[str(f)].append(out[1])
assert actions[str(fU)]==[1,-1,-1,1,1] and actions[str(fV)]==[1,1,1,-1,-1]
# exact cone and count geometry receipt; the pure lift obstruction is a theorem,
# numerical entropy below is display only.
g=lambda r: -(1+r)/2*math.log2((1+r)/2)-(1-r)/2*math.log2((1-r)/2) if r<1 else 0.
rc=math.sqrt(float(t));rp=math.sqrt(float(1-U));delta=(rp-rc)/2
out=dict(axes=axes,skew_depth_word=D,fold_conjugations=actions,bracket_and_square_pairs=checks,levels=counts,
    packet=dict(incident=[str(x) for x in v],d=str(d),U=str(U),V=str(W),r2=str(t),partner_r2=str(1-U),local_radius=rc,partner_radius=rp,
        min_mixedness=delta,min_joint_entropy=g(1-2*delta),count_cond_entropy=float(U),spectral_entropy=g(rc),count_envelope=g(rp)),
    optimum=dict(d='1/7',U='24/49',V='24/49',r2='25/49',both_entropies=g(5/7),mixedness=0))
(R/'split-bridge.json').write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps(out,indent=2))
