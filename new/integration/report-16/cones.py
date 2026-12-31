"""Canonical affine forms and integer-only verification of the trace separation."""
from fractions import Fraction as F
from itertools import combinations,combinations_with_replacement
import json,gzip,sys
from pathlib import Path
ONE=()
S=10**9
def key(*v):
    v=sorted(v)
    return tuple(j-v[0] for j in v) if v[-1]<7 else tuple(v)
def form(*x):
    d={}
    for v in x:
        if isinstance(v,tuple) and isinstance(v[1],tuple):
            a,k=v
        elif isinstance(v,tuple):a,k=1,v
        else:a,k=v,ONE
        d[k]=d.get(k,0)+a
    return d
def square(x):return x*x if x<=1 else 1+(x-1)**2
def system(price,lo,hi):
    r=range(9);s=F(9,11)
    t=[F(1)]*7+[hi,price-lo]
    # All sign and order constraints have the form f >= 0.
    A,B=7,8
    g=[]
    def pos(*v):g.append(form(*v))
    for i in r:
        pos(t[i],(-1,key(i,A)),(-1,key(i,B)))
        for j in range(i+1):
            pos(key(i,j))
    pos(key(A,0),-s)
    for j in range(1,7):
        pos(key(B,j),-s)
        pos(1-(2*s-1)**2,(-1,key(0,j)))
    for i in (0,A,B):
        pos(square(t[i]),(-1,key(i,i)))
    for i in r:
        for j in r:
            pos(key(i,j),(-1,key(i,j,j)))
            pos(key(i,j,j),(-1,key(i,j)),t[j],(-1,key(j,j)))
    for h in [A,B]:
        for j in range(7):
            # tr((e2(H) I - tr(H) H + H^2) rho) >= 0
            u=lo if h==A else price-hi
            pos((2,key(h,h,j)),(-2*u,key(h,j)),t[h]**2,(-1,key(h,h)))
        pos((2,key(h,h,h)),(-3*u,key(h,h)),t[h]**3)
    u=[F(1)]*7+[lo,price-hi]
    for i,j,k in combinations(r,3):
        pos((2,key(i,j,k)),t[i]*t[j]*t[k],(-u[i],key(j,k)),(-u[j],key(i,k)),(-u[k],key(i,j)))
    K=lambda i,j:form(key(i,j))
    def mat(f):return [[f(i,j) for j in r] for i in r]
    blocks=[mat(K)]
    for k in r:
        L=mat(lambda i,j:form(key(i,j,k)))
        blocks.append([[form(t[k])]+[K(k,j) for j in r]]+[[K(k,i)]+L[i] for i in r])
        if k<7:blocks.append(mat(lambda i,j:form(key(i,j),(-1,key(i,j,k)))))
    blocks.append(mat(lambda i,j:form(key(i,j),(-1,key(i,j,A)),(-1,key(i,j,B)))))
    if hi<1:blocks.append(mat(lambda i,j:form((hi,key(i,j)),(-1,key(i,j,A)))))
    # fourth real cyclic moments. Left and right multiplication by factors.
    for k in range(9):
        for l in (7,8):
            if k>l:continue
            def four(i,j):return key4(i,k,j,l)
            R=mat(lambda i,j:form(four(i,j)))
            blocks.append([[K(k,l)]+[form(key(i,k,l)) for i in r]]+[[form(key(i,k,l))]+R[i] for i in r])
            blocks.append(mat(lambda i,j:form(key(i,j,l),(-1,four(i,j)))))
        if k<=7:
            blocks.append(mat(lambda i,j:form(key(i,j,k),(-1,key4(i,k,j,7)),(-1,key4(i,k,j,8)))))
    # Word gram.
    W=[(i,) for i in r]+[(j,k) for j in r for k in [7,8]]
    def product(x,y):
        w=x[::-1]+y
        return key4(*w) if len(w)==4 else key(*w)
    blocks.append([[form(product(x,y)) for x in W]for y in W])
    return g,blocks
def key4(*v):
    return min(w[i:]+w[:i] for w in (v,v[::-1]) for i in range(4))

def verify(price,cert):
    lo,hi=map(F,cert[:2])
    assert F(9,11)<=lo<hi<=price-F(9,11) and price< F(31,11)
    g,blocks=system(price,lo,hi)
    weights,roots=cert[2:];acc={}
    def add(w,row):
        for k,v in row.items():acc[k]=acc.get(k,0)+w*v
    for row,w in zip(g,weights,strict=True):
        assert type(w)==int and w>=0
        add(w*S,row)
    for L,C in zip(blocks,roots,strict=True):
        assert len(C)==len(L) and all(len(c)==len(C) and all(type(v)==int for v in c) for c in C)
        for i,row in enumerate(L):
            for j,x in enumerate(row):
                add(sum(u*v for u,v in zip(C[i],C[j])),x)
    const=acc.pop(ONE)
    bound=const+2*sum(abs(v) for v in acc.values())
    return F(bound,S*S)
def audit():
    obj=json.loads(gzip.decompress(Path('certificates/dual.json.gz').read_bytes()))
    price=F(obj['price']);rows=obj['rows']
    a=F(9,11);upper=[]
    for row in rows:
        assert a==F(row[0]);a=F(row[1])
        u=verify(price,row)
        assert u<0
        upper.append(u)
    assert a==price-F(9,11)
    d=1+int(price*64)
    print('Return-sector dual',price,'cells',len(rows),'all strictly negative, worst ceiling at scale 10^9',-int((-max(upper))*S),'full lower',6*d)
    return price,d,rows,upper
if __name__=='__main__':audit()
