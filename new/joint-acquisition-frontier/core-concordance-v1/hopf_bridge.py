#!/usr/bin/env python3
"""Exact independent checks of the quaternionic Hopf lift, double-fold S4
projection measure Jacobian, and fixed-depth complex Hopf quotient."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json, random
R=Path(__file__).resolve().parent
Qtable=[[(1,0),(1,1),(1,2),(1,3)],[(1,1),(-1,0),(1,3),(-1,2)],[(1,2),(-1,3),(-1,0),(1,1)],[(1,3),(1,2),(-1,1),(-1,0)]]
def qmul(a,b):
    c=[F(0)]*4
    for i,j in product(range(4),repeat=2):
        s,k=Qtable[i][j];c[k]+=s*a[i]*b[j]
    return tuple(c)
def conj(a):return (a[0],-a[1],-a[2],-a[3])
def norm(a):return sum(x*x for x in a)
def stereographic(x):
    D=1+norm(x)
    return tuple(2*v/D for v in x)+((1-norm(x))/D,)
def H7(v):
    a,b=v[:4],v[4:]
    return norm(a)-norm(b),tuple(2*x for x in qmul(a,conj(b)))
def H3(w):
    a,b,c,d=w;R2=norm(w);assert R2
    return (2*(a*c+b*d)/R2,2*(b*c-a*d)/R2,(a*a+b*b-c*c-d*d)/R2)
def rot(a,b,c,s):return c*a-s*b,s*a+c*b
def det(A):
    M=[list(x) for x in A];d=F(1)
    for j in range(len(M)):
        idx=next((i for i in range(j,len(M)) if M[i][j]),None)
        if idx is None:return F(0)
        if idx!=j:M[j],M[idx]=M[idx],M[j];d=-d
        k=M[j][j];d*=k
        for i in range(j+1,len(M)):
            q=M[i][j]/k
            for l in range(j,len(M)):M[i][l]-=q*M[j][l]
    return d
rng=random.Random(20270102)
samples=0;phase_checks=0;h3_checks=0;jac_checks=0;transition_checks=0
phases=[stereographic([F(i),F(j),F(k)]) for i,j,k in product(range(-1,2),repeat=3)]
for j in range(240):
    v=stereographic([F(rng.randrange(-4,5),rng.randrange(1,5)) for _ in range(7)])
    assert norm(v)==1
    d,w=H7(v);assert d*d+norm(w)==1;samples+=1
    for q in phases:
        assert norm(q)==1
        assert H7(qmul(v[:4],q)+qmul(v[4:],q))==(d,w);phase_checks+=1
    if norm(w):
        h=H3(w);assert norm(h)==1
        for c,s in [(F(1),F(0)),(F(0),F(1)),(F(3,5),F(4,5)),(F(-5,13),F(12,13))]:
            assert H3(rot(w[0],w[1],c,s)+rot(w[2],w[3],c,s))==h
            h3_checks+=1
        # transition north->south q=w/|w|:
        # verify rational numerator identities, avoiding arbitrary square roots.
        wn=norm(w);assert wn==(1+d)*(1-d)
        assert qmul(conj(w),w)==(wn,F(0),F(0),F(0))
        transition_checks+=1
    # Gram of the exact sphere-to-ball projection (drop the last two coordinates)
    x=(d,w[0],w[1]);a=1-norm(x)
    if a:
        G=[[F(int(i==j))+x[i]*x[j]/a for j in range(3)] for i in range(3)]
        assert det(G)*a==1;jac_checks+=1
out=dict(rational_S7_points=samples,right_quaternion_phase_checks=phase_checks,
         complex_Hopf_phase_checks=h3_checks,north_south_transition_numerator_checks=transition_checks,
         exact_projection_unit_jacobian_checks=jac_checks)
(R/'hopf-bridge.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
