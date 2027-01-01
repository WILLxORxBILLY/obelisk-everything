"""Polynomial census and random access. No lists of factors, profiles or permutations."""
from functools import lru_cache
from math import comb
from collections import Counter
import json,sys
from pathlib import Path
assert __debug__
def emit(name,x):
    p=Path('data/'+name+'.json')
    v=json.dumps(x,separators=(',',':'),sort_keys=True)+'\n'
    if '--write' in sys.argv:p.write_text(v)
    assert p.read_text()==v,name

def parity(w):
    return sum(a>b for j,a in enumerate(w)for b in w[j+1:])&1
def flip(v,p):return v[::-1] if p%2 else v
def mass(y):return y[0]+y[1]+2*(y[2]+y[3])
@lru_cache(None)
def canon(y):
    """Even and odd inversion counts in canonical singleton order 0 before 1."""
    a,b,c,d=y;L=mass(y)
    if not L:return 1,0
    if a-b!=L%2:return 0,0
    r=(L-1)%2
    out=[0,0]
    for i in (r,3-r):
        if not y[i]:continue
        x=list(y);x[i]-=1
        if i>=2:x[1-r]+=1
        z=canon(tuple(x))
        # A demoted double is the largest single. All higher doubles contribute even.
        for j in range(y[i]):
            f=(b*r if i>=2 else (b if not r else 0)+j)
            for p in (0,1):out[p]+=z[p^(f%2)]
    return tuple(out)
def split(key):
    groups=tuple(tuple(i for i,x in enumerate(key)if x==v)for v in range(1,5))
    return tuple(map(len,groups)),sum(i>j for i in groups[0]for j in groups[1])%2
def counts(key):
    y,f=split(key)
    return flip(canon(y),f)
def branches(key,p):
    r=(mass(split(key)[0])-1)%2
    for i,x in enumerate(key):
        if x not in (1+r,4-r):continue
        nxt=key[:i]+((0 if x<=2 else x-2),)+key[i+1:]
        a=p^(sum(0<v<=2 for v in nxt[i+1:])%2)
        yield i,nxt,a,counts(nxt)[a]
def address(key,p,w=None,j=0):
    """Rank or unrank concrete paid spellings. Restore E separately at the recorded offset."""
    seq=[];offset=0
    while any(key):
        for i,q,a,width in branches(key,p):
            if w is not None and w[-1]!=i:offset+=width;continue
            if w is None and j>=width:j-=width;continue
            assert width
            key,p=q,a;seq.append(i)
            if w is not None:w=w[:-1]
            break
        else:raise AssertionError('bad rank or word')
    assert j==0 and p==0 and not w
    return offset if w is not None else tuple(reversed(seq))
def signature(w,n):
    key=[0]*n
    for pos,i in enumerate(w):
        if key[i]==0:key[i]=1+pos%2
        else:
            if key[i]!=2-pos%2:return None
            key[i]+=2
    return tuple(key)
def typecounts(key,P):
    return tuple(tuple(sum((i in P)==s and v==j for i,v in enumerate(key))for j in range(5))for s in [True,False])

def starts(pair,only=None):
    """Possible paid starting positions and witness allocations for each. P then N."""
    a,d=pair;n=sum(a)+sum(d);L=mass([a[i]+d[i]for i in range(1,5)])
    for b in (0,1):
        if a[4-b] or d[3+b]:continue
        op,on=a[2-b],d[1+b]   # starting open singleton occupants
        for x in range(a[0]+1):
            y=x+op-on-b
            if not 0<=y<=d[0]:continue
            for z in range(a[0]+d[0]-x-y+1):
                k=2*z+op+on+x+y
                if only is not None and only!=k:continue
                lo=max(0,z-d[0]+y);hi=min(z,a[0]-x)
                if k and not(op+x+on+y):lo=max(lo,1)
                if k+L<2*n and not(a[1+b]+d[2-b]+x+y):hi=min(hi,a[0]-1)
                if lo<=hi:yield k,(x,y,lo,z-lo)
def complete(c,P):
    """Finish a balanced nontrapped inventory by the paired-hit proof."""
    c=list(c);v=[]
    while sum(c)<2*len(c):
        k=sum(c)
        for i,t in enumerate(c):
            if t==2 or not ((i in P)^(k%2)^(t%2)):continue
            c[i]+=1
            if not (all(c[j]==2 for j in P) and 1 not in c and 0 in c):
                v.append(i);break
            c[i]-=1
        else:raise AssertionError(c)
    return tuple(v)
def witness(key,P,cut,t):
    n=len(key);P=set(P);L=mass(split(key)[0])
    for k,(x,y,u,v) in starts(typecounts(key,P)):
        if not (k+t==cut if t>=0 else k>=cut or k+L<=cut):continue
        c=[int(0<s<=2 and ((k+s-1)%2)^int(i not in P))for i,s in enumerate(key)]
        for sign,o,z in [(True,x,u),(False,y,v)]:
            ids=[i for i,s in enumerate(key)if s==0 and (i in P)==sign]
            for i in ids[:o]:c[i]=1
            for i in ids[o:o+z]:c[i]=2
        e=[a+(s>0)+(s>2)for a,s in zip(c,key)]
        l=complete([2-a for a in c],P)[::-1];r=complete(e,P)
        if t<0:
            if k>=cut:l=l[:cut]+(n,)+l[cut:]
            else:
                j=cut-k-L;r=r[:j]+(n,)+r[j:]
        return l,r
    return None
def ways(a):
    r=sum(a);m=1
    for j in a:m*=comb(r,j);r-=j
    return m
def buckets(p,q,cut):
    # doubles of one type always have the same first parity. No repeated type when both absent.
    for u in range(p+1):
      for v in range(q+1):
       for b in range(2 if u+v else 1):
        for i in range(p-u+1):
         for j in range(p-u-i+1):
          a=(p-i-j-u,i,j,u*(1-b),u*b)
          for h in range(q-v+1):
           for delta in [0,1]:
            g=i+h-j-delta
            if not 0<=g<=q-v-h:continue
            d=(q-v-h-g,h,g,v*b,v*(1-b))
            y=tuple(l+r for l,r in zip(a[1:],d[1:]))
            c,f=sorted(canon(y),reverse=True)
            if not c:continue
            L=mass(y)
            ks={k for k,_ in starts((a,d))}
            # E inside once, or absent with a feasible left or right placement.
            ts=tuple(sorted({cut-k for k in ks if k<=cut<=k+L} |
                          ({-1} if any(k>=cut or k+L<=cut for k in ks) else set())))
            if ts:yield a,d,ts,c,f,ways(a)*ways(d)
def ceildiv(x,y):return (x+y-1)//y
def metrics(hist):
    H=sum((c+d)*n for (c,d),n in hist.items());M=sum(c*n for (c,d),n in hist.items());C=max(c for c,d in hist)
    B=max(ceildiv(M,C)-1,ceildiv(H-C,2*C))
    return dict(U=sum(hist.values()),R=sum(n*(1+bool(d))for (c,d),n in hist.items()),
                H=H,M=M,C=C,B=B)
def K(m,b):
    return max(m['C'],ceildiv(m['M'],b+1),ceildiv(m['H'],2*b+1))
def fixed(hist,b):
    m=metrics(hist);v=m['H']
    for c,d in sorted(hist,key=sum,reverse=True):
        t=min(b,hist[c,d]);v-=t*(c+d);b-=t
        if not b:break
    return max(m['C'],v)
def census(p,q,cut):
    hist=Counter();s=0;calls=0
    for a,d,t,c,f,g in buckets(p,q,cut):
        s+=1;hist[c,f]+=len(t)*g
        L=mass([x+y for x,y in zip(a[1:],d[1:])])
        calls+=g*sum(2*(p+q)+1-L-(j>=0)for j in t)
    m=metrics(hist)
    assert m['C']==max(canon((0,0,p,q)))
    m.update(n=p+q,P=p,cut=cut,groups=s,external=calls,terminal=list(canon((0,0,p,q))))
    return hist,m
if __name__=='__main__':
    out=[]
    for n in [1,2,3,4,5,6,7,8,10,12,16,20,24]:
        h,m=census((n+1)//2,n//2,2*(n//2))
        print(m,flush=True);out.append(m)
    emit('scale',out)
