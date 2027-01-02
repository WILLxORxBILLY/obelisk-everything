# My own method for J2/J4 (no group.py, no sympy): for every thing y build an EXPLICIT word F_y that changes y's answer
# and leaves the copy of every other thing exactly where it was. Joining the F_y gives a single journey for any question.
import random, sys, math
import numpy as np
from eng import *
class Flip:
    def __init__(s,n,E,Y=None,seed=1):
        s.S=Sys(n,E,Y); s.n=n; s.Y=s.S.Y; s.m=len(s.Y); s.r=random.Random(seed); N=2**(n+1); s.N=N
        s.gen=[]                                   # letter -> table [y][profile] -> profile
        p=np.arange(N)
        for L in range(n+1):
            T=np.zeros((s.m,N),dtype=np.int32)
            for k,y in enumerate(s.Y):
                row=(s.S.adj[L]|((y>>L&1)<<n)) if L<n else y
                T[k]=np.where(p>>L&1,p^row,p)
            s.gen.append(T)
        # span of the profiles of the start items and of y (what can really occur)
        s.span=[]
        for y in s.Y:
            sp=[0]
            for v in [s.S.adj[i]|((y>>i&1)<<n) for i in range(n)]+[y]:
                if v not in sp: sp+= [u^v for u in sp]
            s.span.append(np.array(sorted(set(sp))))
        s.idn=np.tile(p,(s.m,1)).astype(np.int32)
    def then(s,g,h): return np.take_along_axis(h,g,axis=1)      # first g, then h
    def el(s,w):
        g=s.idn
        for L in w: g=s.then(g,s.gen[L])
        return g
    def triv(s,g): return [bool((g[k][s.span[k]]==s.span[k]).all()) for k in range(s.m)]
    def order(s,g,k):
        sp=s.span[k]; c=g[k]; x=c[sp]; o=1
        while (x!=sp).any(): x=c[x]; o+=1
        return o
    def isolate(s,k,tries=4000):
        """word, nontrivial and even on thing k, doing nothing to every other thing"""
        best=None; pool=[]
        def rnd(l): return [s.r.randrange(s.n+1) for _ in range(l)]
        def comm(u,v): return u[::-1]+v[::-1]+u+v
        cur=None; cs=None
        for t in range(tries):
            w=rnd(2*s.r.randint(2,7)); g=s.el(w); o=[s.order(g,j) for j in range(s.m)]
            if o[k]==1: continue
            for e in sorted({math.lcm(*[x for x in o if x!=pp and x%pp]) if any(x%pp for x in o) else 1 for pp in (3,5,7) if o[k]%pp==0}):
                if e%o[k]==0 or e*len(w)>1500: continue
                ww=w*e; c=s.el(ww); tr=s.triv(c)
                if tr[k]: continue
                if cur is None: cur,cs=ww,tr
                elif sum(tr)>sum(cs) and len(ww)<=3*len(cur): cur,cs=ww,tr
                if sum(cs)==s.m-1: return cur
                if t>5:
                    for _ in range(4):
                        v=rnd(s.r.randint(0,6)); u=v[::-1]+ww+v; x=comm(cur,u if s.r.random()<.5 else rnd(s.r.randint(1,2))); tx=s.triv(s.el(x))
                        if not tx[k] and sum(tx)>sum(cs): cur,cs=x,tx
                        if sum(cs)==s.m-1: return cur
        return None
    def flipword(s,k,x=None):
        """x = present place of thing k's copy (default: y itself). Word that changes the answer and touches nothing else"""
        y=s.Y[k]; x=y if x is None else x; e=s.iso[k]
        for l in range(0,40):
            for _ in range(40):
                v=[s.r.randrange(s.n+1) for _ in range(l)]; w=v[::-1]+e+v; z=s.el(w)[k][x]
                if (z^x)>>s.n&1: return w
        return None
    def build(s,ks=None):
        s.iso={}; ks=range(s.m) if ks is None else ks
        for k in ks:
            w=s.isolate(k)
            if w is None: return k
            s.iso[k]=w
        s.F={k:s.flipword(k) for k in ks}; return None
