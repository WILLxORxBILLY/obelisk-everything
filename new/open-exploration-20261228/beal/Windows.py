"""Finite integer certificate for positivity at every m >= 10. See Proof.md."""
import os
os.environ['OPENBLAS_NUM_THREADS']='1'
from functools import lru_cache
from fractions import Fraction as F
import numpy as np

W=11
BAND=5
LEFT=W+24
RIGHT=W+12
S=2**42
DEN=2**14

@lru_cache(None)
def rhs(k,d,s):
    r=k+d*s
    L=k+d*(1-s)-1
    total=F(0)
    p=F(1)
    for u in range(r-L,r+1):
        if u!=r-L:p*=1-F(1,2**(r-u+1))
        total+=p/2**(u*(u-1)//2)
    return int(S*total)

@lru_cache(None)
def row(k,d,s):
    base=2**(k+d)
    y=(-1 if s else 1)*(base-2**k)+1
    out={}
    for h in range(-min(k,BAND),min(d//2,BAND)+1):
        j=k+h
        t=2*d-4*h
        def mon(a):
            return F(2)**(-2*h*h+h*a)*F(y,base)**(t+a)
        if j==0:
            out[h,0]=int(S*mon(-2))
            continue
        out[h,0]=int(S*mon(0))
        if t:
            odd=mon(1) if j==1 else (mon(-1)+mon(1))/2
            out[h,1]=int(S*odd)
    return out,rhs(k,d,s)


def check(k,r,e):
    # n=m+1=2(k+r)+e. The desired coordinate is in block k.
    ids=[(i,s) for i in range(-min(k,W),min(r,W)+1)
         for s in range(1+int(k+i>0 and 2*(r-i)+e>0))]
    rows=[];b=[]
    for i,s in ids:
        v,x=row(k+i,2*(r-i)+e,s)
        rows.append({(i+h,l):y for (h,l),y in v.items()})
        b.append(x)
    a=np.array([[v.get(key,0) for key in ids] for v in rows],dtype=float)/S
    proposal=np.linalg.inv(a)
    for pos,which in enumerate(ids):
        if which[0]:continue
        z=[int(round(x*S)) for x in proposal[pos]]
        norm=sum(map(abs,z))
        residual={which:-S*S}
        for v,y in zip(rows,z):
            for key,c in v.items():residual[key]=residual.get(key,0)+c*y
        eta=sum(map(abs,residual.values()))+norm*(S//DEN)
        center=sum(u*v for u,v in zip(z,b))
        radius=norm*(S//DEN)
        yield eta,center,radius,norm,which

def run():
    data=[]
    for k in range(LEFT+1):
        for r in range(RIGHT+1):
            for e in (0,1):
                if 2*(k+r)+e<11:continue
                for eta,x,rad,n,which in check(k,r,e):
                    assert eta<S*S
                    data.append((eta,x,rad,n,k,r,e,which))
    mx=max(F(abs(x)+rad,S*S-eta) for eta,x,rad,*_ in data)
    bound=int(mx)+1
    lo=min((x-rad-eta*bound,k,r,e,w) for eta,x,rad,n,k,r,e,w in data)
    print('inverse rows',len(data),'uniform bound',bound,'least margin x 10^6',lo[0]*10**6//(S*S),lo[1:])
    print('largest residual x 10^6',max(p[0] for p in data)*10**6//(S*S))
    assert max(p[0] for p in data)*1000<S*S
    assert bound==7 and lo[0]*1000>44*S*S

if __name__=='__main__':run()
