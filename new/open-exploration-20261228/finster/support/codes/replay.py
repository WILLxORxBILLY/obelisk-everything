"""Full cone proof using the ordered real embedding of Z[sqrt(6)]."""
import csv
from itertools import combinations_with_replacement, product
from math import prod
from pathlib import Path
if not __debug__: raise SystemExit("run with assertions")
rootdir=Path(__file__).resolve().parent
signs=[(1,*p) for p in product((1,-1), repeat=5) if prod(p)==1]
N=10**9
def plus(x,y):return (x[0]+y[0],x[1]+y[1])
def mul(x,y):return (x[0]*y[0]+6*x[1]*y[1],x[0]*y[1]+x[1]*y[0])
def times(n,x):return (x[0]*n,x[1]*n)
def pos(x):
    a,b=x
    if b==0:return a>0
    if a*b>=0:return b>0
    return (a*a>6*b*b)==(a>0)
def add(v,w):return tuple(plus(x,y) for x,y in zip(v,w,strict=True))
def dot(v,w):
    x=0,0
    for a,b in zip(v,w,strict=True):x=plus(x,mul(a,b))
    return x
def lift(v):
    return [tuple(sum(k*x[j] for k,x in zip(e,v,strict=True)) for j in range(2)) for e in signs]
def price(x,y,u,v,k,q):
    # 64 N * 144 times the bilinear form of section 2.
    t=mul(x[0],y[0])
    w=dot(x[1:],y[1:])
    L=times(64*N,plus(times(-90,t),times(3,mul(q,w))))
    L=plus(L,times(-240*N,mul(q,t)))
    H=plus(times(6,t),times(-12,w))
    for c,a,b in zip(k,u,v,strict=True):
        L=plus(L,times(144*c,plus(times(4,mul(a,b)),H)))
    return L
def roots(side,s):
    # Six rays of the sorted-coordinate chamber, common scale 14.
    rays=[tuple((14*int(i==j),0) if (i==0 or j==0) else (14*(s if i==5 else 1)*int(i<=j),0) for i in range(6)) for j in range(6)]
    eq=[False]*6
    leaves=[(rays,eq)]
    if side=='high' or s==1:
        t=7 if s==1 else 5
        V=tuple([(14,0)]+[(t,0)]*4+[(s*t,0)])
        leaves=[replace(rays,eq,i,V,True) for i in (0,5)]
    if side=='low':
        rays,eq=leaves.pop()
        V=tuple([(14,0),(7,7)]+[(0,0)]*4)
        leaves.extend(replace(rays,eq,i,V,True) for i in (0,1))
    return leaves
def replace(B,E,i,v,t):
    W=B[:]
    W[i]=v
    ee=E[:]
    ee[i]=t
    return W,ee
def check(side):
    q=(-12,12) if side=='low' else (47,0) # q scaled by 144
    entries={}
    for row in csv.reader((rootdir/(side+'.csv')).open()):
        c,s,id,p,*nums=row
        key=int(s),int(id),p
        assert c==side and key not in entries
        entries[key]=list(map(int,nums))
    stats=[0,0,0]
    def walk(s,id,p,B,E):
        k=entries.pop((s,id,p))
        if len(k)==2:
            i,j=k
            assert 0<=i<j<6
            h=add(B[i],B[j])
            for d,m in enumerate([i,j]):
                walk(s,id,p+str(d),*replace(B,E,m,h,False))
            return
        assert len(k)==16 and all(0<=t<=N for t in k)
        stats[0]+=1
        data=list(map(lift,B))
        for i,j in combinations_with_replacement(range(6),2):
            v=price(B[i],B[j],data[i],data[j],k,q)
            if i==j and E[i]:
                assert v==(0,0),(s,id,p,i,j,v)
                stats[1]+=1
            else:
                assert pos(v),(s,id,p,i,j,v)
                stats[2]+=1
    for s in (-1,1):
        for id,(B,E) in enumerate(roots(side,s)):walk(s,id,'',B,E)
    assert not entries and stats[0]*21==stats[1]+stats[2]
    print(side,'leaves, exact zero entries, strict entries',*stats)
for side in ('low','high'):check(side)
