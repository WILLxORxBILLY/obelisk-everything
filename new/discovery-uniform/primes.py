"""Minimize the largest component prime for a parallel seven plus conditional one panel."""
from fold import *
from fractions import Fraction
from math import isqrt,prod
from history import dump
import json
data=json.load(open('encoder/one.json'))
A=data['keys']
def sieve(N):
    s=bytearray([1])*(N+1);s[0:2]=b'\0\0'
    for p in range(2,isqrt(N)+1):
        if s[p]:s[p*p::p]=bytes((N-p*p)//p+1)
    return s
N=1<<20
S=sieve(N)
P=[p for p in range(3,100) if S[p] and p%8 in (3,5)][:10]
def signature(q):return sum((pow(q,p//2,p)==p-1)<<i for i,p in enumerate(P))
M=[[] for i in range(1024)]
for q in range(17,N+1,8):
    if S[q]:
        a=signature(q)
        if len(M[a])<2:M[a].append(q)
order=sorted((v[1],i) for i,v in enumerate(M) if i and len(v)==2)
def insert(B,u):
    while u and u.bit_length() in B:u^=B[u.bit_length()]
    if u:B[u.bit_length()]=u;return True
def panels(G,best):
    B={};basis=[];cheap={};cost=0
    for q,w in order:
        if q>best:break
        v=at(G,w)
        if not v and len(basis)<7 and insert(B,w):
            basis.append(w);cost=q
        if v:cheap.setdefault(v,(q,w))
        if len(basis)==len(cheap)==7:break
    if len(basis)<7:return
    # Compress all reachable twin constraints into seven direction classes.
    C=[[] for _ in range(8)];buckets={}
    for x in A:
        z=at(basis,x)
        if z in buckets:
            d=x^buckets[z]
            j=next(j for j in range(1,8) if d==functools_xor(G,j))
            C[j].append(z)
        buckets[z]=x
    # Mask of pivot tests allowing the ordered pair of terminal parity reads.
    both=(1<<128)-1
    yes=[both]*8;no=[both]*8
    for j,T in enumerate(C):
        for z in T:yes[j]&=truth[z];no[j]&=both^truth[z]
    permit={}
    for h in cheap:
        l=r=both
        for j in range(1,8):
            if not parity(h&j):l&=yes[j];r&=no[j]
        permit[h]=(l,r)
    for h,(p,x) in cheap.items():
        for t,(q,y) in cheap.items():
            w=permit[h][0]&permit[t][1]
            if w:yield (max(cost,p,q),basis,x,y,(w&-w).bit_length()-1,G)
def functools_xor(G,j):
    v=0
    for i,g in enumerate(G):
        if j>>i&1:v^=g
    return v
truth=[sum(parity(m&z)<<m for m in range(128)) for z in range(128)]
def run(bound):
    ans=[];counts=0
    for G in data['kernels']:
        opts=list(panels(G,bound))
        if opts:ans.append(min(opts));counts+=len(opts)
    return sorted(ans),counts
first=min(panels(data['kernels'][0],N))
good,_=run(first[0]);peak,L,u,v,t,G=good[0]
tight,count=run(peak)
assert not run(peak-1)[0]
print(P,first,good[0],len(tight),count,flush=True)
panel=L+[u,v];cert=[];codes=[]
for m in panel:
    q,r=M[m];assert q<r<=peak
    assert all(q%p and r%p and pow(q*r,p//2,p)==1 for p in P)
    x,y=Fraction(q-1,q+1),Fraction(r-1,r+1)
    z=(x+y)/(1+x*y)
    assert (1+z)/(1-z)==q*r
    cert.append(dict(mask=m,q=q,r=r,ratio=q*r,h=str(1-z)))
for s in A:
    d=prod(p for j,p in enumerate(P) if s>>j&1)
    for m in panel:
        for q in M[m]:assert pow(d,q//2,q)==(q-1 if parity(m&s) else 1)
    z=at(L,s);last=v if parity(z&t) else u
    codes.append(z+128*parity(s&last))
assert len(set(codes))==231
print(cert)
dump('panel.json',dict(data=P,initial=first,winner=good[0],ties=tight,orderedPairs=count,cert=cert,codes=codes,available=sum(q<=peak for q,i in order),sieve=N))
