"""Exact compiler for a bounded number of independent label-permutation classes.
Arbitrary interactions between classes. A stationary test has a fixed paid cut
and a specified affine zero guard. No list of labelled histories is an input.
"""
from collections import defaultdict
from itertools import product
from functools import lru_cache
from math import comb
from domain import Fragment,wire
def weak(n,k):
    if k==1:
        yield (n,);return
    for a in range(n+1):
        for b in weak(n-a,k-1):yield (a,)+b

def expand(v):return tuple(i for i,n in enumerate(v) for _ in range(n))
def plus(x,y):return (x[0]+y[0],x[1]+y[1])

class Twins:
    def __init__(self,P,Q,G,cut=None,marker=None):
        n=self.n=len(P)
        self.P=tuple(P);self.Q=tuple(Q);self.G=tuple(map(tuple,G))
        self.cut=cut
        self.m0,self.mask=marker if marker else (0,(0,)*n)
        assert all(not G[i][i] and all(G[i][j]==G[j][i] for j in range(n)) for i in range(n))
        assert cut is None or 0<=cut<=sum(Q)
        # Equal colour and rows away from the two labels. Every such swap
        # is a symmetry before sign transport. Group by representative.
        buckets=[]
        for i in range(n):
            def twin(j):
                return (P[i],Q[i],self.mask[i])==(P[j],Q[j],self.mask[j]) and all(G[i][l]==G[j][l] for l in range(n) if l not in (i,j))
            for g in buckets:
                if twin(g[0]):g.append(i);break
            else:buckets.append([i])
        self.types=tuple(tuple(t) for t in buckets)
        self.type={i:j for j,T in enumerate(buckets) for i in T}
        self.cache={};self.terms=0
    def profile(self,c):
        return tuple(tuple(sum(c[i]==k for i in g) for k in range(self.Q[g[0]]+1)) for g in self.types)
    def canonical(self,h):
        c=[0]*self.n
        for g,v in zip(self.types,h):
            for i,j in zip(g,expand(v)):c[i]=j
        return tuple(c)
    def renamed(self,c):
        # Stable sort inside each type while leaving all other slots fixed.
        pos=[0]*self.n
        for g in self.types:
            for a,b in zip(sorted(g,key=lambda j:c[j]),g):pos[a]=b
        return sum(c[i]*c[j]*self.G[i][j] for i in range(self.n) for j in range(i) if pos[i]<pos[j])&1
    def guard(self,c,i):
        return self.P[i]^(sum(b*a for b,a in zip(self.G[i],c))&1)
    def stationary(self,c):
        return self.m0==(sum(b*a for b,a in zip(self.mask,c))&1)
    def count(self,c,e=0):
        h=self.profile(c)
        v=self.agg(h,e)
        return v[::-1] if self.renamed(c) else v
    def agg(self,h,e):
        if (h,e) in self.cache:return self.cache[h,e]
        c=self.canonical(h);k=sum(c);m=self.cut
        if (e and (m is None or k<m)) or (not e and m is not None and k>m):r=(0,0)
        elif e and k==m:r=self.agg(h,0) if self.stationary(c) else (0,0)
        elif k==0:r=(1,0)
        else:
            r=(0,0)
            for i,t in enumerate(c):
                if t and self.guard(c,i):
                    d=list(c);d[i]-=1
                    v=self.count(d,e);self.terms+=1
                    twist=sum(c[j]*self.G[i][j] for j in range(i+1,self.n))&1
                    r=plus(r,v[::-1] if twist else v)
        self.cache[h,e]=r
        return r
    @lru_cache(None)
    def reverse(self):
        # Last-hit reversal sees the same guard (diagonal zero).
        k=sum(self.Q)
        return Twins([self.guard(self.Q,i) for i in range(self.n)],self.Q,self.G,
                     None if self.cut is None else k-self.cut,(int(not self.stationary(self.Q)),self.mask))
    def live(self,c,e=0):
        return any(self.count(c,e)) and self.finish(c,e)
    def finish(self,c,e):
        return any(self.reverse().count(tuple(a-b for a,b in zip(self.Q,c)),int(self.cut is not None)-e))
    def summary(self,word):
        # Use the generated guard kernel for arbitrary matrices.
        z=Fragment((0,)*self.n,((1,1,0),)*self.n,(),0)
        for i in word:
            if i<0:
                if z.marks or self.cut is None:return None
                z=Fragment(z.f,z.w,((0,sum(z.f),self.stationary(z.f)),),z.sign);continue
            f=list(z.f);f[i]+=1
            if f[i]>self.Q[i]:return None
            w=tuple(tuple(wire(*z.w[j],int(j!=i),1,self.G[i][j])) for j in range(self.n))
            if any(not(a or b) for a,b,d in w):return None
            p=z.sign^(sum(z.f[j]*self.G[i][j] for j in range(i+1,self.n))&1)
            z=Fragment(tuple(f),w,z.marks,p)
        return z
    def admits(self,c,e,z):
        if z is None:return False
        if z.marks:
            _,k,station=z.marks[0]
            if e or sum(c)+k!=self.cut or (sum(x*b for x,b in zip(self.mask,c))&1)!=int(not station):return False
        elif self.cut is not None and not e and sum(c)+sum(z.f)>self.cut:return False
        if not all(t+a<=q and z.w[i][self.guard(c,i)] for i,(t,a,q) in enumerate(zip(c,z.f,self.Q))):return False
        return self.finish(tuple(t+a for t,a in zip(c,z.f)),e+len(z.marks))
    def witness(self,z):
        if z is None:return None
        parts=defaultdict(list)
        for i in range(self.n):parts[self.type[i],z.f[i],z.w[i]].append(i)
        G=list(parts.values());c=[0]*self.n
        def search(h):
            if h==len(G):
                for e in range(1+int(self.cut is not None)):
                    if self.live(c,e) and self.admits(c,e,z):return tuple(c),e
                return None
            g=G[h];i=g[0]
            for v in weak(len(g),self.Q[i]-z.f[i]+1):
                for j,x in zip(g,expand(v)):c[j]=x
                a=search(h+1)
                if a is not None:return a
        return search(0)
    def mass(self,parities,prefix=()):
        # Number of live labelled histories at open-parity vector and leading counts.
        # Truncated per-type histogram polynomial with multiplicities.
        start=tuple(tuple(0 for i in range(self.Q[g[0]]+1)) for g in self.types)
        d={start:1}
        for i,(o,q) in enumerate(zip(parities,self.Q)):
            nxt=defaultdict(int)
            for seq,m in d.items():
                for j in range(o,q+1,2):
                    if i<len(prefix) and j!=prefix[i]:continue
                    a=list(seq);t=self.type[i];v=list(a[t]);v[j]+=1;a[t]=tuple(v)
                    nxt[tuple(a)]+=m
            d=nxt
        r=0
        for h,m in d.items():
            c=self.canonical(h)
            for e in range(1+int(self.cut is not None)):
                if self.finish(c,e):r+=sum(self.agg(h,e))*m
        return r


    def price(self,c,e,p):
        if not (0<=e<=int(self.cut is not None)) or not self.finish(c,e):return 0
        return self.count(c,e)[p]
    def decode(self,o,r):
        if r<0:raise ValueError("negative rank")
        c=[]
        for i,q in enumerate(self.Q):
            for v in range(o[i],q+1,2):
                m=self.mass(o,c+[v])
                if r<m:c.append(v);break
                r-=m
            else:raise ValueError("uninhabited grade tag")
        for e in range(1+int(self.cut is not None)):
            for p in (0,1):
                m=self.price(c,e,p)
                if r<m:return tuple(c),e,p,r
                r-=m
        raise ValueError("uninhabited rank")
    def encode(self,c,e,p,j):
        assert 0<=j<self.price(c,e,p)
        o=tuple(x&1 for x in c)
        for i,x in enumerate(c):
            for v in range(o[i],x,2):j+=self.mass(o,tuple(c[:i])+(v,))
        for a,b in product(range(1+int(self.cut is not None)),range(2)):
            if (a,b)==(e,p):return o,j
            j+=self.price(c,a,b)
        raise ValueError("bad phase")
    def incoming(self,c,e,p):
        for i in list(range(self.n))+([-1] if self.cut is not None else []):
            if i<0:
                if not e or sum(c)!=self.cut or not self.stationary(c):continue
                d,u,t=c,0,p
            else:
                if not c[i] or not self.guard(c,i):continue
                if e and sum(c)==self.cut:continue
                d=list(c);d[i]-=1;d=tuple(d);u=e
                t=p^(sum(c[j]*self.G[i][j] for j in range(i+1,self.n))&1)
            m=self.price(d,u,t)
            if m:yield i,d,u,t,m
    def push(self,key,i):
        c,e,p,r=self.decode(*key)
        z=self.summary([i])
        if not self.admits(c,e,z):return None
        v=tuple(x+y for x,y in zip(c,z.f))
        u=e+len(z.marks)
        t=p^((sum(c[j]*self.G[i][j] for j in range(i+1,self.n))&1) if i>=0 else 0)
        for a,d,h,b,m in self.incoming(v,u,t):
            if a==i:
                assert (d,h,b)==(c,e,p)
                return self.encode(v,u,t,r)
            r+=m
        raise AssertionError('missing predecessor')
    def pop(self,key):
        c,e,p,r=self.decode(*key)
        for a,d,u,t,m in self.incoming(c,e,p):
            if r<m:return a,self.encode(d,u,t,r)
            r-=m
        assert not any(c) and not e and not p and not r
        return None

    def join(self,a,b):
        """Return the canonical productive constraint or one common denial."""
        if a is None or b is None or (a.marks and b.marks):return None
        f=tuple(i+j for i,j in zip(a.f,b.f))
        if any(i>q for i,q in zip(f,self.Q)):return None
        w=tuple(tuple(wire(*u,*v)) for u,v in zip(a.w,b.w))
        if any(not (x or y) for x,y,d in w):return None
        mark=a.marks
        if b.marks:
            j,t,h=b.marks[0]
            mark=((j,t+sum(a.f),bool(h^(sum(i*j for i,j in zip(a.f,self.mask))&1))),)
        k=sum(a.f[i]*b.f[j]*self.G[i][j] for i in range(self.n) for j in range(i))&1
        z=Fragment(f,w,mark,a.sign^b.sign^k)
        return z if self.witness(z) is not None else None
