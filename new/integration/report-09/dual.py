"""Verify the saved large games by integer interval subdivision, independently of game.py."""
from math import comb,prod
from fractions import Fraction as Q
from pathlib import Path
import json

def falls(j,s):return prod(j-i for i in range(s))
def loss(n,b,t,u):
    mass=sum(comb(b,i)*falls(t,i)*falls(n-t,b-i)*min(i*u,b-i) for i in range(1,b))
    return Q(mass)/(falls(n,b)*(b-1))
def poly(n,u,w,value):
    row=[value*(n+(u-1)*j)-n*sum(a*loss(n,b,j,u) for b,a in enumerate(w,3)) for j in range(6)]
    p=[Q(0)]*6
    for i in range(6):
        d=[Q(1)]
        for k in range(i):
            d=[(a-k*b)/(k+1) for a,b in zip([Q(0)]+d,d+[Q(0)])]
        for k,v in enumerate(d):p[k]+=row[0]*v
        row=[b-a for a,b in zip(row,row[1:])]
    den=prod(a.denominator for a in p)
    return [int(den*a) for a in p]
def partition(p,l,r):
    # Power expansion at l on [0,1], Bernstein coefficients scaled by 10.
    q=[sum(p[j]*comb(j,i)*l**(j-i) for j in range(i,6))*(r-l)**i for i in range(6)]
    assert q[0]>=0 and sum(q)>=0
    if all(sum(q[i]*comb(k,i)*(10//comb(5,i)) for i in range(k+1))>=0 for k in range(6)):return 1
    assert l<r
    m=(l+r)//2
    return partition(p,l,m)+partition(p,m+1,r)
def verify(row):
    n,m=row['n'],row['m']
    v=Q(row['value'])
    u=[Q(1),Q(3,2),Q(2)]
    w=list(map(Q,row['w']));dual=list(map(Q,row['dual']))
    assert min(w+dual)>=0 and sum(w)==sum(dual)==1
    assert Q(row['error'])==v*(n-m)/n and int(v*(n-m)*10**12/n)==int(row['floor'])
    assert sum(Q(line[-1]) for line in row['shape'])==1
    for h,a,b,c,s in row['shape']:
        assert min(h,a,b,c,Q(s))>=0 and h+a+b+c==m and h+3*a+4*b+5*c==n
    assert all(sum(line[i+1]*(i+2)*Q(line[4]) for line in row['shape'])==w[i]*(n-m) for i in range(3))
    for b in range(2,row['cut']+1):
        z=sum(t*loss(n,b,j,a)*n/(n+(a-1)*j) for a,t,j in zip(u,dual,row['j']))
        assert z==Q(row['bound'][b-2]) and z>=v
    assert z*(b-1)>=v*b
    return sum(partition(poly(n,a,w,v),1,n-1) for a in u+[Q(3),Q(4)])
rows=json.loads(Path('certificates/minimax.json').read_text())
print(len(rows),'exact games rechecked,',sum(verify(row) for row in rows),'integer intervals certified in Bernstein form')
