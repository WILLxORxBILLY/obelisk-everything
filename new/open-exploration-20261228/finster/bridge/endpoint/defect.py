"""Diagonal norm debit for each unverified base pair, rounded outwards."""
from flint import arb as A,ctx
from pathlib import Path
import sys,hashlib,json,csv,itertools
if not __debug__:raise RuntimeError('assertions required')
ctx.prec=150
data=(Path(sys.argv[1])/'thirteen/kernel_7_50.json').read_bytes()
assert hashlib.sha256(data).hexdigest()=='2f2ff5fe7f961cac7a8eb1fc236d6699f74022caa52633c01ecab0a3c79e7f28'
K=json.loads(data)['K']
root=A(2).sqrt()
coeff={}
for label,(fs,rows) in K.items():
    d={}
    for i,j,a,b in rows:
        powers=tuple(p+q for p,q in zip(fs[i],fs[j]))
        d[powers]=d.get(powers,A(0))+(A(a)+root*A(b))*(1+(i!=j))
    coeff[label]=d
# Center each diagonal polynomial BEFORE enclosure to avoid dependence losses.
import sympy as sp
from math import comb
W,X,D=sp.symbols('W X D')
T=1+W*W
e=(3*W*W-1)/2
h=(W**3-W+D*X)/2
Z=(((1-W**2)/2-D**2)**2-(X/2-W*D)**2)/4
p=e*e-4*W*h+2*Z
q=h*h-2*e*Z
vals=dict(A=T**3-2*T*p+q,B=T*p-q,C=q,D=T*T-p,E=p,F=1,G=1,R=(X/2)**2+D*D-D**4)
P={}
for label,v in vals.items():
    for mon,n in sp.Poly(v,X,D,W).terms():
        for ind,c in coeff[label].items():
            key=tuple(u+v for u,v in zip(mon,ind))
            P[key]=P.get(key,A(0))+c*A(str(n))
from functools import lru_cache
@lru_cache(None)
def trans(c,k):
    return [comb(k,r)*A(c**(k-r)) for r in range(k+1)]
def bound(xi,d,w):
    poly=P
    for x in [xi,d,w]:
        c=round(float(x.mid())*8192)
        # Exact dyadic translation. Evaluate only the translated terms by intervals.
        new={}
        for (p,*j),y in poly.items():
            for i,t in enumerate(trans(c,p)):
                key=tuple(j)+(i,)
                new[key]=new.get(key,A(0))+y*t/(8192**(p-i))
        poly=new
    aa=[[abs(x-A(round(float(x.mid())*8192))/8192).upper()**k if k else A(1) for k in range(20)] for x in [xi,d,w]]
    return poly[0,0,0]+sum(abs(v)*aa[0][i]*aa[1][j]*aa[2][k] for (i,j,k),v in poly.items() if i+j+k)
def interval(a,b):return A(a+b,b-a)/2048
grid=list(csv.reader(open('ledger/boxes1024.csv')))[1:]
caps=[]
for row in grid:
    i,l,u,r,s,a,b=map(int,row)
    assert i==len(caps)
    w,m,d=interval(l,u),interval(r,s),interval(a,b)
    xi=(1-w*w)/2-d*d+w*d-2*m
    norm2=bound(2*xi,d,w)
    assert norm2.is_finite(),(i,norm2)
    M=int(float(norm2.upper())**.5*1000)+1
    assert M>0 and norm2*10**6<M*M
    caps.append(M)
assert len(caps)==734
open_ids=set(map(int,open('ledger/open.txt')))
deg=[0]*734
worst=(0,)
for k,(i,j) in enumerate(itertools.combinations_with_replacement(range(734),2)):
    if k in open_ids:
        deg[i]+=1
        if i!=j:deg[j]+=1
        worst=max(worst,(caps[i]*caps[j],i,j))
with open('debit.csv','w') as f:
    print('box,open_degree,cap_milli',file=f)
    for i,(d,c) in enumerate(zip(deg,caps)):print(i,d,c,sep=',',file=f)
print('Maximum diagonal square-root bound in thousandths',max(caps))
print('Largest open-pair debit in millionths and indices',worst)
print('All neighbors certified',deg.count(0),'of',len(caps))
