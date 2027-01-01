"""Exact shared-stream measurements. n = chronological stride-one credits."""
import json,csv
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
from math import prod
assert __debug__
d=json.load(open('../cycles/data.json'));models=json.load(open('order/data.json'))['models']
def bit(x,a):return (x&a).bit_count()%2
def chi(x,a):return 1-2*bit(x,a)
def measure(H):
    n=sum(H);pos=[sum(H[x]for x in range(64)if chi(x,45)==1 and bit(x,5)+2*bit(x,32)==i)for i in range(4)]
    def total(k):return sum(c*chi(x,k)for x,c in enumerate(H))
    m=[total(k)for k in (45,5,13,1,15,17)]
    panel={}
    for tag,a,b in [('Q',5,32),('R',17,34),('joint',0,0)]:
        L=[0]*(16 if tag=='joint'else 4);W=L.copy()
        for x,c in enumerate(H):
            y=bit(x,5)+2*bit(x,32)+4*bit(x,17)+8*bit(x,34)if not a else bit(x,a)+2*bit(x,b)
            L[y]+=c;W[y]+=c*chi(x,45)
        p=[(l+w)//2 for l,w in zip(L,W)]
        q=[l-v for l,v in zip(L,p)]
        assert all(u-v==w for u,v,w in zip(p,q,W))
        U=sum(Q(4*u*v,n*(u+v))for u,v in zip(p,q)if u+v)
        # Entropy certified to width at most 1/65536 by exact integer powers.
        ratio=Q(prod(v**v for v in L),prod(v**v for v in p+q))
        e=ratio**128
        r=(e.numerator//e.denominator).bit_length()-1
        assert (1<<r)<=e<(1<<(r+1))
        C=[str(Q(j,128*n))for j in (r,r+int(e!=1<<r))]
        depth=abs(Q(252,294)+Q(4*m[0],147*n))
        R2=depth**2+Q(4,147)*U
        panel[tag]=dict(stock=L,net=W,U=str(U),C=C,depth=str(depth),r2=str(R2))
    panel['moments']=m
    return panel
def cases(w):
    return [sum(w[(i+2*j)%len(w)]<<j for j in range(6))for i in range(len(w))]
def dist(v):
    a=Counter(v);return [a[x]for x in range(64)]
def statistics(w):
    X=cases(w);H=dist(X);s=measure(H)
    r=s['moments']
    assert sum(a*a for a in s['Q']['net']+s['R']['net'])*4==sum(x*x for x in r[:4])+r[0]**2+3*r[4]**2
    return dict(bits=''.join(map(str,w)),history=X,H=H,**s)
A=statistics(list(map(int,models['archive']['bits'])))
n=A['H'];assert min(n)==1 and A['moments']==[0]*6
assert [sum(((x>>i)&1)<<j for j,i in enumerate([0,2,1,4,3,5]))for x in A['history']]==d['X']
Y={}
for k,t in models.items():
    z=statistics(list(map(int,t['bits'])))
    for y in 'QR':assert [z[y]['stock'],z[y]['net']]==t[y]
    Y[k]=z
    print(k,z['moments'],[(z[i]['U'],z[i]['r2'])for i in 'QR'])
def trail(N):
    # Hierholzer with the same deterministic order in all runs. Split at a
    # repeated vertex half a tour apart for two interleavable stride lanes.
    for mask in range(512):
        adj={i:[] for i in range(32)}
        for x,k in enumerate(N):adj[x%32].extend([x]*k)
        for i in adj:
            if (mask>>(i%9))&1:adj[i].reverse()
        stack=[0];path=[];edges=[]
        while stack:
            x=stack[-1]
            if adj[x]:
                t=adj[x].pop();stack.append(t>>1);edges.append(t)
            else:
                stack.pop()
                if edges:path.append(edges.pop())
        assert len(path)==512
        p=path[::-1]*2
        for k in range(256):
            if p[k]%32==p[k+256]%32:
                w=[p[k+j+256*i]%2 for j in range(256) for i in (0,1)]
                assert dist(cases(w))==N
                return w
    raise AssertionError()
U=[]
for line in csv.reader(open('moves.csv')):
    V,*delta=map(int,line)
    N=[a+b for a,b in zip(n,delta,strict=True)]
    assert min(N)>=1 and sum(N)==512
    w=trail(N);Z=statistics(w)
    assert Z['joint']['stock']==A['joint']['stock']
    assert Z['moments']==[0,0,0,0,V,0] and Z['R']['net']==[3*V//4]+[-V//4]*3
    for M in [m for m in range(64)if m.bit_count()<=3]+[45]:
        assert Counter(x&M for x in A['history'])==Counter(x&M for x in Z['history'])
    parity=all(t%2==0 for t in delta)
    if V%32==0 and abs(V)<=96:assert parity
    U.append([V,sum(map(abs,delta))//2,parity])
    Y['T'+str(V)]=Z
assert sorted(t[0]for t in U)==[i for i in range(-128,129,16)if i]
assert min(v for t,v,p in U)==12 and min(v for t,v,p in U if p)==24
print('Endpoint moment, replaced contexts, all parities preserved',U)
for v in [128,96,16]:
    z=Y['T'+str(v)]['R']
    print(v,z['U'],z['C'],z['r2'])
# Matched twenty-four case pair is at one stride per position.
for h in [102111,56127]:
    w=[h>>j&1 for j in range(24)]
    z=statistics([u for b in w for u in [b,b]])
    print('Matched 24 doubled',h,z['moments'])
Path('panel.json').write_text(json.dumps(dict(samples=Y,moves=U),separators=(',',':'))+'\n')
