"""Positive exact independent laws using only the unavoidable odd denominator."""
import json,sys
from math import gcd,comb
from fractions import Fraction as Q
from pathlib import Path
from flint import fmpz_mat
from small import base
from check import B,nodes,v
assert __debug__

def middle(m):
    # Strictly positive law via positive previous basis and small uniform additions
    g=2**(m+1)
    cols=base['columns'](m)
    W=base['solve'](m)
    base['verify'](m,W)
    C=[[x*g**(2*m-i) for x in c]for i,c in enumerate(base['distributions'](m))]
    M=fmpz_mat([[sum(C[i][j]*u for i,u in c.items()) for c in cols]for j in range(m+1)])
    d=M.solve(fmpz_mat([[sum(a)]for a in zip(*C)]))
    h=[Q(1)]*len(W)
    for x,c in zip(d,cols):
        for i,u in c.items():h[i]-=Q(int(x.p),int(x.q))*u
    assert sum(h)==0
    e=min(-W[i]/x for i,x in enumerate(h) if x<0)/2
    w=[(u+e*x)/sum(W) for x,u in zip(h,W)]
    assert min(w)>0 and sum(w)==1
    return w

def seeds(m):
    S=sum(base['target'](m))
    O=S>>v(S)
    assert v(S)==m%2
    g=2**(m+1)
    p=[-1,1]
    for z in nodes(m,1):
        p=[g*u-(1+z)*w for u,w in zip([0]+p,p+[0])]
    M=middle(m)
    N=O*2**(m*(m+1)//2+m%2)
    while N*min(M)<=sum(map(abs,p)):N*=2
    # Start with the integer signed interpolant times N.
    A=B(m)
    X=[N*sum(c*comb(i,j)*(-1)**(i-j) for i,c in enumerate(A) if i>=j)*g**j//
       (2**(m*(m+1)//2)*S) for j in range(m+1)]+[0]*m
    Y=[N*w-x for w,x in zip(M,X)]
    for i in reversed(range(m)):
        r=Y[m+1+i]/p[-1]
        for j,c in enumerate(p):
            Y[i+j]-=r*c
            X[i+j]+=round(r)*c
    assert not any(Y) and min(X)>0 and sum(X)==N
    h=gcd(*X)
    W=[x//h for x in X]
    assert sum(W)>>v(sum(W))==O
    assert all(x%g**(i-m)==0 for i,x in enumerate(W) if i>=m)
    assert sum(W)>g**m
    base['verify'](m,W)
    return W

data={}
for m in range(2,15):
    W=seeds(m)
    data[m]=W
    print(m,'seed bits',sum(W).bit_length(),'odd bits',(sum(W)>>v(sum(W))).bit_length(),
          'guaranteed bits',m*(m+1)+1)
f=Path('seeds.json')
s=json.dumps(data,indent=1)+'\n'
if '--write' in sys.argv:f.write_text(s)
assert s==f.read_text()
