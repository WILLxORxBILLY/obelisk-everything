"""Independent reader. Homogeneous polynomial substitutions and rational Bernstein signs."""
import json,csv,sys
from math import comb,lcm,isqrt
from functools import lru_cache
from fractions import Fraction as Q
from collections import Counter
import sympy as S,numpy as np
if not __debug__:raise RuntimeError("assertions required")
M=[S.Matrix([[S.Rational(t) for t in row] for row in H]) for H in json.load(open("zonal.json"))]
for h in M:
    assert h==h.T and all(v>0 for v in (-h).charpoly().all_coeffs())
X,Y,Z=S.symbols("X Y Z")
f=lambda x:S.Matrix([(2*x*x-Q('.9'))**k for k in range(5)])
k1,k2,k3=[(f(X).T*h*f(Y))[0] for h in M]
J=(k1-S.Rational(3,4)*k3)*Z+(5*k2*Z**2-k2+7*k3*Z**3)/4
V=(5*k2+21*k3*Z)/12+Q('.001')
H=(X*Y+Z)**2-(1-X**2)*(1-Y**2)
B=Q('.14')*(1-X**2)*(1-Y**2)-Q('.94')*X**2*Y**2-J-Q('.0001')*((X**2-Y**2)**2+sum((u**4-Q('.9')*u**2+Q('.2'))**2 for u in (X,Y)))
Z0=(X,Y,Z)
def array(polys):
    pp=[S.Poly(p,*Z0) for p in polys]
    d=lcm(*(int(S.denom(c)) for p in pp for c in p.coeffs()))
    a=np.zeros((9,9,4,len(polys)),dtype=object)
    for j,p in enumerate(pp):
        for ijk,c in p.terms():a[ijk+(j,)]=int(c*d)
    return a,d
@lru_cache(None)
def matrix(n,L,R):
    d=lcm(L.denominator,R.denominator)
    a,b=int(L*d),int(R*d)
    m=np.zeros((n+1,n+1),dtype=object)
    for j in range(n+1):
        for i in range(j+1):
            q=comb(j,i)*b**i*a**(j-i)*d**(n-j)
            for t in range(n-j+1):m[t+i,j]+=q*comb(n-j,t)
    return m,d**n
def transform(T,b):
    X,d=T
    for (u,v) in b:
        U,t=matrix(len(X)-1,u,v)
        X=np.moveaxis(np.tensordot(U,X,axes=1),0,-2)
        d*=t
    return X,d
W=np.array([comb(8,i)*comb(8,j)*comb(3,k) for i in range(9) for j in range(9) for k in range(4)],dtype=object).reshape(9,9,4)
def bounds(p,box):
    X,d=transform(array([p]),box)
    coeff=[Q(x,d*w) for x,w in zip(X.flat,W.flat)]
    return min(coeff),max(coeff)
local={}
for name,r,m,sgn,w in [
  ('W+',Q('.5'),Q(1),-1,1),('W-',Q('.5'),Q(-1),None,1),('W0',Q('.5'),Q(0),0,Q('.425')+Q('.48')*(X**2+Y**2-1)+Q('.675')*Z),
  ('D+',Q('.4'),Q(1),-1,1),('D-',Q('.4'),Q('-.6'),1,0),('D0',Q('.4'),Q('.2'),-1,Q(67,150)+Q('.8')*(X**2+Y**2-Q('.8')))]:
    a=Q(isqrt(int(r*10**18)),10**9);e=Q(1,500)
    rad=(a-e,a+e);assert rad[0]**2<r<rad[1]**2
    box=(rad,rad,(m-e,m+e) if sgn==0 else (m,m) if sgn is None else tuple(sorted([m,m+sgn*e])))
    assert bounds(w,box)[0]>=0 and bounds(1-w,box)[0]>=0
    if sgn is not None:assert bounds(w-V,box)[0]>0
    p=S.expand(B+w*H);at={X:S.sqrt(r),Y:S.sqrt(r),Z:m}
    vs=Z0 if sgn==0 else Z0[:2]
    assert all(S.simplify(t.subs(at))==0 for t in [p]+[p.diff(v) for v in vs])
    if sgn:assert bounds(sgn*p.diff(Z),box)[0]>0
    for i in vs:
        assert bounds(p.diff(i,i),box)[0]>sum(max(map(abs,bounds(p.diff(i,j),box))) for j in vs if i!=j)
    local[name]=box
print("Six local contacts, all harmonic blocks and radial stationary derivatives checked.")
base=array([B,H,V])
intervals=[(Q(-1),Q(-1)),(Q('-.6'),Q('.2')),(Q('.9'),Q(1))]
items=list(csv.DictReader(open("cells.csv")))
for j in range(3):
    paths=sorted(t['path'] for t in items if int(t['sector'])==j)
    assert all(not y.startswith(x) for x,y in zip(paths,paths[1:]))
    assert sum(Q(1,2**len(p)) for p in paths)==1
count=Counter()
@lru_cache(None)
def xy(b0,b1):return transform(base,(b0,b1))
for row in items:
    j=int(row['sector']);p=row['path']
    assert 0<=j<3 and set(p)<=set('01')
    b=[(Q(0),Q(1)),(Q(0),Q(1)),intervals[j]]
    for bit in p:
        k=max(range(3),key=lambda i:(b[i][1]-b[i][0])/(2 if i==2 else 1))
        l,h=b[k];a=(h+l)/2
        b[k]=(l,a) if bit=='0' else (a,h)
    v=row['payment'];g=Q(row['slack'])
    if v in local:
        assert g==0 and all(a>=l and c<=h for (a,c),(l,h) in zip(b,local[v]))
        count[v]+=1
        continue
    u=Q(v);assert g>0 and 0<=u<=1
    T,d=transform(xy(*b[:2]),b[2:])
    a,h,c=np.moveaxis(T,-1,0)
    e,f=u.numerator,u.denominator
    m=np.minimum(a*f+h*e,d*W*e-c*f)
    q=m*g.denominator-d*W*f*g.numerator
    assert min(q.flat)==0
    count[j]+=1
print('All',len(items),'boxes verified using integer homogeneous substitutions.')
print(sorted((str(k),n) for k,n in count.items()))
