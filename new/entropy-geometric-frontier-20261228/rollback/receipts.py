"""Exact best U and C at each required number of distinct pre-issue receipts."""
from functools import lru_cache
from fractions import Fraction as F
from math import lcm,log2,gcd
from pathlib import Path
from collections import Counter
import json
L=json.loads(Path('ledger.json').read_text())
cells=L['laws']['raw']['cuts'][6]['P']['cells']
rows=[(a,b)for _,a,b,_ in cells]
d=lcm(*range(1,73))
# Each entry = best U scaled by d, best entropy product as integers,
# minimum terminal supports for each, and minimum simultaneous or infinity.
INF=100000
def mix(x,y):
    a,b,c,e,f,h=x;u,v,w,i,j,k=y
    return (a+u,b*v,c*w,e+i,f+j,min(INF,h+k))
def best(x,y):
    if x is None:return y
    a,b,c,e,f,h=x;u,v,w,i,j,k=y
    t=v*c-b*w
    return (max(a,u),v if t>0 else b,w if t>0 else c,
            i if u>a else e if u<a else min(e,i),
            j if t>0 else f if t<0 else min(f,j),
            min(h if a>=u and t<=0 else INF,k if u>=a and t>=0 else INF))
def dp(a,b,n):
    return compute(max(a,b),min(a,b),n)
@lru_cache(None)
def compute(a,b,n):
    if b==0 or n==a+b:return 0,1,1,n,n,n
    if n==1:return 4*a*b*(d//(a+b)),(a+b)**(a+b),a**a*b**b,2,2,2
    # At least one part has size at most the mean.
    r=None
    for s in range(1,(a+b)//n+1):
        for y in range(max(0,s-a),min(b,s)+1):
            x=s-y
            r=best(r,mix(dp(x,y,1),dp(a-x,b-y,n-1)))
    assert r is not None
    return r
T={0:(0,1,1,0,0,0)}
stages=[T]
for a,b in rows:
    A={}
    for j,r in T.items():
        for k in range(1,a+b+1):
            A[j+k]=best(A.get(j+k),mix(r,dp(a,b,k)))
    T=A
    stages.append(A)
def good(r,t):
    return r[0]==t[0] and r[1]*t[2]==t[1]*r[2] and r[5]==t[5]<INF
@lru_cache(None)
def local(a,b,n):
    if n==1:return [(a,b)]
    for size in range(1,(a+b)//n+1):
        for y in range(max(0,size-a),min(b,size)+1):
            x=size-y
            if good(mix(dp(x,y,1),dp(a-x,b-y,n-1)),dp(a,b,n)):
                return [(x,y)]+local(a-x,b-y,n-1)
    raise AssertionError
@lru_cache(None)
def globalplan(i,m):
    if not i:
        assert m==0
        return []
    a,b=rows[i-1]
    for k in range(1,a+b+1):
        if m-k in stages[i-1] and good(mix(stages[i-1][m-k],dp(a,b,k)),stages[i][m]):
            return globalplan(i-1,m-k)+[local(a,b,k)]
    raise AssertionError
front=[];plans=[]
old=F(42671,42840)
for m in range(1,513):
    v,w,c,e,f,h=T[max(8,m)]
    u=F(v,d*512);n=F(w,c)
    assert e==f==h==min(512,240+m,2*max(m,8))
    if m>=272:assert u==F(512-m,256) and n==2**(2*(512-m))
    elif m>=240:
        triples=272-m
        assert u==F(2*(240-triples),512)+F(8*triples,3*512)
        assert n==4**(240-triples)*F(27,4)**triples
    tags=[];used=0
    for (a,b),parts in zip(rows,globalplan(8,max(8,m)),strict=True):
        assert sum(i for i,j in parts)==a and sum(j for i,j in parts)==b
        tags.append(parts)
        used+=len(parts)
    assert used==max(8,m)
    qa,qb,qc,qe,qf,qh=0,1,1,0,0,0
    for parts in tags:
        for a,b in parts:
            qa+=4*a*b*(d//(a+b));qb*=(a+b)**(a+b);qc*=a**a*b**b;qh+=bool(a);qh+=bool(b)
    assert (qa,qb*c,qh)==(v,w*qc,h)
    plans.append([[[x,y,k] for (x,y),k in Counter(parts).items()] for parts in tags])
    assert (u==old)==(m<=24)
    assert (n==F(T[8][1],T[8][2]))==(m<=24)
    if m<=24:assert e==f==h==2*max(8,m)
    if m>1:
        assert u<=u0 and n<=n0
    C=round((log2(n.numerator)-log2(n.denominator))/512,12)
    if m in (1,8,24,25,32,64,128,240,256,480,512):
        print(m,u,C,m+2*e,m+2*f,None if h==INF else m+2*h)
    front.append([str(u),C,m+2*e,m+2*f,None if h==INF else m+2*h])
    u0,n0=u,n
assert u==0 and n==1
print('Incompatible optima',sum(x[4] is None for x in front))
print('Distinct cost',sum(x[2]!=x[3] for x in front))
# Build the maximal lossless receipt on the existing phase order.
labels=[];seen=[0]*16
sizes={}
for u,p,n,_ in cells:
    sizes[u]=sum(sizes[w][1] for w in sizes),gcd(p,n)
for _,_,x,_ in L['phases']:
    u=L['words'][x][:6]
    o,g=sizes[u]; labels.append(o+seen[x]%g);seen[x]+=1
assert len(set(labels))==24
for z in range(24):
    xs=[x for i,(_,_,x,_) in enumerate(L['phases'])if labels[i]==z]
    assert len(set(xs))==2
    for x in set(xs):assert xs.count(x)*sizes[L['words'][x][:6]][1]==seen[x]
# Prefix grade and signed-terminal alternatives for extreme alphabet sizes.
for tags in ([0]*512,labels,list(range(512))):
    codes={}
    for z,(_,_,x,_) in zip(tags,L['phases']):
        for j in range(10):
            u=L['words'][x][:j]
            codes.setdefault(L['node'][u]['g'],set()).update((z,u,v)for v in range(1+(j==9)))
    m=len(set(tags))
    assert max(map(len,codes.values()))==len(codes[128])==front[m-1][2]
Path('receipts.json').write_text(json.dumps(dict(front=front,labels=labels,plans=plans),separators=(',',':'))+'\n')
