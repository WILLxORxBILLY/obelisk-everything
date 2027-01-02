"""Construct the exact geometry and the standalone HTML from local sources."""
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import json
assert __debug__
def graph(name):
    if name=='W':
        labels=list(range(10))
        coords=[[(-1)**(i%2) if i//2==j else 0 for j in range(5)] for i in labels]
        edge=lambda i,j:i//2!=j//2
        seeds=[0,2,4,6]
        completion=[8]
    else:
        labels=[i for i in range(32) if i.bit_count()%2==0]
        coords=[[1-2*((i>>j)&1) for j in range(5)] for i in labels]
        edge=lambda i,j:(i^j).bit_count()==2
        C,D=({i for i in labels if (i^x).bit_count()==1} for x in [1,2])
        seeds=sorted((C&D)|set(sorted(C-D)[:2])|set(sorted(D-C)[:2]))
        completion=sorted((C|D)-set(seeds))
        assert len(seeds)==6
    E=[[i,j] for i,j in combinations(labels,2) if edge(i,j)]
    layers=[seeds,completion]
    active=set(seeds)
    assert all(sum(edge(i,j) for j in active)>=4 for i in completion)
    active.update(completion)
    while len(active)<len(labels):
        nxt=[]
        for i in set(labels)-active:
            if any(sum(edge(a,b) for a,b in combinations(Q,2))>=5
                   for Q in combinations([x for x in active if edge(i,x)],4)):
                nxt.append(i)
        assert nxt
        layers.append(sorted(nxt))
        active.update(nxt)
    return dict(labels=labels,coords=coords,edges=E,layers=layers)
ring=[]
for x,y in [(F(1),F(0)),(F(3,5),F(4,5))]:
    q=[]
    for k in range(4):
        q.append([x,y])
        x,y=-y,x
    ring.append(q)
ring=[ring[k%2][k//2] for k in range(8)]
AA=[[(1+x*a+y*b)/2 for a,b in ring] for x,y in ring]
B=[sum((-1)**(i+j)*v**(h+1) for i,row in enumerate(AA)
       for j,v in enumerate(row))/64 for h in range(17)]
assert B[0]==0 and min(B)>=0 and B[-1]>0
law=[]
for i in range(101):
    q=F(i,100)
    H=F(43,50)*16**2/4-F(18,25)*4**2
    L=(q*q+(1-q)**2)*H
    G=8*(2*q-1)**2+4
    assert L-4>=G
    law.append([q,L,G])
domains=[]
for i in range(51):
    b=1+F(i,50)
    K=F(23,20)+F(17,20)*F(i,50)
    # raw radii 1 and s=t+1, chosen for a fixed radial second moment K=2
    s=F(3,2)+F(i,100)
    d=(s-1)/(s+1)
    q=1/(s*s-1)
    assert 0<q<=1 and q*s*s+(1-q)==2
    domains.append([s,q,d,F(51,100)-F(43,25)*d])
# Exact loss comparison at the 189 two-site fixture, powers 10^(-2)..10^(-50).
loss=[]
for e in range(2,51):
    p=F(1,10**e)
    cap=p*p/10
    target=2*F(999,1000)*4*p/27
    gap=target/2-F(101,20)*p*p
    assert gap>F(9,100)*p
    loss.append([p,target,cap,gap,(gap*100000)//p])
import csv
def tile(rows):
    cells={tuple(c) for c in rows}
    assert len(cells)==len(rows)
    def rec(i,j,n):
        if (i,j,n) in cells:
            cells.remove((i,j,n))
            return
        assert n<=8192
        for u in range(2):
            for v in range(2): rec(2*i+u,2*j+v,2*n)
    rec(0,0,1)
    assert not cells
    return rows
roots=[]
with open('../alignment/mesh.csv') as file:
    for row in csv.DictReader(file):
        a,b,c,d=[F(row[k])*5 for k in ('i0','i1','j0','j1')]
        n=1/(b-a)
        assert d-c==b-a and (a*n).denominator==(c*n).denominator==n.denominator==1
        roots.append([int(a*n),int(c*n),int(n)])
with open('../restitution/radii.csv') as file:
    radii=[list(map(int,row)) for row in csv.reader(file)]
from math import isqrt
def weight(j):
    # Compute the least upper integer in units of 10^(-5).
    k=0
    def ok(k):
        rem=k*k*j-33*10**8
        return rem>=0 and rem*rem>=4*21*12*10**16
    l,h=0,100000
    while l+1<h:
        k=(l+h)//2
        if ok(k):h=k
        else:l=k
    return h
weighted=[weight(j) for j in range(35,101)]
sections=[]
for j in range(25,66):
    p=F(1,10**j)
    sections.append([p,p/10**7,F(23,100)*p*p,p*p/100 if j>=40 else 0])
hinge=[]
for j in range(1,1001):
    z=F(j,1000)
    h=F(999,1000)*z
    hinge.append([h/2+F(68,100)*h*h,F(42,100)*z*z])
inactive=[]
for j in range(1,201):
    a=-F(j,100*10**26)
    v=F(456,1000)+F(31,100)*a*10**26
    inactive.append([a,v,max(0,v)])
D=dict(inactive=inactive,weighted=weighted,sections=sections,hinge=hinge,mesh=tile(roots),cells=tile(radii),W=graph('W'),D=graph('D'),ring=ring,gram=B,law=law,domains=domains,loss=loss)
txt=json.dumps(D,separators=(',',':'),default=str)
Path('data.json').write_text(txt+'\n')
s=Path('template.html').read_text().replace('/*DATA*/',txt).replace('TABSHERE',Path('tabs.js').read_text()).replace('BODYHERE',Path('body.js').read_text())
Path('Recovery.html').write_text(s)
