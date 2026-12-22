"""Reproduce the finite evidence using Python 3.9+ standard library."""
import json
from pathlib import Path
from itertools import product, combinations
from collections import Counter,defaultdict
from math import comb, factorial as fac
from functools import lru_cache
from fibers import size, best, types, blocks, all_words

def weight(x):
    return bin(x).count("1")

def width3(n,q,row,col):
    t=weight(col)
    b=t%2
    if b!=weight(row)%2: return 0
    d=n-t
    central=row==7*b
    if not t: return (3 if central else 1)*2**(n-1)-2*central
    C=(3**t+3*(-1)**t)//4
    P=(3**t-(-1)**t)//4
    if not d: return C+1 if central else P
    if central: return 1+3*2**(d-1)+(q>=4)*(C-3*(1-b))
    return 2**(d-1)+(q>=4)*(P-b)

def direct():
    ct=0
    out=[]
    for m,n,q in ([(3,n,q) for n in range(1,9) for q in [3,4]]
                    + [(4,4,q) for q in range(1,6)]+[(5,5,3),(5,5,4)]):
        vals=all_words(m,n,q)
        refs={(r,s):size(m,n,q,r,s,difference=False)
              for r in range(m+1) for s in range(n+1)}
        for row,col in product(range(1<<m),range(1<<n)):
            actual=vals[row,col]
            assert refs[weight(row),weight(col)]==actual
            if m==3: assert actual==width3(n,q,row,col)
            ct+=1
        out.append([m,n,q,sum(vals.values()),len(vals),max(vals.values())])
    return dict(records_checked=ct,censuses=out)

@lru_cache(None)
def uncapped(a,b,i,j):
    """Separate recurrence. Expose one rectangle or an unmatched row."""
    if (i+j)%2: return 0
    if i:
        z=0
        for k in range(1,i+1):
            h=j if k%2 else b
            for t in range(1,h+1,2):
                rest=uncapped(a,b,i-k,j-t) if k%2 else uncapped(a,b-t,i-k,j)
                z+=comb(i-1,k-1)*comb(h,t)*rest
        return z
    if j: return uncapped(b,a,j,i)
    if not a: return 1
    return uncapped(a-1,b,0,0)+sum(
        comb(a-1,k-1)*comb(b,t)*uncapped(a-k,b-t,0,0)
        for k in range(2,a+1,2) for t in range(2,b+1,2))

@lru_cache(None)
def active(a,b,i,j):
    """Counts by rectangle count, no isolated vertices. Group one vertex first."""
    if (i+j)%2: return ()
    if j and not i: return active(b,a,j,i)
    if not (a+i): return (1,) if not (b+j) else ()
    counts=[0]*(1+min(a+i,b+j))
    if i:
        for k in range(1,i+1):
            h=j if k%2 else b
            for t in range(1,h+1,2):
                tail=active(a,b,i-k,j-t) if k%2 else active(a,b-t,i-k,j)
                mult=comb(i-1,k-1)*comb(h,t)
                for r,count in enumerate(tail): counts[r+1]+=mult*count
    else:
        for k in range(2,a+1,2):
            for t in range(2,b+1,2):
                mult=comb(a-1,k-1)*comb(b,t)
                for r,count in enumerate(active(a-k,b-t,0,0)): counts[r+1]+=mult*count
    return tuple(counts)

def independent_histogram(N,i,j):
    """Explicitly choose isolates, then expose the first remaining vertex."""
    freq=[0]*(N+2)
    for x in range(N-i+1):
        for y in range(N-j+1):
            coeff=comb(N-i,x)*comb(N-j,y)
            for k,c in enumerate(active(N-i-x,N-j-y,i,j)):
                if c: freq[k+(x>0)+(y>0)]+=coeff*c
    return freq

def square(N):
    """All alphabets, all weights, grouping by least alphabet first."""
    hist=[defaultdict(int) for _ in range(N+2)]
    for a,b,c,d,p,t,div in types(N+1):
        cost=a+b+c+d+p+t
        if 2*a+2*b+c+d+p>N or 2*a+2*c+b+d+t>N: continue
        def margin(j,k,extra):
            arr=[]
            for h in range(2*j+d,N-2*a-k-extra+1,2):
                v=blocks(h,j,d,0)*blocks(N-h,a,k,extra)
                if v: arr.append((h,v))
            return arr
        cols=margin(c,b,t)
        for i,u in margin(b,c,p):
            for j,v in cols:
                assert not (u*v)%div
                hist[cost][i,j]+=u*v//div
    if N<=24:
        for i,j in product(range(N+1),repeat=2):
            assert independent_histogram(N,i,j)==[v.get((i,j),0) for v in hist]
        active.cache_clear()
    f=Counter()
    data=[]
    for q in range(1,N+2):
        f.update(hist[q])
        if q<3: continue
        winner=max(f.values())
        conv=lambda i:N-i if N%2 else i
        w=sorted((conv(i),conv(j)) for (i,j),v in f.items() if v==winner)
        data.append([q,str(winner),w])
        if q in (3,4,5,6,7,8,9,10) and N<=24:
            assert (winner,w)==best(N,N,q)
    for i,j in product(range(N+1),repeat=2):
        assert f[i,j]==uncapped(N-i,N-j,i,j)
    return data

def small_rectangles():
    total=0
    for m,n in product(range(1,11),repeat=2):
        for i,j in product(range(m+1),range(n+1)):
            assert size(m,n,m+n,i,j,difference=False)==uncapped(m-i,n-j,i,j)
            total+=1
    for m,n in product(range(5,31),repeat=2):
        L=lambda h:(3**h-(3 if h%2 else 9))//4
        extra=(1 if m%2 and n%2 else
              (2**(m-1)+2**(n-1)-2 if m%2==n%2==0 else 2**((m if m%2 else n)-1)))
        assert best(m,n,3)==(L(m)*L(n)//6+extra,[(0,0)])
    for n in range(5,61):
        assert best(4,n,3)==(3*(3**n-1-2*(n%2))//4+2**(n-1),[(0,0),(4,0)])
    return dict(unlimited_weights=total,ternary_rectangles=26**2,ternary_height_four=56)

def cycles(m,n,q):
    groups=defaultdict(set)
    for rest in product(range(q),repeat=m-1):
        rows=(0,)+rest
        opts={sum(1<<i for i,x in enumerate(rows) if x==y) for y in range(q)}
        for cols in product(opts,repeat=n):
            r=s=w=0
            for j,x in enumerate(cols):
                r^=x
                s|=(weight(x)%2)<<j
                w|=x<<(m*j)
            groups[r,s].add(w)
    diffs={a^b for g in groups.values() for a,b in combinations(g,2)}
    mini=[]
    for x in sorted(diffs,key=weight):
        if not any(x&y==y for y in mini): mini.append(x)
    lens=Counter(map(weight,mini))
    d=2*q-2
    expected={2*k:comb(m,k)*comb(n,k)*fac(k)**2//(2*k) for k in range(2,min(m,n)+1)
              if k<d or k==d==min(m,n) or (k==d+1==m==n and q%2)}
    assert lens==expected
    # Every minimal support must itself consist of a single simple cycle.
    for x in mini:
        adj=defaultdict(set)
        for i in range(m*n):
            if x>>i&1:
                a,b=i%m,m+i//m
                adj[a].add(b)
                adj[b].add(a)
        assert all(len(v)==2 for v in adj.values())
        seen=set()
        todo=[next(iter(adj))]
        while todo:
            z=todo.pop()
            if z not in seen:
                seen.add(z)
                todo.extend(adj[z]-seen)
        assert len(seen)==len(adj)
    return [m,n,q,sum(map(len,groups.values())),len(diffs),expected]

def design():
    orth=lambda a,b:sum((a>>i&1)*(b>>(i^1)&1) for i in range(4))%2==0
    lines={tuple(sorted([a,b,a^b])) for a,b in combinations(range(1,16),2) if orth(a,b)}
    assert len(lines)==15 and sum(map(len,lines))==45
    for a,b in combinations(lines,2): assert len(set(a)&set(b))<=1
    for a,b,c in combinations(lines,3):
        x,y,z=set(a)&set(b),set(b)&set(c),set(c)&set(a)
        assert not (x and y and z and len(x|y|z)==3)
    return sorted(lines)

if __name__=='__main__':
    result=dict(direct=direct(),rectangles=small_rectangles(),design=design())
    result['squares']={n:square(n) for n in [5,6,9,12,15,16,21,24,32]}
    result['cycles']=[cycles(*args) for args in
        [(3,3,3),(4,4,3),(4,5,3),(5,5,3),(5,6,3),(5,5,4)]]
    print(json.dumps(result,indent=2))
