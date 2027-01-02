"""Independent verification by values on a rational grid, no SymPy."""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
from pathlib import Path
assert __debug__
@lru_cache(None)
def inverse(d):
    x=[F(i,d) for i in range(d+1)] if d else [F(0)]
    rows=[[comb(d,j)*t**j*(1-t)**(d-j) for j in range(d+1)]+
          [F(i==j) for j in range(d+1)] for i,t in enumerate(x)]
    for i in range(d+1):
        rows[i]=[e/rows[i][i] for e in rows[i]]
        for j in range(d+1):
            if i!=j:rows[j]=[v-rows[j][i]*w for v,w in zip(rows[j],rows[i])]
    return [row[d+1:] for row in rows]
def mul(x,y):return [[sum(a*b for a,b in zip(r,c)) for c in zip(*y)] for r in x]
R=F(414214,10**6); K=F(3,40)
def val(name,u,v):
    if '_' in name:
        z,h=map(F,name.split('_'))
        s=u*R
    else:
        s,delta={'strip':(K+u*(R-K),K*v),'wedge1':(u*K,u*v*K),'wedge2':(u*v*K,u*K)}[name]
        z=F(3,5)-delta
        h=F(2,5)*delta
    w=(1-s*s+2*s)/(1+s*s)
    e=(1-s*s-2*s)/(1+s*s)
    c=F(5,6)*h*(2*z+h)
    j=w*w-1
    return (1+s*s)**4*(F(52,35)*((w-1)**2-(w-1-F(781,2500)*j)**2)
           +h*e-c+F(209,625)*j*((z+h)*e-c-F(3,5)))
expected={'0_.05':(8,0),'.3_.05':(8,0),'.3_.031':(8,0),'.525_.031':(8,0),
            'strip':(8,2),'wedge1':(10,2),'wedge2':(10,8)}
parts={name:set() for name in expected}
for line in Path('ledger.txt').read_text().splitlines()[1:]:
    code,m,n,lo,nz=line.split()
    name,path=code.split('/')
    m=int(m);n=int(n)
    assert (m,n)==expected[name] and path not in parts[name] and len(path)%2==0
    parts[name].add(path)
    def point(i,j):
        pt=[F(i,m),F(j,n or 1)]
        for k in reversed(range(0,len(path),2)):
            r='uv'.index(path[k])
            assert path[k+1] in '01'
            pt[r]=(pt[r]+int(path[k+1]))/2
        return val(name,*pt)
    table=[[point(i,j) for j in range(n+1)] for i in range(m+1)]
    b=sum(mul(mul(inverse(m),table),list(zip(*inverse(n)))),[])
    assert min(b)==F(lo)>=0 and b.count(0)==int(nz)
def complete(paths):
    if '' in paths:return paths=={''}
    if not paths:return False
    axes={p[0] for p in paths}
    return len(axes)==1 and all(complete({p[2:] for p in paths if p[1]==b}) for b in '01')
assert all(complete(p) for p in parts.values())
# Incomplete covers and optimism at contact are rejected.
assert not complete({'u0','u1u0'})
assert val('wedge2',F(0),F(1))==0
print('independent interpolation and complete cover PASS',sum(map(len,parts.values())))
