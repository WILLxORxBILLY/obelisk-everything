"""Scalar-only receiver. Binary vectors packed least significant bit first.
No profile labels, vector outputs or membership tests in discovery or verification.
Promised slot budget must be established independently.
"""
from functools import reduce, lru_cache
from operator import xor
from itertools import combinations
from random import Random
from math import comb
def add(v): return reduce(xor,v,0)
def dot(x,y): return (x&y).bit_count()&1
def axes(n): return [1<<i for i in range(n)]
def lin(e,s): return add(v for i,v in enumerate(e) if s>>i&1)
def span(rows):
    d={}
    for v in rows:
        while v:
            b=v.bit_length()
            if b not in d: d[b]=v; break
            v ^= d[b]
    return list(d.values())
class Refuse(Exception):pass
def require(b):
    if not b: raise Refuse
def orth(rows):
    e=[];rows=span(rows)
    while rows:
        a=next((a for a in rows if dot(a,a)),0)
        if a: e.append(a); rows=span(x^(dot(x,a)*a) for x in rows)
        else:
            require(e)
            p=rows[0];q=next(x for x in rows if dot(x,p))
            a=e.pop();e.extend([a^p,a^q,a^p^q])
            rows=span(x^(dot(x,p)*q)^(dot(x,q)*p) for x in rows)
    return e
class Wire:
    def __init__(self,n,call):
        self.n=n;self.call=call;self.log=[]
    def __call__(self,x,y,z):
        v=self.call(x,y,z)
        self.log.append((x,y,z,v))
        return v
def split(w,e,x):
    """Read the restriction in a cell. On arbitrary input a proposal only."""
    n=len(e)
    d=[[dot(x,a)*int(i==j) for i,a in enumerate(e)] for j in range(n)]
    for i,j in combinations(range(n-1),2):
        d[i][j]=d[j][i]=w(x,e[i],e[j])
    for i in range(n-1):
        d[i][-1]=d[-1][i]=sum(d[i][:-1])%2^d[i][i]
    p=[add(a for a,b in zip(e,row) if b) for row in d]
    q=[u^v for u,v in zip(p,e)]
    require(any(p) and any(q) and not any(dot(a,b) for a in p for b in q))
    return orth(p),orth(q)
def propose(w,rng):
    def rec(e):
        if len(e)<=3:return e
        x=lin(e,rng.randrange(1,(1<<len(e))-1))
        p,q=split(w,e,x)
        return rec(p)+rec(q)
    return sorted(rec(axes(w.n)))
def exact(w,e):
    """No slot bound. d quotient triples suffice and are necessary on acceptance."""
    for a,b,c in combinations(e[:-1],3): require(not w(a,b,c))
def masks(w,e):
    """At most three spare slots. Exact whole-multiplier panel, fixed for proposal."""
    n=len(e)
    for j in range(((n-1)//2).bit_length()):
        bits=sum(1<<i for i in range(n) if (i//2)>>j&1)
        x=lin(e,bits)
        # Remove one axis from each side. Remaining axes complement x,c.
        drop=[next(i for i in range(n) if bits>>i&1==t) for t in (0,1)]
        for a,b in combinations([u for i,u in enumerate(e) if i not in drop],2):
            require(not w(x,a,b))
@lru_cache(None)
def inner(n):
    """Binary intersecting linear code. Greedy deterministic hitting of pairs."""
    v=range(1,1<<n)
    left={(a,b) for a in v for b in v if a<=b}
    out=[]
    while left:
        u=max(v,key=lambda t:sum(dot(t,a)*dot(t,b) for a,b in left))
        left={(a,b) for a,b in left if not dot(u,a)*dot(u,b)}
        out.append(u)
    return out
def rem(a,f):
    while a.bit_length()>=f.bit_length():a^=f<<(a.bit_length()-f.bit_length())
    return a
def field(m):
    for f in range(1<<m,2<<m):
        if all(rem(f,g) for g in range(2,2<<(m//2))):return f
    raise ValueError
def mul(a,b,f):return rem(add(a<<j for j in range(b.bit_length()) if b>>j&1),f)
@lru_cache(None)
def intersect(n):
    """O(n) length via RS concatenation. Use the shorter direct code for tiny n."""
    if n<=5:return inner(n)
    m=1
    while (1<<m)<=2*((n-1)//m):m+=1
    f=field(m)
    out=set()
    for a in range(2*((n-1)//m)+1):
        powers=[1]
        for _ in range((n-1)//m):powers.append(mul(powers[-1],a,f))
        cols=[rem(powers[j//m]<<(j%m),f) for j in range(n)]
        for u in inner(m): out.add(sum(dot(u,b)<<j for j,b in enumerate(cols)))
    return sorted(out-{0})
def cuts(w,e,trace=None):
    """Deterministic O(n²) validation for k<=3. No measurement is reused for free."""
    if len(e)<=3:return
    a=len(e)//2; p,q=e[:a],e[a:]
    x=add(p)
    if trace is not None:trace.append(dict(p=p,q=q,start=len(w.log)))
    for y,z in combinations(p[1:]+q[1:],2):
        require(not w(x,y,z))
    # Query all cross outputs on an intersecting list of argument pairs.
    # Unit in the parent and the successful projection allow dropping one axis
    # from each side, on both the inputs and the output.
    i,j=p[1:],q[1:]
    for u in intersect(len(i)+len(j)):
        y=lin(i,u);z=lin(j,u>>len(i))
        if y and z:
            for v in i+j:require(not w(y,z,v))
    cuts(w,p,trace);cuts(w,q,trace)
def trial(w,x,y):
    """Independent x,y modulo c. At most 2r-7 scalar calls."""
    n=w.n;c=(1<<n)-1
    assert len(span([x,y,c]))==3
    pivot=[]
    def take(v,b):
        for j,t in pivot:
            if not (v & (j & -j)):continue
            v^=j;b^=t
        if v:pivot.append((v,b));return True
        assert not b
    t=dot(x,y)
    for v in (x,y,c):take(v,t)
    def solve(source):
        for v in axes(n):
            if len(span([a for a,b in pivot]+[v]))>len(pivot):
                take(v,w(x,source,v))
        z=0
        for a,b in reversed(pivot):
            if dot(a,z)!=b:z^=a&-a
        return z
    m=solve(y)
    for i in range(8):
        if lin([x,y,c],i)==m:
            return lin([x,m,x],i)!=m
    pivot.clear()
    for v in (x,y,c,m):take(v,dot(v,m))
    return solve(m)!=m
def compile_frame(w,seed=1,mode=cuts,proposal=None):
    """Untrusted proposals can fail without rejecting a genuine underlying geometry."""
    if proposal is not None:
        try:
            require(len(proposal)==w.n and all(0<v<1<<w.n for v in proposal))
            require(all(dot(a,b)==(i==j) for i,a in enumerate(proposal) for j,b in enumerate(proposal)))
            mode(w,proposal)
            return sorted(proposal)
        except Refuse:pass
    rng=Random(seed)   # deterministic replay of one execution, not a randomness source
    try:
        c=(1<<w.n)-1
        if w.n>=5:
            for _ in range(2*w.n.bit_length()):
                x=rng.randrange(1,c)
                y=rng.randrange(1,c)
                while y in (x,x^c):y=rng.randrange(1,c)
                require(not trial(w,x,y))
        e=propose(w,rng)
        mode(w,e)
        return e
    except Refuse:return None
