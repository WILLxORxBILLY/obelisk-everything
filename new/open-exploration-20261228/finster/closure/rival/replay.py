"""Second reader. Interpolate directly from the physical scalar expression.
Verify incidence by listing the native even-sign model and all root choices.
"""
from fractions import Fraction as Q
from itertools import product,combinations
from math import prod
import json
from pathlib import Path
if not __debug__:raise SystemExit('enable assertions')
h=Q(3,2)
n=7
def fit(vals):
    # incremental Newton interpolation on nodes 0..6
    p=[Q(0)]*len(vals)
    f=[Q(1)]
    for i,v in enumerate(vals):
        a=(v-sum(c*i**j for j,c in enumerate(p)))/sum(c*i**j for j,c in enumerate(f))
        for j,c in enumerate(f):p[j]+=c*a
        f=[x-i*y for x,y in zip([0]+f,f+[0])]
    return p
def scalar(i,j):
    a,b=1+h*(1+i)**2,1+h*(1+j)**2
    w,v=1-Q(9,4)*i,1-Q(9,4)*j
    # isotropic first three moments via the five-dimensional cross-polytope
    def value(t):return (1+t-h*(1+i)*(1+j))*(t+h)**2
    mean=(8*value(0)+2*value(0)+2*(4-h*(1+i)*(1+j))*a*b)/10
    return w*v*mean-(w**2*(a+h)**2+v**2*(b+h)**2)/16
C=[fit(vals) for vals in zip(*(fit([scalar(i,j) for j in range(n)]) for i in range(n)))]
assert C[0][0]==0 and C[1][1]==Q(93,8)
assert C[0][1]==C[1][0]==-3 and C[0][2]==C[2][0]==Q(27,8)
rem=sum(abs(y) for i,row in enumerate(C) for j,y in enumerate(row) if i+j>2)
assert rem==Q(273141,2560) and rem/2500<Q('.05')
print("Physical interpolation, higher absolute sum",rem)
def f(x,y,z):
    return Q(3,7)*(5*x+6*y+3*z)**2/4+Q(103,20)*x*x-Q(9,2)*(x+y)**2+Q(5,4)*y*y+100*z*z
I=[(1,0,0),(0,1,0),(0,0,1)]
S=[[(f(*(a+b for a,b in zip(x,y)))-f(*x)-f(*y))/2 for x in I] for y in I]
for i in range(3):
    assert S[i][i]>0
    for j in range(i+1,3):
        for k in range(i+1,3):
            S[j][k]-=S[j][i]*S[i][k]/S[i][i]
print('All residual vector pivots positive')
U=[tuple(u) for u in json.loads(Path('../../cross/wide/modes.json').read_text())['signs']]
assert set(U)=={t for t in product((-1,1),repeat=5) if prod(t)==1}
def dot(x,y):return sum(a*b for a,b in zip(x,y))
for root in U:
    nb=[v for v in U if dot(v,root)==-3]
    rest=[v for v in U if dot(v,root)==1]
    assert len(nb)==5 and len(rest)==10
    assert all(dot(a,b)==1 for a,b in combinations(nb,2))
    masks={x:frozenset(i for i,v in enumerate(nb) if dot(v,x)==-3) for x in rest}
    assert len(set(masks.values()))==10 and all(len(v)==2 for v in masks.values())
    for a,b in combinations(rest,2):
        assert (dot(a,b)==-3)==masks[a].isdisjoint(masks[b])
    for a in rest:
        m=[dot(v,a) for v in nb]
        co=[Q(9*x-sum(m),36) for x in m]
        assert sum(abs(x) for x in co)<=Q(5,2)
        assert [sum(x*y[i] for x,y in zip(co,nb)) for i in range(5)]==list(a)
print('16 possible roots, basis recovery and incidence checked')
# The soft trace inequality is sharp on both bases. Check exact eigenvalues
# by minimal polynomials rather than an eigensolver.
def mm(X,Y):return [[dot(x,y) for y in zip(*Y)] for x in X]
def tr(X):return sum(x[i] for i,x in enumerate(X))
for J,a in [(U,Q(5,2)),([tuple(s if i==j else 0 for i in range(5)) for s in (-1,1) for j in range(5)],Q(2))]:
    G=[[(1+a*Q(dot(x,y),dot(x,x))-(a-1))/2 for y in J] for x in J]
    B=[[max(-g,0) for g in row] for row in G]
    assert tr(mm(mm(B,B),B))==0
    G2=mm(G,G);G3=mm(G2,G)
    assert tr(G3)-3*tr(G2)+2*tr(G)==0
    assert (G3==[[16*x for x in row] for row in G]) if len(J)==16 else (G2==[[2*x for x in row] for row in G])
print('Both reference complement graphs have zero cubic trace and saturate the spectral inequality')
# sign and boost endpoints
for r in (Q('-.00038'),Q('.00038')):
    assert (1-Q(1,2500))**2< (1+5*r/6)/(1-5*r/4) <(1+Q(1,2500))**2
for r in (Q('-.00019'),Q('.00019')):
    assert abs((2*r+6*r*r)/(1-3*r*r))<Q(1,2500)
print('Both exact fixtures inside the stated range')
