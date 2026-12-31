"""Independent reader. Homogeneous polynomial substitutions and rational Bernstein signs."""
import json,csv,sys
from math import comb,lcm,isqrt
from functools import lru_cache
from fractions import Fraction as Q
from collections import Counter
import sympy as S,numpy as np
if not __debug__:raise RuntimeError("assertions required")
M=[S.Matrix(m)/10**7 for m in json.load(open('harmonics.json'))]
for h in M:assert h==h.T and all(v>0 for v in (-h).charpoly().all_coeffs())
X,Y,Z=S.symbols("X Y Z")
def feature(H):
 def f(t):return S.Matrix([(2*t*t-1)**i for i in range(5-H.rows,5)])
 return (f(X).T*H*f(Y))[0]
a,b,c=map(feature,M)
K=a+b*(Z**2-Q(1,5))+c*S.gegenbauer(4,Q(3,2),Z)/15
odd=X*Y*(Q(34,35)*Z+Q(36,35)*(7*Z**3-3*Z)/4)
H=(X*Y+Z)**2-(1-X**2)*(1-Y**2)
N=H.subs(Z,-Z)
B=Q('.14')*(1-X**2)*(1-Y**2)-Q('.94')*X**2*Y**2-K-sum((2*u*u-1)**2 for u in (X,Y))/4000
Z0=(X,Y,Z)
def array(polys):
    pp=[S.Poly(p,*Z0) for p in polys]
    d=lcm(*(int(S.denom(c)) for p in pp for c in p.coeffs()))
    a=np.zeros((9,9,5,len(polys)),dtype=object)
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
W=np.array([comb(8,i)*comb(8,j)*comb(4,k) for i in range(9) for j in range(9) for k in range(5)],dtype=object).reshape(9,9,5)
def bounds(p,box):
    X,d=transform(array([p]),box)
    coeff=[Q(x,d*w) for x,w in zip(X.flat,W.flat)]
    return min(coeff),max(coeff)
local={}
items=list(csv.DictReader(open("cells.csv")))
assert all(t['root'] in ['0','1'] for t in items)
for root in range(2):
 w=Q(3+root*2,8)
 base0=B-(2*w-1)*odd
 for flag in [0,1]:
    d=Q(isqrt(5*10**17),10**9)
    e=Q(1,1000 if flag else 500)
    r=(d-e,d+e)
    assert r[0]**2<Q(1,2)<r[1]**2
    box=(r,r,(1-e,1) if flag else (0,e))
    l,h=((w,1-w-[Q('.46'),Q('.01')][root]) if flag else
       ([Q('.35'),Q('.425')][root]+2*(X**2+Y**2-1),[Q('.075'),0][root]))
    for coeff in (l,w-l,h,1-w-h):assert bounds(coeff,box)[0]>=0
    p=S.expand(base0+l*H+h*N)
    at={X:1/S.sqrt(2),Y:1/S.sqrt(2),Z:flag}
    assert all(S.simplify(t.subs(at))==0 for t in (p,p.diff(X),p.diff(Y)))
    assert bounds((1-2*flag)*p.diff(Z),box)[0]>0
    for i in (X,Y):assert bounds(p.diff(i,i),box)[0]>max(map(abs,bounds(p.diff(X,Y),box)))
    local['W+' if flag else 'W0']=box
 base=array([base0,w*H,(1-w)*N])
 rows=[row for row in items if int(row['root'])==root]
 paths=sorted(t['path'] for t in rows)
 assert all(not y.startswith(x) for x,y in zip(paths,paths[1:]))
 assert sum(Q(1,2**len(p)) for p in paths)==1
 count=Counter()
 for row in rows:
    j=int(row['start']);p=row['path']
    assert 0<=j<=1 and set(p)<=set('01')
    b=[(Q(0),Q(1))]*3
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
    T,d=transform(base,b)
    a,h,c=np.moveaxis(T,-1,0)
    e,f=u.numerator,u.denominator
    m=a*f+h*(f if j else e)+c*(e if j else 0)
    q=m*g.denominator-d*W*f*g.numerator
    assert min(q.flat)==0
    count[str(j)]+=1
 print(root,len(rows),sorted(count.items()))
print('Passed full angular and radial domain, both endpoint biases.')
