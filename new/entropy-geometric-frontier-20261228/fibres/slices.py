"""Exact ranks and original-token constructions. Standard library only."""
from itertools import combinations
from math import comb
from pathlib import Path
from collections import Counter
import json
assert __debug__
def choose(n,k):return comb(n,k) if 0<=k<=n else 0
def K(n,p):
    if min(p,n-p)<2:return 0
    D=n*(n-3)//2
    if n%2:return D-int(n%4==1 and p%4 in (0,1))
    if p%2==0:return D
    return D-n+2-int(n%4==2 and p%4==1)
def flip(n,p):
    return n%4==1 and p%4 in (2,3) or n%4==2 and p%4==3
def dimension(n,p,j):
    if j<0:return 0
    if j==0 or min(p,n-p)==1:return 1
    t=min(p,n-p,4*j)
    if n!=2*p:return comb(n,t)
    return sum(comb(n,h)-choose(n,h-1) for h in range(0,t+1,2))
def pred(n,p):
    m=comb(n,p);a=[1];limit=1 if min(p,n-p)==1 else m//(2 if n==2*p else 1)
    while a[-1]!=limit:a.append(dimension(n,p,len(a)))
    v=[1]+[x+y for x,y in zip(a,a[1:]+a[-1:])]
    return dict(N=n,p=p,m=m,r=K(n,p),h=limit,flip=flip(n,p),a=a,v=v,
            price=sum(i*(x-y) for i,(y,x) in enumerate(zip(a,a[1:]),1)))
# Simultaneous reductions modulo 127 in 16-bit lanes.
class Basis:
    def __init__(self,n):
        self.mask=127*((1<<(16*n))-1)//65535
        self.piv={}
    def mod(self,v):
        m=self.mask
        for _ in range(2):v=(v&m)+((v>>7)&m)
        return v-(((v+m//127)>>7)&(m//127))*127
    def add(self,v):
        while v:
            k=((v&-v).bit_length()-1)//16
            x=v>>(16*k)&127
            if k not in self.piv:
                self.piv[k]=self.mod(v*pow(x,-1,127))
                return True
            v=self.mod(v+(127-x)*self.piv[k])
        return False
def rank2(rows):
    piv={}
    for v in rows:
        while v:
            i=v.bit_length()
            if i not in piv:piv[i]=v;break
            v^=piv[i]
    return len(piv)
def grades(n,p):return sorted(sum(1<<a for a in y)for y in combinations(range(n),p))
def loops(n):
    for a,b,c,d in combinations(range(n),4):
        yield a,b,c,d
        yield a,c,b,d
        yield a,d,b,c
def delta(s,a,b):return ((s>>a)^(s>>b))&1
def query(s,L):
    a,b,c,d=L;return delta(s,a,b)*delta(s,c,d)
def basis(n,p):
    row=pred(n,p);X=grades(n,p);m=len(X)
    B=Basis(m);one=B.mask//127
    assert B.add(one)
    order=list(loops(n))
    ls=[sum(1<<16*i for i,s in enumerate(X)if query(s,L)) for L in order]
    bits=[sum(1<<i for i,s in enumerate(X)if query(s,L))for L in order]
    r=rank2(bits);assert r==row['r']
    assert (r==rank2(bits+[2**m-1]))==row['flip']
    patterns=[tuple(query(s,L)for L in order)for s in X]
    assert len(set(patterns))==row['h']
    terms=[one];counts=[1]
    for j in range(1,len(row['a'])):
        nxt=[]
        for v in terms:
            for b in ls:
                a=v&b
                if B.add(a):nxt.append(a)
            if len(B.piv)==row['h']:break
        terms=nxt;counts.append(len(B.piv))
    assert counts==row['a'],(n,p,counts,row)
    row['checked']=counts
    return row
def section(n,p):
    X=grades(n,p);init=(1<<p)-1;star=n-1;H=(1<<star)-1;O=sum(1<<j for j in range(1,star,2))
    mu=lambda s:s&H^init
    sg=lambda s,i:delta(s,i,star)*((mu(s)>>(i+1)).bit_count()%2)
    def call(s,i):return s^((1<<i)|(1<<star)) if delta(s,i,star) else s
    def transport(v,i):return [v[idx[call(s,i)]]^sg(s,i) for s in X]
    idx={s:i for i,s in enumerate(X)}
    def span(first):
        b=Basis(len(X));todo=[first]
        for v in todo:
            if b.add(sum((126 if z else 1)<<16*i for i,z in enumerate(v))):
                todo.extend(transport(v,j)for j in range(star))
        return len(b.piv)
    r=span([0]*len(X));assert r==len(X)
    base=dict(n=n,p=p,raw=r)
    if n==2*p:
        comp=(1<<n)-1;phi=lambda s:(s&O).bit_count()%2
        splits=[]
        for s in X:
            assert all(sg(s,i)^sg(comp^s,i)==phi(s)^phi(call(s,i))for i in range(star))
            if s>comp^s:continue
            depth=1 if any(phi(s)!=phi(call(s,i))for i in range(star))else 2
            if depth==2:assert phi(s)!=phi(call(call(s,0),1))
            splits.append(depth)
        assert splits.count(2)==1
        base['split']=dict(Counter(splits))
        if p%2:
            for e in (0,1):
                u=[(s&1)*(phi(s)^e)for s in X]
                assert span(u)==len(X)//2
                u[0]^=1
                assert span(u)==len(X)
    return base
def witness(n,p,j):
    t=4*j+(2 if n==2*p else 1)
    assert t<=min(p,n-p)
    tail=((1<<(p-t))-1)<<(2*t)
    X=[tail+sum(1<<(2*i+(v>>i&1))for i in range(t))for v in range(1<<t)]
    w=[(-1)**v.bit_count()for v in range(len(X))]
    terms=[(2*i,2*i+2,2*i+4,2*i+6)for i in range(0,4*j,4)]
    if n==2*p:terms.append((2*t-4,2*t-2,0,1))
    else:terms.append((2*t-2,2*t,0,1))
    assert all(max(T)<n and len(set(T))==4 for T in terms)
    def total(ts):return sum(c for s,c in zip(X,w) if all(query(s,L) for L in ts))
    assert not total(terms[:-1]) and total(terms)
    assert all(total([L])==0 for L in loops(n))
    return dict(N=n,p=p,j=j,labels=X,weights=w,tests=terms,contrast=total(terms))
if __name__=='__main__':
    prev=json.load(open('guarded-subset-kernel-replay.json'))
    for row in prev['rows']:assert K(row['N'],row['p'])==row['rank']
    checked=[basis(n,p)for n in range(3,12)for p in range(1,n//2+1)]
    signed=[section(n,p)for n in range(4,11)for p in range(2,n-1)]
    demo=[witness(11,5,1),witness(12,6,1),witness(19,9,2)]
    print('65 peer binary ranks agree. Odd-prime echelon and character checks',len(checked),'signed',len(signed))
    print('Explicit invisible contrasts',[(d['N'],d['p'],len(d['labels']),d['contrast'])for d in demo])
    show=[pred(*x)for x in [(4,2),(5,2),(6,3),(8,3),(10,5),(11,5),(12,6),(19,9),(20,10),(40,20),(65,32)]]
    for row in show:print(row['N'],row['p'],row['r'],row['flip'],row['a'],row['v'],row['price'])
    grid=[pred(n,p)for n in range(3,33)for p in range(1,n)]
    Path('slices.json').write_text(json.dumps(dict(grid=grid,examples=show,checks=checked,signed=signed,trades=demo),separators=(',',':'))+'\n')
