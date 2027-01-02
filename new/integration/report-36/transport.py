"""Expand the row multipliers to price nonzero, physical path leakage."""
from four import *
from bridge import write
from math import comb
import json
def expand(c,rows):
    piv={}
    for n,row in enumerate(rows):
        v={i:F(t)for i,t in row};u={n:F(1)}
        while v:
            a=min(v);t=v[a]
            if a not in piv:
                piv[a]=({i:w/t for i,w in v.items()},{i:w/t for i,w in u.items()})
                break
            for z,w in zip((v,u),piv[a]):
                for i,h in w.items():
                    z[i]=z.get(i,0)-t*h
                    if not z[i]:del z[i]
    def reduce(c):
        v=list(map(F,c));u=[F(0)]*len(rows)
        for i,(s,t) in sorted(piv.items()):
            if not v[i]:continue
            a=v[i]
            for j,h in s.items():v[j]-=a*h
            for j,h in t.items():u[j]+=a*h
        return v,u
    v,u=reduce(c)
    e,h=reduce([int(i==unit)for i in range(N)])
    i,=[j for j,x in enumerate(e)if x]
    b=v[i]/e[i];v[i]=F(0)
    u=[t-b*w for t,w in zip(u,h)]
    check=v.copy();check[unit]+=b
    for t,row in zip(u,rows):
        for i,y in row:check[i]+=t*y
    assert check==c
    return b,u,v
def cap(q,k):
    return next(a for a in range(q+1) if (comb(q,a)*2**(q-a))%2**(1+(k-1)//2))
def test(q,r):
    data=json.load(open('data/proof-%d-%d.json'%(q,r)))
    c=data['row']
    rows=equations()
    b,u,v=expand(c,rows)
    norm=lambda v:sum(map(abs,v))
    assert b==F(data['cost']) and norm(v)==F(data['tail'])
    assert b+norm(v)<0
    k=next(j for j in range(1,17) if cap(q,j)<=r)
    A=norm(c);L=norm(u)
    alpha=4*A*(1+k)
    beta=192*(1024*L+4*A*(q-r+1))
    gap=-b-norm(v)
    exact=gap/alpha
    leakage=gap/beta
    fidelity=(leakage/4)**2
    print(q,r,k,cap(q,k),len(rows),'tail',float(exact),'leakage',float(leakage),'failure',float(fidelity))
    # round down to a certified six-digit decimal, never using floating arithmetic
    def down(x):
        k=0
        while x<100000:x*=10;k+=1
        return f'{x.numerator//x.denominator}e-{k}'
    a=[exact,leakage,fidelity]
    return dict(q=q,r=r,k=k,cap=cap(q,k),coeff=str(A),multiplier=str(L),gap=str(gap),
                alpha=str(alpha),beta=str(beta),lower=list(map(down,a)),values=list(map(str,a)),
                residual=[[j,str(x)]for j,x in enumerate(v)if x],rows=[[j,str(x)]for j,x in enumerate(u)if x])
if __name__=='__main__':
    write('transport',[test(*p) for p in [(20,16),(23,16),(24,20),(25,20)]])
