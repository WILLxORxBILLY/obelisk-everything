"""Certified rational separation of the stored CAN and panel outputs on signs."""
from fractions import Fraction as F
from itertools import combinations
from math import factorial,isqrt
import json
from pathlib import Path


def shape(data):
    A,B,W,b=[[[F(x) for x in row] for row in m] for m in data['data']]
    assert all(len(m)==6 for m in (A,B,W,b))
    assert all(len(r)==6 for r in A+B) and all(len(r)==12 for r in W)
    star=data['name']=='panel'
    a=[row[0] for row in A]
    B=[row[1:] for row in B]
    E=([(0,j) for j in range(1,6)]+[(1,2)]) if star else [(j,(j-1)%6) for j in range(6)]
    H=[[a[i]*v-a[j]*u for u,v in zip(B[i],B[j])] for i,j in E]
    V=[[a[i]*v for v in B[i if star else (i-1)%6]] for i in range(6)]
    dot=lambda x,y:sum(p*q for p,q in zip(x,y))
    # Directly reconstruct linear block and both published guard terms.
    J=[[dot(row[:6],col) for col in zip(*H)] for row in W]
    e=sum((dot(x,y)-F(6*int(i==j)-1,5))**2 for i,x in enumerate(J) for j,y in enumerate(J))
    f=4*sum(dot(row,row) for row in V)*sum(dot(row[6:],row[6:]) for row in W)
    assert e<=F(1,100) and f<=F(1,100)
    return J,V,[row[6:] for row in W],[row[0] for row in b]


D=1<<60
def charge(x):
    # Certified enclosure of x/(1+exp(-x)). exp(3)<27 from exp(1)<3.
    assert abs(x)<=3
    p=F(1)
    for i in range(48,0,-1):
        p=1-x*p/i
    eps=F(27*3**49,factorial(49))
    assert p-eps>0
    a,b=sorted([x/(1+p+eps),x/(1+p-eps)])
    return F(D*a//1,D),-F((-D*b)//1,D)


def labels(data):
    J,V,W,b=shape(data)
    out=[]
    for code in range(32):
        z=[1 if code>>i&1 else -1 for i in range(5)]
        proj=lambda row:sum(a*x for a,x in zip(row,z))
        w=[charge(proj(row)) for row in V]
        val=[]
        for j,v,y in zip(J,W,b):
            c=proj(j)+y
            l=c+sum(min(x*r,x*s) for x,(r,s) in zip(v,w))
            h=c+sum(max(x*r,x*s) for x,(r,s) in zip(v,w))
            val.append((D*l//1,-((-D*h)//1)))
        out.append(val)
    return out


def dist(a,b):
    l=a[0]-b[1]
    h=a[1]-b[0]
    return 0 if l<=0<=h else min(l*l,h*h),max(l*l,h*h)


def minimum(rows):
    lo,hi,proof=None,None,None
    for a,b,key in rows:
        lo=a if lo is None else min(lo,a)
        if hi is None or b<hi:
            hi,proof=b,key
    scale=10**10
    l=isqrt(lo*scale**2)//(2*D)
    h=isqrt(hi*scale**2)//(2*D)+1
    assert 0<l and h-l<=2
    return dict(lower=str(F(l,scale)),upper=str(F(h,scale)),pair=proof)


def margins(data):
    A=labels(data)
    def known(e):
        for i,j in combinations(range(32),2):
            intervals=[dist(x,y) for x,y in zip(A[i],A[j])]
            for keep in combinations(range(6),6-e):
                yield sum(intervals[k][0] for k in keep),sum(intervals[k][1] for k in keep),(i,j,keep)
    def compact():
        for i,j in combinations(range(32),2):
            for u in range(6):
                for v in range(6):
                    c=A[i][:u]+A[i][u+1:]
                    d=A[j][:v]+A[j][v+1:]
                    l,h=zip(*(dist(a,b) for a,b in zip(c,d)))
                    yield sum(l),sum(h),(i,j,u,v)
    return [minimum(known(e)) for e in range(6)]+[minimum(compact())]


if __name__=='__main__':
    d=json.loads(Path('trained.json').read_text())
    M={k:margins(v) for k,v in d.items()}
    for k,v in M.items():print(k,[str(float(F(c['lower']))) for c in v])
    s=json.dumps(M,sort_keys=True,separators=(',',':'))+'\n'
    if '--record' in __import__('sys').argv:Path('margins.json').write_text(s)
    assert Path('margins.json').read_text()==s
